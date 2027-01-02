#!/usr/bin/env python3
"""Apply the NetMirror PiP patch to an apktool-decoded folder.

Usage:
    python3 apply_patch.py <decoded_dir>

The folder must come from `apktool d NetMirror_3.1.apk -o <decoded_dir>`.
The script is idempotent: running it twice is fine.

What it does (PiP only - no download, no storage permissions):
  * AndroidManifest: MainActivity gets supportsPictureInPicture,
    resizeableActivity and smallestScreenSize in configChanges.
  * MainActivity: onCreate -> PipHelper.addPipButton(this);
    onUserLeaveHint -> PipHelper.enterPip(this).
  * WebView (RNCWebViewManager impl): attachWebView(webView) -> adds the
    SivaPip JS bridge and the 1.5s poll that reports whether a video is
    actually playing.
  * React Native modal (gear menu): after Dialog.show() a PiP button is
    added to the modal content view - only while a video is playing.
"""
import os
import shutil
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
SMALI_SRC = os.path.join(HERE, "..", "patches", "smali")

APP_SMALI = os.path.join("smali", "app", "netmirror", "nmv2")
MANIFEST = "AndroidManifest.xml"
WEBVIEW_IMPL = os.path.join("smali", "com", "reactnativecommunity", "webview", "m.smali")
MODAL_HOST = os.path.join("smali", "com", "facebook", "react", "views", "modal", "c.smali")

PIP_FILES = ("PipHelper.smali", "PipHelper$2.smali", "PipBridge.smali", "PipMenuClick.smali")

SYSSET_SMALI = os.path.join("smali", "com", "ninty", "system", "setting", "SystemSetting.smali")


def patch_system_setting(root):
    # NPE fix: SystemSetting.volumeBR was created only at the end of the constructor,
    # after addLifecycleEventListener() - a constructor failure left a listener with
    # volumeBR == null and onHostResume() crashed in registerVolumeReceiver().
    dst = os.path.join(root, SYSSET_SMALI)
    shutil.copyfile(os.path.join(SMALI_SRC, "SystemSetting.smali"), dst)
    print("replaced:", SYSSET_SMALI)



def patch_manifest(root):
    p = os.path.join(root, MANIFEST)
    s = open(p, encoding="utf-8").read()
    if "supportsPictureInPicture" in s:
        print("manifest: already patched")
        return
    old = ('<activity android:configChanges="keyboard|keyboardHidden|orientation|screenLayout|screenSize|uiMode" '
           'android:exported="true" android:label="@string/app_name" android:launchMode="singleTask" '
           'android:name="app.netmirror.nmv2.MainActivity" android:screenOrientation="fullSensor" '
           'android:windowSoftInputMode="adjustResize">')
    new = ('<activity android:configChanges="keyboard|keyboardHidden|orientation|screenLayout|screenSize|smallestScreenSize|uiMode" '
           'android:exported="true" android:label="@string/app_name" android:launchMode="singleTask" '
           'android:name="app.netmirror.nmv2.MainActivity" android:resizeableActivity="true" '
           'android:screenOrientation="fullSensor" android:supportsPictureInPicture="true" '
           'android:windowSoftInputMode="adjustResize">')
    if old not in s:
        raise SystemExit("manifest: activity line not found (is this NetMirror 3.1?)")
    s = s.replace(old, new, 1)
    open(p, "w", encoding="utf-8").write(s)
    print("manifest: patched (supportsPictureInPicture + resizeableActivity + smallestScreenSize)")


def add_smali_files(root):
    dst_dir = os.path.join(root, APP_SMALI)
    os.makedirs(dst_dir, exist_ok=True)
    for name in PIP_FILES:
        shutil.copyfile(os.path.join(SMALI_SRC, name), os.path.join(dst_dir, name))
        print("added:", os.path.join(APP_SMALI, name))


def patch_main_activity(root):
    p = os.path.join(root, APP_SMALI, "MainActivity.smali")
    s = open(p, encoding="utf-8").read()

    if "PipHelper;->addPipButton" not in s:
        old = """    invoke-virtual {p1, v0}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 66
    .line 67
    .line 68
    return-void
.end method"""
        new = """    invoke-virtual {p1, v0}, Landroid/view/Window;->setStatusBarColor(I)V

    invoke-static {p0}, Lapp/netmirror/nmv2/PipHelper;->addPipButton(Landroid/app/Activity;)V

    return-void
.end method"""
        if old not in s:
            raise SystemExit("MainActivity: onCreate anchor not found")
        s = s.replace(old, new, 1)
        print("MainActivity: onCreate -> addPipButton()")
    else:
        print("MainActivity: onCreate already patched")

    if "onUserLeaveHint" not in s:
        marker = ".method protected p0()Ld1/w;"
        add = """.method public onUserLeaveHint()V
    .locals 0

    invoke-super {p0}, Ld1/s;->onUserLeaveHint()V

    invoke-static {p0}, Lapp/netmirror/nmv2/PipHelper;->enterPip(Landroid/app/Activity;)V

    return-void
.end method

.method protected p0()Ld1/w;"""
        if marker not in s:
            raise SystemExit("MainActivity: p0 anchor not found")
        s = s.replace(marker, add, 1)
        print("MainActivity: onUserLeaveHint() added")
    else:
        print("MainActivity: onUserLeaveHint already present")

    open(p, "w", encoding="utf-8").write(s)


def patch_webview_hook(root):
    p = os.path.join(root, WEBVIEW_IMPL)
    s = open(p, encoding="utf-8").read()
    if "attachWebView" in s:
        print("webview hook: already patched")
        return
    old = """    invoke-direct {v0, p1, p2}, Lcom/reactnativecommunity/webview/r;-><init>(Landroid/content/Context;Lcom/reactnativecommunity/webview/f;)V

    .line 87
    .line 88
    .line 89
    return-object v0
.end method"""
    new = """    invoke-direct {v0, p1, p2}, Lcom/reactnativecommunity/webview/r;-><init>(Landroid/content/Context;Lcom/reactnativecommunity/webview/f;)V

    invoke-static {p2}, Lapp/netmirror/nmv2/PipHelper;->attachWebView(Landroid/webkit/WebView;)V

    .line 87
    .line 88
    .line 89
    return-object v0
.end method"""
    if old not in s:
        raise SystemExit("webview impl: createWebViewInstance anchor not found")
    s = s.replace(old, new, 1)
    open(p, "w", encoding="utf-8").write(s)
    print("webview hook: attachWebView() added in createWebViewInstance")


def patch_modal_hook(root):
    p = os.path.join(root, MODAL_HOST)
    s = open(p, encoding="utf-8").read()
    if "onModalShow" in s:
        print("modal hook: already patched")
        return
    old = """    invoke-virtual {v2}, Landroid/app/Dialog;->show()V

    .line 146
    .line 147
    .line 148
    invoke-direct {p0}, Lcom/facebook/react/views/modal/c;->h()V"""
    new = """    invoke-virtual {v2}, Landroid/app/Dialog;->show()V

    invoke-static {v2}, Lapp/netmirror/nmv2/PipHelper;->onModalShow(Landroid/app/Dialog;)V

    .line 146
    .line 147
    .line 148
    invoke-direct {p0}, Lcom/facebook/react/views/modal/c;->h()V"""
    if old not in s:
        raise SystemExit("modal host: Dialog.show() anchor not found")
    s = s.replace(old, new, 1)
    open(p, "w", encoding="utf-8").write(s)
    print("modal hook: onModalShow() added after Dialog.show()")


def main():
    if len(sys.argv) != 2:
        raise SystemExit(__doc__)
    root = sys.argv[1]
    if not os.path.isdir(root):
        raise SystemExit(f"not a directory: {root}")
    patch_manifest(root)
    add_smali_files(root)
    patch_main_activity(root)
    patch_webview_hook(root)
    patch_modal_hook(root)
    patch_system_setting(root)
    print("done - rebuild with: apktool b", root)


if __name__ == "__main__":
    main()

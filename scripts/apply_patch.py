#!/usr/bin/env python3
"""Apply the NetMirror PiP patch to an apktool-decoded folder.

Usage:
    python3 apply_patch.py <decoded_dir>

The folder must come from `apktool d NetMirror_3.1.apk -o <decoded_dir>`.
The script is idempotent: running it twice is fine.
"""
import os
import shutil
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
SMALI_SRC = os.path.join(HERE, "..", "patches", "smali")

APP_SMALI = os.path.join("smali", "app", "netmirror", "nmv2")
MANIFEST = "AndroidManifest.xml"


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
    if "MANAGE_EXTERNAL_STORAGE" not in s:
        s = s.replace('<uses-permission android:name="android.permission.INTERNET"/>',
                      '<uses-permission android:name="android.permission.INTERNET"/>\n'
                      '    <uses-permission android:name="android.permission.MANAGE_EXTERNAL_STORAGE"/>\n'
                      '    <uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE" android:maxSdkVersion="32"/>\n'
                      '    <uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE" android:maxSdkVersion="28"/>', 1)
    if "requestLegacyExternalStorage" not in s:
        s = s.replace('<application android:allowBackup="false"',
                      '<application android:allowBackup="false" android:requestLegacyExternalStorage="true"', 1)
    open(p, "w", encoding="utf-8").write(s)
    print("manifest: patched (supportsPictureInPicture + smallestScreenSize + requestLegacyExternalStorage)")


WEBVIEW_SMALI = os.path.join("smali", "com", "reactnativecommunity", "webview")

NM_FILES = [
    "NMDownloadManager.smali", "NMDownloadManager$1.smali", "NMDownloadManager$2.smali",
    "NMDownloadManager$3.smali", "NMDownloadManager$3$1.smali", "NMDownloadManager$4.smali",
    "NMDownloadManager$5.smali", "NMDownloadManager$6.smali", "NMDownloadManager$7.smali",
    "NMDownloadManager$8.smali", "NMDownloadManager$9.smali", "NMDownloadManager$10.smali",
    "NMDownloadManager$11.smali", "NMDownloadManager$12.smali", "NMDownloadManager$12$1.smali",
    "NMDownloadManager$12$2.smali", "NMDownloadManager$13.smali", "NMDownloadManager$14.smali",
    "NMDownloadManager$JobControl.smali", "NMDownloadManager$SegTask.smali",
    "NMDisplayController.smali", "NMSettingsWidgets.smali",
]


def add_smali_files(root):
    dst_dir = os.path.join(root, APP_SMALI)
    os.makedirs(dst_dir, exist_ok=True)
    for name in ("PipHelper.smali", "PipHelper$2.smali", "PipBridge.smali", "PipMenuClick.smali", "PipJsResult.smali", "PipHelper$4.smali", "PipHelper$5.smali", "PipHls.smali", "PipToast.smali", "PipPerm.smali", "PipJsLog.smali"):
        src = os.path.join(SMALI_SRC, name)
        dst = os.path.join(dst_dir, name)
        shutil.copyfile(src, dst)
        print("added:", os.path.join(APP_SMALI, name))
    wv_dir = os.path.join(root, WEBVIEW_SMALI)
    os.makedirs(wv_dir, exist_ok=True)
    for name in NM_FILES:
        src = os.path.join(SMALI_SRC, name)
        dst = os.path.join(wv_dir, name)
        shutil.copyfile(src, dst)
        print("added:", os.path.join(WEBVIEW_SMALI, name))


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



WEBVIEW_IMPL = os.path.join("smali", "com", "reactnativecommunity", "webview", "m.smali")


def patch_webview_hook(root):
    p = os.path.join(root, WEBVIEW_IMPL)
    s = open(p, encoding="utf-8").read()
    if "attachWebView" in s:
        print("webview hook: already patched")
        return
    old = """    .line 85
    .line 86
    invoke-direct {v0, p1, p2}, Lcom/reactnativecommunity/webview/r;-><init>(Landroid/content/Context;Lcom/reactnativecommunity/webview/f;)V

    .line 87
    .line 88
    .line 89
    return-object v0
.end method"""
    new = """    .line 85
    .line 86
    invoke-direct {v0, p1, p2}, Lcom/reactnativecommunity/webview/r;-><init>(Landroid/content/Context;Lcom/reactnativecommunity/webview/f;)V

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



MODAL_HOST = os.path.join("smali", "com", "facebook", "react", "views", "modal", "c.smali")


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



INTENT_MODULE = os.path.join("smali", "com", "facebook", "react", "modules", "intent", "IntentModule.smali")


def patch_openurl_log(root):
    p = os.path.join(root, INTENT_MODULE)
    s = open(p, encoding="utf-8").read()
    if "onOpenUrl" in s:
        print("openURL hook: already patched")
        return
    old = (
        ".method public openURL(Ljava/lang/String;Lcom/facebook/react/bridge/Promise;)V\n"
        "    .locals 4\n"
        "\n"
        "    .line 1\n"
        '    const-string v0, "promise"\n'
    )
    new = (
        ".method public openURL(Ljava/lang/String;Lcom/facebook/react/bridge/Promise;)V\n"
        "    .locals 4\n"
        "\n"
        '    const-string v0, "SivaPiP"\n'
        "\n"
        '    const-string v1, "Linking.openURL: "\n'
        "\n"
        "    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;\n"
        "\n"
        "    move-result-object v1\n"
        "\n"
        "    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I\n"
        "\n"
        "    invoke-static {p1}, Lapp/netmirror/nmv2/PipHelper;->onOpenUrl(Ljava/lang/String;)Z\n"
        "\n"
        "    move-result v0\n"
        "\n"
        "    if-eqz v0, :pip_dl_skip\n"
        "\n"
        "    const/4 v0, 0x0\n"
        "\n"
        "    invoke-interface {p2, v0}, Lcom/facebook/react/bridge/Promise;->resolve(Ljava/lang/Object;)V\n"
        "\n"
        "    return-void\n"
        "\n"
        "    :pip_dl_skip\n"
        "\n"
        "    .line 1\n"
        '    const-string v0, "promise"\n'
    )
    if old not in s:
        raise SystemExit("IntentModule: openURL anchor not found")
    s = s.replace(old, new, 1)
    open(p, "w", encoding="utf-8").write(s)
    print("openURL hook: log + onOpenUrl download hook added")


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
    patch_openurl_log(root)
    print("done — rebuild with: apktool b", root)


if __name__ == "__main__":
    main()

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
WEBVIEW_IMPL = os.path.join("smali", "com", "reactnativecommunity", "webview", "m.smali")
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
    open(p, "w", encoding="utf-8").write(s)
    print("manifest: patched (supportsPictureInPicture + smallestScreenSize)")


def add_smali_files(root):
    dst_dir = os.path.join(root, APP_SMALI)
    os.makedirs(dst_dir, exist_ok=True)
    for name in ("PipHelper.smali", "PipHelper$1.smali"):
        src = os.path.join(SMALI_SRC, name)
        dst = os.path.join(dst_dir, name)
        shutil.copyfile(src, dst)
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


def patch_webview_settings(root):
    p = os.path.join(root, WEBVIEW_IMPL)
    s = open(p, encoding="utf-8").read()
    if "setAllowsPictureInPictureMediaPlayback" in s:
        print("webview: already patched")
        return
    old = """    .line 37
    .line 38
    .line 39
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V
"""
    new = """    .line 37
    .line 38
    .line 39
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setAllowsPictureInPictureMediaPlayback(Z)V
"""
    if old not in s:
        raise SystemExit("webview impl: setDomStorageEnabled anchor not found")
    s = s.replace(old, new, 1)
    open(p, "w", encoding="utf-8").write(s)
    print("webview: setAllowsPictureInPictureMediaPlayback(true) added")


def main():
    if len(sys.argv) != 2:
        raise SystemExit(__doc__)
    root = sys.argv[1]
    if not os.path.isdir(root):
        raise SystemExit(f"not a directory: {root}")
    patch_manifest(root)
    add_smali_files(root)
    patch_main_activity(root)
    patch_webview_settings(root)
    print("done — rebuild with: apktool b", root)


if __name__ == "__main__":
    main()

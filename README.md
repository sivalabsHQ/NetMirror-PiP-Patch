# NetMirror 3.1 - PiP (picture-in-picture) patch

Adds a **PiP** button to the official NetMirror 3.1 APK (`app.netmirror.nmv2`,
versionName 3.1, versionCode 1) - and nothing else.

The patch is pure smali / manifest editing, applied to an `apktool d` decode of
the original APK.

## What the patch does

- **Manifest** - `MainActivity` gets `android:supportsPictureInPicture="true"`,
  `android:resizeableActivity="true"` and `smallestScreenSize` in
  `android:configChanges`.
- **MainActivity** - `onCreate` calls `PipHelper.addPipButton(this)` and a new
  `onUserLeaveHint()` calls `PipHelper.enterPip(this)`, so pressing Home while a
  video plays enters PiP.
- **WebView** - `RNCWebViewManager`'s impl (`createWebViewInstance`) calls
  `PipHelper.attachWebView(webView)`: adds the `SivaPip` JS bridge
  (`setPlaying(boolean)`, `setHasVideo(boolean)`) and a 1.5 s poll that injects a
  small JS snippet into the page. The snippet watches `<video>` elements (also
  inside same-origin iframes) and reports **only while a video is actually
  playing** (`!paused && !ended && readyState > 2`).
- **Gear menu** - the React Native modal (`com.facebook.react.views.modal.c`)
  is hooked right after `Dialog.show()`: `PipHelper.onModalShow(dialog)` adds a
  round **PiP** button to the dialog's content view - only when a video is
  playing. Tapping it dismisses the menu and calls
  `enterPictureInPictureMode()`.

PiP is disabled at every other time: the button is not added when no video is
playing.

Also fixes a startup crash from `react-native-system-setting`:
`SystemSetting` registered itself as a lifecycle listener before its
`volumeBR` field was created, so `onHostResume()` -> `registerVolumeReceiver()`
threw `NullPointerException` (`SystemSetting$g.a()` on null). `volumeBR` is now
created before `addLifecycleEventListener()` and both
`registerVolumeReceiver` / `unregisterVolumeReceiver` null-check it.

## Files

```
patches/smali/PipHelper.smali       helper: enterPip, addPipButton, attachWebView, onModalShow, addMenuButton
patches/smali/PipHelper$2.smali     JS poll runnable (video playing state)
patches/smali/PipBridge.smali       JS interface SivaPip.setPlaying / setHasVideo
patches/smali/PipMenuClick.smali    PiP button click: dismiss dialog + enter PiP
patches/smali/MainActivity.smali    full patched MainActivity
patches/smali/SystemSetting.smali   NPE fix for the system-setting module
patches/diff/*.diff                 the same edits as unified diffs
scripts/apply_patch.py              applies everything to an apktool decode
```

## Build

```
apktool d NetMirror_3.1.apk -o nm_dec
python3 scripts/apply_patch.py nm_dec
apktool b nm_dec -o NetMirror_3.1_pip.apk
uber-apk-signer --apks NetMirror_3.1_pip.apk --out .
```

The APK is debug-signed, so uninstall the original app first.

## Notes

- PiP needs Android 8.0+ (API 26).
- Logs use the logcat tag `SivaPiP` (`android.util.Log.i`).
- There is no download logic, no storage permission and no mod code in this
  patch.

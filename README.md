# NetMirror PiP Patch

Adds a **picture-in-picture (popup) video window** to the NetMirror 3.1 Android app
(`app.netmirror.nmv2`, versionName 3.1, versionCode 1).

The app is React Native with a Hermes bytecode bundle and plays video inside a
WebView (`react-native-webview`). The JS bundle is Hermes bytecode (version 96) and
is **not** modified — the whole feature is done on the native Android side
(manifest + smali), so it survives any JS-level change of the app.

## What the patch does

| Part | Change |
| --- | --- |
| `AndroidManifest.xml` | `MainActivity` gets `android:supportsPictureInPicture="true"`, `android:resizeableActivity="true"` and `smallestScreenSize` added to `android:configChanges` (required so the activity is not recreated when it enters PiP). |
| `MainActivity.smali` | `onCreate()` adds a small native **"PiP" button** on top of the React Native content view (`PipHelper.addPipButton`). A new `onUserLeaveHint()` override calls `PipHelper.enterPip` so pressing **Home** while watching drops the video into the floating PiP window. |
| `PipHelper.smali` + `PipHelper$1.smali` (new) | Helper class: builds `PictureInPictureParams` (16:9 aspect ratio) and calls `Activity.enterPictureInPictureMode(...)`; API 26+ guard (`Build.VERSION.SDK_INT >= 26`), and a no-op if the activity is already in PiP. `PipHelper$1` is the button's `View.OnClickListener`. |
| `PipHelper$2.smali`, `PipHelper$3.smali`, `PipBridge.smali` (new) | The PiP button is **hidden by default** and only appears while a video is playing. `PipHelper.attachWebView` (called from `m.e` = `createWebViewInstance`) adds a JS interface `SivaPip` (`PipBridge.setPlaying(boolean)`) and a loop (`PipHelper$2`) that calls `evaluateJavascript` with a small script every 1.5 s. The script hooks `play`/`playing`/`pause`/`ended` events on every `<video>` (main document + same-origin iframes), and calls `SivaPip.setPlaying(true/false)`. `PipHelper$3` sets the button visibility on the UI thread. When the WebView is detached (leaving the player screen), the button is hidden again. |
| `com/reactnativecommunity/webview/m.smali` | `createWebViewInstance` calls `PipHelper.attachWebView(webView)` right after the RNCWebView is built — this is the only WebView hook; no `WebSettings` call is used (Android WebView has no PiP API, see Notes). |

## Behaviour

- **Home press** while a video is playing → the video keeps playing in a small
  floating PiP window (Android 8.0 / API 26 and above).
- **PiP inside the gear (⚙) menu** — the app's settings gear opens a React Native
  modal (`com.facebook.react.views.modal.c`). After the dialog is shown, a round
  **PiP** button is added to the dialog's content view (`PipHelper.onModalShow`,
  hooked right after `Dialog.show()` in `c.smali`). It is only added while a
  video is loaded in the WebView (`sHasVideo` from the JS bridge). Tapping it
  dismisses the menu and calls `enterPictureInPictureMode()`.
  The old always-on-screen floating PiP button has been removed.
- Tap the PiP window → expand / close controls come from Android itself.

## Requirements

- Android 8.0 (API 26) or newer for PiP.
- The APK is signed with a **debug key** (uber-apk-signer default), so the
  original app must be uninstalled before installing this one (app data is lost).

## Files

```
patches/
  smali/PipHelper.smali          helper: enterPip, onModalShow, setPlaying/setHasVideo, attachWebView
  smali/PipHelper$2.smali        JS-injection loop (video playing / has-video state)
  smali/PipBridge.smali          JS interface SivaPip.setPlaying(boolean) + setHasVideo(boolean)
  smali/PipMenuClick.smali       click listener: dismiss dialog + enter PiP
  smali/MainActivity.smali       full patched MainActivity
  diff/MainActivity.smali.diff   same change as a unified diff
  diff/webview_m.smali.diff      attachWebView hook in createWebViewInstance
  diff/modal_c.smali.diff        onModalShow hook after Dialog.show()
  diff/AndroidManifest.xml.diff  manifest PiP flags
scripts/
  apply_patch.py                 applies all changes to an apktool-decoded folder
  build.sh                       decode → apply → build → sign
```

## Build

Tools: JDK 17 (JRE is enough), `apktool 2.11.1`, `uber-apk-signer 1.3.0`.

```bash
# 1. decode the original APK
java -jar apktool.jar d -f -o nm_dec NetMirror_3.1.apk

# 2. apply the patch (manifest + smali)
python3 scripts/apply_patch.py nm_dec

# 3. rebuild + sign
java -jar apktool.jar b nm_dec -o NetMirror_3.1_pip.apk
java -jar uber-apk-signer.jar --apks NetMirror_3.1_pip.apk --out .
# → NetMirror_3.1_pip-aligned-debugSigned.apk
```

Or simply run `scripts/build.sh` with the APK path as the argument.

## Signed APK

The ready-to-install signed APK is attached to the GitHub **Releases** page
of this repository (`NetMirror_3.1_pip.apk`).

## Notes / limits

- The JS bundle is Hermes bytecode v96; hbctool only supports up to v76, so
  editing the RN JS (e.g. adding a button inside the in-app player menu) is not
  practical. The native "PiP" button replaces that.
- **Android WebView has no PiP API.** `WebSettings.setAllowsPictureInPictureMediaPlayback`
  does not exist in `android.webkit.WebSettings` (it is an iOS / WKWebView API —
  the `allowsPictureInPictureMediaPlayback` prop of react-native-webview is iOS-only
  and its Android setter is a no-op stub). Calling it throws
  `java.lang.NoSuchMethodError` at `RNCWebViewManager.createViewInstance`.
  The first build of this patch did call it and crashed; that call was removed.
  PiP here is the **activity-level** PiP: the whole MainActivity (the WebView
  page with the video) is shrunk into the floating window by Android.
- In PiP the whole app screen (video + the React Native player overlay) is
  scaled down, since it is the activity that is in PiP, not a native video view.
- No signature check / integrity check was added or bypassed by this patch —
  only PiP support.

## Logs

All PiP-related logs use the logcat tag **SivaPiP** (`android.util.Log.i`):

- `activity stored`, `attachWebView: JS bridge injected`
- `video playing = true/false`, `has video = true/false` (only on change)
- `onModalShow called`, `onModalShow: PiP button added to gear menu` / `no video loaded, no PiP button`
- `PiP menu button clicked`
- `enterPip called`, `enterPip: entered PiP` / `enterPip: enterPictureInPictureMode returned false` / `already in PiP` / `API < 26, skip`
- `Linking.openURL: <url>` — every URL the app opens with Linking.openURL (e.g. the
  download link from the Download button) is logged here too.

```
adb logcat -s SivaPiP
```

## Download button (v1.7)

- The gear (⚙) menu now also gets a **Download** button (next to PiP) when a video is loaded.
- Tapping it injects JS into the WebView to find a download control on the page
  (`text / class / href / aria-label / title` containing "download") and clicks it.
  The page then posts `downloadStart=<url>` and the app's own flow fetches the
  download JSON and calls `Linking.openURL(dlUrl)`.
- `IntentModule.openURL` is hooked: if the URL looks like media
  (`.mp4`, `.m3u8`, `.mkv` or contains `download`), the app does **not** open the
  browser — it enqueues a `DownloadManager` request with destination
  `Download/NetMirror/<filename>` (`/storage/emulated/0/Download/NetMirror/`),
  shows a toast and logs `startDownload: enqueue id=...`.
- If the page has no download control, the JS returns `notfound`, logged as
  `download js: "notfound"` and a toast "Download button not found on page".

## Changelog

- **v1.7** — Download button in the gear menu + DownloadManager hook: media URLs
  opened via `Linking.openURL` are downloaded to `Download/NetMirror/`.

- **v1.6** — `Log.i` logging (tag `SivaPiP`) added across the PiP patch, plus the
  `Linking.openURL` URL (download link) log in `IntentModule.openURL`.

- **v1.5** — PiP button moved into the app's gear (⚙) menu: the React Native
  modal dialog gets a round PiP button (only while a video is loaded), tapping
  it closes the menu and enters PiP. The floating on-screen PiP button and its
  drag support were removed.

- **v1.2** — PiP button now shows only while a video is playing: a JS bridge
  (`SivaPip.setPlaying`) is injected into the react-native-webview WebView and
  reports the `<video>` play/pause state; the button is hidden by default and
  on leaving the player screen.

- **v1.1** — removed the `WebSettings.setAllowsPictureInPictureMediaPlayback(true)`
  call (the method does not exist on Android — `NoSuchMethodError` on WebView
  creation). PiP now relies on activity-level PiP only: manifest flags,
  `onUserLeaveHint`, and the native PiP button.
- **v1.0** — first build (broken: crashed on WebView creation).

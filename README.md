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

---

## What has been done to this app (change log)

Everything below is already in the shipped APK (release `v1.3-pip`):

| # | Change | Where |
|---|--------|-------|
| 1 | PiP flag + resizeable + smallestScreenSize | `AndroidManifest.xml` |
| 2 | `onCreate` -> `PipHelper.addPipButton(this)`; new `onUserLeaveHint()` -> `enterPip` | `MainActivity.smali` |
| 3 | WebView hook -> `PipHelper.attachWebView(webView)` (SivaPip bridge + 1.5 s JS poll) | `com/reactnativecommunity/webview/m.smali` |
| 4 | RN modal hook -> `PipHelper.onModalShow(dialog)` (PiP button in the gear menu) | `com/facebook/react/views/modal/c.smali` |
| 5 | PiP only while a video is playing: JS sets hasVideo only for `!paused && !ended && readyState > 2`, and `enterPip` returns early when `sHasVideo` is false (so Home on the home/details page does NOT enter PiP) | `PipHelper$2.smali`, `PipHelper.smali` |
| 6 | 1080p HD enabled: injected JS sets cookie `hd=on` and POSTs `hd=hd` to `/mobile/setting.php` once | `PipHelper$2.smali` |
| 7 | Default audio language: injected JS clicks the **Tamil** chip on the details page, else **English**, else leaves the site default | `PipHelper$2.smali` (`pickLang`) |
| 8 | Default CC (subtitles) = English: injected JS sets the English textTrack to `showing` (others disabled) | `PipHelper$2.smali` (`pickCC`) |
| 9 | `react-native-system-setting` NPE fix: `volumeBR` created before `addLifecycleEventListener`, null guards in register/unregister | `SystemSetting.smali` |

Tried and removed (do not re-add unless asked): download button, HLS downloader
(`PipHls`), the ported `NMDownloadManager`, storage permission prompts, the
"We Need Support" popup hook, mod-base builds (3.8.5 / 3.8.6).

---

## Mod APK reference (for the next update)

Two third-party mods were studied. Both wrap the same netmirror site in a
WebView, but inject a big JS UI (`assets/enhancer.js`, ~1 MB) + native bridges.

### smartworldarafath/Netmirror (v3.8.6-beta.2, versionCode 386, apktool source on GitHub)

- `assets/enhancer.js` - native-looking UI, settings, downloads page, offline
  playback, 1080p toggle, daily-session verification helper.
- `assets/hls.min.js`, `assets/nm_intro.html`, `assets/offline.html`, `assets/fonts/`.
- JS bridge `NetMirrorBridge` (methods: `startMediaDownload(json)`,
  `getMediaDownloads()`, `pauseMediaDownload`, `resumeMediaDownload`,
  `deleteMediaDownloads`, `probeStreamSizes`, `getUiPrefs/saveUiPrefs`,
  `getDownloadNetworkPrefs/setDownloadNetworkPrefs`, `openNativeSettings`,
  `checkGithubReleases`, `downloadUpdate`, `openAppUpdates`, `showToast`,
  `shareText`, `flushCookies`, `enterVideoPlayer/exitVideoPlayer`,
  `toggleVideoOrientation`, `enterOfflineMode`, `tryGoOnline`, ...).
- **`NMDownloadManager`** - the download engine (15.7 k smali lines + 20 inner
  classes). `init(Context)` starts a loopback HTTP server (127.0.0.1) used for
  offline playback; `startDownload(json)` writes `job.json` and spawns a worker.
  Job JSON keys: `id` (required, sanitized file name), `title`, `poster`,
  `qualityLabel`, `videoSegUrls[]`, `videoDurations[]`, `videoKeyUrl`,
  `videoKeyIv`, `videoKeyMethod` (AES-128), `audioSegUrls[]`, `audioDurations`,
  `audioKeyUrl/Iv/Method`, `audioTracks[]`, `mp4Url`, `isMp4`, `cookies`,
  `userAgent`, `referer`, `subTracks[]`, `vttText`, `postId`, `epId`, ...
  Downloads go to `filesDir/nm_downloads/<id>/` (job.json, v_00000.ts ...,
  video.m3u8, master.m3u8, sub.vtt). No merge step - segments + local m3u8.
- `NMUpdateManager` - GitHub releases update check (notification + dialog);
  `checkNowAndPrompt` is the auto prompt.
- **1080p trick** (same as what we injected into 3.1): cookie `hd=on` +
  `POST /mobile/setting.php` with `body: hd=hd` (`credentials: include`).
- Daily session verification: page `data-addhash` -> hidden iframe + fetch to
  `https://userver.<domain>/?<Qury>=<addhash>&a=y` and poll
  `POST /mobile/verify2.php` (`verify=<addhash>`) until `{"statusup":"All Done"}`.
  v3.8.6 had no manual fallback -> stuck (repo issues #36/#37/#39/#40).

### drkhanabrar/netmirror (SOULS build, v3.8.5-beta.1, versionCode 385)

- Same enhancer.js base, but it has the **manual verify box**: after 6 s the
  loader shows the verify link with `Copy Verify Link` / `Open in Chrome` /
  `Check Now` buttons (`__NM_LAST_VERIFY_URL__`, `__NM_SHOW_VERIFY_BOX__`).
  That is what made verification pass where 3.8.6 hung.
- Loader UI CSS `#nm-loader-ui { top: 71% }` was too low - moved to 44%.
- Only Netflix OTT tiles showed in the app (site-side list).

### Site endpoints used by the mod JS

`/mobile/home?app=1`, `/mobile/series?app=1`, `/mobile/movies?app=1`,
`/mobile/setting.php` (POST `ott=<id>` switch OTT, `hd=hd` HD toggle),
`/mobile/verify2.php`, `/mobile/post.php`, `/mobile/playlist.php`,
`/mobile/episodes.php`. Domains rotate: net52.cc -> net89.cc -> net90.cc ->
net11.cc (mirror, sign-in), primary netmirror.movie.

### Download logic hints (if it is ever wanted again)

1. Injected JS gets the playing stream: `document.querySelector('video').currentSrc`
   is a `blob:` URL (MSE) - useless for DownloadManager. Find the real playlist
   via `performance.getEntriesByType('resource')` -> the `.m3u8` URL.
2. Fetch that m3u8 in the page (same cookies), parse segments / `#EXTINF` /
   `#EXT-X-KEY` (URI + IV, keep the `0x` on the IV) -> build the job JSON
   (`videoSegUrls`, `videoDurations`, `videoKeyUrl`, `videoKeyIv`,
   `videoKeyMethod: AES-128`, plus `userAgent`, `cookies` (CookieManager for the
   m3u8 URL), `referer`).
3. Either post it to the mod's `NMDownloadManager.startDownload(json)` (port the
   smali: NMDownloadManager + inner classes + stubs for NMDisplayController /
   NMSettingsWidgets, root dir -> `Download/NetMirror`), or keep the small
   `PipHls` downloader (fetch m3u8, fetch segments, concat into one `.ts`).
4. Android 11+ needs no storage permission to write to `Download/`; on
   Android 9 and below add `WRITE_EXTERNAL_STORAGE` + runtime request.
5. Pitfalls hit: `blob:` URL in DownloadManager (IllegalArgumentException),
   Toast/hideLoader from a background thread, `.locals` too small for
   `const-wide`, `p0` vs `p1` in bridge methods, the mod's `r` class is a
   FrameLayout wrapper (use `getWebView()`).

### Lessons from the mod base attempts

- `netmirror.gg` (official) APK is the same 3.1 build
  (sha256 `e78acd9e...`) - no newer official version exists.
- Mod builds break on the site's daily session verification (server side) and
  on the OTT list; the 3.1 base + our small PiP patch stayed stable.
- Debug signing: always uninstall the previous build (signature differs).

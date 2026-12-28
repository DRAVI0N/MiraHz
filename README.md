# MiraHz

Per-app refresh-rate control for Android. Set 60/90/120 Hz (144/165 Hz on panels that support them) or Auto per app or per category, with instant application.

**No internet connection needed** — MiraHz works fully offline, with no account, no ads, no servers and no analytics. The INTERNET permission is used only for local loopback Wireless debugging on your own phone (127.0.0.1).

**Latest version: 0.12.2**

> MiraHz scratch se banaya gaya hai — this app was built from scratch as an original app. No other app's code, assets or branding were copied; other apps were only studied for behaviour/logic inspiration.

## What's new in 0.12.2

- Immersive status bar throughout the whole app: transparent edge-to-edge bars, the accent-tinted page background flows underneath, no separate strip on any screen (App List, Categories, Settings, Permissions, Diagnostics, Category detail, Tutorial).
- Search bars now match the app UI: card surface with accent glow, focus ring in the accent colour, pale icon circle, Clear pill — same shared search field on App List, Settings and Diagnostics.
- Filter circle and unselected chips also moved from white to the card surface.

## Recent highlights (0.11.0 – 0.12.1)

- Rebuilt from scratch in Java + Jetpack Compose (logic in Java, Compose UI), same package `com.rrs.dravion`, settings carry over.
- MiraSoft Rounded font everywhere (own rounded font, SIL OFL 1.1), old fonts removed.
- Value Bubble sliders everywhere, including Animation Scale.
- Popup hold: Game Space / floating popups no longer drop a game from 120 Hz to Auto.
- All-Android-phones improvements: Xiaomi/Redmi/POCO refresh method, 144/165 Hz panels, LTPO detection fix, popup hold for Samsung/Xiaomi/Vivo/Huawei/Motorola/Sony/Google helpers, per-brand permission guidance.
- Categories: 9 new distinct icons, known-apps list + package/label guessing + manual category move, so far fewer apps land in Others.

## Features

- Per-app and per-category refresh rates and Auto, with AUTO/custom tags in App List
- Detection engines: Accessibility (instant, best battery) or Usage Access
- Writing engines: Modify system settings (recommended), Wireless debugging, or Shizuku
- Wireless debugging easy pairing, notification code entry, and Plain ADB 127.0.0.1:5555 fallback so it keeps working after Wi-Fi is turned off
- Refresh-rate overlay: Panel, Live, and Auto modes, draggable pill, opacity and colour options
- Animation Scale: Simple and Advanced, Fast 0.25x / Smooth 0.5x / Normal 1.0x presets, already-applied detection
- Diagnostics: grouped event log, search, filters, pause/play, copy/export in chronological order
- Backup and restore from a bottom card, also available on the Diagnostics page
- Crash recovery: if the app crashes, Diagnostics opens with Backup/Restore options
- Waveform pill toast after settings/actions, with applied info such as `120Hz applied`
- Light, Dark, AMOLED and System themes, accent colours including #ABFF19 and #0042FF, Dynamic colour option
- Schedules, power-saver rule, battery limit, Smart Session suggestions, Touch/Idle options for non-LTPO phones
- Permissions page with Detection engine, Writing engine, and More sections

## Technical details

- Package: `com.rrs.dravion` (kept permanently for settings compatibility)
- Version: 0.12.2
- minSdk 30, targetSdk 22
- Source format: Java + Jetpack Compose project (`app/src/main/java/...`, Gradle files and `build-manual.sh` included). Binary assets (launcher PNGs, MiraSoft TTF fonts) are in the release source archive.
- INTERNET permission is used only for loopback Wireless debugging (127.0.0.1) and local discovery; no servers, analytics, or tracking
- Release APK file name: `MiraHz_0.12.2.apk`
- Source archive file name: `MiraHz_0.12.2_Source.zip`

See `CHANGELOG.md` for full details.

Licensed under the MIT License. Bundled fonts keep their own OFL notices in `app/src/main/assets/licenses/`.

# MiraHz

Per-app refresh-rate control for Android. Set 60/90/120 Hz (144/165 Hz on panels that support them) or Auto per app or per category, with instant application.

**No internet connection needed** — MiraHz works fully offline, with no account, no ads, no servers and no analytics. The INTERNET permission is used only for local loopback Wireless debugging on your own phone (127.0.0.1).

**Latest version: 0.12.14**

> MiraHz was built from scratch as an original app. No other app's code, assets or branding were copied; other apps were only studied for behaviour/logic inspiration.

## What's new in 0.12.14

- Popup hold, permanent rule: a popup or floating app over a forced-rate app is never counted as the foreground app, on both detection engines (Accessibility and Usage Access). No rate write and no foreground change while the popup is open, so a game forced to 120 Hz stays at 120 Hz. A real fullscreen or split-screen switch still applies the other app's rate.
- MiraHz's own windows (settings, sheets and popups) also hold the current rate instead of dropping it.
- A permanent checker keeps verifying the held rate and restores it if the system changes it.
- Note: 0.12.14 is verified by build and automated checks; on-phone proof of the popup-hold behaviour is still pending.

## Recent highlights (0.12.3 – 0.12.13)

- Battery switches with estimated mAh/day, Event log switch, and a Diagnostics log that auto-trims so it can never slow or crash the app.
- Settings minimizable sections and vibration across the UI and sliders.
- Popup-hold fixes for both detection engines, plus Diagnostics probes that confirmed Ultra Touch cannot be toggled outside Game Space on the tested OPPO phone (the wrong route was removed, no false claim).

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
- Version: 0.12.14
- minSdk 30, targetSdk 22
- Source format: Java + Jetpack Compose project (`app/src/main/java/...`, Gradle files and `build-manual.sh` included). Binary assets (launcher PNGs, MiraSoft TTF fonts) are in the release source archive.
- INTERNET permission is used only for loopback Wireless debugging (127.0.0.1) and local discovery; no servers, analytics, or tracking
- Release APK file name: `MiraHz_0.12.14.apk`
- Source archive file name: `MiraHz_0.12.14_Source.zip`

See `CHANGELOG.md` for full details.

Licensed under the MIT License. Bundled fonts keep their own OFL notices in `app/src/main/assets/licenses/`.

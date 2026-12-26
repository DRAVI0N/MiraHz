# MiraHz

Per-app refresh-rate control for Android. Set 60/90/120 Hz or Auto per app or per category, with instant application.

**No internet connection needed** — MiraHz works fully offline, with no account, no ads, no servers and no analytics. The INTERNET permission is used only for local loopback Wireless debugging on your own phone (127.0.0.1).

**Latest version: 0.9.179**


## What's new in 0.9.179

- Samsung navigation-bar fix: the dark square slab behind the floating dock on Samsung phones (3-button navigation) is gone — the dock shadow is now a soft pill shape.
- Dock shadow capped (Subtle 2 / Strong 3 / Glow 4dp) and dock translationZ reduced to 2dp; dock glow, top pill, bottom margin and nav-bar inset unchanged.
- No option or feature change. No internet connection needed.

## Features

- Per-app and per-category 60/90/120 Hz and Auto rates, with AUTO/custom tags in App List
- Detection engines: Accessibility (instant, best battery) or Usage Access
- Writing engines: Modify system settings (recommended), Wireless debugging, or Shizuku
- Wireless debugging easy pairing, notification code entry, and Plain ADB 127.0.0.1:5555 fallback so it keeps working after Wi-Fi is turned off
- Refresh-rate overlay: Panel, Live, and Auto modes, draggable pill, opacity and colour options
- Animation Scale: Simple and Advanced, Fast 0.25x / Smooth 0.5x / Normal 1.0x presets, already-applied detection
- Diagnostics: grouped event log, search, filters, pause/play, copy/export in chronological order, delete confirmation
- Backup and restore from a bottom card, also available on the Diagnostics page
- Crash recovery: if the app crashes, Diagnostics opens with Backup/Restore options
- Waveform pill toast after settings/actions, with applied info such as `120Hz applied` or `Auto applied`, duplicate-safe on rapid taps
- Light, Dark, AMOLED and System themes, accent colours including #ABFF19 and #0042FF, Dynamic colour option
- Schedules, power-saver rule, battery limit, Smart Session suggestions, Touch/Idle options for non-LTPO phones
- Permissions page with Detection engine, Writing engine, and More sections

## Technical details

- Package: `com.rrs.dravion` (kept permanently for settings compatibility)
- Version: 0.9.179
- minSdk 30, targetSdk 22
- Source format: APKTool M / smali project, editable on Android with APKTool M and MT Manager, no PC or root required
- INTERNET permission is used only for loopback Wireless debugging (127.0.0.1) and local discovery; no servers, analytics, or tracking
- Release APK file name: `MiraHz_0.9.179.apk`
- Source archive file name: `MiraHz_0.9.179_Source.zip`

See `CHANGELOG.md`, `BUILD_INSTRUCTIONS.md`, `ARCHITECTURE.md`, and `docs/reports/` for full details.

Licensed under the MIT License. Bundled fonts keep their own OFL notices in `assets/licenses/`.

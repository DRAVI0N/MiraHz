# Fix103 — MiraHz rename, version 0.9.53

User request: rename the app display name Dravion -> MiraHz.
Base: fix102/source (never the Fix76 deobfuscated copy). Previous copies preserved.

## Probable bugs found first (1 by 1) and handling

1. Backup JSON validation required `app:"Dravion"` exactly — a naive rename would reject every old backup. FIXED: validation accepts `"MiraHz"` OR legacy `"Dravion"`; new exports write `"MiraHz"`. Note: an old build (<=0.9.52) cannot restore a new MiraHz backup file.
2. Backup/log export filenames were `dravion-backup.json` / `dravion-log.txt`. Renamed to `mirahz-backup.json` / `mirahz-log.txt`; restore uses the SAF picker, so old files still restore regardless of name.
3. Localized `app_name` overrides (de/es) would keep the launcher showing "Dravion" in those locales. FIXED: all `res/values*/strings.xml` renamed (en, bn, de, es, ms).
4. Header title was hardcoded `app:title="Dravion"` in `activity_tab.xml`. FIXED to MiraHz.
5. Notification title and channel name were hardcoded in smali. FIXED: title "MiraHz", channel name "MiraHz monitoring"; channel ID `dravion_monitor_min` kept so notification settings survive.
6. Accessibility label change could have turned the service off. It does not: enabled state is keyed by component name, which is unchanged. Label now "MiraHz Accessibility".
7. QS tile label comes from `@string/app_name`, so it renames automatically; component unchanged.
8. Renaming internal identifiers (package, classes, pref keys, theme names, log tags) would break settings/permissions/backup. NOT renamed — see remaining strings below.

## What changed

- `app_name` = MiraHz in all locales (launcher, App info, QS tile, activity labels).
- All user-visible strings in strings.xml (welcome, Shizuku/Permissions guidance, Accessibility title/description, configuration subtitles) Dravion -> MiraHz.
- Hardcoded smali user-visible strings: toasts/guidance (Shizuku approve/authorize, engine-not-switched, overlay permission, SurfaceFlinger overlay log line), "MiraHz Configuration", backup card text, invalid-backup toast, clipboard label "MiraHz log", notification title/channel name.
- Backup export `app:"MiraHz"`, filename `mirahz-backup.json`; log export `mirahz-log.txt`.
- versionName 0.9.52 -> 0.9.53. versionCode stays 2147483647, package stays `com.rrs.dravion`, testkey v1+v2+v3 on / v4 off, no INTERNET permission.

## Remaining "Dravion" strings (intentional, internal)

- Package/class/component names (`com.rrs.dravion.*`, `DravionAccessibilityService`, etc.) — renaming breaks settings, permissions, Accessibility enable state.
- Theme/style names (`Theme.Dravion`, `ThemeOverlay.Dravion.*`) — internal resource names.
- Log tags (`"Dravion"`, `DravionAccessibility`, `DravionShizuku`, `DravionUsagePoller`, install-failed log messages) — logcat only.
- Legacy backup check `"Dravion"` — required to restore old backups.
- Pref keys / file names (`dravion_ui`, `dravion_bold.ttf`, channel ID) — renaming loses user settings.
- Historical FIXnn report files inside the source zip.

## Verification (static/build only — NOT device tested)

- smali_verify_check.py: source 78 files/580 methods, 0 issues; re-decoded APK same 0.
- invoke_target_check.py: source 0 missing / 0 access; re-decoded APK 0 / 0.
- No new framework invokes added; the one edited method reuses `String.equals(Object)` with the same descriptor as before (Fix101 lesson checked; equalsIgnoreCase descriptors all `(Ljava/lang/String;)Z`).
- Apktool build OK, zipalign OK, apksigner verify: v1/v2/v3 true, v4 false.
- aapt2 badging: package com.rrs.dravion, versionCode 2147483647, versionName 0.9.53, application-label MiraHz, minSdk 30, targetSdk 37. Permissions list has no INTERNET.

## Phone test still needed

Install over 0.9.52; launcher/App info/QS tile show MiraHz; settings and per-app rates kept; Accessibility still on (if it was on) and listed as MiraHz Accessibility; old dravion-backup.json restores; new backup saves as mirahz-backup.json and restores; Diagnostics Export log saves mirahz-log.txt; notification title MiraHz.

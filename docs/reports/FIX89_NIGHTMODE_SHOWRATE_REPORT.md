# Fix89 - Night-mode warning guard + Show refresh rate toggle, version 0.9.39

## User log evidence

Log `23_12-13-14-59_292_8_0svs.txt` shows Accessibility working:
popup hold for the configured app, rate apply, original restoration,
dedupe ("already in place, skipping restoration"), and ShizukuShell
commands all `rc=0`, `err=` empty.

The only repeated problem is a caught warning on activity create:

- `syncApplicationNightMode failed`
- `NoSuchMethodError: No virtual method getApplicationNightMode()I
  in class Landroid/app/UiModeManager`
- also `setApplicationNightMode failed` with the same cause.

It fired three times per activity (wrapContext sync, applyBeforeCreate
sync, applyBeforeCreate set block), each with a full stack trace.

## Root cause

Fix65/66 assumed `UiModeManager.get/setApplicationNightMode` exists on
every SDK >= 31 device. This ColorOS SDK 37 ROM does not expose it.
The calls were caught, so themes still worked through
`forceNightConfig` + Dark/Light/Dynamic/AMOLED/Accent overlays, but
every activity paid a throw + stack-trace log.

## Probable bugs list

1. Unavailable API called unconditionally on SDK >= 31 - FIXED.
2. Same unavailable call repeated 3x per activity - FIXED by one
   cached probe; later calls return immediately.
3. Warning stack-trace spam in log - FIXED; unavailable state is
   silent, other failures still log once per failure.
4. Getter present but setter absent (partial ROM) - FIXED; probe
   requires both methods before any direct call.
5. Direct call still throws NoSuchMethodError after probe (race /
   ROM quirk) - FIXED; catch marks unavailable and stays silent.
6. Reflection probe cost every activity - mitigated; result cached
   in a static tri-state (unknown/available/unavailable), probe runs
   at most once per process.
7. Theme regression when API absent - no change vs device-proven
   behaviour: effectiveDark (UiModeManager.getNightMode for System),
   forceNightConfig, and overlay order are untouched.
8. Theme regression when API present - no change: same values
   (light=1, dark=2, system=0), same only-set-when-changed guard.

## Change

`DravionUi.smali` (+ version/report/changelog):

- New cached `applicationNightModeAvailable()` reflection probe for
  both `getApplicationNightMode()` and
  `setApplicationNightMode(int)`.
- `syncApplicationNightMode()` and the `applyBeforeCreate()` set
  block return/skip silently when unavailable.
- Catch handlers mark unavailable silently on NoSuchMethodError;
  other exceptions still log as before.

Package `com.rrs.dravion`, versionCode 2147483647, minSdk 30,
targetSdk 37, testkey v1+v2+v3, v4 off. No manifest, permission,
Accessibility, Shizuku, backup, or settings change.

## Verification (static only, not device tested)

See `output/fix89_build.log`: smali_verify and invoke_target
(including access-flag audit) on source and re-decoded shipped APK,
Apktool build, zipalign, apksigner, aapt2 badging.

## Phone test

Install over 0.9.38 (App info 0.9.39). Open/close Diagnostics and
Settings a few times; LogFox should show no
`syncApplicationNightMode failed` / `getApplicationNightMode`
warnings. Switch Light / Dark / System (phone dark) / AMOLED /
Dynamic: each still applies. Accessibility apply/restore unchanged. Settings > Show refresh
rate: on shows the Hz overlay top-left, off hides it, state is
correct when reopening Settings; with Shizuku stopped, toggling
reverts with the exact failure toast.

## Show refresh rate overlay toggle (added same Fix89)

User asked for a Settings toggle like Developer Options
"Show refresh rate".

Research: AOSP Developer Options does not use a Settings.Global/Secure
key for this. `ShowRefreshRatePreferenceController` transacts
SurfaceFlinger code 1034 with interface
`android.ui.ISurfaceComposer`: 1=on, 0=off, 2=query (reply boolean).
AOSP commits document the shell form
`service call SurfaceFlinger 1034 i32 1` / `i32 0`.

Implementation:

- Settings > Automation card: "Show refresh rate" switch row
  (48dp, row tap toggles, searchable: show/refresh/rate/overlay/hz).
- Initial switch state from persisted `dr_show_refresh_rate`
  (dravion_ui prefs), then async query (value 2) corrects it to the
  actual SurfaceFlinger state and persists that.
- Toggle writes via Shizuku shell only
  (`ShizukuShell.captureShizukuOnly`, authorized check first, never
  the su fallback), then queries back and only persists on verified
  match. Failure reverts the switch and toasts the exact
  rc/stdout/stderr (capped), or "Shizuku is not authorized".
- Work runs on the existing single ShizukuShell worker (ordered with
  rate commands); UI update posted to main thread with a re-entry
  guard so programmatic setChecked does not re-trigger writes.
- Backup/restore: `dr_show_refresh_rate` whitelisted boolean in
  appearance section, stale-key removal included. Restore writes the
  choice; opening Settings queries actual state and syncs it (the
  overlay itself is not force-applied by restore).
- ColorOS uncertainty: transact 1034 is AOSP SurfaceFlinger, but
  whether ColorOS SDK 37 shell uid may call it is a phone check.
  If it fails, the toast/log show the exact rc/out/err.

Probable bugs: query Parcel parse (true = 00000001 word), write
accepted but overlay unchanged (caught by verify query + revert),
Shizuku revoked mid-toggle (capture returns null -> exact toast),
rapid toggling (single worker queue + guard), switch listener
recursion (guard flag), backup old files (key absent -> removed/
default off, old builds ignore unknown key).

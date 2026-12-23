# Fix87 - Accessibility optional engine, version 0.9.37

User approved adding Accessibility as an optional engine with everything
explained beforehand (battery saving, no notification, manual enable,
ColorOS reboot risk, Shizuku still writes rates). This supersedes the
earlier "don't bring back Accessibility" rule for an optional,
default-OFF engine only. Not tested on Dravion's phone; all proof is
static/build.

## Plan / done-when checklist

- [x] AccessibilityService, window state/content events only,
      canRetrieveWindowContent=false (no screen text reading)
- [x] Engine option "accessibility", default OFF (existing preference
      default stays "shizuku"; service inert unless selected)
- [x] Foreground pkg/class dispatched through same decision logic:
      per-app/category, schedule/power override, battery limit,
      QS tile mode block, popup hold, restore-originals, event log
- [x] Polling stops and monitor notification removed while the
      Accessibility engine is active
- [x] Fallback to UsageStats polling if Accessibility is
      disabled/killed/not yet connected (needs Usage Access +
      Shizuku; otherwise monitor stops as before, no su fallback)
- [x] Permissions card + Settings engine cycle + guide text
      (reboot/ColorOS auto-launch guidance)
- [x] Backup engine validation includes "accessibility"
- [x] Diagnostics ENGINE row shows accessibility on/off + running
- [x] No internet permission; manifest service exported only with
      BIND_ACCESSIBILITY_SERVICE protection
- [x] Checkers 0 on edited/new classes, source and re-decoded APK;
      signing/badging verified

## How it works

- `DravionAccessibilityService` (new) + `$Receiver`. Config
  `res/xml/dr_accessibility_service.xml`: typeWindowStateChanged |
  typeWindowContentChanged, feedbackGeneric, notificationTimeout
  100ms, canRetrieveWindowContent=false.
- Events: window-state is primary. Content-changed only counts as a
  possible missed app switch (different package than applied) and at
  most once per 2s, so scrolling cannot spam dispatch. Non-activity
  window classes are rejected by PackageManager activity lookup and
  never poison the applied/held state.
- Popup hold: while a configured app is held, transient foregrounds
  (SystemUI, permission controller, package installer, system
  dialogs, Dialog/PopupWindow/Toast window classes) do not replace
  its rate, unless that package is itself configured.
- Battery limit: BATTERY_CHANGED receiver, transition-only apply
  (Fix85 semantics), recovery clears dedupe and re-dispatches.
  Sticky battery state re-read on the periodic check so threshold
  changes apply.
- Schedule/power override: checked every 30s while connected
  (handler on main looper, does not wake the device from deep
  sleep); override start/end clears dedupe and re-dispatches the
  current app. This replaces the poller's 1s override check.
- Screen on / user present: clear dedupe, re-dispatch after 1.5s
  (mirrors poller screen-on behaviour).
- Engine selection: Settings Active Engine pill cycles
  Shizuku -> Usage Access -> Accessibility, skipping engines that
  are not ready so Accessibility is reachable even without Usage
  Access. Selecting Accessibility before enabling it opens
  Accessibility settings with guidance; pending switch applies on
  return (existing applyPending flow). Ready = Accessibility
  enabled in Settings.Secure AND Shizuku authorized (Shizuku still
  writes refresh rates; Usage Access is not needed for this engine).
- `detectorMode()`: accessibility selected + service running +
  Shizuku authorized -> "accessibility" and `sync()` stops the
  polling foreground service, removing its notification. Service
  disabled/killed/not connected -> "usage" fallback when Usage
  Access + Shizuku are available, else "none" (monitor stops, as
  Fix65). On disconnect the service restores originals once, logs,
  and syncs the fallback. On connect it syncs (stops polling).
- Permissions page: new optional Accessibility card (status,
  Open Accessibility settings button, no-text-reading explanation,
  reboot/ColorOS guidance). Continue gate unchanged (optional).
- Backup: dr_active_engine validation now `shizuku|usage|accessibility`;
  old backups and old builds unaffected (unknown value in old build
  canonicalises to shizuku).
- Diagnostics ENGINE row appends `accessibility: on/off/running|stopped`.

## Probable bugs listed before building

1. VerifyError traps in new smali (private invoke-virtual, wide
   merges, uninitialized merge in catch). Mitigated: simple code,
   private helpers only via invoke-direct, dedicated wide registers
   for the content-event throttle, both checkers on source and
   re-decoded APK (0 issues; 14 pre-existing Tutorial/CategoryDetail
   checker-model hits unchanged from Fix86, none in edited files).
2. Content-changed event spam draining battery. Fixed: different-
   package-only + 2s throttle + 100ms notificationTimeout + dedupe.
3. Popup/SystemUI foreground restoring the rate. Fixed: transient
   hold list + Dialog/PopupWindow/Toast class hold.
4. Accessibility selected but service off/killed -> no monitoring.
   Fixed: detectorMode falls back to polling; disconnect restores
   originals and syncs fallback. Note: fallback needs Usage Access
   granted; without it the monitor stops until Accessibility is
   back on (same no-su rule as Fix65).
5. Accessibility unreachable in the engine cycle when Usage Access
   was never granted (cycle stuck on Usage permission flow).
   Fixed: nextForSwitch skips not-ready engines.
6. Permissions button doing nothing once Accessibility is on.
   Fixed: button always opens Accessibility settings directly.
7. Schedule/power override starting/ending while the same app stays
   foreground (poller detected this every 1s). Fixed: 30s periodic
   override check + re-dispatch. Trade-off: override can lag up to
   ~30s, and does not wake the device from deep sleep.
8. Battery-limit feature lost without the polling service.
   Fixed: battery receiver in the Accessibility service,
   transition-only, sticky re-read for threshold changes.
9. Screen off/on rate not re-applied. Fixed: SCREEN_ON /
   USER_PRESENT clear dedupe and re-dispatch after 1.5s.
10. QS tile manual mode bypassed. Fixed: dispatch reads tileMode
    fresh from default prefs and blocks, same as poller path.
11. Service enabled but engine not selected still dispatching.
    Fixed: every event/broadcast/periodic path checks the selected
    engine first; service is inert otherwise (default OFF).
12. Fallback FGS start from Accessibility onDestroy may be refused
    by background-start restrictions. Mitigated: startForMode
    already catches and logs; opening Dravion re-syncs. Phone-check
    item.
13. Split-screen / floating windows: window-state events follow the
    focused window; popup heuristic may hold a configured rate over
    a small floating window of an unconfigured app until a real
    activity window event arrives. Phone-check item.
14. Restore of a backup with engine=accessibility while the service
    is off: preference restores, detector falls back to polling or
    none until enabled; Diagnostics shows on/off + running.
15. Reboot: Android restarts enabled Accessibility services itself;
    BootReceiver sync may briefly start fallback polling before the
    service connects, then connect sync stops it. ColorOS may turn
    the service off after reboot; guidance is in Permissions card.

## Files changed vs Fix86

- New: services/DravionAccessibilityService.smali,
  services/DravionAccessibilityService$Receiver.smali,
  res/xml/dr_accessibility_service.xml, this report.
- Edited: AndroidManifest.xml (service, BIND_ACCESSIBILITY_SERVICE,
  exported=true), res/values/strings.xml,
  res/layout/dravion_permissions.xml (Accessibility card),
  ui/DravionEngine.smali (canonical/label/next/nextForSwitch/isReady/
  detectorMode/sync/openPermission/isAccessibilityEnabled/Running),
  ui/DravionSettingsUi.smali (cycle + toast + search keywords),
  ui/DravionPermissionsSheet.smali (bind/status/click),
  ui/DravionBackup.smali (engine validation),
  views/DiagnosticsActivity.smali (engine status),
  apktool.yml (0.9.37), CHANGELOG.md.
- Polling pipeline (UsagePoller, ForegroundDetectorService) untouched.

## Evidence (static only)

- smali_verify: edited/new 7 files, 159 methods, 0 issues (source
  and re-decoded shipped APK). Whole com.rrs.dravion tree: 103
  files, 697 methods, 14 issues = same pre-existing
  Tutorial/CategoryDetail model hits as Fix86 (101 files, 14).
- invoke_target incl. access-flag audit: 0 missing, 0 access
  problems, source and re-decoded (whole tree access-checked).
- XML: 777 checked, 0 bad. Apktool build clean, zipalign OK.
- apksigner testkey v1+v2+v3 true, v4 false, 1 signer.
- Badging: com.rrs.dravion, versionName 0.9.37, versionCode
  2147483647, minSdk 30, targetSdk 37. 13 permissions, no INTERNET.
  Exported: launcher, QS tile (BIND_QUICK_SETTINGS_TILE),
  Accessibility (BIND_ACCESSIBILITY_SERVICE), Shizuku provider.

## Phone test for Dravion

1. Install over 0.9.36 (App info 0.9.37). Existing engine/settings
   unchanged; monitoring and notification behave as before.
2. Permissions: Accessibility card shows Not granted. Open
   Accessibility settings, turn on Dravion (Android warning is
   normal), return: card shows Ready.
3. Settings: tap Active Engine pill until it shows Accessibility.
   Monitor notification should disappear.
4. Open a 60Hz app: rate applies instantly. Open an unconfigured
   app: rate returns to normal. Popup/dialog over a configured app:
   rate stays.
5. Screen off/on in a configured app: chosen rate returns.
6. Schedule or Battery Saver covering now: rate drops within ~30s,
   ending restores. Battery limit on/off still lowers/restores.
7. Turn Accessibility off in system Settings: fallback polling
   starts (notification returns) if Usage Access is granted, rates
   keep working. Turn it back on: notification disappears again.
8. Backup, change engine, Restore: Accessibility engine returns.
   Diagnostics ENGINE row shows accessibility on/running.
9. Reboot: check Accessibility still on (ColorOS may turn it off);
   after Shizuku starts, rates apply with no notification.

## Round 2 - verifier FAIL fixes (same version 0.9.37, outputs overwritten)

Verifier round 1 FAIL: Accessibility dispatch was gated only on the
selected preference (`engineSelected()`), not on Shizuku
authorization. With Shizuku revoked/dead, events still dispatched
into `ShizukuShell.runNow`, whose fallback is the original `su`
path - unauthorised shell writes, against the Fix65 rule. The same
gap allowed double dispatch: nothing re-synced the engine when
Shizuku state changed, and the polling FGS trusted its intent mode
extra, so it could keep polling alongside Accessibility dispatch.

Fixes (3 smali files; round-1 copies kept in
`work/fix87/round1-backup/`):

- `DravionAccessibilityService.engineActive()` (new): true only
  when `detectorMode()` is "accessibility" (selected + service
  running + Shizuku authorized). `dispatch()` returns false
  (applied state not poisoned, later event/tick retries) unless
  active. Battery-limit shell submits are gated the same way;
  battery state is still tracked while inactive, and a transition
  while inactive clears applied so the periodic tick re-dispatches
  the last foreground app once Shizuku is back. Disconnect
  restore-originals is gated on `isShizukuAuthorized()` (detector
  mode cannot be used there: `running` is already false in
  cleanup). Connected log now requires active, not just selected.
- Periodic sync: `run()` calls `DravionEngine.sync()` every 30s
  tick (and on the 1.5s screen-on tick). Shizuku grant/revoke and
  engine switches have no broadcast in this service, so the tick
  stops the polling FGS + notification while Accessibility is the
  detector, restarts fallback polling when it is not, and stops
  everything when nothing is authorised. `sync()` still respects
  the manual-stop `blocked` flag.
- FGS accessibility stop: `ForegroundDetectorService.onStartCommand`
  no longer trusts the `dravion_engine_mode` intent extra; it
  recomputes `detectorMode()` and runs only in "usage" mode,
  stopping itself in "accessibility" or "none" mode.
- `UsagePoller.run()` rechecks `detectorMode()` every poll and
  stops the service if it is no longer "usage" (Accessibility
  takeover or Shizuku revoked), closing the double-dispatch /
  su-fallback window for an already-running poller within ~1s.

Note: the round-1 "Polling pipeline untouched" line above no
longer holds after round 2 (ForegroundDetectorService +
UsagePoller gated as described); behaviour in normal usage mode
is unchanged.

Evidence (static only, re-run for round 2): smali_verify edited
3 files / 41 methods 0 issues; whole com.rrs.dravion tree 103
files / 700 methods, 14 issues = same pre-existing
Tutorial/CategoryDetail model hits as round 1/Fix86, none in
edited files. invoke_target incl. access-flag audit: 0 missing,
0 access problems, source and re-decoded shipped APK. Apktool
build clean, zipalign OK, apksigner testkey v1+v2+v3 true / v4
false, badging com.rrs.dravion 0.9.37 / 2147483647 / minSdk 30 /
targetSdk 37. Not tested on Dravion's phone.

Extra phone checks for round 2: with Accessibility engine active,
kill/revoke Shizuku - no rate writes, no su prompt, monitor stops;
re-authorize Shizuku - within ~30s notification stays gone and
rates apply again. Switch engine Accessibility -> Shizuku/Usage:
polling notification returns, single dispatch only.

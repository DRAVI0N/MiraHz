# Fix71 Stage 2 Bug Audit v0.9.22 (on Fix70 Stage0-1)

Not tested on Dravion's phone. Static/build proof only. Package/signing/
settings/Shizuku/Usage unchanged; no Accessibility, no internet.

## Audit results by area
- Crashes/VerifyError: edited files 0 issues (edited + re-decoded);
  all 96 com.rrs.dravion files = same 14 pre-existing false positives in
  original CategoryDetail/Tutorial onCreate as Fix69 baseline (Fix65 note),
  invoke_target 0 missing. Empty rate-list, -1 sentinel, QS null/lock guards present
  (Fix65). FOUND+FIXED: ForegroundDetectorService.onDestroy threw Kotlin
  lateinit (Lx/d.g + throw) if defaultPreferences/listener null after early
  onCreate failure -> now super.onDestroy + return (restore already done
  before that point, order unchanged).
- Restore system rate: onDestroy stops monitor (h()) then
  h3/d.restoreOriginal() (peak/user/min/global/secure from
  dravion_refresh_original_*); unconfigured app also restores. DEFERRED
  #19: originals captured once forever, async restore may be lost if
  process killed, uninstall cannot restore — re-capture timing risky
  (could capture forced values as original), needs design + phone test.
- Popup windows Hz: UsagePoller held-app logic present — popup resume does
  not replace configured visible held app; rate held while held app visible,
  re-applied on return. No change (needs phone proof to alter).
- Screen off/on: poller 4s no-query while non-interactive, wasInteractive
  transition clears applied dedupe + 1.5s delay then re-applies. DEFERRED
  #26: forced rate kept during screen-off/AOD (may be intentional).
- Reboot: BootReceiver BOOT_COMPLETED + MY_PACKAGE_REPLACED ->
  startIfGranted (no settings opened); FGS specialUse. Shizuku itself must
  be restarted by user after reboot (platform limit); detectorMode=none
  until engine ready, so no su fallback storm (Fix65 #16).
- Lost Shizuku/permissions: Usage revoked -> poller stopSelf; engine gating
  stops monitor when selected engine not ready. DEFERRED #24: Permissions
  UI live refresh/binder listeners; #23 Shizuku shell 8s timeout+retry can
  block poller/teardown (~16s worst) — shell rewrite high-risk w/o phone.
- Battery polling: 1s interactive poll (queryEvents 1.5s window + AppOps
  check), 4s screen-off. FIXED: removed per-event StringBuilder + Log.d in
  poll() (duplicate events from overlapping window logged every second).
  DEFERRED: slowing 1s interval (rate-switch lag trade-off, user decision);
  #17/#18 dedupe clear on tile-off/pref-edit/grant-while-foreground;
  #20 stale rate list; #22 QS tile external sync; #25 Continue gate;
  #27 visible-set expiry. Reasons: behaviour change needs phone proof.

## Changed files
smali services/ForegroundDetectorService.smali (onDestroy null guard),
usage/UsagePoller.smali (log removal), apktool.yml/json 0.9.22,
CHANGELOG, this report. ARCHITECTURE.md carried from Fix70.

## Phone test (15 min)
Install over Fix70 (settings kept). Per-app 60Hz app -> popup/floating
window over it keeps 60, close popup still 60; switch to unconfigured app
rate restores; screen off/on re-applies; stop monitor/tile off restores;
revoke Usage -> service stops, re-grant + open app restarts; kill Shizuku
-> no crash/su storm, restart Shizuku + grant recovers; reboot -> monitor
restarts after Shizuku start; battery: no UsagePoller event spam in logcat.

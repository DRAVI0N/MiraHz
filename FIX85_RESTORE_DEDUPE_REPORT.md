# Fix85 — Restore dedupe, version 0.9.35

## User report (phone, LogFox screenshot)
Repeated blocks of:
`REFRESH_SWITCHER: Submitting original refresh settings restoration`
followed by 5 ShizukuShell commands (put peak 120.0, delete user/min/global
"Deleted 0 rows", put secure refresh_rate_mode 0), all rc=0, again and again.
User: "It shouldn't be like this right?" Correct — it should not.

## Root cause
1. `h3/d.restoreOriginal()` had no state. Every dispatch for an
   unconfigured/Auto foreground app (service `d()`, screen receiver
   `h()`/`i()`, `onDestroy`) re-submitted all 5 shell commands, even
   when originals were already in place. The UsagePoller dedupe is
   per package/class, so switching between unconfigured apps/classes
   re-dispatched restore each time.
2. Battery path amplified it: `ForegroundDetectorService.c()` cleared
   the poller dedupe on *every* BATTERY_CHANGED broadcast above the
   threshold (not just on recovery), re-dispatching the foreground app
   — and repeated restoration — on every level/temp change. Below the
   threshold it also re-applied the battery rate on every broadcast.
3. Restore commands were unconditional: deletes of absent keys
   ("Deleted 0 rows") and puts of values already present.
4. Diagnostics event log appended a line for every identical
   fg/req/reason dispatch.

## Fix (3 smali files)
- `h3/d`: new `restored` flag. Set when restoration is submitted (or
  verified already in place); cleared by every rate apply
  (`a`/`e`/`f`/`g`, which all strategies funnel through) and on
  submission failure/exception so a later call retries. While set,
  `restoreOriginal()` returns immediately: no shell, no log.
  First restore after service start still runs (flag starts false),
  so settings left by a killed process are still restored once.
- `h3/d.restoreCommand(...)` now reads the current settings value:
  absent-original + absent-current, or current == original, returns
  the no-op `"true"`, which the caller filters out. If every command
  is a no-op, nothing is submitted and one "already in place" line
  is logged. Deletes only run when a value is actually present;
  puts only when the value differs.
- `ForegroundDetectorService.c()`: battery rate applies only on
  entering the limit state (or if originals were restored since);
  poller dedupe clears only on the recovery transition.
- `DravionEventLog.record()`: identical fg/req/reason repeats update
  the diagnostics time only, no duplicate log line.

## Preserved behaviour
- Configured rate apply, popup hold, screen off/on re-apply (poller
  clears its dedupe; apply clears `restored`, so the next Auto app
  restores again), reboot (new process, flag false, first restore
  runs), battery limit/recovery, schedule/power override end
  (clearApplied -> dispatch -> apply or restore-once), QS tile,
  service destroy restore (skipped only if already restored).
- Settings, backup format, package, signing unchanged.

## Probable bugs list
1. Repeated restoration submission — FIXED (above).
2. Battery broadcast dedupe-clear spam — FIXED (transition only).
3. Battery rate re-apply every broadcast — FIXED (transition /
   restored-since only). Trade-off: if the apply shell failed at the
   transition (e.g. Shizuku down), it retries on the next state
   change/restore, not on every broadcast.
4. No-op deletes/puts in restoration — FIXED (current-value check).
5. Event log duplicate lines — FIXED (identical record dedupe).
6. Apply same rate repeatedly from other paths (foreground class
   changes within a configured app) — DEFERRED: deduping apply in
   `h3/d` could skip the screen-on re-apply if ColorOS resets the
   rate while the screen is off; needs device evidence.
7. Originals captured once forever — DEFERRED (known, risky).
8. Shizuku shell blocking/timeout — DEFERRED (known).

## Verification (static only, not device tested)
See build log: smali_verify + invoke_target (incl. access-flag
audit) 0 on edited files and re-decoded shipped APK, XML valid,
zipalign, apksigner testkey v1+v2+v3 / v4 off, badging
com.rrs.dravion 0.9.35 / 2147483647 / minSdk 30 / targetSdk 37.

## Phone test
Install over 0.9.34 (App info 0.9.35). Open LogFox filtered to
REFRESH_SWITCHER/ShizukuShell: switch between unconfigured apps —
restoration submits at most once, then silence. Open a 60Hz app
(rate applies), back to an unconfigured app — restoration submits
once. Screen off/on in an unconfigured app — no repeated blocks.
Battery limit on/off still lowers/restores.

## Round 2 — verifier FAIL fix
Verifier found two holes in the failure path:
1. Only negative shell results cleared `restored` (`if-gez`); a
   positive exit code (command failure) left the flag set, so
   restoration would never retry.
2. On the main thread `ShizukuShell.run()` queues async and always
   returns 0, so the result check never saw a failure at all.
Fix: any nonzero result clears the flag. Main-thread restoration now
runs as `h3/d$RestoreTask` on the same ShizukuShell single-worker
executor (new `ShizukuShell.runTask`, preserving command ordering);
the task clears `restored` on any nonzero result or exception.
Off-main restoration runs synchronously via `runNow` and clears on
any nonzero result. A `restoreSeq` generation (incremented by every
rate apply and restore submission) stops a stale queued task from
running after a newer apply/restore, or clearing a newer flag.

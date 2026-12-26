# Fix202 v0.9.152 - ANR main-thread audit

## ANR (phone, 2026-12-26 11:53)
TabActivity input dispatching timed out (5s). Load 20+, install
running (installd/system_server busy), so system load contributed;
but the audit found real main-thread waits that can freeze input
for far longer than 5s on their own.

## Audit findings (main-thread blocking)
1. Wireless LOCK is held for a whole connect: Shizuku grant wait
   up to 8s, mDNS 6s, auto-enable sleeps 1.5s + 2.5s x2 + toggle,
   socket connect 8s / TLS+shell timeouts 10-15s, two attempts.
   Tens of seconds total.
2. `statusText()` synchronized(LOCK) and is called from UI:
   refreshSettings (Settings open, dialog dismiss, after test),
   showDialog, forget click. Opening Settings or dismissing the
   dialog during a background connect/keepalive froze the UI
   until the connect finished. This is the likely ANR path.
3. `forget()` waited for LOCK on the dialog click, then did file
   deletes on the UI thread.
4. `pair` / `testConnection` / `runCommands` / `capture` were
   synchronous public entry points with no main-thread guard.
   Dialog buttons already used threads, but any present/future
   UI caller (capture via ShizukuShell from AnimScale/overlay
   paths) could block main on connect/mDNS/grant/shell.
5. `ShizukuShell.runNow` / `captureShizukuOnly` had no main guard:
   8s waitForTimeout per shell process, retry doubles it, plus
   wireless connect when Wireless is chosen/fallback.
   (`run()` already queued from main; that path was safe.)
6. `UsagePoller.stop()` join() unbounded; stop can run on main
   (service stop / UI toggle) while an in-flight poll waits on
   shell/wireless.
7. Wireless `log()` from UI clicks did a synchronized prefs
   event-log write on main.
8. Dialog UI callbacks (pair/test/WifiFree) touched views without
   checking the activity was still alive; refreshSettings /
   bindSettings / showDialog assumed main-thread callers.
9. `isPaired()` did prefs + two File.exists() stats on every UI
   refresh (writerReady gates too).

Already safe, unchanged: dialog Pair/Test/Start-without-Wi-Fi
threads, PairReceiver thread, Accessibility auto-pair thread,
keepalive thread, ShizukuShell.run queue, AnimScale Run thread.

## Fix (original code)
- Volatile `connectedFlag` + `pairedCache`: statusText/isPaired
  never wait for LOCK or stat files on UI. Cache set on pair
  success / forget; connected set on connect, cleared on close.
- Main-thread guards in DravionWireless: pair/test/runCommands/
  forget/log queue on a named BackgroundRunnable thread and
  return immediately; capture refuses on main (result is needed
  synchronously, caller falls back) with exact log.
- refreshSettings/bindSettings/showDialog post to main looper
  when called off-main; activityAlive (finishing/destroyed)
  checks in refresh/show and pair/test/WifiFree callbacks.
- Forget click: background forget, status text immediate,
  delayed refresh posts.
- ShizukuShell.runNow queues via run() on main;
  captureShizukuOnly refuses on main with log.
- UsagePoller.stop(): join bounded to 1500ms on main thread,
  full drain for background callers (late-write protection kept
  where it does not ANR).
- Java source mirrored in java-src; smali edited surgically
  (generated method bodies for changed wireless methods, named
  BackgroundRunnable class, no anonymous numbering change).

## Honest limits
- System load/install pressure can still slow input; this fix
  removes MiraHz's own multi-second main-thread waits.
- Main-thread capture now returns null: a UI caller that relied
  on a synchronous shell result gets the fallback path instead
  of a freeze. Known callers already run in background.
- Bounded UsagePoller join on main means a very slow in-flight
  poll could in theory write after stop; Service OFF restore
  ordering is unchanged for background stops.

## Proof (static/build, phone pending)
Checker anr202_issues: FAIL Fix201 (26 issues) -> PASS Fix202
source + re-decoded APK. Invoke, all-options, rebuild, zipalign,
testkey v1+v2+v3: see delivery report.

## Phone test
Install over Fix201 while Wireless/Shizuku busy: open Settings,
open/close Wireless dialog, tap Test then immediately scroll/tap
around, Forget pairing, toggle Service/Usage engine, Animation
Scale apply. No freeze/ANR; Diagnostics shows ANR-guard queue
logs only if a main-thread call was attempted. Wireless connect
+ Free Fire 120Hz still to confirm.

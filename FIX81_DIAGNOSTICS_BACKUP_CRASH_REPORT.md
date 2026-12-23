# Fix81 - Diagnostics / Backup crash hardening, version 0.9.31

Phone test of Fix80 v0.9.30 (2026-12-23): PASS install/settings,
themes/status, floating header, fast scroll/last row, category
icons/no blobs. FAIL 9 Diagnostics crashed, 10 Backup app closed
automatically, 11 restore plain-text file failed. Items 6-8, 12-15
not done yet. This build was NOT tested on a device.

## What the code audit found (Fix80 file:line)

All three failures share one screen: Backup/Restore buttons live on
the Diagnostics page (`DiagnosticsActivity.backupCard`, tags 4/5).

- `views/DiagnosticsActivity.smali` onCreate (Fix80 line ~597)
  built the whole page in code with NO try/catch anywhere: header,
  info, backup, rules (framework Switch rows), log. Any single
  failure while building (theme attr/drawable lookup, Switch/Button
  construction, engine/rules/event-log read, onContent) killed the
  activity = "app crashed / closed automatically".
- Refresh, Clear log, cycle-rule and restore-success all called
  `recreate()` (Fix80 lines 683, 694, 839, 937), re-running the
  full theme + activity path; a failure there closes the page.
- `onClick(View)`, `onClick(DialogInterface,int)`,
  `onCheckedChanged`, `onActivityResult` had no guards: e.g.
  `DravionUi.showBottomDialog` rethrows show() failures, which
  propagated straight out of onActivityResult.
- `startBackup`/`startRestore` caught picker failures but only
  logged them (silent - looks like nothing/closed). CREATE_DOCUMENT
  with type application/json has no fallback if the file manager
  rejects that type.
- `pendingJson` was only in a field: if the activity was recreated
  (config change / process pressure while the picker or confirm
  dialog was up) the restore confirm silently did nothing.
- `DravionBackup.writeTo`: close() failure after a successful
  write+flush was reported as "Backup failed".
- `DravionBackup.parseValid`: a UTF-8 BOM / surrounding whitespace
  (some editors) made a valid backup look invalid. Plain text is
  still rejected by JSON parsing, unchanged.
- Settings Diagnostics row (`DravionSettingsUi$16`) logged open
  failures silently.

No single line could be proven as THE crash without a device log;
every helper under the page (EventLog, Engine, Rules, Backup,
Motion, colorAttr/drawable) was already internally guarded, which
is why static checks passed. So Fix81 isolates every section and
callback and surfaces the exact exception on screen/toast + log.

## Fix

- Each Diagnostics section (header/info/backup/rules/log/buttons)
  builds in isolation (`addSafe`): a failing section becomes an
  error card "This section failed to load: ClassName: message",
  stack logged via DravionDiag; the rest of the page still opens.
- Whole-page failure shows a fallback page with the error + Back.
- Refresh/Clear/cycle/restore rebuild the view tree in place
  (`rebuild()`), no `recreate()` anywhere in the activity.
- onCreate theme steps, onClick, dialog click, switch change,
  onActivityResult, refreshStatus, toast: all guarded, failures
  toast the exception class/message and log the stack.
- Backup picker: application/json, fallback */*, toast if both
  fail. Restore picker failure toasts. SAF grant flags added and
  persistable permission taken when offered.
- pendingJson saved/restored via onSaveInstanceState.
- Backup format unchanged (JSON v1, Fix80 files restore, Fix81
  files restore on Fix80). Valid restore unchanged; invalid/plain
  text still rejected before any write, nothing changes.
- writeTo close-failure no longer misreports a saved backup.
- BOM/whitespace stripped before backup JSON parsing.
- Settings Diagnostics row toasts if opening fails.

## Probable bugs list (related, 1 by 1)

1. Diagnostics onCreate unguarded - FIXED (section isolation).
2. recreate() on Refresh/Clear/cycle/restore - FIXED (rebuild).
3. Unguarded callbacks (click/dialog/switch/activity-result) -
   FIXED (guard + toast + log).
4. Silent SAF picker failure, no type fallback - FIXED.
5. pendingJson lost on recreate - FIXED (saved state).
6. SAF grant not persistable - FIXED (flags + take if offered).
7. Backup close() failure misreported - FIXED.
8. BOM/whitespace backup rejected - FIXED (strip; text still
   rejected unchanged).
9. Silent Diagnostics-open failure in Settings - FIXED (toast).
10. Restore confirm dialog show() rethrow - FIXED (guarded
    onActivityResult).
11. Event log TextView selectable + huge text (24k cap) layout
    cost - DEFERRED (capped already; phone-check smoothness).
12. Backup/restore on main thread (1MB cap) - DEFERRED (small,
    bounded; moving to a thread in smali is riskier).

## Verification (static only)

See build log: smali_verify + invoke_target 0 on edited files and
on smali re-decoded from the shipped APK, XML well-formed,
zipalign, apksigner testkey v1+v2+v3 true / v4 false, badging
com.rrs.dravion 0.9.31 / 2147483647 / minSdk 30 / targetSdk 37.

## Phone test

Install over 0.9.30 (App info 0.9.31). Settings -> Diagnostics:
page opens, switch apps, Refresh updates, Clear works. Backup to
Downloads, change a rate + theme, Restore returns both. Restore a
plain text file: "Not a valid Dravion backup file", nothing
changes. If anything still fails, the toast/error card now shows
the exact exception - please send that text (and
dravion_picker_error.log from the app files folder if you can).

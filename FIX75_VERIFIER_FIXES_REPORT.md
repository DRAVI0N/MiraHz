# Fix75 Verifier fixes v0.9.26 - NOT device tested
Baseline fix74/source v0.9.25. Final feature build before
deobfuscation/redesign. Package/permissions/features preserved;
no INTERNET/accessibility added.

## HIGH - backup own file rejected
Root cause: appearance() exported every dr_* pref in dravion_ui
(dr_active_engine, dr_perm_page_seen, dr_notification_prompted,
legacy dr_frosted) but validAppearance() whitelisted only 13 keys,
so restoring our own backup failed; engine choice also leaked.
Fix (DravionBackup): export only whitelisted keys with valid
types; rates/settings sanitised on export (invalid pref values
omitted, never exported-then-rejected). Restore ignores unknown
appearance/settings keys (old files with dr_active_engine /
dr_frosted / future keys restore fine) and never writes them, so
engine is excluded on both sides.

## MEDIUM
- Settings validated before any write: batteryEnabled Boolean,
  batteryLevel digit string 0-100 (service parseInts it),
  refresh method AUTO/AOSP/FORCED. Export now uses the real
  overrideRefreshMode pref (dr_refresh_method was a string-resource
  name, never a pref, so the method was silently not backed up);
  restore accepts dr_refresh_method as alias -> overrideRefreshMode.
- Missing sections preserve, consistently: perApp/categories/
  appearance/settings absent = kept (was: missing categories
  cleared). Present empty perApp/categories still clears;
  present non-object/null section rejected. Summary says kept.
- commit() checked for all four writes; any failure/exception ->
  "Restore partly failed - some settings may have changed" + error
  log, never "Backup restored".
- Export failure: exportJson returns null; writeTo refuses
  null/tiny JSON before opening the stream (no truncation, no {}
  file reported as "Backup saved").

## LOW
- Diagnostics REQUESTED + event log: category-off sentinel
  2147483647 shows "Category off / Auto", other >1000 shows Auto.
- Battery recovered: noteReason() updates reason/time/log but
  preserves requested Hz (was req=0/Auto until next poll).
- Strict numbers: version/rates/dr_accent_custom must be integral
  JSON numbers in int range (60.5, "1", 1.0, huge Long rejected);
  category keys canonical -1..20 ("01" rejected); app must be the
  exact string. Unknown top-level keys ignored (forward compat).
- Schedule/power status: statusText()/refreshStatus() updates the
  status line on switch toggle and onResume (was stale).
- Settings search dividers: fixDividers generalised and run for
  battery card too; logic simulation over all row-visibility
  combos shows exactly one divider between visible rows.
- Event log: log/record/error/clear/recordKeepFg/noteReason are
  declared-synchronized (reentrant record->log is safe; prefs IO
  only, no callbacks, no deadlock path found).

## Tests
- Backup logic mirror (python, same rules): own-file with engine/
  flags/legacy/invalid prefs, old-file unknown keys, missing vs
  empty vs null sections, float/huge/string version+rates,
  settings type/range, alias, sentinel - ALL PASS.
- Divider simulation all combos PASS. smali_verify_check 0 on
  edited files and on re-decoded shipped APK edited set;
  invoke_target_check 0 missing. Build/sign/badging in build log.
- Not device tested. Phone tests: backup->inspect JSON (no
  dr_active_engine)->change theme/rate/method->restore; restore
  Fix73/74 backup; hand-edit categories out (kept) and to {}
  (cleared); bad settings values rejected unchanged; category-off
  app in Diagnostics shows Category off/Auto; toggle schedule
  switch, status line updates without leaving page.

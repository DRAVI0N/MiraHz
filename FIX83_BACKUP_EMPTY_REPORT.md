# Fix83 — Empty backup file, v0.9.33

Phone evidence (Fix82): `dravion-backup.json` opened in an editor
completely empty — "the backup file doesn't capture anything".

## Root cause

The export JSON itself was never empty by construction:
`DravionBackup.exportJson` (Fix82 `DravionBackup.smali:375`)
always emits `{app,version,perApp,categories,appearance,settings}`
(~180+ bytes even with no settings). A 0-byte file therefore
means the write never landed:

1. SAF `CREATE_DOCUMENT` creates the empty file first
   (`DiagnosticsActivity.startBackup`, Fix82 line ~977). The JSON
   was only generated afterwards, inside `writeTo`
   (Fix82 `DravionBackup.smali:932`).
2. `writeTo` made exactly ONE write attempt:
   `openOutputStream(uri, "wt")`. Some document providers reject
   the `wt` mode (or the write/flush throws), the catch-all
   returned false, and the picker-created 0-byte file stayed
   behind. Same empty result if export itself failed.
3. The only feedback was a generic "Backup failed" toast with no
   byte count, no section counts and no exact error, so a saved
   file could not be distinguished from an empty one.

## Fix

- JSON is captured and validated in `startBackup` BEFORE the
  picker launches; on export failure no file is created at all.
  The captured JSON is kept in `pendingBackupJson` and survives
  recreate via saved state (same pattern as pending restore).
- New `DravionBackup.writeTo(Context, Uri, String)`:
  - Refuses null/empty/invalid JSON without touching the file.
  - Tries write modes `"wt"` -> `"w"` -> default
    `openOutputStream(uri)`, so a provider rejecting one mode
    no longer leaves an empty file.
  - After writing, reads the file back and verifies it matches
    the exported JSON exactly (trimmed). A mismatch tries the
    next mode instead of reporting success.
  - Returns a message with byte count and section counts
    ("Backup saved: N bytes, X per-app, Y category, Z appearance
    settings...") or "Backup failed: <exact exception>".
    The same message is written to the Diagnostics event log.
- Backup format unchanged (JSON v1): per-app rates, category
  rates, whitelisted appearance, battery/method settings.
  Fix82 backups restore on Fix83 and vice versa. Restore of a
  plain-text/invalid file is still rejected before any write.
- Old `writeTo(Context, Uri)Z` kept as a delegating wrapper.

## Probable bugs list (backup path)

1. Picker creates empty file before export — FIXED (export first).
2. Single `wt` mode attempt, provider-dependent — FIXED (fallbacks).
3. No read-back verification; "saved" could mean 0 bytes — FIXED.
4. Generic failure toast, exact error hidden — FIXED.
5. Close failure swallowed (Fix81) could mask an uncommitted
   write on some providers — MITIGATED by read-back verify.
6. Overwriting a longer old backup with mode `w` (no truncate
   on some providers) leaving a stale tail — caught by read-back
   exact-match verify, next mode tried.
7. Pending backup JSON lost on recreate while picker is up —
   FIXED via saved state; regenerate as fallback.
8. Schedule/power rules not in backup — known, unchanged
   (deferred since Fix74, not part of this report).
9. Backup write on main thread — bounded (~1MB cap), deferred.

## Verification (static only, not device tested)

- smali_verify_check: edited files 0 issues; ui+views 0.
- invoke_target_check (incl. access-flag audit): 0 missing,
  0 access problems, source and re-decoded shipped APK.
- XML well-formed, Apktool build, zipalign, apksigner testkey
  v1+v2+v3 true / v4 false, badging com.rrs.dravion 0.9.33,
  versionCode 2147483647, minSdk 30, targetSdk 37.

## Phone test

Install over 0.9.32 (App info 0.9.33). Settings -> Diagnostics
-> Backup, save to Downloads: toast must show byte count > 0
and section counts; open the file, JSON must be present.
Change a rate + theme, Restore the file: both return.
Restore a plain text file: rejected, nothing changes.

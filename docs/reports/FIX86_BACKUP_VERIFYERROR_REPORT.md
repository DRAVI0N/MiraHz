# Fix86 - Backup VerifyError fix, version 0.9.36

## What happened on the phone

Device log (2026-12-23): tapping Backup/Restore did nothing useful.
Log shows, twice:

    Rejecting re-init on previously-failed class
    com.rrs.dravion.ui.DravionBackup: java.lang.VerifyError:
    Verifier rejected class com.rrs.dravion.ui.DravionBackup:
    boolean integral(java.lang.Object) failed to verify:
    [0x1E] wide register v0 has type Long (Low Half)/Integer

ART rejects the whole DravionBackup class at load, so backup and
restore could never run. This is why the backup error stayed.

## Root cause

`DravionBackup.integral(Object)` (strict integral JSON check) reused
registers across types:

- v0 held the int `instance-of` result on the Integer/other paths.
- On the Long path, `move-result-wide v0` put the long in v0/v1,
  then `cmp-long v1, v0, v2` overwrote the long's high half.
- At `:bad`, v0 merged Long (Low Half) with Integer. ART rejects
  that wide/non-wide merge and the whole class with it.

## Fix

Dedicated registers per type in `integral()` only (`.locals 5`):
v0 always int (instance-of / cmp-long result), v1/v2 hold the long,
v3/v4 hold the const-wide bounds. No register merges wide with
non-wide. Logic, ranges and return values unchanged.

## Checker upgrade (tools/smali_verify_check.py)

New wide-register merge check: a real long/double merging with a
defined non-wide type at a normal branch join is reported.
Narrowed on purpose: catch-handler merges of dead wide registers
and const-wide constants merging with const32 exist in
device-proven classes (DravionUi, DravionMotion$Touch) and are not
flagged; wide merged with undef (dead pair) is fine.

Proof:
- Old Fix85 source: checker FAILS with exactly 1 issue in the whole
  Dravion tree - integral() v0 int/long merge at :bad.
- Fix86 source: 0 issues (DravionBackup 36 methods; whole
  com.rrs.dravion tree 66 files / 474 methods; recently edited
  classes h3/d, d$RestoreTask, ForegroundDetectorService,
  ShizukuShell, DravionEventLog, DiagnosticsActivity 93 methods).

## Probable bugs list

1. integral() wide/non-wide merge rejects DravionBackup - FIXED.
2. Same pattern elsewhere in DravionBackup - none; integral() was
   the only wide/long code in the file (grep audited).
3. Same pattern in other Dravion / recently edited classes -
   whole-tree checker audit found only integral(); edited classes
   0 issues. Catch-handler/const-wide patterns left as-is
   (device-proven, see checker note).
4. Checker blind spot that let this ship - FIXED, proven above.
5. Backup-empty write/readback (Fix83), restore-all-prefs (Fix84),
   restore dedupe (Fix85) - untouched; diff vs Fix85 is
   integral() + version + report/changelog only.
6. Log also shows syncApplicationNightMode NoSuchMethodError
   (getApplicationNightMode missing on this device) - already
   caught, warning only, theme still applied; not changed here.

## Preserved

Backup JSON v1 format, restore-all-preferences, empty-backup
write/readback verification, restore dedupe, package
com.rrs.dravion, versionCode 2147483647, minSdk 30, targetSdk 37,
testkey signing v1+v2+v3, v4 off. No internet, no Accessibility.

## Phone test

Install over 0.9.35 (App info 0.9.36). Diagnostics > Backup:
picker opens, toast shows bytes > 0 with counts, file contains
JSON. Change a rate/theme, Restore: values return. Restore plain
text: rejected, nothing changes. LogFox: no DravionBackup
VerifyError.

Not tested on Dravion's phone; static/build proof only.

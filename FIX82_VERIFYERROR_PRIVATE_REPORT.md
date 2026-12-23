# Fix82 - VerifyError: invoke-virtual on private methods, version 0.9.32

## Device log (exact root cause)
Fix81 on Dravion's phone crashed opening Diagnostics with:
`java.lang.VerifyError: Verifier rejected class
com.rrs.dravion.views.DiagnosticsActivity: ... invoke-super/virtual
can't be used on private method ... text/header/card/col/dp/rebuild/
toast/...` (full log supplied by user, 2026-12-23).

DiagnosticsActivity (added Fix72, hardened Fix81) declared its helper
methods `private` but called them with `invoke-virtual`. ART's verifier
rejects the whole class before any code runs, so Diagnostics, Backup
and Restore (buttons on that page) all closed instantly. Fix81's
try/catch hardening could never help: verification fails at class load.
Apktool assembles invoke-virtual-to-private without complaint, and the
old invoke_target_check.py only verified the target EXISTS, not that
the invoke kind matches its access flags -- which is why static checks
passed for Fix72-Fix81.

## Audit (entire smali tree, all roots)
52,914 invokes in 2,272 bundled classes audited for invoke kind vs
target access flags (virtual/super/interface/direct/static, private,
static, constructor, interface target, super ancestor):
- 116 problems, ALL invoke-virtual on private same-class methods, ALL
  in DiagnosticsActivity.smali. No other file, library included, had
  any access-flag invoke problem.
- Field-access audit (iget/iput/sget/sput vs private/static/final,
  bundled targets, whole tree): 0 problems.

## Fix
- DiagnosticsActivity.smali: the 116 invoke-virtual calls to its own
  private methods changed to invoke-direct. Nothing else in the file
  changed (diff vs Fix81 is exactly those 116 lines). Behaviour,
  backup format, settings unchanged.
- tools/invoke_target_check.py upgraded: indexes method access flags
  and class flags; access-flag audit over EVERY invoke in the whole
  smali tree whose target resolves to a bundled method (rules in the
  tool docstring). Missing-target reporting stays scoped to
  com/rrs/dravion callers. Proof: upgraded checker on Fix81 source
  exits 1 with exactly the 116 ACCESS problems; on Fix82 source and
  on the re-decoded shipped APK it reports 0.
- versionName 0.9.31 -> 0.9.32 (apktool.yml/json). Package
  com.rrs.dravion, versionCode 2147483647, minSdk 30, targetSdk 37,
  testkey v1+v2+v3, v4 off -- all unchanged.

## Probable bugs checked 1 by 1
1. invoke-super/interface on private methods anywhere: none.
2. invoke-virtual/static/etc on constructors: none.
3. invoke-static on non-static / instance invoke on static: none.
4. invoke-direct on non-private non-constructor: none.
5. invoke-direct/static on private method of another class: none.
6. invoke-interface on non-interface bundled class: none.
7. invoke-super target not an ancestor of caller: none.
8. Private/static/final field access mismatches: none.
9. Nestmate private access (not modelled by checker): none exists in
   this tree, so the strict rule has no false positives here.

## Verification (static only, NOT device tested)
See build log: smali_verify_check 0, upgraded invoke_target_check 0
access + 0 missing on source and re-decoded shipped APK, XML
well-formed, apktool build, zipalign, apksigner testkey v1+v2+v3 true
/ v4 false, aapt2 badging 0.9.32.

## Phone test
Install over 0.9.31 (App info 0.9.32). Settings -> Diagnostics must
open. Switch apps, Refresh updates, Clear works. Backup to Downloads,
change a rate + theme, Restore returns both. Restore a plain text
file: rejected, nothing changes.

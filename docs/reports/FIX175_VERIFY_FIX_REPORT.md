# Fix175 v0.9.125 — VerifyError crash fix

Static/build proof only. NOT phone tested. GitHub not pushed.
Chowkidar verification is done by the parent agent.

## Crash

```
java.lang.VerifyError: Verifier rejected class i3.a:
void i3.a.d() failed to verify: [0x72] register v4 has
type Reference: java.util.HashSet but expected Integer
```
Thrown on resume (TabActivity.onResume -> ViewModel load),
so the app crashed on open after installing Fix174.

## Probable bugs (listed before building)

1. Fix174 dedupe block in `i3/a.d()` reuses a register that
   later code needs as an int (the exact crash).
2. Same block clobbers the const-1 register used by the size
   thresholds below it (silent logic change, no crash).
3. Checker scope excludes hand-edited obfuscated files
   outside `com/rrs`, so the crash site was never checked
   and Fix174 showed a false PASS.
4. Other Fix172-174 dedupe layers (loader `g3/b`, category
   `b3/a`, `DravionAppList.updateItems`, `$4` filter,
   `TileAdapter.setItems`) may hide the same register merge.
5. Version/changelog/report and signing must stay consistent
   (testkey v1+v2+v3, no INTERNET, package unchanged).

## Root cause

In `i3/a.d()` the original code keeps `const/4 v4, 0x0` and
`const/4 v5, 0x1` live across the filter loop. Below the loop
`v4` is the length for `new-array v1, v4, [Ljava/lang/Object;`
and `v5` is the `> 1` threshold for the sort path. Fix174
inserted its dedupe block between them and put the HashSet in
`v4` and the iterator item in `v5`. At `new-array` the verifier
saw HashSet where an Integer was required and rejected the
whole class at load. `v5` also ended as 0 instead of 1.

## Fix

- `smali/i3/a.smali` `d()`: `.locals 8` -> `.locals 11`.
  Dedupe uses dedicated registers only: fresh list `v8`,
  HashSet `v9`, iterator item `v10` (cast copy in dead `v6`).
  `v4` (0) and `v5` (1) are never touched by the block.
  Dedupe behaviour is identical: one row per package, fresh
  list replaces, first row wins.
- `tools/smali_verify_check.py`: file selection now also
  includes the hand-edited obfuscated dedupe files by exact
  path suffix (`smali/i3/a.smali`, `smali/g3/b.smali`,
  `smali/b3/a.smali`). The type checker already caught this
  site when the file was passed explicitly; it was simply
  never in the checked set.
- Version 0.9.124 -> 0.9.125, changelog entry, this report.
  Nothing else changed. Logic, settings, rates untouched.

## Audit of the other dedupe layers (probable bug 4)

Ran the smali checker explicitly on all six dedupe files of
Fix174 (`i3/a`, `g3/b`, `b3/a`, `DravionAppList`,
`DravionAppList$4`, `DravionAppList$TileAdapter`): exactly
one issue, the `i3/a.d()` site above. Manual read agrees:
`b3/a.c` and `TileAdapter.setItems` are new methods with
dedicated registers; `$4` raised `.registers` for its
HashSet; `g3/b` reassigns its scratch registers every loop
iteration and after the final pass; `updateItems` raised
`.registers` and its HashSet register is dedicated.

## Proof (actually tested)

- Smali checker on Fix174 source (after scope fix): FAIL,
  exact site `i3/a.smali:271 Li3/a;->d()V register v4 has
  type ref:Ljava/util/HashSet; but expected int
  (new-array v1, v4, ...)` — 159 files, 1153 methods, 1 issue.
- Smali checker Fix175 source: PASS 159 files, 1153 methods, 0.
- Smali checker re-decoded Fix175 APK: PASS 159/1153/0;
  decoded `i3/a` shows HashSet in `v9`.
- Invoke checker Fix175 source: 8320 invokes, 0 missing,
  0 access. Re-decoded: 8322 invokes, 0/0.
- Old builds still FAIL: Fix143 smali 64 issues (incl. the
  colour-wheel VerifyError sites), Fix160 smali 63 (incl.
  swapped resId), Fix131 invoke 1 missing
  (`ValueAnimator.setInterpolator` wrong descriptor).
- apktool rebuild OK (pre-existing harmless
  app-metadata.properties missing note, same as before),
  zipalign OK, apksigner verify `--min-sdk-version 21`:
  v1/v2/v3 true, v3.1/v4 false, 1 signer (testkey).
- aapt: `com.rrs.dravion`, versionCode 2147483647,
  versionName 0.9.125, minSdk 30, targetSdk 37, no INTERNET.
- Source ZIP: no build/dex intermediates, key files
  byte-identical to source.

## Phone test pending

Install over Fix174: app opens without crash, App List loads
(1DM once), pull-to-refresh 10x (count same, no gap),
Categories -> Others -> back -> pull, category pull + row
tap, cold start 5x, Light/Dark/AMOLED screenshot.

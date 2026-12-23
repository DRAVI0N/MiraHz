# Fix31 — Float-comparison VerifyError fix, version 0.6.3

## Crash
v0.6.2 launch crash:
`VerifyError: DravionAccent.clampF(FFF)F [0x0] args to 'if' (Float,Float) must be integral`,
plus the same in `derive(Context,I)I` and `onColor(I)I`, reached via
`DravionUi.onContent -> DravionMainUi.bind -> TabActivity.onCreate`.
Dalvik `if-*` instructions only accept integral (or reference for eq/ne)
operands; float comparison requires `cmpl-float`/`cmpg-float` into an int
register first. DravionAccent was added in Fix26 with illegal float `if-*`
instructions and had apparently never successfully class-loaded on device
until the earlier launch crashes were fixed.

## Fixes (all in DravionAccent.smali)
- `clampF(FFF)F`: `.locals 0 -> 1`; `if-ge p0,p1` / `if-le p0,p2` replaced
  with `cmpl-float v0,...` + `if-gez`/`if-lez v0`. NaN compares as less
  (cmpl), so NaN returns the minimum bound.
- `derive(Context,I)I`: `.locals 6 -> 7` (v6 scratch); three saturation
  comparisons (`if-le` dark, `if-le`/`if-ge` light) replaced with
  `cmpl-float v6,v3,v0` + `if-lez`/`if-gez`. Thresholds unchanged.
- `onColor(I)I`: `.locals 2 -> 3` (v2 scratch); luminance comparison
  replaced with `cmpl-float v2,v0,v1` + `if-lez`.

No other float-if or operand-type errors were found in the audit below.

## Full operand-type audit
Audited every smali file added/edited since the original W17 source
(diff of `source/` vs `fix31/source/`): DravionAccent(+RetintListener),
DravionColorPicker, DravionRatePicker(+$1), DravionDiag, DravionInsets,
DravionBackCallback, DravionPillStyler, DravionAppList,
DravionSettingsUi, DravionAppearanceSheet, DravionPermissionsSheet,
DravionPermissionsUi, DravionUi, DravionMainUi, b3/b,
PermissionsActivity, TabActivity, k3/h — plus all other Dravion*.smali
(54 files, 351 methods) and the 4 non-Dravion edited files (42 methods).

## Checker upgrade (tools/smali_verify_check.py)
Previous checker lumped int/float and long/double into 32/64-bit
categories, so it could not see this crash. It now uses exact ART
primitive typing and instruction operand rules:
- int != float, long != double; merging them is Conflict. const 0 /
  nonzero const32 are integer constants assignable to int or float;
  const-wide likewise for long/double.
- if-*: integral/reference only, never float/long/double.
- Arithmetic (incl. /2addr, /lit, shifts with int count, neg/not),
  cmp-long/cmpg/cmpl-float/double, conversions: operand kinds exact.
- move/move-wide/move-object and move-result variants must match
  source/result kind; return variants must match method descriptor.
- Invoke argument kinds must match descriptor parameters exactly
  (int vs float distinct); field get/put variants must match field
  descriptor; aget/aput variants and value kind must match array
  component type (e.g. aget from [F yields float).
- Register merges incl. catch-handler merges and uninitialized-object
  handling from Fix29/Fix30 retained.

Reproduction evidence (checker over all Dravion*.smali):
- Fix28 source: 10 issues — v0.6.0 crash (v3/v6 Conflict at setItems)
  plus the 8 float-if errors.
- Fix29 source: 9 issues — v0.6.1 crash (v12 Conflict) plus float-if.
- Fix30 source: 8 issues — exactly the v0.6.2 DravionAccent float-if
  crash (clampF x4 operands, derive x3, onColor x1).
- Fix31 source: 0 issues (54 files, 351 methods); the 4 non-Dravion
  edited files also 0 issues (42 methods).
- Re-decoded shipped APK: checker re-run, 0 issues. d8 pass over
  classes.dex: exit 0 (d8 assembly only, not an ART verifier).

## Real ART verifier / javac decision
No dex2oat/emulator/apkanalyzer in the toolchain and no /dev/kvm in
this environment, so a real ART verification run was not obtainable;
not claimed. Replacing hand-written classes with javac+d8 equivalents
was considered and rejected for this build: only a JRE is installed
(no javac, no android.jar), and rewriting classes risks descriptor/
reference breakage, while the upgraded checker now reproduces all
three historical crashes exactly and is clean on Fix31. Reference
assignability (class hierarchy) remains optimistic in the checker;
primitive operand typing, merges, and uninitialized handling are exact.

## Device test checklist
Install over v0.6.2 (App info 0.6.3): launch first — must not crash;
dark+Orange grid tap app -> picker opens, no toast -> choose rate ->
pill updates, UI responsive, repeat; list view + category detail;
Cancel/outside-tap; custom colour pick + apply + restart persistence
(exercises DravionAccent derive/onColor/clampF); each preset + Dynamic;
light/dark/AMOLED; Permissions/Settings/Appearance sheets. If any
toast/crash, send stack trace or
Android/data/com.rrs.dravion/files/dravion_picker_error.log.

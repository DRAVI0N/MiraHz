# Fix29 — Launch VerifyError fix, version 0.6.1

## Crash
v0.6.0 crashed on launch:
`VerifyError: DravionAppList.showRateDialog [0x87] register v3 has type Conflict but expected Reference: CharSequence[]`
via `DravionMainUi.bind -> install -> TabActivity.onCreate` (class verification at load).

## Root cause
Fix28 added "fallback-safe defaults" at the top of `showRateDialog`:
`const/4 v3,0; new-array v3,v3,[String;` and `const/4 v6,0`.
Inside the try block those same registers were reused for other types:
- `v3`: `move-result v3` (int list size), `add-int v3,v3,1`, then `new-array v3,v3,[String;`
- `v6`: `const-string v6,"Auto..."`, `move-result v6` (int), `move-result-object v6` (Integer), `move-result v6` (int), then the `$5` listener object.

At the catch handler, ART merges register types from every point in the try
range: v3 = merge(String[], int) = Conflict, v6 = merge(null, String, int,
listener) = Conflict. The fallback `setItems(v3, v6)` then fails verification,
so the whole class is rejected at load — launch crash even though the picker
was never opened. Apktool assembles smali without running the ART verifier,
which is how this shipped.

## Fix
- `showRateDialog`: `.registers 13 -> 16`; labels array gets dedicated
  register `v11` (initialized to empty `String[]` before the try, replaced by
  the sized array inside), listener gets dedicated `v12` (null, then `$5`
  instance). `v3` is now int-only, `v6` scratch-only, neither is read in the
  catch path. Title `v0` was already String on every path.
- `DravionAccent$RetintListener.<init>` (latent same-class bug found in audit):
  `const-wide/16 v0,0; iput-wide v0,p0,...` with `.locals 1` — the wide pair
  v0/v1 overwrites `p0` (v1) as its second half, so using `p0` as the iput
  object would be a VerifyError when the class is first instantiated
  (custom-accent path). Removed the redundant init; `lastRun` defaults to 0.

## Audit
Wrote a register-type dataflow checker (CFG + try-handler merges, category
types int/float/long/double/ref/null/const, conflict detection at uses):
- On Fix28 `DravionAppList.smali` it reproduces the crash exactly: v3 and v6
  Conflict at `setItems`. On Fix29: 0 issues.
- Ran over all `Dravion*.smali` (AppList, SettingsUi, AppearanceSheet, Ui,
  Accent, RetintListener, ColorPicker, PillStyler, RatePicker +$1, Diag,
  Insets, BackCallback, PermissionsSheet/Ui, MainUi, inner classes):
  0 issues after the two fixes above. One remaining flag in untouched
  pre-Fix25 `DravionProxyUtil.safeReturn` is a checker artefact
  (`const-wide 0` merging long/double branches; ART treats wide zero as both,
  and the class has loaded fine on device).
- Diff fix25->fix29 smali confirms the audited set is every smali file changed
  since the last device-working build.

## Verification
- Apktool build clean, zipalign check, apksigner testkey v1+v2+v3 on / v4 off.
- Shipped APK re-decoded; fixed `showRateDialog` (dedicated v11/v12) and
  RetintListener constructor confirmed in the dex; dataflow checker re-run on
  the re-decoded smali.
- Badging: com.rrs.dravion, versionName 0.6.1, versionCode 2147483647,
  minSdk 30, targetSdk 37.
- Not device tested yet. Checklist: launch (must not crash), grid tap app ->
  picker opens, choose rate, pill updates, UI responsive; list/category
  picker; Settings/Appearance sheets; custom color pick + apply (exercises
  RetintListener), restart persistence.

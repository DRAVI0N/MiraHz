# Fix30 — Second launch VerifyError (v12 uninitialized merge), version 0.6.2

## Crash

v0.6.1 crashed on launch:

```
java.lang.VerifyError: Verifier rejected class
com.mod.smarthertz.ui.DravionAppList:
void showRateDialog(java.lang.Object) failed to verify:
[0x87] register v12 has type Conflict but expected
Reference: android.content.DialogInterface$OnClickListener
at DravionMainUi.bind -> install -> TabActivity.onCreate
```

## Root cause (confirmed in smali)

In `DravionAppList.showRateDialog` (Fix29), the fallback listener register
was dedicated (v12) but constructed **directly in that register inside the
try**:

```
const/4 v12, 0x0                                  # before try: zero/null
:try_start_0
...
new-instance v12, DravionAppList$5                # v12 = UNINITIALIZED $5
invoke-direct {v12, p0, v2, p1}, $5;-><init>(...) # can throw: v12 still uninitialized
invoke-static {..., v12}, DravionRatePicker;->show(...)
:try_end_7f
.catchall {:try_start_0 .. :try_end_7f} :catchall_80
...
invoke-virtual {v7, v11, v12}, AlertDialog$Builder;->setItems(...)
```

ART merges register types at the catch handler from the pre-instruction
state of **every** instruction in the try range. For v12 that merge is
zero + uninitialized-$5 + initialized-$5 = **Conflict**, so the fallback
`setItems` read fails verification and the whole `DravionAppList` class is
rejected at load — launch crash before the picker is ever opened.
`DravionAppList$5` does implement `OnClickListener`; that was not the issue.
Fix29's checker modelled const-0 merging but not uninitialized-object
merging, so it missed this.

Other handler-read registers checked: v11 labels (empty `String[]` before
try, `new-array` inside — arrays have no uninitialized state, both
`String[]`, fine), v0 title (String on all paths), v5 activity (re-read
from the field in the handler before use), v7 exception (`move-exception`
overwrites), v8/v9/v10 strings (assigned in handler before use).

## Fix

Construct in scratch register v13 (unused elsewhere in the method, never
read in the handler) and move into v12 only after `<init>` completes:

```
new-instance v13, DravionAppList$5
invoke-direct {v13, p0, v2, p1}, $5;-><init>(...)
move-object v12, v13
```

Handler merge for v12 is now zero + initialized-$5 = $5. `.registers 16`
unchanged. Version 0.6.1 -> 0.6.2 (`apktool.yml` + `apktool.json`).
No other source changes.

## Audit

Rewrote the register-type checker at
`~/workspace/projects/dravion/tools/smali_verify_check.py` to model
uninitialized types and handler merges including construction points
(pre-instruction state of every try instruction edges to the handler),
const-0/const32/wide-zero merging, and ART 32-bit (int/float) vs 64-bit
(long/double) vs reference categories. Reference+reference merges
optimistically (no class hierarchy), so it targets category/uninitialized
conflicts — the crash class seen here.

Results over all `Dravion*.smali` (54 files, 351 methods):

- Fix28 source: **2 issues** — reproduces the v0.6.0 crash exactly
  (v3 Conflict expected `CharSequence[]`, v6 Conflict expected
  `OnClickListener`, both at fallback `setItems`).
- Fix29 source: **1 issue** — reproduces the v0.6.1 crash exactly
  (v12 Conflict expected `OnClickListener` at fallback `setItems`).
- Fix30 source: **0 issues**.
- Fix30 shipped APK re-decoded with apktool, checker re-run on the
  re-decoded smali: **0 issues**. d8 pass over `classes.dex`: exit 0.

The audited set covers every smali file changed since Fix25 (diff
fix25 vs fix29: DravionAccent, DravionAccent$RetintListener, DravionAppList,
DravionAppearanceSheet, DravionColorPicker, DravionDiag,
DravionPermissionsSheet, DravionPermissionsUi, DravionPillStyler,
DravionRatePicker, DravionRatePicker$1, DravionSettingsUi, DravionUi),
so no other recently edited method has the
new-instance-into-handler-read-register pattern.

## Build / verification

Apktool 2.10.0 clean build, zipalign `-p` check passes, AOSP testkey
v1+v2+v3 on / v4 off (`--min-sdk-version 21`: v1/v2/v3 true, v4 false;
default minSdk-30 verify v3 true). Badging: `com.rrs.dravion`,
versionCode 2147483647, versionName 0.6.2, sdkVersion 30,
targetSdkVersion 37, compileSdk 37. Same signature as previous builds,
installs over v0.6.1 keeping data.

## Device test checklist

1. Install over v0.6.1 (App info shows **0.6.2**), launch — must not crash.
2. Dark + Orange preset: tap an app in the App List grid — picker sheet
   opens, no toast; choose a rate; pill updates; taps still work; repeat.
3. List view and category detail picker; Cancel and outside-tap dismiss.
4. Settings option dialogs and Appearance language sheet.
5. Pick and apply a custom accent colour; restart app; colour persists,
   picker still opens.
6. Light / AMOLED / Dynamic Colors modes.
7. If any toast appears, send
   `Android/data/com.rrs.dravion/files/dravion_picker_error.log`.

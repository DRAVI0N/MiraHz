# Fix28 — Picker freeze, take two (v0.6.0)

James confirmed v0.5.9 (Fix27) still freezes. His log contained only
system touch/power lines, no Dravion stack, so the exact framework
throw is still unproven. Fix28 therefore removes the failing
mechanism from the picker path entirely, adds a working fallback,
and adds on-device diagnostics.

## Diagnosis (diff fix25 -> fix26 -> fix27, picker chain)

- `DravionAppList.showRateDialog` is unchanged fix25->27. It built a
  framework `AlertDialog` with `setSingleChoiceItems` and called
  `DravionUi.showBottomDialog`, discarding the dialog reference; its
  catch-all shows the "Could not open refresh-rate picker." toast.
- Recording frames: the sheet is fully presented *with* the toast
  over it, then dismisses on outside tap, then all taps are dead
  while the system/toast animate. Main thread is alive at dismissal;
  an invisible modal window eating touches fits best.
- Fix26 changes in the path: `retintDialog` call after window
  styling in `showBottomDialog`, `colorAttr` custom-accent head,
  `onContent` retint, `signature()` accent+custom, new
  `DravionAccent`/`RetintListener`/`DravionColorPicker`,
  `DravionPillStyler` rewrite. With the Orange *preset*, retint
  paths no-op (`customActive()` false) and `retintDialog` already
  had an internal catch-all, so the only Fix26 throw candidates at
  that call site were class-load/verify of `DravionAccent`.
- Fix27 isolated styling/retint and dismisses on `show()` throw, yet
  it still freezes. That points at `AlertDialog.Builder.create()` /
  `Dialog.show()` itself throwing after the window is added
  (AlertController single-choice inflation under
  `DrAlertDialogTheme` on ColorOS/Android 17, targetSdk 37), with
  dismiss-on-throw not fully removing the window/input. It also
  leaves open that the picker was already broken in fix24/25 under
  dark + Orange + targetSdk 37 (targetSdk and Orange overlay landed
  in Fix24; "worked in fix25" may have been different conditions).
- Audits clean: invoke/field descriptors vs definitions, registers,
  labels, catch ranges in new/changed smali; resource IDs stable
  (fix26 public.xml only appended 5 entries; hardcoded
  `0x7f0800b1` = `drawable/dravion_popup_sheet` in all versions);
  no duplicate classes; new classes in `classes.dex`.
- One suspicious observation: in the Fix26 recording the 90 Hz pill
  background matches the layout `drSage` color, not the pill
  styler's mid-blend, suggesting `DravionPillStyler` may be failing
  silently (its catch swallows Throwable). The diagnostics probe
  below will confirm or clear `DravionAccent` class loading.

Confidence: medium that the AlertDialog show path is the throw;
high that bypassing it removes the freeze regardless of which
framework/accent call throws, because the new picker uses the same
BottomSheetDialog construction as the working Appearance sheet.

## Fix

- New `DravionRatePicker`: Material `BottomSheetDialog`
  (`com.google.android.material.bottomsheet.a`, same as Appearance
  sheet) with a programmatic content view — title, radio rows,
  Cancel — themed by the activity theme, `dr_bottom_sheet_bg`
  background. No AlertDialog, no `showBottomDialog`, no post-show
  window surgery, no retint. Accent color for Cancel is isolated
  with a fixed fallback.
- `showRateDialog` now opens `DravionRatePicker`. On any throw it
  logs diagnostics and opens a plain fallback `AlertDialog` with
  `setItems` (no single-choice inflation, no sheet styling) using
  the same labels/listener, so the rate can still be set. If the
  fallback also throws, the toast includes the exception class.
- Settings option dialogs (`DravionSettingsUi.chooseList`) and the
  Appearance language dialog converted to the same sheet picker;
  no `setSingleChoiceItems` remains in the app. Failures there are
  caught and logged instead of crashing/freezing.
- New `DravionDiag`: appends to
  `<externalFilesDir>/dravion_picker_error.log` with timestamp,
  versionName, accent/theme/dynamic, SDK, and full stack trace.
  `probe()` runs on every rate-picker open and records, via
  reflection (no compile-time reference), whether
  `DravionAccent.customActive` loads and answers.
- versionName 0.5.9 -> 0.6.0 (versionCode unchanged).

## Files changed vs fix27

- New: `DravionRatePicker.smali`, `DravionRatePicker$1.smali`,
  `DravionDiag.smali`, this report.
- Modified: `DravionAppList.smali` (showRateDialog),
  `DravionSettingsUi.smali` (chooseList),
  `DravionAppearanceSheet.smali` (chooseLanguage),
  `apktool.yml`/`apktool.json` (0.6.0), `CHANGELOG.md`.
- Untouched: `DravionUi.showBottomDialog`, `DravionAccent`, retint,
  color picker, pill styler, resources, manifest.

## Device test checklist

1. Install over 0.5.9; App info shows **0.6.0**.
2. Exact recording sequence: dark + Orange, App List grid, tap an
   app -> sheet picker opens, no toast -> choose 60/90/120 Hz ->
   pill updates, UI responsive. Repeat several times.
3. List view and category detail app tap -> picker -> choose rate.
4. Cancel and outside-tap dismiss -> UI responsive.
5. Settings option dialogs (refresh mode etc.) and Appearance ->
   App Language -> sheet opens, selection applies.
6. Custom color applied, then picker again; light / AMOLED /
   Dynamic Colors picker checks.
7. If any toast appears, send
   `Android/data/com.rrs.dravion/files/dravion_picker_error.log`
   (it is written on every picker open by the probe, and on every
   failure with the stack trace).

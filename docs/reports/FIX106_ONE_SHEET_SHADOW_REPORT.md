# Fix106 - One sheet XML everywhere + card shadows, version 0.9.56

## What changed
- THE one popup/sheet XML: `res/layout/dr_rate_sheet.xml` + one row
  `res/layout/dr_rate_option_row.xml`. Every option/confirm popup uses it:
  per-app rate picker, category Refresh sheet (m3/c), Reset values
  (applications/categories, no row preselected, empty radio), Reset
  confirm (Settings + TabActivity menu), Restore-backup confirm.
  Drag handle, bold title, rounded card rows label-left/radio-right,
  Cancel - exactly the rate-sheet style from the screenshot.
- `DravionRateSheet.showConfirm()` added (same XML, optional message
  view `dr_sheet_message` gone by default, positive row radio hidden,
  forwards which=-1 like old AlertDialog positive button).
- Deleted unused duplicate `res/layout/custom_dialog.xml` (+ public id).
- Audit: remaining AlertDialog uses are not option popups -
  ColorPicker custom controls, AppList emergency fallback only if the
  sheet itself throws, DravionUi.showBottomDialog helper. Appearance/
  Permissions sheets are control panels with their own content layout,
  same bottom-sheet background; not option lists.
- Diagnostics/Backup/Schedules cards: all come from one `card()` in
  DiagnosticsActivity. Cards now carry id `dr_diag_card` (name contains
  `_card`) so DravionMotion gives the same themed accent shadow as
  Settings cards, respecting shadow level/motion/theme, and `_card`
  is excluded from ripple - shadow only, NO ripple. Parent clip off
  so shadow is not clipped. Event log card included (same card()).

## Probable bugs checked first
1. Reset preselecting first row: checked=-1 now means none; rate
   callers passing >=0 unchanged, out-of-range -> none.
2. Confirm listeners expecting BUTTON_POSITIVE (-1): forwarded -1.
3. Message view breaking rate sheet: visibility=gone default.
4. Duplicate sheet XML / stale ids: custom_dialog deleted, new ids
   pinned 0x7f090227/228 in public.xml, no id shifts.
5. Card shadow clipped / ripple on cards: parent clipChildren off;
   _card ripple exclusion verified in DravionMotion.
6. Shadow ignoring settings: Motion OFF / level Off clears elevation
   same as Settings cards.

## Verification (static/build only, NOT device tested)
- See build log; checkers source + re-decoded, signing, badging in
  delivery report. Package com.rrs.dravion, versionCode max,
  testkey v1+v2+v3/v4 off, no INTERNET. GitHub NOT pushed.

## Phone test
Install over 0.9.55. Settings > Reset values: sheet like rate picker.
Tap applications/categories -> confirm sheet -> Cancel. Rate picker
and category sheet unchanged. Diagnostics/Backup/Schedules cards:
shadow like Settings, tap card = no ripple. Settings kept.

# Fix107 - Header logo on Diagnostics/Backup/Schedules, version 0.9.57

## What changed
- User screenshot: Schedules header had no logo and the title was
  duplicated inside the card below. Same for Backup; Diagnostics
  header also had no logo.
- All three pages share ONE header() in DiagnosticsActivity, so one
  fix covers all three: round accent logo left (38dp
  dr_logo_circle_bg = colorPrimary circle + 36dp
  dr_launcher_foreground tinted colorOnPrimary, exactly like the
  main App List/Settings header in activity_tab.xml), title +
  subtitle right of it. Accent change recolors the circle.
- Duplicate card titles removed in backupCard() and rulesCard();
  description/status text kept. Diagnostics card had no duplicate.
- Audit: Permissions page title view already visibility=gone (main
  header shows it, logo present). Appearance is a panel with its own
  back button + title under the main header - not a duplicate.
  Category detail has its own collapsing toolbar. No change needed.

## Probable bugs checked first
1. Long title "Schedules and power saver" with logo: title column is
   weight=1, text wraps instead of pushing logo off-screen.
2. Logo tint washing leaf: same colorOnPrimary tint as main header,
   consistent by design; accent circle follows colorPrimary.
3. Register merges in header(): locals raised 6 -> 9, row/logo/column
   in dedicated v5/v6/v7/v8, title/sub branches unchanged.
4. Framework descriptors verified manually: ImageView(Context),
   setImageDrawable(Drawable), setColorFilter(int),
   FrameLayout(Context), FrameLayout$LayoutParams(III) gravity 17,
   LinearLayout.setGravity(int).
5. Removing card titles breaking statusView/buttons: only the title
   TextView creation removed; status/description/buttons untouched.

## Verification (static/build only, NOT device tested)
- Apktool build OK, zipalign OK, testkey v1+v2+v3 true / v4 false.
- Badging: com.rrs.dravion, versionCode 2147483647, 0.9.57,
  minSdk 30, targetSdk 37, label MiraHz. No INTERNET permission.
- Checkers source: smali_verify 78 files/581 methods 0 issues;
  invoke_target 0 missing / 0 access.
- Checkers re-decoded shipped APK: same, 0 / 0-0.
- Diff vs Fix106: apktool.yml version + DiagnosticsActivity.smali
  + changelog/report only. No feature/settings change.
- GitHub NOT pushed (user tests first).

## Phone check
Install over 0.9.56: Diagnostics, Backup, Schedules headers show
round logo, card below has no duplicate title, accent change
recolors header circle, settings kept.

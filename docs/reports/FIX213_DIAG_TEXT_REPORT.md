# Fix213 v0.9.163 - Diagnostics text readable + accent buttons + Copy/Export upar

## Causes (screenshot 15:37)
- Log row text white/invisible on light card: Fix209 pooled
  renderDiag (DravionSmooth) created head/msg TextViews but never
  setTextColor; host theme textColorPrimary resolved near-white.
  Title/count/search were dark because DiagLog.text()/col() set
  colours - only pooled rows missed it.
- Buttons dark olive + black text: dr_pill_selected resolves
  preset colorPrimary (custom accent is runtime palette, not a
  theme attr) while colorOnPrimary resolved custom-accent dark
  onPrimary. Mismatch pair.
- Copy/Export at card bottom, after 300 rows.

## Fix
- renderDiag sets head=drMuted, msg=colorOnBackground on every
  bind (pool reuse safe); diag sig includes resolved text colour
  so Light/Dark/AMOLED/accent change rebinds instead of stale
  early-return. Java mirror updated.
- DiagnosticsActivity.button + DravionDiagLog.button: runtime
  DravionAccent.primary pill (GradientDrawable, 100dp radius) +
  onPrimary text - same pair as app Apply buttons, readable for
  preset/custom/Dynamic in Light/Dark/AMOLED.
- Copy/Export row inserted at index 1, title ke just neeche,
  Search/Filters se upar.
- Audit: all other diag text already themed via text()/muted()/
  col() (info rows, filter sheet checkboxes/inputs, count,
  search hint); badge white on level colour unchanged.

## Proof (static/build, phone pending)
- Checker diag213: FAIL Fix212 (8 issues) -> PASS Fix213 source
  (218 files/1538 methods/0) + PASS re-decoded APK.
- Invoke source 11592 / re-decoded 11594, 0 missing / 0 access.
- All-options Fix212->213 source + re-decoded PASS lost=0.
- Rebuild ok (old app-metadata note), zipalign, testkey
  v1+v2+v3 true, v3.1/v4 false. Parent signs with user key.
- aapt com.rrs.dravion 0.9.163 min30 target22.

Phone test: Diagnostics Light/Dark/AMOLED log text readable,
buttons accent + readable text, Copy/Export title ke neeche,
theme switch karke log colours update.

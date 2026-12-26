# Fix211 v0.9.161 - Logo accent + hosted dialog crash + Diagnostics theme

## Causes
- In-app logo: accent circle (`?attr/colorPrimary`) with black
  onPrimary glyph; custom accent circle could stay lime-base, glyph
  never matched the accent (screenshot green Apply vs black M).
- Diagnostics filter sheet crash: in-app Diagnostics instance is an
  unattached Activity; AlertDialog built with it has no window /
  WindowManager. Same unattached context made buttons white/plain
  (theme attrs unresolved).
- Filter sheet had no themed surface/input/checkbox styling.

## Fix
- Logo vector glyph tinted exact `DravionAccent.primary()` (preset,
  custom derived, Dynamic palette), circle = accent container
  (`drSage` / `container()`) for contrast. Header logo ids
  `dr_logo_frame`/`dr_logo_image`, retint on every activity retint
  (Dynamic included); Diagnostics/Backup/Rules header same tint.
  Launcher icon unchanged.
- `DravionSmooth.host211()`: hosted Diagnostics/Category instances
  resolve to the real host Activity. Used by Diagnostics log card +
  filter sheet, rate picker, rate confirm sheet, Diagnostics logo
  and toasts. Intents already forwarded to host (Fix209).
- Filter sheet: `dr_bottom_sheet_bg` surface, rounded
  `dr_card_inner_bg` inputs, accent checkbox tint, host theme.

## Proof (static/build, phone pending)
- Checker `logo211`: FAIL Fix210 (18) -> PASS Fix211 source
  (218 files/1537 methods/0) + PASS re-decoded APK.
- Invoke source 11558 / re-decoded 11560, 0 missing / 0 access.
- All-options Fix210->211 source + re-decoded PASS lost=0.
- Rebuild ok (old app-metadata note), zipalign, testkey v1+v2+v3,
  v3.1/v4 false. Parent signs with user key.
- aapt com.rrs.dravion 0.9.161 min30 target22.

Phone test: logo M/Hz accent green in Light/Dark/AMOLED + accent
change + Dynamic; Diagnostics filter sheet opens themed rounded,
no crash; Category rate sheet; toasts.

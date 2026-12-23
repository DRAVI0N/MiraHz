# Fix48 — Remove Frosted Glass UI completely, v0.8.9

User decision: "remove glass UI completely from the app I don't like it".
App is now solid Thor-style classic UI only, with Fix47 accent rims and
all bug fixes retained. Accessibility engine remains future work.

## Removed

- Appearance "Frosted Glass UI" switch row (layout, bind, click and
  checked-change handling, fields) and its 3 strings. The `dr_frosted`
  preference is no longer read anywhere: existing installs with
  `dr_frosted=true` land on the solid classic UI, no crash, no stuck
  translucency (nothing consumes the pref).
- `ThemeOverlay.Dravion.Frosted` (values + values-night) and its
  application in `DravionUi.applyOverlays`.
- `drGlassStroke` / `drGlassHi` attrs and every reference.
- Ambient background: `DravionUi.applyAmbient`, `tintAmbientBlob`,
  `glassShade`, `res/drawable/dr_ambient.xml`. Window background is the
  solid theme background (cream light `#FFF3F5EC`, green-black dark
  `#FF10130D` via th_background, black AMOLED).
- Sheet backdrop blur: `applySheetGlass` (both overloads),
  `clearSheetBlur`, `resetSheetBlur`, `sBlurCount`, `sBlurView`,
  `DravionSheetBlurListener` class. Replaced by
  `DravionUi.applySheetDim(Dialog)`: single dimAmount 0.25 +
  FLAG_DIM_BEHIND for every sheet/dialog including legacy
  sheet_config (m3/c) and Permissions sheet. No RenderEffect code.
- Glass layer-list drawables simplified to single solid shapes with
  accent rim: dr_bottom_sheet_bg, dr_dialog_bg, dr_card_bg,
  dr_card_inner_bg, dr_dock_bg, dr_search_bg, dr_segment_track_bg,
  dr_tile_bg; dr_segment_bg unselected fill is now solid drCardInner
  (was transparent highlight colour).
- `signature()` no longer includes frosted state.
- Dock selected pill stroke is now always transparent over the solid
  accent pill (was white highlight stroke in frosted mode).

## Surfaces (all opaque, alpha FF; rim BF = 75% accent retained)

- Light: bg #FFF3F5EC, card/sheet #FFE7EDDB, inner #FFFCFDFA,
  dock #FFE9EBE0, text #FF171C11, muted #FF5F6656.
- Dark: bg th_background (#FF10130D family), card/sheet #FF232A1D,
  inner #FF2E3826, dock #FF1E2519, text #FFE9EFE0, muted #FFBCC7AD.
- AMOLED overlay: bg #FF000000, card/sheet #FF141810,
  inner #FF1E2519, dock #FF070806.
- drRim accent rims (1.5dp, 1dp inner) retained everywhere from
  Fix47; preset/Dynamic via overlays, custom via retint.

## Grep proof

`grep -rniE "frosted|glass|RenderEffect|createBlurEffect|dr_frosted|drGlass|dr_ambient|applyAmbient|SheetBlur|sBlur" smali res AndroidManifest.xml`
returns nothing (unrelated lock-screen "ambient display" AOD strings
excluded). Historical FIX39/41/42/43/45/47 reports and older CHANGELOG
entries still mention the removed feature as history.

## Kept

Thor classic UI, accent presets/custom/Dynamic + rims, light/dark/
AMOLED/system, category icons, theme-switch palette refresh, header
clearance, instant transitions + no-swipe pager, category header/FAB,
radio/Granted accent colours, minimal silent monitor notification +
tap opens current UI, singleTop, responsive grids, IME dock
behaviour, Shizuku/permissions/monitor/QS tile.

## Verification

- smali_verify_check: 0 issues, edited/UI scope (54 files, 364
  methods). Full com/rrs tree shows only the 14 pre-existing
  CategoryDetail/Tutorial invoke-direct/range false positives.
- invoke_target_check: 0 missing (2257 bundled classes).
- Build/sign/badging and re-decoded checks: see fix48_build.log.
- Not device tested yet.

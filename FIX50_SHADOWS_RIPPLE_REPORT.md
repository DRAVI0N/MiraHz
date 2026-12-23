# Fix50 — Shadows not rims, ripple only on clicked button, Categories bugs (v0.9.1)

User: "Remove the rim replace it with theming matched shadows & fix the
Categories are bugs it's still there & the ripple effect should only work
on button I click not the whole page". Video studied frame-by-frame.

## 1. Rims removed, theme-matched shadows
- `drRim` is now neutral hairline in every overlay: light `#14000000`,
  night `#1FFFFFFF`, Dynamic (values-v31/night-v31) same neutrals — no
  accent/system-accent rim anywhere. Stroke width 1.5dp -> 1dp.
  Custom-colour retint cannot recolour it (neutral RGB matches no base
  palette key in `mapColor`).
- Separation now from accent-coloured elevation shadows
  (`DravionMotion`): elevation 8dp cards/tiles/search/sheets, 12dp dock,
  ambient+spot shadow colour = resolved accent primary
  (preset/custom/Dynamic), shadow keywords extended (tile/sheet).
  Selected chips/dock pill/segments keep solid accent fill.
- Animations & effects OFF: no coloured shadows/ripples (calm UI).

## 2. Ripple only on clicked button (root cause)
`DravionMotion.applyOne` rippled + press-scaled EVERY clickable view.
GridView/ListView/ViewPager/ScrollView are clickable, so the whole
page got a foreground RippleDrawable and press-scale — tap/scroll
rippled and scaled the entire page, doubling text while scrolling.
Adapter tiles/cards themselves got nothing (applyTree depth-0 skip).
Fix:
- Hard exclusions: AdapterView, ScrollView, HorizontalScrollView,
  ViewPager, RecyclerView — never ripple/scale/shadow.
- Container exclusions by id: *_card, *_root, *_page, *_scroll,
  dr_dock, dr_chips, dr_header, dr_search_row, dr_view_segment.
- Allowlist: Button/ImageButton, non-ViewGroup clickables, ViewGroup
  leaf controls by id keyword (row/chip/nav_/seg_/theme_/grid_/anim_/
  accent_/pill/filter/header_action/back/fab/tile/swatch/button/tab_/
  language/motion/amoled/battery_level/refresh_mode/engine_pill), and
  unnamed adapter items via new `applyLeaf` (app tiles, category
  cards, category-detail rows — ripple/shadow on that item only).
- Press-scale now Button/ImageButton only (tiles/rows scaling during
  scroll was a duplication source); ripple bounded by rounded mask.

## 3. Categories / duplication bugs
- Same whole-page press-scale/ripple mechanism caused grid name and
  Maps row duplication during scroll/entrance. Removed above.
- Page entrance: translation/scale offsets removed (alpha only);
  sheet stagger: translation removed (alpha only); activity anims
  fade-only enter / hold exit (no slide/scale double-image).
- Category header: height 176->150dp, glyph 230->190dp wide with
  30/18dp vertical padding (fully inside banner), FAB bottom|end
  clear; list background transparent, divider 10dp.
- Refresh-mode sheet dim 0.25 -> 0.15 (`applySheetDim`, all sheets),
  solid readable sheet, accent radio retained.

## Verification
smali_verify_check + invoke_target_check run pre-build on edited files
and post-build on re-decoded APK (results in build log/handoff).
Not device tested.

# Fix56 — Refresh sheet inverted+double, padding/shadow, row click effects (v0.9.7)

User: Refresh mode sheet "inverted & double"; Settings/Permissions "same issues"
(side padding/shadow); Maps rows "No click effects".

## Root causes
- Inverted: m3/c RadioButton had button drawable left + setTextAlignment(6)
  (viewEnd), pushing label to the right edge.
- Double: Material bottom-sheet container already has dr_bottom_sheet_bg
  (Widget.Dravion.BottomSheet); sheet_config added 10dp root padding plus a
  second inner LinearLayout with the same background = outer + inner sheet.
- Dim 0.32 heavy grey-green.
- Large cards (_card) used full glow elevation (up to 10dp + translationZ),
  shadow clipping hard at screen sides despite 24dp padding.
- Row click effect weak/invisible: ripple alpha 35%, scale cancelled by any
  ACTION_MOVE (tiny finger drift), light haptic CLOCK_TICK too weak.

## Changes
- sheet_config: root padding 0, inner background removed (one sheet surface,
  28dp top corners from container style), content padding 24/20/16dp.
- m3/c radio rows: textAlignment viewStart, gravity center_vertical,
  button drawable removed, themed radio (abc_btn_radio_material, accent via
  colorControlActivated) as end compound drawable: label left, radio right.
- applySheetDim 0.32 -> 0.25 for all sheets.
- DravionMotion: large _card elevation capped 2/3/4dp by shadow level
  (tiles/rows/search/dock keep 4/8/10 glow); ripple alpha 35% -> 45%;
  CompoundButton fall-through so radio rows get bounded ripple (switches
  match no allowlist keyword, unchanged).
- Padding: dr_content_pad 24 -> 28dp (Settings/Permissions/Appearance),
  category detail list 24 -> 28dp, Categories grid 24 -> 28dp.
- Touch: down position tracked, ACTION_MOVE releases only after >48px
  (scroll still releases), hotspot set at touch point, press scale 0.97
  over 110ms, light haptic CLOCK_TICK -> KEYBOARD_TAP. Popup opens once
  (Fix55 click path unchanged), toggles still respected live.
- Other sheets audited: Appearance transparent single surface; App List
  rate picker uses separate label + tinted radio (not inverted).

## Not tested
On Dravion's phone: sheet look, radio side, dim, shadow fade at edges,
row ripple/scale/vibration feel. Code/build proof only.

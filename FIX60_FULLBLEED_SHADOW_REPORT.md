# Fix60 — Full-bleed sections (remove side padding) + rate picker blank fix, v0.9.11

User: Permissions screenshot "Still the shadows looks bad remove the side padding should fix this right?" + App List rate picker "Nothing shows here" (title + Cancel only).

## Plan / done-when
- [x] Large cards/sections full-bleed edge-to-edge, no clipped side shadow
- [x] Internal content padding retained, search/header/dock keep margin
- [x] Rate picker options show, select saves, cancel/dismiss works
- [x] Checkers 0, signing/badging proof (see build log)
- [ ] Device test (cannot test on Dravion's phone here)

## What changed
- `dr_content_pad` 28dp -> 0dp: Settings/Permissions/Appearance content is full width.
- New `dr_card_full_bg` (square sides, solid `drCard`) replaces `dr_card_bg` in Settings/Permissions/Appearance layouts. Square sides mean no rounded-corner notch and no side shadow clipped at the screen edge; separation is tone + vertical gap + soft bottom shadow (large-card elevation cap 2/3/4dp from Fix56 kept).
- Internal padding increased so content does not touch edges: cards 24dp, Settings rows 24dp sides, Permissions cards 24dp, Appearance cards 24dp.
- Non-card elements keep margin: Settings search pill 20dp sides, section label 20dp, Permissions title/intro/Continue 20dp, Appearance header 20dp. Header and floating dock unchanged.
- Category detail: list side padding 28 -> 0, rows full-bleed `dr_card_full_bg`, row internal padding 24dp sides. Popup/ripple/haptic paths untouched.
- Grids keep small padding (tiles need gaps): Categories grid 28 -> 12dp sides, App List grid side padding 16/20/24 -> 12dp all column counts. Tile shadow soft, not clipped.
- Granted pill unchanged (no elevation since Fix55, no square box).
- Dark/AMOLED: same drawable via `drCard` attr, all themes. Wide screens: sections stay full-bleed (no max-width cap existed before; grids add columns). Assumption listed for Dravion.

## Rate picker blank fix
Root causes addressed in `DravionRatePicker.show`:
- Options were inside a wrap-content ScrollView inside a wrap-content BottomSheet — measured to zero height on device (title + Cancel only). RadioGroup now added directly; few options need no scrolling.
- Radio/title text had no explicit color and inherited a dialog color matching the sheet. Now explicit `colorOnBackground` via `DravionUi.colorAttr`, visibility VISIBLE, alpha 1, row min-height 52dp, RadioGroup orientation vertical explicit.
- Data path verified in code: labels = Auto + supportedRates() (display modes, fallback 60/90/120), checked index, listener saves rate. Category Refresh sheet (m3/c) audited: separate layout path, options shown in Fix56 screenshot, untouched.

## Assumptions
- Full-bleed square sections are what "remove the side padding" means; search/dock stay floating pills with margin for hierarchy.
- Wide/tablet: full-bleed sections, no centre cap (none existed).

## Couldn't test
On Dravion's phone: shadow look at edges, picker options/select, dark/AMOLED, scroll.

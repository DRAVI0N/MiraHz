# Fix45 — Transition/ghosting overhaul, v0.8.6

User: "same UI nothing changed" (recording, Dravion ~0–32s). Frames extracted at 2fps and studied.

## Frame findings → root cause → fix

| Time | Symptom | Root cause | Fix |
|---|---|---|---|
| ~2–3s | Launch grid tiles duplicated/offset | Page entrance translationY (High) + pager smooth scroll at launch (`TabActivity.setCurrentItem(I)` smooth) | Entrance animation removed entirely; launch `setCurrentItem(0,false)` |
| ~7–8s | Categories title over App List chips/grid | `setPage` still smooth-scrolled pager between pages 0↔1 at Medium/High; both pages visible sliding; transformer scaled pages 0.98–0.99 | Smooth scroll forced OFF at every intensity; `transformPages` is now a no-op reset; new `DravionNoSwipePager` (onIntercept/onTouch return false) so swipe-drag can't show both pages — dock tap is instant |
| ~9s, 25s | Refresh-mode sheet transparent, list text bleeding through, radio olive/grey | Legacy `sheet_config.xml` had NO background at all; radios RTL | Sheet background `@drawable/dr_bottom_sheet_bg`, 18dp padding, LTR radios; rate-picker radio tint already accent (Fix43), sheet theme colorControlActivated = colorPrimary |
| ~12–14s | Appearance sheet flat white, inner cards invisible, scroll text duplication | Frosted `drSheet` 85% white (Fix43) + appearance root painted `colorBackground` (=drSheet) + inner cards 38% white over white | drSheet 85%→70% (`#B3FFFFFF`/`#B30E1218`), appearance root transparent so glass sheet + inner cards read; overscroll off on Settings/Permissions/Appearance scroll views |
| ~15s, 17–23s | Settings/Permissions rows duplicated while scrolling | Translucent 38% cards over vivid ambient + overscroll glow + dock elevation shadow; motion frames blend | Frosted drCard 38%→48% (`#7A…`), dock elevation 10dp→2dp, `overScrollMode=never` on scroll views + category list |
| ~10–11s, 24s | Category detail glyph clipped right, FAB overlapping banner | bgImage full-width centerInside of 600×300 banner (glyph on right third), FAB anchored end\|bottom with small margin | bgImage 190dp wide, gravity end\|center, 20/24dp side padding, 36dp top/bottom; FAB marginEnd 24dp, marginBottom 14dp |
| ~22s | Granted button olive in pressed state | MaterialButton ripple from theme (lime base) | `DravionPillStyler` sets rippleColor = resolved accent primary |
| ~5–6s | Search keyboard covers dock/chips | No windowSoftInputMode (adjustPan default) | TabActivity `adjustResize` — content resizes, dock rides above keyboard |
| general | Activity slide transitions double-image (incoming 100%→0, outgoing 0→−20%, translucent roots) | dr_slide/dr_back/dr_high/dr_fade anims | All activity anims → duration-0 opaque (dr_none equivalent). Sheet slide kept (single animation, Fix43) |

## Animation mechanisms audit

- ViewPager smooth scroll: REMOVED (always instant). Swipe: DISABLED (NoSwipePager).
- Page transformer alpha/scale: REMOVED (no-op + resetPageVisuals).
- Page entrance alpha/translation: REMOVED (alpha=1, translation=0, animator cancelled).
- Activity window animations: REMOVED (instant). Animation Intensity now affects only sheet slide/dock-scale-free motion duration paths that remain in DravionUi transitions — all resolve to instant/none, so intensity can never reintroduce ghosting. (Setting retained; documented here.)
- Sheet: single BottomSheetBehavior slide, window animation None (Fix43), real blur before show (Fix42) — kept.
- Item/layout animators: none present in layouts (checked); overscroll glow disabled on main scroll containers.
- Dock pill: built in code, atomic update in applyPage (Fix41/43) — kept, elevation reduced.

## Preserved

Thor classic, Frosted glass + real sheet blur + dim 0.15, accents/custom/Dynamic, light/dark/AMOLED, header clearance (Fix38 insets untouched), responsive grids, picker/Shizuku/permissions.

## Verification

- Checker (upgraded, result-register model): edited files 0 issues pre-build; still reports exactly 2 issues on Fix43 DravionUi crash sites.
- Build/sign/badging/re-decode results in build log + parent report.

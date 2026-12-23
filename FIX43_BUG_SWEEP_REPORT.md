# Fix43 — Full bug sweep (v0.8.4)

Source: user screen recording (42s, frames extracted at 1fps, studied as
contact sheets) + code/layout audit for sibling bugs. Base fix42 v0.8.3.

## Bugs found and fixed

1. **Tab transition ghosting (biggest).** TabActivity is a 4-page
   ViewPager (pages 2/3 blank) plus Permissions/Settings overlay views.
   `setPage` smooth-scrolled the pager 0→3 under the instantly-shown
   translucent overlay, so App List/Categories slid visible through
   Settings/Permissions; reverse slid blank pages under an already-
   updated header. Fix: no smooth scroll to/from overlay pages, pager
   INVISIBLE on pages 2/3 (`DravionMainUi.applyPage/setPage`).
2. **Pager page fade/scale ghosting.** `transformPages` faded pages to
   0.85/0.70 alpha with scale over transparent background. Fix: alpha
   always 1, scale 0.01/0.02.
3. **Appearance sheet overlapping Settings header.** Sheet height
   0.86×screen (Permissions sheet 0.875×) put its top inside the
   header/search zone; 65% sheet let header show through. Fix: 0.80×,
   frosted `drSheet` alpha 65%→85% (`#D9`) light+night, popup-sheet
   background `drCard`(38%)→`drSheet` + glass stroke.
4. **Sheet double animation.** BottomSheetDialog window slide +
   BottomSheetBehavior slide compounded, revealing undimmed strip.
   Fix: window animation `dr_none` for BottomSheetDialog overlay
   (AlertDialog sheets keep slide). Device-test entry animation.
5. **Blur pop / unblurred first frame.** `showBottomDialog` applied
   glass after `show()`; radius 40px snapped. Fix: apply before show,
   radius 28px.
6. **Radio selected stale olive.** Rate-picker radios used dialog-theme
   control color; Cancel used raw `colorPrimary` (lime base under
   custom accent). Fix: explicit `setButtonTintList` from resolved
   accent (`DravionAccent.primary()`), BottomSheetDialog overlay now
   defines colorAccent/colorControlNormal/colorControlActivated.
7. **Permissions duplicate "Granted".** Status text and button both
   read Granted. Fix: status reads "Ready" when granted (button keeps
   ✓ Granted), "Not granted"/"Start Shizuku" unchanged.
8. **Category detail header.** Glyph huge/clipped (fitCenter full
   banner), FAB overlapping glyph, flat drWindow banner. Fix: header
   176dp, glyph centerInside with padding, FAB anchor end|bottom with
   20dp margins, header background drCard + glass stroke.
9. **Classic dark/AMOLED contrast.** Cards #1B2016/#0B0D09, muted and
   outlines too dark. Fix: dark card #232A1D, inner #2E3826, muted
   #BCC7AD, outline #6B7A5C, dock #1E2519 (colors + night theme
   hardcoded values synced); AMOLED card/sheet #141810, inner #1E2519,
   outline #66755A.
10. **Grid density / Animation Intensity recreate flash.** Changing
    either dismissed the sheet and recreated the activity (black
    frame ~14s), though both apply live. Fix: persist + live apply,
    sheet stays open; grid/animation removed from `signature()` so
    ensureFresh doesn't recreate later either.
11. **Night-mode double recreate.** `applyBeforeCreate` called
    `setApplicationNightMode` unconditionally. Fix: only when changed.
12. **Activity transition ghosts/flashes.** Low intensity alpha
    crossfade 0.85 (both screens visible), High scale 0.98 (edges
    reveal background), no windowAnimationStyle. Fix: Low opaque
    instant, High scale removed, `Animation.Dravion.Activity` window
    animations on light+night themes.
13. **Dock double outline.** dr_dock_bg had outer + inset stroke
    layers plus pill stroke. Fix: inset stroke layer removed.

14. **Active Engine pill decorative:** listener class existed, never
    bound, pill clickable=false. Fix: bind toggle in updateDynamic.
15. **Settings Home row no-op (inline):** pendingHome never consumed
    without pause/resume. Fix: direct showAppList when MainUi current.
16. **Granted button label never restored after revoke.** Fix:
    original label saved in view tag, restored on not-granted.
17. **Double bottom padding:** pager margin 102dp + inner 104-112dp
    = ~210dp dead space. Fix: inner paddings 24dp (grid/settings/
    permissions).
18. **Accent swatch row overflow** on 360dp phones (392dp min).
    Fix: swatches 36dp, margins 4dp.
19. **Dynamic + AMOLED = lime:** AMOLED overlay overwrote dynamic
    primary. Fix: AMOLED overlay no longer sets primary/accent/sage/
    lime (accent/dynamic win, black surfaces stay).
20. **Status text alpha 0.5** washed contrast. Fix: full alpha.
21. **Permissions buttons wrap/squeeze status.** Fix: singleLine,
    maxWidth 170dp, ellipsize.

## Checked, not bugs / deferred

- Dock "two selected pills": code is mutually exclusive; grey circle
  in frames is the recording touch indicator. No dock animator added
  (AutoTransition would crossfade pills = literal double pill).
- Settings search: works (TextWatcher → filter). App search/filter/
  grid-list toggle handlers present. Dock doesn't cover last rows
  (content marginBottom 102dp vs dock 80dp).
- Switches (Frosted/AMOLED/Dynamic/Battery): track ?attr/colorPrimary
  + onPrimary thumb, blue in frames — correct for presets; custom
  handled by retint walk.
- Splash/windowSplashScreenBackground: deferred — a values-v31
  Theme.Dravion override would replace the whole style definition;
  in-app vs system theme mismatch on cold start remains inherent.
- Appearance sheet "duplication": transition ghosting + sheet height/
  translucency (items 1+3), no duplicate views.
- Snackbar anchor, predictive-back CategoryDetail, overridePending
  Transition deprecation: low priority, device-test.
- Reset values unreachable (toolbar gone, menu never renders):
  deferred — needs a new Settings row + dialog wiring; header
  filter buttons are duplicates of chips (kept, harmless).

## Verification

Pre-build checker: 55 Dravion* files, 366 methods, 0 issues.
Build/sign/verify/badging + re-decoded checker: see build log.

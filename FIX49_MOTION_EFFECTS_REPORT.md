# Fix49 — Colored shadows, ripples everywhere, rich animations (v0.9.0)

User request: colored shadows + ripple effect everywhere + lots of
switching/transition animation, with an on/off switch in Appearance.
Base: Fix48 solid Thor UI + accent rims (glass removed).

## Switch

- Appearance → **Animations & effects** row + switch
  (`dr_motion_row` / `dr_motion_switch`), subtitle "Colored shadows,
  ripples and transitions". Row tap toggles too.
- Pref `dr_motion_fx`, **default ON** (user asked for the effects).
  Included in `DravionUi.signature()`, toggle dismisses + recreates.
- Interaction with Animation Intensity: switch OFF = Fix48 calm UI
  (instant transitions, no ripples/shadows/press scale). Switch ON =
  effects scaled by intensity: Low 160ms, Medium 270ms, High 380ms
  (+ overshoot interpolators on pops/activity transitions).

## Colored shadows

- New `DravionMotion.applyTree/applyOne` walks the decor tree in
  `DravionUi.onContent` (every activity) and dialog trees, plus
  per-bind in app-tile and category-card adapters (recycling-safe:
  ripple foreground instance check prevents re-allocation).
- Shadow: `setElevation` 6dp cards/tiles, 10dp dock, with
  `setOutlineAmbientShadowColor` + `setOutlineSpotShadowColor` set to
  the resolved accent primary (`DravionAccent.primary()`, so preset /
  custom / Dynamic all recolor; recreate on accent change re-applies).
  API 28+ methods, minSdk 30. Surfaces are opaque (Fix48), so no
  translucent-shadow ghosting. EditText/CompoundButton/decor excluded.

## Ripples everywhere

- Every clickable view (except switches/edit fields) gets an
  accent-tinted `RippleDrawable` foreground (accent at 35% alpha,
  rounded-rect mask 24dp) preserving card fill + accent rim, plus a
  press-scale state-list animator (`res/animator/dr_press_animator.xml`,
  0.96 pressed → 1.0 release).
- Coverage: app tiles, category cards, chips, dock items, settings /
  permission rows, buttons (incl. Granted/Grant), segment options,
  accent swatches, icon buttons, sheet rows/radios, search/filter,
  FAB, language row, motion/amoled rows. Sheets covered via
  `applyDialog` in showBottomDialog, Appearance, RatePicker,
  PermissionsSheet.

## Animations (incoming-only, no ghosting)

- Tab switch: instant pager switch retained (Fix46); incoming page
  fades/slides/scales in (alpha 0→1, +28dp X, +12dp Y, 0.98→1.0),
  dock selected pill pops (overshoot). Outgoing page is already
  GONE/instant-switched — both pages' text is never visible together.
- Chips/segments: selected option pops (`DravionUi.select`, filter
  chips, accent swatch pop).
- Sheets: existing single slide + staggered row entrance
  (alpha/translationY, 35ms stagger, first 12 children).
- Activity transitions: real slide/fade/scale anims restored
  (dr_slide/back/low/high XMLs), gated by the switch — OFF uses
  dr_none instant. Outgoing fades over opaque window background.
- Press scale on every tappable; switch thumb/track keep Material
  animation with accent track.
- All animators cancel before restart; no layout/insets loops, no
  per-frame allocations in adapters (ripple created once per view).

## Verification

- Pre-build: smali_verify_check 0 issues on edited files (it caught a
  register overwrite in animatePageEntrance during development —
  fixed); invoke_target_check 0 missing.
- Post-build checker/invoke results, badging and signing are recorded
  in the build log / handoff. Not device tested yet.

## Device test

Toggle Animations & effects on/off in Appearance; tab switches,
chips/segments, sheets, grid press/scroll, accent change (shadows +
ripples recolor), dark/AMOLED, Low/Medium/High, no ghost/freeze.

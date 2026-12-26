# Fix169 — Top Band Fix (v0.9.119)

Base: Fix168. UI only. Logic, saved settings, rates, engine,
service and permission code untouched. GitHub not pushed.

## Probable bugs listed before building
1. The band is the Fix168 opaque `dr_header_top_cover`
   rectangle: full width, 42dp, straight bottom edge across
   the screen, with the header card shadow falling on it.
   Recolouring would keep the edge; the view itself must go.
2. Removing it naively brings back the Fix168 bug: rows
   peeking above the header and around its rounded top
   corners while scrolling (pager top margin is 0 on
   App List, rows scroll under the floating header).
3. A gradient in the raw `drWindow` colour would mismatch
   the page background under custom/preset accents, because
   retintActivity maps surface colours after inflation;
   the fade colour must go through the same accent mapping.
4. Gradient to plain transparent black would fringe dark in
   Light theme; the transparent stop must keep the page
   colour's RGB with alpha 0.
5. Transparent status bar without a window background would
   show the theme window colour behind the clock instead of
   the page background (sub-decor pads the root below the
   status bar, so the root background does not cover it).
6. Status icon light/dark must follow the applied palette
   (effectiveDark via isNight), including AMOLED, not the
   phone night config.
7. Header clearance must keep using the real status-bar
   inset (DravionInsets), never a hardcoded height, and the
   Fix168 empty-header-box behaviour must not regress.
8. Smali register merges in the edited onContent method
   (window register must survive for the decor code below).

## Root cause
Fix168 added an opaque full-width cover strip behind the
header top to stop rows peeking around the rounded corners.
Its straight bottom edge cut across the scrolling rows and
the header shadow fell on it, reading as a rectangular band
with a shadow just below the status bar (user screenshot).

## Changes
- `res/layout/activity_tab.xml`: `dr_header_top_cover`
  removed entirely. New `dr_top_fade` view in its place
  (before the header, translationZ 9dp above tiles, below
  the header): 84dp tall, no XML background, elevation 0,
  not clickable.
- `DravionUi.onContent`: status bar colour set transparent;
  window background set to the exact page background
  (`drWindow` resolved, then accent-mapped with
  `DravionAccent.mapColor` exactly as retint maps surfaces),
  so the page colour continues behind the clock/icons.
  Contrast enforcement stays off. Existing isNight icon
  flags kept: dark icons in Light, light in Dark/AMOLED.
  The fade view is painted with a vertical GradientDrawable
  of that same colour: opaque at 0 and at 50% (42dp, the
  header corner zone: 6dp margin + 36dp radius, so rows
  never show above/around the top corners), transparent
  (same RGB, alpha 0) at 100% (84dp), so rows dissolve
  softly with no solid bar, hard edge or shadow. Elevation
  forced 0 in code as well. Activities without the fade
  view skip it safely.
- Header clearance unchanged: DravionInsets pads the root
  by the real status-bar inset; nothing hardcoded.
- Checker strengthened: `header_box_issues` now fails if
  the opaque cover is present, if dr_top_fade is missing /
  after the header / carries XML background or elevation,
  or if onContent lacks the gradient + window background.
  It fails Fix168 at exactly those sites and passes Fix169.
- Version 0.9.119. Diff vs Fix168: activity_tab.xml,
  DravionUi.smali (onContent only), apktool.yml version,
  CHANGELOG, this report.

## Actually tested (static/build only, phone unproven)
- smali checker: FAIL Fix168 (4 new Fix169 issues + 1
  pre-existing TabActivity flag), FAIL Fix143/Fix160 (known
  sites), PASS Fix169 UI scope 100 files / 761 methods / 0;
  full tree 146 files / 1051 methods with only the same
  pre-existing TabActivity flag Fix168 also has.
- invoke checker: FAIL Fix131 exact setInterpolator site,
  PASS Fix169 source + re-decoded APK, 0 missing / 0 access.
- apktool rebuild, zipalign, testkey signing v1+v2+v3
  (v4 off, min-sdk 21 verify), aapt package/version/
  min/target, no INTERNET permission.
- Re-decoded APK grepped for dr_top_fade, GradientDrawable
  setColors, transparent status bar, and absence of
  dr_header_top_cover.

## Phone test (pending, decides)
1. App List top: no rectangular band/shadow behind the
   header below the status bar, expanded and collapsed,
   grid and list.
2. Scroll slowly: rows fade softly behind the header top,
   never showing above or around the rounded top corners;
   no hard edge crossing the rows.
3. Status bar: page colour behind clock/icons, dark icons
   in Light, light icons in Dark and AMOLED; header card
   clear of the clock.
4. Settings -> back to App List (top and scrolled): header
   card still matches its contents (Fix168), no band.
5. Preset + custom + Dynamic accent screenshots in
   Light/Dark/AMOLED: fade colour matches the page exactly.

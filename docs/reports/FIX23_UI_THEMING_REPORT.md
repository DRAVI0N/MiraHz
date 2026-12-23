# Fix 23 — UI theming bugs (from 2026-12-22 screen recording)

Builds on Fix22 W17. Package, version (0.5.6 / 2147483647), minSdk 30,
targetSdk 34 and testkey signing (v1+v2+v3, v4 off) are unchanged.
No refresh-engine, Shizuku, UsageStats or filtering logic was touched.

## 1. Category cards showed a solid green rectangle instead of an icon

Root cause, two parts:

- `res/layout/category_grid_item.xml` set `android:tint="?attr/colorPrimary"`
  on the category `ImageView`. ImageView tint is SRC_IN, so the whole
  artwork became one solid colorPrimary shape.
- The artwork itself (`ic_*_big.xml`) is a 600x300 detail-header banner
  with the icon on the right third. In the 38dp square card ImageView it
  shrank to a thin 38x19 strip — the rectangle in the recording.

Fix:

- Removed the tint; icon view enlarged 38dp -> 46dp.
- Added card-sized crops `res/drawable/ic_{games,audio,maps,productivity,
  social,video,others}_card.xml`: same vector paths, group-translated so
  the icon fills a 270x300 viewport, banner background rect dropped.
  New public IDs 0x7f0800b5..0x7f0800bb in `res/values/public.xml`.
- `smali/b3/b.smali` (GridCategoriesAdapter.getView) maps the model's
  `*_big` drawable ID to the matching `*_card` ID via sparse-switch.
  Gallery/News (JPG artwork) keep their original drawable; removing the
  tint also fixes them if they are ever shown.
- Detail headers still use the original `*_big` banners unchanged.

## 2. Bottom-nav selected pill: icon + label invisible in dark mode

Root cause: the selected pill background was `?attr/drLime` (pale lime in
light AND dark), while `DravionMainUi.styleNav` colored the selected
icon/label with `android:colorPrimary` (0x1010433) — dark olive in light
mode (visible) but pale lime in dark/AMOLED (pale-on-pale, invisible).

Fix: use the contrasting Material pair in every theme.

- `res/drawable/dr_lime_pill_bg.xml`: solid `?attr/colorPrimary`.
- `DravionMainUi.styleNav`: selected foreground resolves the
  `colorOnPrimary` attribute by name instead of android:colorPrimary.
- `res/layout/activity_tab.xml`: nav label initial textColor
  `?attr/colorOnPrimary`.

Result: light = dark-olive pill, white icon/label (matches the selected
segment/chip/Shizuku button); dark/AMOLED = pale pill, dark icon/label;
dynamic colors use the system accent primary/onPrimary pair.

## 3. Appearance sheet / option dialogs transparent, text overlapping

Root causes:

- The Material bottom-sheet enter animation
  (`mtrl_bottom_sheet_slide_in`) fades alpha 0->1 while sliding only 20%,
  so sheet text overlapped the Settings content behind it while opening.
  `DrAlertDialogTheme` used the same animation for option dialogs.
- `res/drawable/dravion_popup_sheet.xml` (window background set by
  `DravionUi.showBottomDialog`) was hardcoded `#FF292B27` dark gray in
  every theme.
- `res/values-night/styles.xml` `Theme.SmartHertz` was missing
  `alertDialogTheme`, `bottomSheetDialogTheme`, textColorPrimary/Secondary,
  colorControlNormal/Activated, colorAccent and fontFamily that the light
  theme defines, so dark dialogs fell back to default Material gray with
  low-contrast text/radios.

Fix:

- New `res/anim/dr_sheet_slide_in.xml` / `dr_sheet_slide_out.xml`:
  slide-only, no alpha. New styles `Animation.Dravion.BottomSheetDialog`,
  `ThemeOverlay.Dravion.BottomSheetDialog`, `Widget.Dravion.BottomSheet`
  (background/backgroundTint `?attr/drCard`) in `res/values/styles.xml`;
  wired via `bottomSheetDialogTheme` in light and night themes.
- `dravion_popup_sheet.xml`: solid `?attr/drCard` (opaque, themed in
  light/dark/AMOLED/dynamic), same 28dp top corners.
- `DrAlertDialogTheme`: slide animation, `colorSurface`/`colorBackground`
  `?attr/drCard`, textColorPrimary `?attr/colorOnSurface`, secondary/hint
  and colorControlNormal `?attr/drMuted`, colorControlActivated
  `?attr/colorPrimary` (selected radio).
- Night theme: added the missing dialog/sheet themes and text/control
  colors listed above.

This covers the Appearance sheet, Permissions sheet, app refresh-rate
dialog, Settings option dialogs and language dialog (all go through
BottomSheetDialog or `showBottomDialog`).

## 4. Screen-transition ghosting (both screens' text visible)

Root causes:

- Activity transitions (`dr_slide_*`, `dr_back_*`, `dr_high_*`) were
  crossfades: alpha 0->1 in / 1->0 out with only a 6-18% shift, so both
  activities' text overlapped for ~300ms.
- Fragment roots were transparent
  (`fragment_categories.xml`, `applications_list_fragment.xml`), and the
  ViewPager / Settings / Permissions containers had no background.
- `DravionMainUi.animatePageEntrance` faded the pager in from alpha
  0.6 (medium) / 0.35 (high); `transformPages` faded off-center pages to
  alpha 0.6 / 0.4.

Fix:

- Transition anims rewritten as opaque slides (incoming 100%p -> 0,
  outgoing parallax -20%p; back: incoming -20%p, outgoing 100%p; high
  keeps a slight scale). No alpha. `dr_low_*` left as the subtle 80ms
  fade, since Low is the user's minimal-animation choice.
- Opaque `?android:attr/colorBackground` backgrounds on both fragment
  roots, the ViewPager, and the Settings/Permissions page containers in
  `activity_tab.xml`. colorBackground follows light/dark/AMOLED/dynamic
  overlays, so AMOLED stays pure black.
- `animatePageEntrance`: initial alpha 1.0 (translation kept for High).
- `transformPages`: minimum page alpha raised (medium 0.6->0.85,
  high 0.4->0.7) with gentler fade slopes.

## 5. Productivity category list row ghosting

Investigated: rows use `application_list_item.xml` with opaque
`dr_tile_bg`; the visible duplication in the recording is the category
detail activity crossfading over Categories (bug 4) plus fast scrolling.
Fixed by the opaque-slide transition; additionally the detail ListView
and Categories GridView now have opaque `colorBackground` background and
`cacheColorHint` to avoid scroll-cache ghosting. No item-animator exists
in this ListView code path.

## 6. Related theming consistency (same code paths)

- Switch checked thumb was `?attr/drLime` on a `?attr/colorPrimary`
  track — pale-on-pale in dark/AMOLED (thumb invisible when on).
  `dr_switch_thumb.xml` checked thumb is now `?attr/colorOnPrimary`.
- Checked and left as-is (already contrasting pairs): segmented controls
  and filter chips (colorPrimary/colorOnPrimary), header logo, FAB,
  sage-circle icons (drSage + colorPrimary), rate pills, Granted buttons.

Deliberately not changed: rate-pill "AUTO" light pill in dark mode and
the category detail header banner tint — both readable and appear to be
intentional design.

## Device test steps

1. Install over the W17 build (same testkey signature; no uninstall
   needed). 
2. Categories in light, dark and AMOLED: each card shows its icon
   (controller, headphones, pin, checklist, people, play, hexagon),
   not a rectangle. Open a category: header banner unchanged.
3. Bottom dock in light/dark/AMOLED/dynamic: selected tab icon + label
   clearly visible on the pill on all four tabs.
4. Settings -> Appearance: sheet slides up opaque, no Settings text
   showing through; same for app refresh-rate dialog, Settings option
   dialogs (refresh method, battery threshold) and language dialog.
   Radio selected/unselected states readable in dark mode.
5. Switch tabs and open/close a category at Medium and High animation:
   screens slide without both titles/text overlapping. Scroll the
   Productivity list fast: no duplicated row ghosts.
6. Toggle AMOLED/Dynamic in Appearance: switch thumb visible when on;
   AMOLED background remains pure black.

## Verification state

- Apktool 2.10.0 build succeeds; zipalign + apksigner testkey
  v1+v2+v3 (v4 off) verify passes; aapt2 badging unchanged
  (com.mod.smarthertz, 0.5.6, minSdk 30, targetSdk 34).
- Card icon vectors rendered off-device from the same path data to
  confirm the crop frames each icon.
- Not device-tested: visual confirmation on the phone is still needed,
  especially sheet slide feel and dynamic-color mode.

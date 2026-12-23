# Fix26 — Custom color picker + pill/button colors follow accent

Base: Fix25 source (`com.rrs.dravion`, targetSdk 37, minSdk 30).
versionName 0.5.7 → 0.5.8 (versionCode unchanged), AOSP testkey
v1+v2+v3, v4 off. Installs over Fix25.

## 1. Pill / button colors not changing (AUTO pills, Granted buttons)

Root cause: `DravionPillStyler` hardcoded the old lime palette —
AUTO pill `#E6E9E1`/`#5A6252`, 60Hz `#F8E9BF`, 90Hz `#CFE8B2`,
120Hz `#4F6430`, Granted button `#DDE8CE` bg / `#3E5025` text,
Grant button `#4F6430`/white. None of these read the theme, so the
Orange accent (screenshots) left every AUTO pill off-white and every
"✓ Granted" button pale lime. `DravionPermissionsUi` (Shizuku block
button) also resolved `android:colorPrimary` by raw attr id, which
bypasses the app accent overlay.

Fix:
- New `DravionAccent` central resolver: `primary()`, `onPrimary()`,
  `container()` (drSage), `pale()` (drLime), `variant()` resolve the
  theme attrs (preset overlay or Dynamic Colors) or, for a custom
  color, derive them at runtime (below).
- `DravionPillStyler` rewritten on top of it, keeping the rate-tier
  intensity order: AUTO = accent container + accent-dark/pastel
  text, ≤60Hz = pale, <120Hz = primary/container mid blend with
  luminance-picked text, ≥120Hz = primary + onPrimary. Granted =
  container + accent text; Grant/Allow = primary + onPrimary.
  Covers app grid/list AUTO+rate pills (`styleRateTextView`),
  rate chips (`styleRateChip`), and all Permissions
  Granted/Grant buttons (`stylePermissionButton`, sheet + page).
- `DravionPermissionsUi` now resolves `colorPrimary` by name.
- Sweep: layouts/drawables in the app UI already use
  `?attr/colorPrimary`/`drSage`/`drLime` (dock pill, logo circle,
  segments, switches, filter button, chips, FAB); no other
  hardcoded lime button/pill colors found in `res/layout/dravion_*`,
  `res/drawable/dr_*` (except preset accent circles themselves and
  the launcher icon artwork, intentionally fixed).

## 2. Custom / dynamic color picker

- Appearance → Accent color row gains a 7th circle (rainbow sweep
  gradient, "+") after the six presets; circles shrunk 44→40dp so
  the row fits. When a custom color is selected the circle fills
  with the picked color, gets a ring + ✓, and check color is
  luminance-picked.
- Tapping it opens `DravionColorPicker` in the app's bottom-sheet
  dialog style: live preview (raw swatch + AUTO pill + Button in
  the derived applied colors), hue spectrum bar (rainbow gradient
  SeekBar 0–360°), saturation bar (white→hue gradient), brightness
  bar (black→color gradient), hex field (`#RRGGBB`, editable, stays
  in sync), Cancel / Apply. No external libraries.
- Persistence: `dr_accent=custom` + `dr_accent_custom` (int) in the
  existing `dravion_ui` prefs; survives restart. Picking/applying a
  custom color turns Dynamic Colors off and recreates, exactly like
  presets. Turning Dynamic on overrides the custom color until it
  is turned off again, then the custom color returns.
- Derivation (`DravionAccent.derive`): light mode forces saturation
  ≥0.5 (unless near-gray) and value 0.38–0.72; dark/AMOLED forces
  pastel (saturation 0.30–0.65, value 0.78–0.95) like the preset
  dark overlays. onPrimary is black/white by contrast crossover
  (luminance ≈0.18). Container = primary blended into white (light)
  or near-black (dark); pale = lighter blend; variant = darkened.
- Propagation: static theme overlays cannot hold an arbitrary
  color, so `ThemeOverlay.Dravion.Accent.Custom` supplies the lime
  palette as a base and `DravionAccent` retints inflated views
  whose colors match that base: backgrounds (GradientDrawable /
  selector / layer / inset), text colors (state-aware), image
  tints, MaterialButton/Chip/FAB tints, Switch thumb/track,
  CompoundButton (radio/checkbox) tints, progress tints. Hooks:
  `DravionUi.onContent` (activities), `showBottomDialog` (option
  sheets/dialogs), Appearance + Permissions sheets, plus a
  throttled (400ms) global-layout listener per window so
  later-inflated pages/list items get retinted. `DravionUi.colorAttr`
  also returns derived colors for accent attrs when custom is
  active (dock icon/label, Shizuku block). Accent preset circles
  are explicitly skipped so they keep their own colors.
  `DravionUi.signature` now includes accent + custom color, so
  `ensureFresh` recreates stale activities.
- Surfaces that follow custom color: dock pill + icon/label, logo
  circle, segments, chips, switches, radio buttons, FAB, buttons
  (incl. Granted/Grant), AUTO/rate pills, filter button, sheet/
  dialog accents and buttons, Appearance controls.
- Known limits: vector-drawable path fills (category artwork,
  in-app logo glyph, launcher icon) and drawable stroke colors
  (e.g. hex field underline, pill outlines) do not follow custom
  color; they are neutral/intentional artwork. Presets and Dynamic
  behave exactly as before (retint is a no-op unless custom).

## Files changed

- New: `smali/com/mod/smarthertz/ui/DravionAccent.smali`,
  `DravionAccent$RetintListener.smali`, `DravionColorPicker.smali`,
  `res/drawable/dr_accent_custom.xml`,
  `FIX26_COLOR_PICKER_PILLS_REPORT.md`
- `DravionPillStyler.smali` (rewritten), `DravionUi.smali`
  (colorAttr intercept, onContent/showBottomDialog retint hooks,
  signature), `DravionAppearanceSheet.smali` (custom circle bind/
  click/selection, sheet retint), `DravionPermissionsSheet.smali`
  (sheet retint), `DravionPermissionsUi.smali` (colorPrimary by name)
- `res/layout/dravion_appearance.xml` (custom circle, 40dp circles),
  `res/values/styles.xml` + `values-night/styles.xml`
  (Accent.Custom overlay = lime base), `res/values/strings.xml`
  (dr_custom_color, dr_apply), `res/values/ids.xml`,
  `res/values/public.xml` (appended IDs)
- `apktool.yml`, `apktool.json` (versionName 0.5.8), `CHANGELOG.md`

## Device test checklist (not device-verified here)

1. Install over Fix25; App info shows 0.5.8, data kept.
2. Orange preset, dark: AUTO pills orange-tinted with orange text;
   Permissions page all "✓ Granted" buttons orange-tinted (not pale
   lime); Grant buttons solid orange. Repeat light + AMOLED.
3. Each preset + Dynamic Colors: pills/buttons/dock/segments/
   switches follow; 60/90/120Hz pills show tier intensity.
4. Appearance: tap rainbow circle → picker opens; drag hue/
   saturation/brightness, preview pill/button update; type a hex
   (e.g. #FF5722) and confirm sliders/preview follow; Cancel leaves
   accent unchanged.
5. Apply a custom color: UI recreates with custom accent everywhere
   (dock, logo, segments, switches, AUTO pills, Permissions
   Granted buttons, sheets); custom circle shows picked color +
   ring + ✓; restart app — custom color persists.
6. Try a very light (yellow/white-ish) and very dark custom color
   in light and dark/AMOLED: text on primary surfaces stays
   readable (black/white auto-picked).
7. Dynamic Colors on → overrides custom; off → custom returns.
   Picking a preset after custom works normally.
8. Scroll App List fast with custom color: newly bound tiles' pills
   are custom-tinted, no visible lag/stutter from retinting.

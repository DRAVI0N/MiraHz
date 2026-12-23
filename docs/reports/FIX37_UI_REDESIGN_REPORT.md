# Fix37 — Thor-style UI redesign (v0.7.0)

Visual redesign only, inspired by the Thor app screen recording the user
shared. No Thor name, logo, assets, or text copied. No functional changes.

## Design decisions

- **Palette (light):** warm cream background `#F3F5EC`, pale sage cards
  `#E7EDDB`, near-white inner surface `#FCFDFA`, cream dock `#E9EBE0`,
  green-tinted near-black text `#171C11`, muted grey-green `#5F6656`,
  hairline outline `#C4CCB6`. Default primary stays olive `#4F6430`
  (variant `#3E5025`, sage container `#DDE8CE`, pale lime `#C6E89B`) —
  these exact values are the custom-colour retint keys in
  `DravionAccent.mapColor`, so they were deliberately not changed.
- **Palette (dark):** deep green-black background `#10130D`, olive-tinted
  cards `#1B2016`, inner `#232A1D`, dock `#171C13`, text `#E9EFE0`.
  AMOLED overlay unchanged (black + olive accents).
- **Accents:** surfaces stay neutral Thor cream/sage for every accent;
  preset/custom/Dynamic still drive primary/container/pills/dock-selected/
  category icons, so pink/purple/teal themes look intentional on the same
  surfaces. (Tinting cards per-accent was rejected: custom-colour retint
  cannot recolour the card surface, which would make custom themes
  inconsistent with presets.)
- **Header:** smaller logo mark (46→38dp), bigger page title (30→32sp),
  JetBrains Mono uppercase micro-subtitle now on every page:
  App List "REFRESH CONTROL", Categories "REFRESH PROFILES",
  Permissions "ACCESS SETUP", Settings "DRAVION CONFIGURATION".
- **Search:** pale filled pill (`drCard`) with hairline outline, replacing
  the transparent outlined pill.
- **Chips/segments:** selected = solid primary pill with onPrimary text;
  unselected = transparent outline pill (Thor style). Applies to
  ALL/SYSTEM/SIDELOADED chips, view segment, and Appearance segments.
- **App grid:** tile radius 22→26dp, icon 44→46dp, app name in JetBrains
  Mono, grid spacing 9→10dp, side padding 14→16dp. AUTO/Hz pills unchanged.
- **Categories:** card radius 26→30dp, "REFRESH RATE" micro-label in
  JetBrains Mono with letter spacing, grid padding 16→18dp, spacing
  12→14dp. Category icons (Fix33) unchanged.
- **Settings/Permissions:** existing grouped pale cards, icon circles,
  chevrons, Active Engine card with solid primary Shizuku pill kept;
  footer now mono-label "DRAVION CONFIGURATION • v0.7.0".
- **Dock:** floating pill refined (height 68→64dp, radius 34→36dp);
  selected solid primary with icon+label, inactive muted icons (existing
  mechanism kept).
- **Sheets/dialogs:** corner radius 28→32dp.
- **Insets:** Fix36 one-shot status-bar clearance untouched; no new
  listeners, no requestApplyInsets, no loops.

## Files changed (diff vs fix36)

- `res/values/colors.xml`, `res/values-night/colors.xml`,
  `res/values-night/styles.xml` (dark dr* alignment), `res/values/styles.xml`
  (page title size), `res/values/strings.xml` (3 subtitle strings, footer).
- Drawables: `dr_search_bg`, `dr_segment_bg`, `dr_tile_bg`, `dr_card_bg`,
  `dr_card_inner_bg`, `dr_dock_bg`, `dr_bottom_sheet_bg`, `dr_dialog_bg`.
- Layouts: `activity_tab`, `dravion_app_tile`, `category_grid_item`,
  `fragment_categories`, `dravion_settings`.
- Smali (minimal): `DravionMainUi` (per-page subtitle; checker caught a
  v2=GONE register-merge conflict during development, fixed),
  `DravionAppList` (grid spacing/padding constants),
  `DravionSettingsUi` (footer fallback string).
- `apktool.yml`/`apktool.json` versionName 0.6.8 → 0.7.0.

## Verification

- `tools/smali_verify_check.py`: 0 issues — edited files, all 54 Dravion*
  files / 355 methods in fix37 source, and the same set re-decoded from
  the shipped APK.
- Apktool 2.10.0 clean build, zipalign `-p` check OK, testkey
  v1+v2+v3 on / v4 off (`--min-sdk-version 21`: v1/v2/v3 true, v4 false;
  default minSdk-30 verify v3 true), cert DN `CN=Android…`.
- Badging: `com.rrs.dravion`, versionCode 2147483647, versionName 0.7.0,
  sdkVersion 30, targetSdkVersion 37, compileSdk 37.
- Preview mockup rendered off-device (PIL, bundled fonts):
  `output/Dravion_Fix37_UI_preview_mockup.png` — App List / Categories /
  Settings in light olive + App List dark purple accent. Mockup, not a
  device screenshot; category glyphs and dock icons are simplified.

## Device-test checklist

Install over v0.6.8 (App info 0.7.0, data kept): all four tabs light
(olive default closest to Thor), dark, AMOLED; each accent preset +
custom colour + Dynamic (surfaces neutral, primary/pills/dock/icons
recolour); header clears status bar on cold start / theme switch /
accent change / rotate / resume; subtitle per page; chips outline vs
selected solid; search pill; dock selected pill; Appearance/rate-picker
sheets; picker choose rate; Shizuku refresh switching; UI responsive
throughout (no freeze).

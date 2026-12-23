# Fix64 — Category Refresh sheet UI unify, v0.9.15

User: 2nd photo (Social Refresh mode, plain rows, big radio) should look
like 1st photo (per-app picker, rounded option cards, small check, Cancel).

## What changed
- `m3/c.k0` option rows restyled as picker cards: `dr_card_inner_bg`
  rounded background, 56dp height, 16dp side padding, 8dp bottom
  margin, label left 16sp explicit `colorOnBackground`, small
  filled/hollow check right (new `dr_radio_check` selector,
  accent `colorControlActivated` / grey ring). RadioGroup, ids,
  order, values, checked logic unchanged (60/120, Category-off
  0x7fffffff, Auto 0, listener/save/dismiss untouched).
- `sheet_config.xml`: title bold 20sp themed colour aligned with
  cards; Cancel row added (bold, accent, end gravity, 14dp
  padding) wired in `m3/c.E()` via new `m3/a` listener ->
  sheet `j0()` dismiss only, no save. ScrollView/clip-false/
  fading/shadow room kept, scrolls on small screens.
- `m3/c.L()`: `DravionMotion.applyDialog` added (ripple/haptic
  like picker) after dim/retint.
- Other sheets audited: per-app picker (reference), Appearance,
  Permissions already card style; no change needed.
- Package stays `com.rrs.dravion`, versionCode 2147483647,
  minSdk 30, targetSdk 37, testkey v1+v2+v3 / v4 off.

## Verification (static)
- smali_verify_check edited files + re-decoded APK: 0 issues.
- invoke_target_check source + re-decoded: 0 missing.
- Apktool build, zipalign, apksigner, badging: see build log.
- Not tested on phone: card/check look, Cancel tap, ripple/haptic,
  small-screen scroll, dark/AMOLED, custom accent check colour.

## Addendum: Dark & AMOLED + sheet ghost (user video)
- Root cause: AppCompatDelegate.setDefaultNightMode was shrunk out;
  DayNight delegate stayed follow-system, overriding manual night
  config, so Dark/AMOLED did nothing on a light system (and Light
  would fail on a dark system).
- Fix: forced `ThemeOverlay.Dravion.Dark` / `.Light` overlays in
  values (night/light palettes, status/nav, text, surfaces) applied
  in `DravionUi.applyOverlays` by saved `dr_theme`; System = no
  overlay (follows system). Dark accent overlays
  `ThemeOverlay.Dravion.AccentDark.*` (night values) applied when
  effectiveDark. Order (round2, verifier): Dark/Light -> Dynamic -> AMOLED (pure
  black, only effectiveDark) -> Accent/AccentDark. Dynamic applied
  after manual Dark/Light so it is not overwritten by them. AMOLED switch
  already enabled only when effectiveDark (verified).
- Ghost: Appearance `dismissAndRecreate` zeroed dialog window
  animations before dismiss, so sheet exit no longer overlaps
  activity recreate (duplicate ghost text). Sheet enter remains
  opaque BottomSheet behavior slide, window animation None.
- Phone test: Dark on light system, Light on dark system, System
  both, AMOLED on/off in Dark, Dynamic on/off, all pages/sheets,
  status/nav icons, sheet open/close no ghost.

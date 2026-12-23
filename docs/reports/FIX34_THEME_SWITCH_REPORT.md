# Fix34 — Theme-mode switch refresh, version 0.6.6

## Report
Switching dark -> light left bind-time accent surfaces (category icon
glyph/container, Auto pills) in the stale night-lime palette while
attr-inflated surfaces (background, cards, logo circle, dock pill)
updated correctly. Changing the accent color forced a refresh.

## Root cause
`DravionAccent.ensurePalette()` caches resolved palette colors in
static fields keyed by prefs state
(`accent|dynamic|effectiveDark|amoled|rawCustom`), but the colors
themselves are resolved from the *resolving context's theme*
(`DravionUi.colorAttr` -> `theme.resolveAttribute`). Theme/accent
changes write the new pref first, then `dismissAndRecreate()`. A
rebind in the old activity after the pref write (sheet dismiss /
layout pass) therefore computes the palette with the NEW key
(e.g. `purple|false|...`) but resolves colors from the OLD activity
theme (night + lime base: container `#1B2815`, glyph `#B9D693` —
exactly the screenshot colors). The recreated activity's binds then
hit that poisoned cache entry. Changing the accent changes the key,
forcing a recompute against the then-current theme, which is why it
appeared to fix itself.

Contributing gap: `DravionUi.signature()` (ensureFresh recreate
check) contained the theme *string* but not the effective dark
state, so in System mode a system dark toggle did not change the
signature.

Evidence in smali (fix33):
- `DravionAppearanceSheet.handleSegment`: `putString(dr_theme)` +
  `apply()`, then `dismissAndRecreate()`. AMOLED/Dynamic toggles and
  `handleAccent` follow the same write-then-recreate pattern.
- `DravionAccent.ensurePalette`: key from prefs, colors from
  `colorAttr(p0, ...)` theme resolution, static `paletteKey` cache
  surviving activity recreation.
- Category icons (`b3/b.getView` -> `tintCategoryIcon`) and pills
  (`DravionPillStyler`) read the cached palette at bind time;
  logo/dock/cards are attr-inflated, hence the split-brain screenshot.

## Fix
1. `DravionAccent.invalidatePalette()` (new): clears `paletteKey`.
2. `DravionUi.applyBeforeCreate()`: calls `invalidatePalette()`
   after `applyOverlays()`. Every activity (Tab, Settings,
   Permissions, CategoryDetail, Tutorial) runs applyBeforeCreate, so
   no palette computed under a previous activity's theme can be
   reused; first bind recomputes against the new overlays + night
   configuration.
3. `ensurePalette()` cache key now appends the resolving context's
   actual configuration night flag
   (`configuration.uiMode & 0x30 == 0x20`), so a bind in the old
   activity after a pref write caches under a different key than
   binds in the recreated activity.
4. `DravionUi.signature()` now includes `effectiveDark`, so
   System-mode system dark toggles change the signature and
   `ensureFresh()` recreates on resume (activities declare no
   `configChanges`, so the system also recreates on uiMode change).

No other behavior changed. Accent presets/custom/Dynamic, picker,
category icons, retint, Shizuku and the com.rrs.dravion namespace
are untouched.

## Files changed
- `smali/com/rrs/dravion/ui/DravionAccent.smali` (invalidatePalette,
  cache-key config-night flag)
- `smali/com/rrs/dravion/ui/DravionUi.smali` (invalidate call in
  applyBeforeCreate, effectiveDark in signature)
- `apktool.yml`, `apktool.json` (versionName 0.6.5 -> 0.6.6)
- `CHANGELOG.md`, this report

## Verification
- `tools/smali_verify_check.py`: 0 issues on edited smali and on
  smali re-decoded from the shipped APK.
- Apktool build, zipalign `-p` check, apksigner testkey
  v1+v2+v3 on / v4 off, aapt2 badging
  com.rrs.dravion 0.6.6 targetSdk 37.

## Device-test checklist
- Install over v0.6.5 (App info 0.6.6, data kept).
- Dark + Purple -> switch to Light: category icons, Auto pills,
  logo, dock all purple-light immediately, no accent change needed
  (exact screenshot scenario). Light -> Dark likewise.
- Custom color: dark<->light switch updates icons/pills/buttons.
- Dynamic Colors on: dark<->light switch updates all surfaces.
- AMOLED toggle on/off in dark; AMOLED pref on + switch to light
  and back.
- System theme mode: toggle system dark mode with app foreground
  and backgrounded; surfaces update on return.
- Surfaces: Categories, App List pills, Permissions Granted
  buttons, Settings segments/switches, Appearance sheet.
- Regression: picker opens, Shizuku refresh switching, custom
  colour pick/apply/restart.

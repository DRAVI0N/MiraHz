# Fix33 — Category icons match theme/accent colors (v0.6.5)

## Request
Categories screen (dark, teal/mint custom accent): category card icons
(Games/Audio/Maps/Productivity/Social/Video/Others) stayed pale lime on
dark-olive artwork while the logo circle and Auto pills were teal.

## Root cause
Card/header icons are vector drawables whose paths use
`?attr/colorPrimary` / `?attr/colorSurface`. Preset accents and Dynamic
Colors tint them through the theme overlay, but a CUSTOM accent cannot:
the Fix26 runtime retint walk cannot recolor vector path fills
(documented limit), and the custom overlay base palette is lime — so
icons stayed lime under any custom color. The layered alpha halos also
read as a dark square blob at card size.

## Fix
- All 14 vectors (`ic_*_card`, `ic_*_big`) converted to monochrome
  glyphs: `colorSurface` cutout paths merged into their glyph path with
  `fillType="evenOdd"` (controller D-pad/buttons, pin center, sheet
  lines, film-strip bars are real holes; Social plus/minus become glyph
  marks; Others outer/middle hexagon becomes an alpha ring). Big
  artwork's full-canvas `colorSurface` background rect removed so the
  header background shows through. No `colorSurface` paths remain.
- New `DravionAccent.tintCategoryIcon(Context, ImageView, boolean)`:
  vector drawables get `setImageTintList(primary)` + `SRC_IN`, so every
  path recolors to the resolved accent primary (preset attr, Dynamic
  attr, or derived custom palette) with alpha layers preserved.
  Card icons (`container=true`) also get a rounded-rect background in
  the accent container color + 7dp padding, matching the Auto pills /
  logo circle language (container bg, primary glyph). Header icons are
  tint-only. Non-vector artwork (Gallery/News JPGs) is explicitly
  untinted and unboxed, and recycled card views have tint/background/
  padding cleared on rebind to a JPG category.
- Call sites: category grid adapter `b3/b.getView` (every bind, so
  recycling and accent-change recreate are correct) and
  `CategoryDetailActivity.onCreate` header. Retint walk coordination:
  it only maps known base-lime colors; the bind-time primary/container
  colors are already the custom palette, so it leaves them unchanged.
- Off-device preview rendered from the vector paths in teal-custom-dark,
  orange-dark and lime-light: glyphs and cutouts legible in all three
  (`output/Dravion_Fix33_category_icons_preview.png`).

## Files changed
- `res/drawable/ic_{games,audio,maps,productivity,social,video,others}_{card,big}.xml`
- `smali/com/rrs/dravion/ui/DravionAccent.smali` (new helper)
- `smali/b3/b.smali`, `smali/com/rrs/dravion/views/CategoryDetailActivity.smali` (call sites)
- `apktool.yml`, `apktool.json` (0.6.4 -> 0.6.5), `CHANGELOG.md`, this report

## Verification
- `tools/smali_verify_check.py`: 0 issues on all Dravion* smali
  (54 files, 352 methods) and on re-decoded shipped APK. Two flags in
  CategoryDetailActivity.onCreate are a pre-existing checker false
  positive (invoke-direct/range constructor not modelled; present in
  Fix32, class loads on device).
- Apktool build, zipalign, apksigner testkey v1+v2+v3 on / v4 off,
  badging com.rrs.dravion 0.6.5 targetSdk 37. See build log.

## Device test
Install over v0.6.4: Categories with teal custom accent (icons teal on
teal container, matching Auto pills/logo); each preset; Dynamic;
light/dark/AMOLED; category detail headers; change accent while on
Categories (recreate rebinds); Gallery/News cards if present (JPG
untinted, no container box).

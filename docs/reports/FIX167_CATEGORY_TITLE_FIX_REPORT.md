# Fix167 — Category header title fix (v0.9.117)

## Request
Screenshot: Categories → Audio header title "Audio" is white on
the pale Light header card, unreadable; header artwork top-right
looks washed/clipped. Fix title + icon for ALL categories in
Light/Dark/AMOLED. Logic/settings untouched, UI only.

## Probable bugs checked first
- `values-night/styles.xml` `CollapsingToolbarTheme` hardcoded
  `@color/white` title/control colour + dark content scrim.
  The header card colour (`drCard`) comes from the runtime
  Light/Dark/AMOLED overlay, but this style resource resolves
  from the phone night configuration. System-night + app-Light
  therefore gave a white title on the pale Light card
  (contrast 1.2:1). This is the root cause.
- No explicit expanded/collapsed title appearance or colour in
  the layout or code: the title colour depended only on that
  style resource, and the accent retint walk cannot fix it
  (the collapsing title is drawn by CollapsingTextHelper, not
  a TextView child).
- Collapsed (scrolled) state had the same mismatch:
  `ToolbarStyle` in values-night used fixed `th_on_surface`
  text on the Light `drWindow` content scrim.
- AMOLED/Dark were fine by accident (white on near-black/dark
  card); any fix had to keep them readable, plus preset,
  custom and Dynamic accents (none of those overlays change
  `colorOnSurface`, verified in styles).
- Header artwork: 7 vector categories share one pattern —
  decorative circles at fillAlpha 0.10 / 0.16–0.18 bleeding to
  the viewport edge, glyph accent-tinted SRC_IN. On the pale
  card the decorative layer looked washed and hard-clipped.
  Gallery/News use fixed JPG artwork (no tint) — unchanged.
- Smali register safety for the programmatic belt: reuse only
  dead registers (v3/v4/v5); v6 holds the null used by the
  error-path `throw v6` and must not be overwritten. No wide
  values, no new branch joins.

## Root cause
Title colour came only from `CollapsingToolbarTheme`, whose
values-night variant hardcoded white (legacy from a dark
header). Header background is now the overlay-driven `drCard`
(pale in Light). When the phone night config and the app
theme disagree, white text lands on the pale card.

## Change (13 files vs Fix166, UI only)
- `res/values-night/styles.xml`: `CollapsingToolbarTheme`
  text/control colour `@color/white` → `?attr/colorOnSurface`,
  content scrim → `?attr/drWindow`. `ToolbarStyle` text/control
  fixed night colours → `?attr/colorOnBackground` /
  `?attr/drMuted` (background unchanged; also used by tab and
  settings toolbars, same safe direction).
- `res/values/styles.xml`: `CollapsingToolbarTheme` scrim
  `?colorPrimary` → `?attr/drWindow`; new
  `DrCategoryTitleExpanded` / `DrCategoryTitleCollapsed`
  styles, parents are the exact Material defaults
  (Expanded / ActionBar.Title, so size/font unchanged) with
  `android:textColor` = `?attr/colorOnSurface`.
- `res/layout/activity_category_detail.xml`: explicit
  `app:expandedTitleTextAppearance` +
  `app:collapsedTitleTextAppearance`; header artwork padding
  top 30→36dp, end 20→24dp, bottom 18→20dp.
- `CategoryDetailActivity.smali`: after `setTitle`, resolve
  `colorOnSurface` from the active theme overlay via
  `DravionUi.colorAttr` and call `setExpandedTitleColor` +
  `setCollapsedTitleTextColor`. One shared activity/layout,
  so all nine categories (Games, Audio, Gallery, Video,
  Social, News, Productivity, Others, Maps order in code)
  are covered.
- 7 vector header icons (`ic_*_big.xml`): decorative alpha
  0.10→0.16 and 0.16/0.18→0.24; glyph paths untouched.
- `apktool.yml` versionName 0.9.116 → 0.9.117, CHANGELOG
  entry. No old app names anywhere in the source (grep: 0).
- Checker: `tools/smali_verify_check.py` new
  `category_title_issues` rule (white in CollapsingToolbarTheme,
  missing title appearances, missing programmatic belt). It
  accepts both `?attr/colorOnSurface` (source) and
  `?colorOnSurface` (re-decoded APK).

## Contrast after fix (title on header card)
- Light: #171C11 on #E7EDDB = 14.48:1 (was white 1.2:1)
- Dark: #E9EFE0 on #232A1D = 12.59:1
- AMOLED: #EDEDED on #0C0C0C = 16.71:1

## Proof (static/build only, phone unproven)
- smali checker: FAIL fix143 (3 colour-wheel VerifyError sites
  at DravionColorWheel lines 73/188/190, 15 issues total with
  later rules), FAIL fix166 (8 category-title issues),
  PASS fix167 source (146 files, 1049 methods, 0 issues) and
  PASS re-decoded APK (146 files, 1049 methods, 0 issues).
- invoke checker: FAIL fix131 (exact
  `ValueAnimator.setInterpolator(TimeInterpolator)ValueAnimator`
  wrong descriptor), PASS fix167 source (2311 classes, 7886
  invokes, 0 missing, 0 access) and PASS re-decoded APK
  (7888 invokes, 0 missing, 0 access).
- apktool rebuild (one pre-existing warning: missing
  `unknown/.../app-metadata.properties`, same in Fix166),
  zipalign -c OK, apksigner testkey v1+v2+v3 true, v4 false,
  verify --min-sdk-version 21 OK.
- aapt: `com.rrs.dravion` versionCode 2147483647,
  versionName 0.9.117, minSdk 30, targetSdk 37, no INTERNET.
- Re-decoded APK contains the layout title appearances, both
  title-colour calls and `?colorOnSurface` in both style
  folders.

## Phone test
Install over current build (settings kept). Categories → open
Audio and 2–3 other categories (incl. Gallery/News): title
dark and readable in Light, light in Dark and AMOLED; scroll
the list so the header collapses — collapsed title also
readable; artwork not clipped at header edges. Repeat with
phone system dark mode ON + app Light (the original failing
combination), one preset accent, one custom colour, and
Dynamic colours. Screenshot each theme.

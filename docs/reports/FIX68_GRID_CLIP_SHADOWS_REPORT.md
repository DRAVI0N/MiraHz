# Fix68 - Grid clipping, dark tile shadows, dock fade, blank list (v0.9.19)

Base: Fix67 source (Dravion_Fix67_Dark_Shadows_Source.zip), package
com.rrs.dravion kept. Refresh-rate logic, Shizuku, Usage Access,
package and signing unchanged. NOT tested on a physical device.

## Root causes (file:line in Fix67 source)

1. Tiles over chips/search while scrolling.
   - res/layout/activity_tab.xml:31 dr_header was an EARLIER sibling
     than view_pager (line 268, fixed layout_marginTop 232dp), with
     zero elevation. DravionMotion.smali applyOne (~line 640) gives
     every tile elevation + translationZ (half). An elevated
     descendant paints above a non-elevated sibling and its shadow
     escapes pager/grid clipChildren=true (Fix67) -- clipChildren
     clips to parent bounds, it does not lower a child's Z below a
     sibling header. That is why repeating clipChildren could not fix it.
   - Runtime margin: DravionMainUi$1.smali onGlobalLayout and
     DravionMainUi$2.smali run() set pager/settings/permissions
     topMargin = measured header height, bottomMargin 102dp, via
     DravionMainUi.setPagerMargins (line ~1952). Header height changes
     per page: applyPage (line 599) sets searchRow/chipsScroll GONE on
     Categories/Settings/Permissions, visible on App List. After a
     page switch the margin was stale-small until the next global
     layout, so the grid viewport started above the chips bottom for
     frames (recording: tiles in the chips row, Settings segments
     over the search bar). Fixed 232dp in XML is only the pre-layout
     placeholder and is smaller than the real header with status-bar
     padding/font scaling.
   Fix: header + dock moved to LAST children of the CoordinatorLayout
   with translationZ 48dp (opaque dr_header_bg masks the grid at the
   chips bottom in light/dark/AMOLED; dock likewise above tiles).
   applyPage now also posts DravionMainUi$2 to re-sync margins to the
   measured header height after every visibility change.

2. Dark/AMOLED diamond/blob shadows between icons.
   DravionMotion.applyOne tile elevation 4/8/10dp + translationZ half,
   grid spacing only 10dp (DravionAppList install, ~line 1480):
   neighbouring shadows overlapped in the gaps; Fix67 dark tint made
   the overlap read as dark diamonds/blobs.
   Fix: forced-leaf tiles (applyLeaf, only TileAdapter) get elevation
   0 in effectiveDark (dark + AMOLED + system-dark); separation by
   drCard surface vs window. Light tiles capped 2/3/4dp and grid
   spacing 10->12dp so shadows stay inside the gap.

3. Hard/muddy edge above dock.
   Runtime bottomMargin was 102dp (dock top is 80dp from bottom:
   64 height + 16 margin) so tiles were cut 22dp above the dock,
   with a 32dp fading edge (DravionAppList ~line 1520) smearing them.
   Fix: bottomMargin 88dp, fading edge 16dp short/clean (App List,
   Categories, category detail), grid bottom padding 24dp kept so
   the last row scrolls fully above the dock.

4. App List briefly blank after Appearance change.
   DravionAppList install (~line 1574): spinner visibility gated on
   static sHasLoaded; after the first-ever load it stayed GONE, while
   the recreated instance's adapter is empty until the async load
   finishes -- blank grid, no spinner.
   Fix: spinner always VISIBLE at install; existing load-complete
   code hides it. Empty-state text unchanged.

Categories/Settings/Permissions checked: same header-on-top masking
and margin re-sync apply to pager (Categories) and the settings/
permissions pages; Categories/category-detail fade shortened to
16dp; Settings/Permissions ScrollViews keep clipChildren=true and
24dp bottom padding from Fix67.

## Changed files
- res/layout/activity_tab.xml (header/dock last + translationZ)
- res/layout/fragment_categories.xml, activity_category_detail.xml (fade 16dp)
- smali/com/rrs/dravion/ui/DravionMotion.smali (tile shadow dark-flat/light-cap)
- smali/com/rrs/dravion/ui/DravionMainUi.smali (applyPage margin re-post)
- smali/com/rrs/dravion/ui/DravionMainUi$1.smali, $2.smali (bottom 88dp)
- smali/com/rrs/dravion/ui/DravionAppList.smali (spacing 12, fade 16, spinner)
- apktool.yml/json (0.9.19), CHANGELOG.md, this report

## Verification (static only)
See output/fix68_build.log: smali_verify + invoke_target 0 on edited
and re-decoded shipped APK, XML well-formed, Apktool build, zipalign,
apksigner testkey v1+v2+v3 true / v4 false, badging
com.rrs.dravion 0.9.19/2147483647/min30/target37.

## Phone test list (not done here)
- Scroll App List fast top/middle/end in light, dark, AMOLED:
  tiles never over chips/search, clean short fade above dock,
  last row fully visible.
- Switch Settings -> App List and Categories -> App List: no frame
  with tiles in the chips row.
- Dark/AMOLED grid: no diamond/blob shadows; Light: soft shadow,
  no overlap between tiles.
- Appearance change -> return: spinner or list, never blank.
- Categories/Settings/Permissions scroll under header/dock cleanly.

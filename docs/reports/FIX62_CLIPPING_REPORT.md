# Fix62 — UI clipping (v0.9.13)

Note: package is com.rrs.dravion in latest source (renamed Fix25), not reverted.

## What changed
- Every app scroll container audited (layouts + smali-created): App List GridView (smali), Categories GridView, category detail ListView, Settings/Permissions/Appearance ScrollViews, chips HorizontalScrollView, tutorial, sheet_config RadioGroup, RatePicker options, bottom-sheet dialog parents, page/pager/host parents.
- clipChildren=false + clipToPadding=false on containers and needed parents.
- Side room for shadows: grids/category list 16dp side padding; sheet options 16dp inner padding (root 8dp); cards keep 16dp page padding.
- Bottom padding 120dp on App List grid, Categories grid, Settings, Permissions so last item scrolls fully above dock; pages now extend under dock instead of ending in a hard viewport line 102dp above bottom.
- Soft vertical fading edge 32dp (24dp sheets/chips horizontal) where scrolling content is clipped.
- RatePicker: options wrapped in ScrollView (small screens), clip false, fading edge; all 4 options + Cancel retained. Category sheet_config RadioGroup likewise in ScrollView.
- No refresh logic, Shizuku, permission checks, colors, or navigation changed. Ripple bounded clipToOutline retained.

## Verified statically
- All layout XML well-formed; Apktool build clean; zipalign; testkey v1+v2+v3, v4 off; badging com.rrs.dravion 0.9.13/2147483647 min30 target37.
- smali_verify_check 0 (edited + re-decoded shipped APK ui 58 files); invoke_target_check 0 missing (source + re-decoded).

## Needs phone test
- Sheet option shadows/corners not cut; Permissions last card above nav, no hard line; App List grid soft edge below chips and at bottom; small-screen/landscape sheet scrolling; shadow look in dark/AMOLED.

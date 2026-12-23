# Fix70 Stage 0-1 checkpoint v0.9.21 (overnight prompt, baseline Fix69)

Not tested on Dravion's phone. Static/build proof only. Package
com.rrs.dravion, versionCode 2147483647, min30/target37, testkey v1+v2+v3/v4off.
No Accessibility, no internet, no package/signing change, settings kept,
Shizuku/Usage untouched.

## Stage 0
ARCHITECTURE.md written (project root + in source): screens, services,
engines, settings/prefs files, manifest/permissions, data flow, existing
bugs list before changes (Fix65 28-item status + new findings A-E).

## Stage 1: 9 UI items verified in Fix69, gaps fixed only
1. Tiles over chips/search — PRESENT (Fix68/69): header/dock last children,
   pager viewport starts below floating panel (top = header height + 20dp
   runtime sync DravionMainUi$1/$2, applyPage re-post). Root cause was
   elevated tiles painting over zero-elevation earlier-sibling header;
   clipChildren cannot lower child Z.
2. Status seamless — PRESENT (Fix69 onContent contrast scrim off, drWindow
   pages) except GAP B: activity_category_detail.xml root was
   ?android:attr/colorBackground -> FIXED to ?attr/drWindow.
3. Floating header like dock — PRESENT (Fix69: dr_dock_bg 36dp radius, 20dp
   sides, wrap height, elevation 2dp).
4. Dark band under header — PRESENT (Fix69 translationZ 48->10dp).
5. Diamond/blob tile shadows Dark/AMOLED — PRESENT (Fix68 tile elevation 0
   in effectiveDark, light capped, spacing 12dp).
6. Muddy edge above dock / last row — PRESENT (Fix68 bottom 88dp, fade 16dp)
   except GAP A: dock still translationZ 48dp casting large shadow above
   dock -> FIXED to 10dp (soft like header, still above tile Z max 8).
7. Popups/cards/lists clipped edges — PRESENT: dr_rate_sheet + appearance
   clipChildren/clipToPadding false, sheet bg 28dp top corners; grid/list
   clip true by design so tiles cannot escape viewport (item 1). No change.
8. App List blank after Appearance — PRESENT (Fix68 spinner always shown
   until this instance loads).
9. Pale square behind category icons — PRESENT (Fix69 tint only, bg null).

Changed: res/layout/activity_tab.xml (dock translationZ),
res/layout/activity_category_detail.xml (bg), ARCHITECTURE.md,
apktool.yml/json 0.9.21, CHANGELOG, this report. No smali change in Fix70.

## Phone test
All pages Light/Dark/AMOLED: status seamless incl. Category Detail; header
floating rounded, no grey band; fast scroll tiles never over header/status;
dock soft shadow, no muddy edge above it, last row fully visible; Dark/
AMOLED no blob shadows; Appearance change spinner/list never blank;
category icons no pale square; popups/sheets no clipped corners.

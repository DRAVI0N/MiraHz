# Fix69 Floating Header Report v0.9.20

Not tested on Dravion's phone. Static/build proof only.

## Root causes (Fix68 file:line)
1. Status shade/line: status colour set to drWindow in DravionUi.onContent, but edge-to-edge (targetSdk 37) ignores bar colours and system contrast scrim paints a different shade over it; root/page backgrounds used ?android:attr/colorBackground (activity_tab.xml root/pager/pages, settings/permissions/categories/apps layouts), a different attr than drWindow header/status, so shades could split (Dynamic especially).
2. Grey shadow band under header: activity_tab.xml header translationZ=48dp (Fix68 mask) with opaque rectangle background cast a large outline shadow below the header. Not gradient/fading edge. Dock also 48dp but at screen bottom.
3. Header was full-width rectangle dr_header_bg (drWindow, square corners), not dock panel.
4. Fixed 232dp XML top margin; runtime sync set pager top = header height exactly (DravionMainUi$1/$2), no gap, stale on page switch.
5. Pale square behind category icons: DravionAccent.tintCategoryIcon container=true set rounded accent-container GradientDrawable background + 7dp padding (Fix33 intended, now removed per user).

## Fix
- Header = floating panel: dr_dock_bg (drDock, 36dp radius all corners), 20dp side margins, 8dp top gap below status inset, wrap_content height (title/search/chips App List; title/subtitle only other pages as search/chips hidden by applyPage), padding 16/14dp, elevation 2dp + translationZ 10dp (soft dock-like shadow, still above tile Z max 8, last child masks).
- Pager/settings/permissions top margin synced runtime = header height + 20dp (8 gap + 12 below panel); XML initial 214dp. Scroll viewport starts below panel: tiles never draw over panel or status area. Bottom dock margin unchanged 88dp.
- Seamless: root/pager/pages/settings/permissions/categories/apps backgrounds ?attr/drWindow; onContent disables status/nav contrast enforcement (scrim off), bar colours drWindow, light/dark icon flags by isNight unchanged.
- Category icons: tint only, background null, padding 0.
- Dock, refresh logic, Shizuku, permissions unchanged.

## Changed files
res/layout/activity_tab.xml, dravion_settings.xml, dravion_permissions.xml, fragment_categories.xml, applications_list_fragment.xml, res/drawable/dr_header_bg.xml, smali DravionMainUi$1, DravionMainUi$2, DravionUi, DravionAccent, apktool.yml/json, CHANGELOG, this report.

## Phone test
App List/Categories/Permissions/Settings light/dark/AMOLED: status seamless no line icons readable; floating rounded header matching dock, small gap under status, soft shadow no grey band; Categories title-only panel shorter; fast scroll tiles never over header/status; category icons no pale square; dock unchanged.

# Fix97 - Settings reorder, version 0.9.47

User request: "Re order & sort the settings page options".

## New order (grouped, labelled)
1. ENGINE - Active Engine card; Refresh method; Permissions.
2. AUTOMATION - Schedules and power saver; Battery & refresh; Battery limit; Battery threshold.
3. DISPLAY - Appearance; Home screen; Show refresh rate; Overlay size; Use accent colour; Overlay colour.
4. DATA AND ABOUT - Backup and restore; Diagnostics; Reset values; version footer.

Before: engine card, one mixed rows card (Appearance/Home/Battery/Permissions/Reset/Diagnostics/Backup/Schedules), then an "Automation" card mixing battery + refresh method + all overlay controls.

## Preserved
- Every option, ID, pref, listener and function kept (ID diff vs Fix96: none removed, no duplicates; only 3 section labels + 2 new card IDs added: dr_engine_label/dr_engine_rows_card, dr_display_label/dr_display_card, dr_data_label; dr_rows_card/dr_battery_card/dr_automation_label IDs reused).
- Search improved: each of the 15 rows + engine card filtered by its own keywords (previously the whole battery/overlay card showed or hid together); a card and its section label show only when a row inside matches; dividers fixed per card; empty state + version footer behaviour kept.
- Refresh method / Battery threshold rows given explicit 48dp minHeight; all other touch targets unchanged (>=48dp).
- Manifest unchanged, no INTERNET, no shell/su. Version 0.9.47, versionCode 2147483647, minSdk 30, targetSdk 37, testkey v1+v2+v3, v4 off.

## Probable bugs checked 1 by 1
1. Lost/duplicated option in layout move - scripted ID diff: none removed, none duplicated.
2. Search hiding a whole section wrongly - per-row keywords, card/label sync from visible children, empty state only when nothing matches.
3. Stray dividers after filtering - fixDividers run for all four cards.
4. Battery & refresh shortcut scroll target - still dr_battery_card (now the Automation card containing it and the battery controls).
5. Register/type merges in new filter helpers - dedicated registers, private helpers called invoke-static same class; both checkers run on source and re-decoded APK.
6. Section label orphaned while searching - label visibility tied to its card(s); Engine label covers engine card + engine rows card.

## Not tested
Not tested on Dravion's phone: visual spacing of new sections, search filtering feel, scroll shortcut landing.

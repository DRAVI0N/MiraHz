# Fix109 - Header options separate jobs + more filters, version 0.9.59

## Bug found (user: "yeh sab option ek hi kaam karta")
All four circled App List header buttons only changed the same All/System/Sideloaded filter:
- List icon (dr_header_action) and filter icon (dr_filter_button) shared ONE listener (DravionMainUi$5) that cycled filter 0->1->2.
- Grid segment (dr_seg_grid) set filter 0 (All), Android segment (dr_seg_robot) set filter 1 (System) - same as ALL/SYSTEM chips.
So list/grid view did not exist and filter icon had no filter options.

## Fix - each button its own job
- List icon: toggles Grid/List view (GridView columns computed vs 1), icon swaps list/grid, selected accent state + pill elevation, tooltip/contentDescription "List view"/"Grid view", persisted dr_app_list_view.
- Grid/Android segment: All apps / System apps, tooltips + clearer descriptions, existing selected accent pill kept. 48dp targets kept (header 48, segment 48, filter 52).
- Filter icon: opens "Filter apps" sheet using the ONE shared sheet XML (dr_rate_sheet + dr_rate_option_row via DravionRatePicker). Options: All apps (no extra filter), Configured only, Auto only (not configured), 60 Hz, 90 Hz, 120 Hz, Sort A to Z, Sort Z to A. Selected row checked; filter button gets selected accent state when an extra filter is active. Persisted dr_app_extra_filter (clamped 0-7).
- Extra filter combines AND with ALL/SYSTEM/SIDELOADED chips + search. Chips unchanged. Configured = per-app rate field f != -1; Auto = f == -1; Hz filters use effective tile rate field e (includes category value). Sort by app name field a, case-insensitive, stable Collections.sort; field errors fall back to showing the app / unsorted (never blank list).
- Games filter NOT added: no reliable category/game data on app-list items. Recently not added: no timestamp data.

## Probable bugs checked
1. Register merge in applyGridNow (p0 register reused) - checker caught, fixed dedicated scratch.
2. Persisted extra filter out of range (backup/restore/manual) - clamped to 0.
3. Sheet cancel (which=-2) - ignored, filter unchanged.
4. List view on wide/landscape - 1 column full-width tiles, grid restores computed columns.
5. Selected icon contrast - tint selector dr_segment_text (selected colorOnPrimary on accent bg).
6. Sage circle selected selector also used elsewhere - unselected look identical, only selected state new.
7. Framework descriptors manually verified: View.setTooltipText(CharSequence), setContentDescription, ImageView.setImageResource(I), SharedPreferences getBoolean/getInt/putBoolean/putInt, Collections.sort(List,Comparator), String.compareToIgnoreCase(String).

## Test
Static/build only, NOT phone tested. Checkers + signing + badging in build log/report delivery. GitHub not pushed.

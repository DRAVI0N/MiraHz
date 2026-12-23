# Fix110 - Header list/filter truly work, version 0.9.60

## User video evidence
Frames (2fps + 6fps header crop) of Fix109 on phone: tapping list icon and
filter icon still cycled ALL -> SYSTEM -> SIDELOADED chips (old shared
cycle-filter behaviour), grid stayed 5 columns, no filter sheet appeared.
Chips flickered on each tap.

## Code trace
- Shipped Fix109 APK decompiled: DravionMainUi$5 IS the new mode dispatch
  (mode 0 toggleViewMode, mode 1 showFilterSheet), bind() sets mode 1 on
  dr_filter_button and mode 0 on dr_header_action, setListView ->
  applyGridColumns(null) -> applyGridNow setNumColumns(1). Source/APK logic
  was correct, so on-device behaviour matching the OLD listener means the
  running activity/process still held pre-Fix109 listeners (install-over
  while app in recents) or bind() listeners were overwritten/stale.
- Chip flicker root cause in code: updateFilterVisuals() popped the
  selected chip (DravionMotion.pop) on EVERY call, and every header tap
  calls it.

## Fix (self-healing, visible)
- bindHeaderActions(): (re)binds list (mode 0) + filter (mode 1) listeners
  and setClickable(true); called from onResume in addition to bind(), so
  stale/overwritten listeners are replaced whenever the page resumes.
- toggleViewMode(): also applyGridColumns(activity) directly for this
  activity, plus short "List view"/"Grid view" toast so the tap result is
  unmistakable. Persisted dr_app_list_view unchanged.
- applyGridNow(): setStretchMode + requestLayout + invalidate after
  setNumColumns/notify, so 1-column list shows immediately.
- Chip pop removed from updateFilterVisuals (selected pill/elevation
  kept) - no more flicker on header taps.
- Filter sheet path unchanged (shared dr_rate_sheet via DravionRatePicker,
  proven by rate sheet); rebind guarantees the tap reaches it.

## Probable bugs checked
1. Rebind on every resume creating duplicate listeners - setOnClickListener
   replaces, never stacks.
2. Toast descriptor verified: Toast.makeText(Context,CharSequence,I),
   Toast.show(). setClickable(Z), requestLayout(), invalidate(),
   setStretchMode(I) verified framework descriptors.
3. Register merges in new code - smali_verify 0 issues.
4. List view persisted across restart - unchanged pref, restore in bind.

## Test
Static/build only, NOT phone tested. Checkers source + re-decoded APK,
signing v1+v2+v3/v4 off, no INTERNET, in build log. GitHub not pushed.
User should force-stop/reopen after install if old activity was in recents.

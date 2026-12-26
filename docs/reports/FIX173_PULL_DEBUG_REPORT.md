# Fix173 v0.9.123 — Pull-to-refresh debug (debug before editing)

Base: Fix172. Static/build proof only, phone unproven. No GitHub.

## Probable bugs listed before building
1. Category pull listener overwritten by Motion applyTree.
2. Category rows consume touch before ListView listener.
3. Header fraction never exactly 0 on category pages.
4. Background warm + generation gate discards reload as stale
   after tab/category switch cancels the generation.
5. Empty delivery replaces a non-empty list.
6. Adapter list appends instead of replacing / no final dedupe.
7. Pull offset/padding base captured inflated after page return.
8. Smali register merge in new row-touch listener / $4 dedupe.

## Trace (exact class/method per bug)

### Bug A: pull-to-refresh does nothing on category pages
- `DravionCategoryUi.install(Activity)` installs the pull
  listener only on the ListView (`setOnTouchListener`).
- `b3/a.getView(...)` (category adapter) makes every row
  clickable: `setClickable(true)` + `setOnClickListener`
  (Fix55, forwards to the rate popup), after
  `DravionMotion.applyLeaf` installs the Motion Touch
  listener on the row.
- Android dispatch: a clickable child consumes ACTION_DOWN,
  so the parent ListView's OnTouchListener never receives
  DOWN/MOVE. `DravionPullRefresh.onTouch` therefore never
  runs on category pages. App List tiles are not clickable,
  which is why pull worked there.
- Motion overwrite ruled out: `DravionUi.onContent` ->
  `DravionMotion.applyActivity` runs before
  `DravionCategoryUi.install`, and applyLeaf only touches
  row leaves, not the ListView.
- Fix: new `DravionPullRefresh$RowTouch` installed on each
  category row in `b3/a.getView` after the click listener.
  It chains the Motion press listener (keyed tag
  dr_motion_touch_tag: ripple/scale/haptic unchanged),
  forwards the event to
  `DravionPullRefresh.onCatRowTouch` -> `onTouch`, and
  returns false so row click and scrolling are unchanged.

### Bug B: App List -> Categories -> Others -> back -> pull
### gives duplicate 1DM, then an empty list
- Leaving App List: `DravionMainUi.applyPage` ->
  `DravionPullRefresh.resetAppPull` -> `cancel()` sets
  cancelled and frees/invalidates the generation.
  Leaving Others: `CategoryDetailActivity.onPause` ->
  `resetCatPull` -> same cancel on the category instance.
- Fix172 pull path: `DravionPullRefresh.forceReload`
  claimed a generation, warmed the loader on a background
  thread (`run()` -> `g3/b.a`), then `reloadNow()` on the
  main thread discarded the load as stale if the
  generation had been cancelled meanwhile. Two loader
  passes (background warm + main `i3/a.d`) plus the
  generation gate made the result depend on switch timing:
  a stale/duplicate-looking list, then the empty-reload
  path (`DravionAppList.checkEmptyReload` ->
  `forceReload`) could replace it with an empty delivery
  in `DravionAppList.updateItems`, which replaced
  allItems/cache even when the current list was non-empty.
- Fix (reliable simplification, pull kept):
  1. `forceReload` is one synchronous replace path on the
     main thread: pill visual + `reloadNow()` directly.
     No background warm thread, no generation slot, no
     stale discard in `reloadNow`.
  2. `updateItems`: an empty delivery never replaces a
     non-empty allItems/cache (logged to Diagnostics);
     the empty/reload path only runs when the current
     list is genuinely empty.
  3. `DravionAppList$4.run` (refreshFilter) dedupes by
     package as the final adapter guard, on top of the
     loader (`g3/b.a`) and updateItems dedupe. Reload
     replaces, never appends (`TileAdapter.setItems`).

## Changed files
- ui/DravionPullRefresh.smali (onCatRowTouch, single-path
  forceReload, no stale gate)
- ui/DravionPullRefresh$RowTouch.smali (new)
- b3/a.smali (row touch forwarding)
- ui/DravionAppList.smali (empty-delivery guard)
- ui/DravionAppList$4.smali (adapter package dedupe)
- apktool.yml version 0.9.123, CHANGELOG, this report
- tools/smali_verify_check.py: pull_debug_issues rule
  (FAIL fix172, PASS fix173)

Logic/settings/rates/engine/permission unchanged.

## Actually tested (static/build only)
- smali checker PASS fix173 UI scope, FAIL fix172 (8
  Fix173-rule issues incl. category row forwarding and
  background-thread forceReload), FAIL fix143/fix160.
- invoke checker PASS fix173, FAIL fix131 exact
  setInterpolator descriptor.
- apktool rebuild, zipalign, apksigner v1+v2+v3, aapt,
  no INTERNET, re-decoded APK checkers (see delivery).

## Phone test pending
- Category page (Others/Social/Games) pull down at top:
  pill + wave, rows move, refresh happens; row tap still
  opens rate popup; scroll still collapses header.
- App List -> Categories -> Others -> back -> App List ->
  pull, 10x: count same, no duplicate 1DM, no empty list.
- Cold start 5x list shows. Light/Dark/AMOLED screenshot.

# Fix176 v0.9.126 — Tile index -1 / phantom row fix

Static/build proof only. NOT phone tested. GitHub not pushed.
Pull-to-refresh KEPT (user: mat hata). Chowkidar verification
is done by the parent agent.

## Evidence

Screenshot (list view, header expanded): huge blank gap
(~half screen), then `1DM / idm.internet.download.manager`
twice at the bottom. Log (3x, TabActivity layout/resume and
after scrolls):

```
W Dravion: Tile bind failed
java.lang.IndexOutOfBoundsException: Index -1 out of bounds for length 182
  at java.util.ArrayList.get
  at com.rrs.dravion.ui.DravionAppList$TileAdapter.getView(DravionAppList.java:520)
  at android.widget.AbsListView.obtainView
  at android.widget.GridView.makeAndAddView / makeRow / fillSpecific / layoutChildren
```

## Probable bugs (listed before building)

1. `TileAdapter.getView` position arithmetic (position-1
   header offset / indexOf -1) binds index -1.
2. Header/pull top-padding offset not reset on resume,
   page return or pull finish -> blank gap.
3. Fix174/175 dedupe layers bypassed on this path ->
   duplicate 1DM in the data.
4. Heal gates assume firstVisiblePosition >= 0, so a -1
   first row bypasses every gap heal.
5. `setSelectionFromTop` on a touch-mode GridView binds a
   phantom row -1 (framework GridView does not reconcile
   selection like ListView does).
6. Recycled tile keeps stale content when bind throws, so
   one failed bind looks like a duplicate app.
7. Checker has no rule for this class, so Fix175 passed.

## Root cause (exact)

Probable bug 1 is false: `getView` does `items.get(position)`
with no arithmetic. The GridView itself passes position -1.

In touch mode `GridView.lookForSelectablePosition` returns
`INVALID_POSITION` (-1), so selection/nextSelected stay -1.
`AbsListView.setSelectionFromTop(pos, y)` in touch mode only
sets `mResurrectToPosition = pos`, `mLayoutMode =
LAYOUT_SPECIFIC`, `mSpecificTop = paddingTop + y` — it never
sets nextSelected. `GridView.layoutChildren` LAYOUT_SPECIFIC
then calls `fillSpecific(mSelectedPosition, mSpecificTop)`
= `fillSpecific(-1, top)` (ListView calls
`fillSpecific(reconcileSelectedPosition(), ...)`; GridView
does not reconcile). `fillSpecific` row start =
`-1 - (-1 % 1) = -1` in list mode, `makeRow(-1)` calls
`getView(-1)`, bind throws, the recycled tile keeps the
previous app (stale 1DM above the real 1DM at position 0 =
"duplicate"), and `mFirstPosition` stays -1.

Three call sites created it: `DravionAppList.applyGridNow`
(Fix111 `setAdapter(same)` — resets selection to -1 — then
`setSelectionFromTop(firstVisible, delta)`),
`DravionPullRefresh.resetVisual` and the `onScrollOffset`
heal (both `setSelectionFromTop(0, 0)`; category target is a
ListView and was safe, App List GridView was not).

Gap: `applyGridNow` preserved a positive first-row delta
because its clamp only ran when `firstVisible == 0`; with
the phantom row `firstVisible == -1`, so the delta (child
top minus rewritten padding) became `mSpecificTop` = the
huge blank gap, self-perpetuating every apply. Same `== 0`
gate bypassed `PullRefresh.onScrollOffset` heal,
`PullRefresh.atTop`, `DravionAppList.setTopPaddingPx`, and
the `$9` scroll listener took the accumulate branch so the
header stayed expanded (screenshot). Dedupe layers were not
bypassed: data has one 1DM (`TileAdapter.setItems` HashSet
guard runs via `$4`); the second 1DM was the stale phantom
tile, which no data dedupe can remove.

## Fix

- `DravionAppList.applyGridNow`: removed `setAdapter(same)`
  + `setSelectionFromTop`. `notifyDataSetChanged` alone
  scraps/rebinds every tile (mode layout runs every bind,
  Fix160) and its SYNC layout keeps the real first position
  + top across grid/list switch. Heal only when first row
  is invalid (-1) or a gap shows at position 0:
  `grid.setSelection(0)` (touch-safe: resurrect +
  fillSelection rowStart 0 at padding top). Delta clamp
  gate `== 0` -> `<= 0`.
- `DravionPullRefresh.resetVisual` + `onScrollOffset` heal:
  `setSelectionFromTop(0,0)` -> `setSelection(0)` for both
  targets (ListView top reset unchanged; pull-to-refresh
  and wave pill untouched). Heal/`atTop` gates `== 0` ->
  `<= 0` (`if-gtz` skip).
- `DravionAppList.setTopPaddingPx`: pad-direct gate
  `== 0` -> `<= 0`.
- `DravionAppList$9.onScroll` + `DravionCategoryUi.onScroll`:
  clamp negative firstVisible to 0 (exact-offset branch,
  header fraction correct).
- `TileAdapter.getView`: out-of-range position guard
  (`if-ltz` + `List.size`) binds a blank tile (texts/icon
  cleared, badge/rate hidden, content description empty),
  never a stale app. `getItem` same guard returns null.
- `tools/smali_verify_check.py`: new `tile_index_issues`
  (descriptor/opcode tokens, survive re-decode) fails any
  hand-code `setSelectionFromTop(II)`, adapter re-set in
  `applyGridNow`, and missing TileAdapter position guard.
  Fix172 token updated to the new `setSelection(I)` reset.
- Version 0.9.125 -> 0.9.126 (`apktool.yml`, CHANGELOG).
  Package `com.rrs.dravion`, settings/logic untouched.

Behaviour note: grid/list switch now keeps the scroll place
(SYNC layout) instead of jumping near the top with a
phantom row; that old jump was the bug, not a feature.

## Proof (actually tested, static/build only)

- Smali checker Fix175 source: FAIL, 6 issues (5 new
  Fix176 sites + updated Fix172 token), 159 files/1153
  methods. Fix176 source: PASS 159/1153/0.
- Smali checker re-decoded Fix176 APK: PASS 159/1153/0;
  decoded hand code has 0 `setSelectionFromTop`,
  `setSelection(I)` present in PullRefresh (2) + AppList (1).
- Invoke checker Fix176 source: 8327 invokes, 0 missing,
  0 access. Re-decoded: 8329 invokes, 0/0.
- Old builds still FAIL: Fix143 smali 67 issues (incl.
  colour-wheel wide-pair VerifyError site), Fix160 smali 66
  (incl. swapped `resId(ctx,"dravion_app_tile","layout")`),
  Fix174 smali 7 (incl. `i3/a` HashSet-in-int-register),
  Fix175 smali 6 (new rule), Fix131 invoke 1 missing
  (`ValueAnimator.setInterpolator` wrong descriptor).
- apktool rebuild OK (pre-existing harmless
  app-metadata.properties note, same as before), zipalign
  OK, apksigner verify `--min-sdk-version 21`: v1/v2/v3
  true, v3.1/v4 false, 1 signer (testkey).
- aapt: `com.rrs.dravion`, versionCode 2147483647,
  versionName 0.9.126, minSdk 30, targetSdk 37, no INTERNET.
- Old names grep (`naprzod`/`smarthertz`/`com.mod`) in
  hand code: 0.
- Source ZIP: no build/dex intermediates, key files
  byte-identical to source.

## Phone test pending (unproven until screenshot/log)

Install over Fix175 (settings kept): App List list view —
1DM once, no blank gap, header expanded at top. Pull-to-
refresh 10x App List + category (wave pill, count same, no
gap, no duplicate). Grid<->list switch scrolled halfway
(place kept, no duplicate row). Scroll to bottom and back
to top, header collapse/expand smooth. Categories -> open
-> back -> pull. Tab switch away/back, background/resume.
Diagnostics/log export: no `Tile bind failed` lines.
Light/Dark/AMOLED screenshot.

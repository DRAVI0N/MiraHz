# Fix174 v0.9.124 — Pull-to-refresh duplicate + blank gap

Base: Fix173. Pull-to-refresh KEPT (wave pill, App List +
every category page). Static/build proof only, phone
unproven. No GitHub push.

Evidence: screenshot 580099_4_q9fu.jpg (939x2047, uploaded
2026-12-25 10:11 UTC, 3 min after Fix173 build 10:08 UTC):
App List list-mode, header fully expanded, first row
~1470px, header card bottom ~730px, so ~740px scaled
blank gap (~300dp) below the header; rows 1DM
(idm.internet.download.manager) twice, then 1DM Lite.

## Probable bugs listed before building
1. Loader query returns one row per launcher ACTIVITY;
   1DM exposes two, so it enters twice unless every layer
   dedupes by package.
2. Final adapters accept any list verbatim (TileAdapter
   setItems, category e/f via filter), so one unguarded
   delivery reaches getView/getCount as duplicates.
3. updateItems catch path added the row when the package
   field read failed, bypassing dedupe.
4. Pull basePad captured from live paddingTop-space and
   reset to -1 after each reset: inflated padding becomes
   the next base, gap persists/grows pull after pull.
5. setTopPaddingPx same-value early return: inflated grid
   padding with unchanged measured base never rewritten.
6. applyGridNow preserved positive first-row delta
   (childTop-paddingTop) across grid/list switch,
   self-perpetuating the gap.
7. finish/beginFade with visual already cancelled
   returned without resetting padding/position.
8. No one-load slot in Fix173 forceReload (generation
   claim removed): reentrant/second load could interleave.
9. Category pull base never synced after measureExpanded
   rewrote list padding.
10. Smali register merge in new dedupe/heal code.

## Root-cause trace (exact code, Fix173)
### Duplicate 1DM
- g3/b.a(Context): queryIntentActivities(MAIN+LAUNCHER)
  returns one ResolveInfo per launcher activity; 1DM has
  two launcher activities, same ApplicationInfo.packageName
  idm.internet.download.manager, model d3/a (a=label,
  b=package). Fix172 added loader HashSet dedupe +
  DravionAppList.updateItems dedupe, Fix173 added
  DravionAppList$4 (refreshFilter) dedupe. Those three
  layers are correct in isolation, but the LAST surfaces
  were unguarded: TileAdapter.setItems(List) stored the
  list verbatim (items=p1), category k3/d delivery set
  b3/a.e and f=a(g) with no dedupe anywhere in b3/a, the
  ViewModel i3/a.d() delivered its filtered list with no
  dedupe of its own, and updateItems' catch_dedupe added
  the row on field-read failure. Any delivery reaching an
  adapter without passing all three guarded layers (cache
  copy in DravionAppList constructor from sCachedItems,
  category delivery, a failed field read) shows the same
  package twice. Fix174 closes every layer (below), so
  duplicate data cannot reach getCount/getView at all.
### Huge blank gap
- Normal: grid paddingTop = expanded header + 32dp
  (DravionMainUi.onHeaderMeasured ->
  DravionAppList.setTopPaddingPx), pull space max 52dp
  (DravionPullRefresh.spacePx 0x34). Screenshot gap
  ~300dp is ~6x the pill space: not one pull's space, it
  is accumulated/persisted padding.
- DravionPullRefresh.captureBase: basePad =
  target.getPaddingTop() - space, only when basePad<0.
  resetVisual ended with basePad=-1. So after any reset
  that left padding inflated (animator/fade interrupted,
  finish/beginFade early-return when visualActive false,
  setTopPaddingPx skipping a scrolled instance while
  sTopPaddingPx moved on), the next capture treated
  inflated padding as the new base. Each pull then added
  up to 52dp on top of an already-inflated base.
- Persistence: setTopPaddingPx returned early when the
  measured value was unchanged, so nothing ever rewrote
  the inflated grid padding; DravionAppList$9.onScroll
  clamped offset to 0 when childTop>paddingTop (header
  expanded, no heal); applyGridNow preserved
  delta=childTop-paddingTop>0 via setSelectionFromTop,
  carrying the gap across grid/list toggles.

## Fix (pull kept, everything else same)
- Dedupe by package at EVERY layer, fresh replace lists:
  loader g3/b final local HashSet pass; ViewModel i3/a.d
  dedupe before sort/delivery; updateItems catch skips
  the row; $4 kept; TileAdapter.setItems stores a fresh
  deduped copy (final guard); category b3/a.c dedupe used
  by a() for delivery + filter results.
- One load at a time: forceReload claims sActiveGen
  (gen=++sNextGen), second/reentrant load ignored,
  finish/cancel release only their own generation.
  Reload replaces, never appends. Empty delivery still
  never replaces a non-empty list; empty-list recovery
  (handler check, rebind, bounded retries, pill) kept.
- Gap impossible: basePad is the KNOWN measured base
  (App List topPaddingPx, category measureExpanded sync
  via healPadding), never captured from live padding and
  never reset to -1; applySpace clamps space 0..52dp and
  padding = base+clamped space only; finish/beginFade/
  cancel/resetVisual always reset padding+position;
  setTopPaddingPx heals every instance on every header
  measure (no same-value early return); onScrollOffset
  healGap resets idle top padding/selection if a leftover
  gap is seen; applyGridNow clamps positive first-row
  delta to 0 and syncs pull base via healPadding.
- Kept: wave pill + pull gesture App List + categories
  (incl. RowTouch forwarding), collapsing headers,
  grid/list, filter/sort/search, category icons/badges,
  Light/Dark/AMOLED, engine/permission/rate logic, saved
  settings. No INTERNET. Package com.rrs.dravion,
  versionCode 2147483647, min30/target37.

## Changed files
- smali/g3/b.smali, smali/i3/a.smali, smali/b3/a.smali
- ui/DravionAppList.smali, ui/DravionAppList$TileAdapter
- ui/DravionPullRefresh.smali, ui/DravionCategoryUi.smali
- apktool.yml 0.9.124, CHANGELOG, this report
- tools/smali_verify_check.py pull_fix_issues rule

## Actually tested (static/build only)
- smali checker PASS Fix174 source (156 files, 1138
  methods, 0 issues), FAIL Fix173 (9 Fix174-rule
  issues), FAIL Fix143 (VerifyError sites incl.
  ColorWheel wide overlap) and Fix160 (swapped resId).
- invoke checker PASS Fix174 (0 missing, 0 access-flag),
  FAIL Fix131 exact setInterpolator descriptor.
- apktool rebuild, zipalign, apksigner v1+v2+v3, v4 off,
  verify --min-sdk-version 21, aapt package/version,
  no INTERNET, re-decoded APK checkers (delivery msg).
- NOT phone tested.

## Phone test pending
- Pull App List 10x: count same, 1DM once, no gap after
  each pull, pill + Updated tick, list back at top.
- App List -> Categories -> Others -> back -> pull 10x:
  same. Category pull (Others/Social/Games) + row tap
  rate popup + scroll collapse.
- Grid/list toggle after pull: no gap. Tab switch during
  pull/fade: no gap on return. Cold start 5x list shows.
- Light/Dark/AMOLED screenshots. Diagnostics log if any
  duplicate/gap remains (count + padding proof).

# Fix172 — Refresh Bugs (v0.9.122)

Base: Fix171. Only the five listed bugs, in order. Nothing
else changed. Refresh rate, engine, permission logic and
saved settings untouched. GitHub not pushed.
Static/build proof only; phone unproven.

## Probable bugs listed before building
1. Loader query returns one row per launcher activity, not
   per package; concurrent loads from two pages/instances
   could finish out of order and overwrite each other.
2. Pull space animator/fade interrupted by tab switch,
   cancel or detach: padding never restored, next base
   capture treats base+space as base (gap stays/grows).
3. Empty check posted on a detached grid never runs; a
   failed first ViewModel bind makes every retry fail.
4. Wave/tick/text paint outside pill bounds; reserved
   space too small for pill + gaps; tick still says
   "Refreshing apps".
5. Category glyph tinted the same colour as its circle;
   subtitle alpha 0 but still occupying visible space
   until full collapse.
6. Smali register traps in new code (wide pairs, >v15,
   invoke register counts, merge types).

## Causes of bugs 1–3

### 1. Duplicates
The installed-apps loader (`g3/b.a`) queries
`ACTION_MAIN + CATEGORY_LAUNCHER`, which returns one
ResolveInfo per launcher **activity**. An app exposing two
launcher activities was emitted twice, on every load, so a
refresh showed duplicates and the count could grow versus
a clean list. Separately, pull-to-refresh had only a
per-instance in-flight flag: App List and a category page
(or a recreated instance after tab switch) could run loads
concurrently and the older load could finish last and
overwrite the newer result.
Fix: loader dedupes by package name (first row wins, set
cleared per load; the loader is synchronized);
`DravionAppList.updateItems` also replaces with a
package-deduped copy, never appends. Pull-to-refresh now
has one global load slot with a generation number: a
second load is ignored while one runs, cancelling/leaving
invalidates the generation, and a late result from an
older/cancelled load is ignored as stale.

### 2. Blank gap
`DravionPullRefresh.onAnimEnd` reset `space` and
`basePad` **without writing the list padding back** when
the space animator was cancelled, the delayed fade never
ran (page left / pill detached — `View.postDelayed` queues
until attach), or the finish path was interrupted. The
list kept `base + space` top padding; the next
`captureBase` subtracted the now-zero space and treated
the inflated padding as the new base, so the blank gap
stayed and could grow on the next refresh.
Fix: one `resetVisual()` used by finish, fail, cancel,
page-left (tab switch away from App List, category
`onPause`, detach) and the scrolled-away snap: cancels
animator + pending fade, writes padding back to base
(recomputing base if needed), hides the pill, zeroes
flags/offset and resets list position to zero.

### 3. Empty App List
Two loading-code causes. (a) The empty-list check was
scheduled with `grid.postDelayed(...)`; on a detached
grid (cold start, tab switch) that runnable is queued
until the view attaches and can simply never run, so no
reload happened until a pull or tab switch. (b) If the
first reflective ViewModel bind failed, `viewModel` stayed
null, every empty-retry reload returned "unavailable",
and after 3 retries the page gave up empty with no
rebind attempt.
Fix: empty check runs on the main Handler (always runs);
`checkEmptyReload` rebinds the ViewModel observer first
when needed, shows the list immediately (refreshFilter +
finish pill) as soon as items exist, and re-checks after
a reload that was ignored because another load was
running (still bounded by the retry cap).

## Other fixes
4. Pill: canvas is clipped to the rounded pill bounds in
   `onDraw` (wave, tick and text cannot paint outside);
   reserved space is 52dp (8dp below header + 40dp pill +
   4dp clear above the first row); tick state shows
   "Updated" (text + content description).
5. Category headers: blank-circle root was the glyph
   tinted `colorPrimary` (SRC_IN) on a solid
   `colorPrimary` circle — same colour on same colour.
   Now tinted `colorOnPrimary`, icon 30dp in the 38dp
   circle, real category icon visible. Subtitle is
   INVISIBLE from half collapse (alpha already 0 there,
   shrinking space kept so the card does not jump) and
   GONE at full collapse, via the shared header code.

## Actually tested (static/build only)
- smali checker PASS Fix172 UI scope and re-decoded APK;
  FAIL Fix171 (13 Fix172-rule issues + the pre-existing
  TabActivity flag), FAIL Fix143, FAIL Fix160.
- invoke checker PASS Fix172 source + re-decoded;
  FAIL Fix131 exact setInterpolator descriptor.
- apktool rebuild, zipalign, apksigner v1+v2+v3 true,
  v4 false (min-sdk 21 verify), aapt package/version,
  no INTERNET. Numbers in the delivery message.
- NOT phone tested. Phone test: refresh 10 times in a
  row (count same, no duplicates), switch tabs during a
  refresh (no gap, no stale result), cold start 5 times
  (list shows without pull/tab switch), pill clip +
  "Updated", category icon + subtitle collapse,
  Light/Dark/AMOLED screenshots.

# Fix168 (0.9.118) — Header box, grid AUTO badge, top edge

Date: 2026-12-25. Base: Fix167 source copied to `fix168/source`
(Fix167 untouched). UI only; logic, saved settings, rates,
engines untouched. Package `com.rrs.dravion`, minSdk 30,
targetSdk 37, versionCode 2147483647, testkey v1+v2+v3, v4 off,
no INTERNET, no GitHub push.

## Probable bugs listed before building

1. Header card `wrap_content` while row heights/visibility/alpha
   were set in three places across page switches (`applyPage`
   visibility, `refreshServiceButton`, `resetHeaderRows` full
   heights on other pages) with no post-layout re-apply: after
   App List -> Settings -> App List the contents could be
   collapsed inside a card still measured at expanded height.
2. Explicit card height could clip if the captured expanded
   height is stale (font scale) — mitigated: fraction 0 and
   other pages wrap content; expanded height is recaptured at
   the top of App List; 256dp fallback only before first measure.
3. Subtitle fades but keeps height until GONE at fraction 1 —
   it sits inside the title row (52dp segment dominates), so
   the 120dp collapsible math still matches contents.
4. Recycled grid tile keeping a custom badge on an AUTO app —
   visibility now set on every bind, both ways.
5. `wrapGridName` never divided available width by column
   count, so every name "fit" one line and the TextView broke
   single words mid-word (AndroidHarness/Authenticator).
6. Top cover: must match window background in Light/Dark/
   AMOLED/accent, sit above tiles but below the header, and
   not eat touches.
7. Smali register merges in edited methods (VerifyError class).
8. Checker reversal for grid AUTO must not break old-build
   failure proofs (Fix143/Fix131/Fix160).

## Root causes

1. Empty header box: the card height was implicit
   (`wrap_content`) while collapse state lived in row layout
   params, visibility flags and alpha, restored by different
   code paths on page switches. Nothing re-applied the
   collapse fraction after layout on return to App List, so
   card height and contents could disagree (collapsed
   contents, expanded card covering apps).
2. Grid names: `wrapGridName` computed
   `avail = screenWidth - overhead` and never divided by the
   column count (278dp instead of ~55.6dp per tile at
   360dp/5 columns), so pre-wrapping never triggered.
3. Top peek: pager top margin is 0 on App List and rows scroll
   under the floating header; nothing masked the strip above
   the header or its rounded top corners.

## Changes (6 files + changelog + version)

- `DravionMainUi.smali`: `applyHeaderRows(FZ)` now sets BOTH
  the header card height and its contents from the one
  collapse fraction. App List + fraction > 0: explicit card
  height `expandedHeaderHeight - round(fraction * 120dp)`
  (same 120dp = chips 48+8 + Service 56+8 the rows shrink
  by), clamped at 96dp. Fraction 0 / other pages: card wraps
  its full contents. `toggleViewMode` re-applies the fraction
  immediately and posts the after-layout runnable.
  New synthetic accessors `access$1300`/`access$1400`.
- `DravionMainUi$2.smali`: the runnable already posted after
  layout from `applyPage` (every page switch; `onResume`
  re-applies the current page through `applyPage`) now
  re-applies the collapse fraction on the App List page
  before measuring. This covers App List visible, resume,
  and (posted from `toggleViewMode`) grid/list switch.
- `DravionAppList$TileAdapter.smali`: grid badge only for a
  custom rate (60/90/120, tag under the name, Fix166
  position kept); AUTO hides the badge on every bind
  (`:badge_hide`). List view unchanged (AUTO pill right,
  package under name). `wrapGridName` divides available
  width by column count: single word = one line with
  ellipsis, multi-word wraps between words, max 2 lines,
  overflow ellipsized. Name area still reserves 2 lines.
- `res/layout/activity_tab.xml`: opaque top cover
  `dr_header_top_cover`, full width, 42dp (6dp top margin +
  36dp corner radius), background `?attr/drWindow` (same as
  root/pager, so Light/Dark/AMOLED/accent match),
  translationZ 9dp (above tile Z max 8, below header
  10dp + 2dp elevation), not clickable/focusable so touches
  fall through to the list.
- `res/layout/dravion_app_tile.xml`: comment updated only.
- `apktool.yml`: versionName 0.9.118. `CHANGELOG.md`: entry.

Checker (`tools/smali_verify_check.py`) strengthened:
grid AUTO rules reversed (exactly one AUTO text path = list
pill, none in grid bind, badge-hide path present,
`wrapGridName` divides by columns) plus `header_box_issues`
(card height from fraction in `applyHeaderRows`, toggle
re-apply, posted `$2` re-apply, top cover before header
with window background). Re-decoded forms (renamed labels,
`?drWindow`) accepted without weakening the source proof.

## Proof (static/build only — NOT phone-tested)

- `smali_verify_check.py fix168/source`: 146 files, 1051
  methods, 0 issues. Same checker on `fix167/source`:
  8 issues (all Fix168 rules). On re-decoded Fix168 APK:
  146 files, 1051 methods, 0 issues.
- `invoke_target_check.py fix168/source`: 2311 classes, 146
  files, 7897 invokes, 0 missing, 0 access problems.
  Re-decoded APK: 7899 invokes, 0 missing, 0 access.
- Old builds still FAIL: Fix143 verify 19 issues incl. the
  3 VerifyError sites (ColorWheel register bounds + 2 wide
  pair overlaps); Fix131 invoke 1 missing
  (`ValueAnimator.setInterpolator` wrong descriptor);
  Fix160 verify 19 issues incl. 2 swapped `resId` sites.
- Header math model: 3 expanded heights x 10 cycles x
  grid/list x 5 fractions = 300 states, card height ==
  contents height in all (same formula both sides; wrap at
  fraction 0/other pages). This is a model of the code
  paths, not a device test.
- APK: apktool build, zipalign OK, apksigner verify
  `--min-sdk-version 21`: v1/v2/v3 true, v3.1/v4 false,
  1 signer (testkey). aapt: `com.rrs.dravion`,
  versionCode 2147483647, versionName 0.9.118, minSdk 30,
  targetSdk 37, INTERNET permission count 0.
- No old app names anywhere in the source (grep clean).
  Reports folder still fresh-only (Fix165+), this report added.

## Phone test steps (unproven until these pass)

1. Install over Fix167 (settings kept). Open App List,
   scroll down until header fully collapsed, open Settings,
   return to App List. Repeat 10x, also at top (unscrolled)
   and half-scrolled, in grid and list view. Card must hug
   its contents every time — no empty box covering apps.
2. Same after switching grid/list while scrolled, and after
   leaving the app (Home) and resuming on App List scrolled.
3. Grid: AUTO apps have no badge; set 60/90/120 on apps and
   confirm the tag under the name; scroll fast so tiles
   recycle between custom and AUTO apps (no stuck badge).
   List view still shows AUTO pill + package name.
4. Grid names: single long word (e.g. Authenticator) one
   line with ellipsis, never split; two-word names may use
   2 lines.
5. Scroll App List slowly: no app rows above the header or
   around its top corners, in Light, Dark and AMOLED, with
   a preset accent, custom accent and Dynamic colours.
   Header shadow and taps (search, chips, Service) normal.
6. Categories and Settings headers unchanged; dock normal.

## Assumptions

- Badge value logic unchanged: effective rate > 0 shows the
  tag, configured rate is the fallback, -1 = AUTO. Only the
  AUTO display in grid changed.
- Expanded header fallback 256dp is used only before the
  first real measure at the top of App List.

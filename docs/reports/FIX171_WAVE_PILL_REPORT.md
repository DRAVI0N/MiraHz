# Fix171 — Waveform Pill Pull-to-Refresh (v0.9.121)

Base: Fix170. UI only. Refresh rate, engine, permission
logic and saved settings untouched. GitHub not pushed.
Static/build proof only; phone unproven.

Reference video inspected frame by frame (ffmpeg, 8 frames):
Light = pale green pill, dark text, green wave; Dark/AMOLED
= dark pill, white text, green wave; fully rounded, centred,
wave left of "Refreshing apps", wave draws left-to-right in
a loop. Matched with original code; colours are theme/accent
derived (assumption: "green" = accent primary, so preset /
custom / dynamic accents recolour the wave and pill surface
instead of a fixed green).

## Probable bugs listed before building
1. Spinner was an overlay below the header: it covered the
   first row. The pill needs reserved list space (top
   padding), and that space must survive grid/list toggle
   and header-measure padding resets, and must not shift
   rows when it collapses while scrolled.
2. Pull gesture fights header collapse / list scroll: only
   at the very top with header fully expanded; wave + space
   tied to finger travel; release early cancels cleanly.
3. Loading loop + tick + fade animators can leak or fight
   the space animator; system animation scale 0 must not
   spin an infinite loop or hide the pill instantly with no
   tick. Detach/recreate must cancel animations.
4. Theme leaks: fixed colours would break Light/Dark/AMOLED
   and accent presets; elevation shadow in Dark/AMOLED and
   Motion OFF shadow handling; retint walk recolours
   backgrounds, so pill colours must recompute on show.
5. App List empty-open: empty delivery was marked "loaded"
   (sHasLoaded) and cached, empty text / blank list with no
   retry; observer delivery timing vs install; reload loop
   risk if the result stays empty; filter-empty must not be
   treated as load-empty (only allItems counts).
6. Others/Social header: DravionInsets skipped
   CategoryDetail (old AppBar assumption) and Fix170 added
   LAYOUT_FULLSCREEN flags, so the floating card drew under
   the status bar. Category icon used the 600x300 *_big
   banner in a 24dp circle (glyph shrank to a pale strip =
   blank circle). Subtitle alpha lingered through collapse.
   measureExpanded posted before layout gave up forever.
7. Smali register traps in new drawing code: params in top
   registers, 2addr ops limited to v0-v15, non-range invokes
   max 5 registers (drawLine needs 6 = range form), wide
   duration pairs. The first onDraw hit exactly this at
   assembly; checker strengthened (reg_format_issues).

## Root causes (Others/Social + empty list)
- Header under status bar: insets skip + fullscreen flags
  (above). Affects every category; reported on Others/Social.
- Blank icon circle: *_big banner instead of the *_card crop
  the Categories grid already used.
- Subtitle stays: alpha = 1-fraction lingered in a
  half-height box; now fades by half collapse, GONE at 0.99.
- Empty App List: empty/missed first delivery was cached as
  loaded with no pill and no reload path.

## Changes
- New `DravionWavePill` (original custom View): fully
  rounded pill, waveform segments drawn clipped by progress
  (pull = finger, loading = smooth loop with brief hold,
  done = tick), "Refreshing apps" in Space Grotesk.
  Surface = drCard accent-mapped (Light pale sage, Dark
  dark raised, AMOLED #0C0C0C on true-black page), text =
  colorOnBackground, wave/tick = accent primary. Elevation
  2dp Light only when Motion shadows on; 0 in Dark/AMOLED.
  System animator scale respected (scale 0 = static full
  wave/tick, no loop).
- `DravionPullRefresh` rewritten around the pill, same
  refresh logic (72dp trigger at top + header expanded,
  background warm, main-thread ViewModel reload, repeat
  pulls ignored, failure toast + diagnostics, no tick on
  failure). Pulling grows list top padding up to 44dp in
  step with the finger; pill sits in that gap below the
  header, list moves down, never covers a row. Scrolling
  during refresh moves the pill up with the content under
  the header. Tick ~520ms, then fade + space collapse;
  scrolled-away finish snaps space without row jump.
  Programmatic showLoadingOnly / forceReload /
  finishIfLoadingOnly for first-load and empty recovery.
- App List: opened empty shows the pill while loading
  (centre spinner hidden) and reloads if still empty after
  700ms; empty delivery keeps pill + hides empty text and
  retries (max 3, then empty text). Non-empty delivery
  finishes the first-load pill with tick + fade. Search,
  filter, sort, tab, grid/list and rates untouched.
- Category pages: fullscreen flags removed, DravionInsets
  no longer skips CategoryDetail (same status-bar clearance
  as main pages), header icon uses *_card crop (same
  mapping as Categories grid; Gallery/News JPGs unchanged),
  subtitle fades by half collapse, measureExpanded retries
  if posted before layout. FAB and rate logic unchanged.
- Layouts: spinner ProgressBars replaced by the pill
  (184x40dp, centred, non-clickable) in activity_tab and
  activity_category_detail.
- Checker strengthened: `wave_pill_issues` (pill, space,
  empty reload, category header/icon/insets/subtitle, old
  spinner gone) + `reg_format_issues` (2addr v>15,
  non-range invoke >5 registers). FAILs Fix170 (24 issues).

## Actually tested (static/build only)
- smali checker PASS Fix171 source (155 files, 1130
  methods, 0 issues) and re-decoded APK (155 files, 1130
  methods, 0 issues).
- invoke checker PASS source (8250 invokes, 0 missing,
  0 access problems) and re-decoded APK (8252 invokes,
  0 missing, 0 access problems).
- Checker FAILs old builds: Fix170 24 issues (new Fix171
  rules), Fix143 47 issues incl. wide-pair VerifyError
  sites, Fix131 44 issues + invoke checker FAIL
  setInterpolator wrong descriptor, Fix160 46 issues incl.
  swapped resId sites.
- apktool rebuild OK (pre-existing app-metadata warning),
  zipalign OK, testkey v1+v2+v3 true, v4 false, 1 signer
  (apksigner verify --min-sdk-version 21), aapt
  com.rrs.dravion 0.9.121 vc2147483647 min30/target37,
  no INTERNET permission.
- Re-decoded APK contains DravionWavePill, dr_pull_pill /
  dr_cat_pull_pill in both layouts.
- Old names grep (naprzod/smarthertz/com.mod): 0.
- NOT tested on a phone: pill look/feel, pull resistance,
  themes, empty-open recovery, category header position.

## Phone test steps
1. App List grid + list: at top pull down slowly — pill
   appears below header, wave draws with finger, rows move
   down, pill never covers a row; release early = pill
   fades, rows return. Pull past trigger = wave loops,
   tick, fade. Install/uninstall an app, pull, confirm
   list updates. Pull while scrolled/collapsed must not
   refresh; scroll during refresh: pill moves up under
   header, no row jump when it finishes.
2. Every category page (esp. Others, Social): header card
   below status bar, category icon visible in circle,
   scroll: subtitle hides when collapsed, title/icon stay;
   pull-to-refresh pill same as App List.
3. Light / Dark / AMOLED screenshots of the pill; AMOLED
   page true black, pill slightly raised, no shadow in
   Dark/AMOLED. Change accent: wave + pill follow accent.
4. Animation scale 0 (Animation Scale card / system):
   pull shows full wave, no loop, tick shows, pill hides.
   Scale 0.25 / 2: loop and fade speed follow scale.
5. Kill app, reopen App List: if it opens empty, pill
   shows while loading and apps appear without touching;
   search/filter/sort/tab/grid-list and rates unchanged
   after every refresh.

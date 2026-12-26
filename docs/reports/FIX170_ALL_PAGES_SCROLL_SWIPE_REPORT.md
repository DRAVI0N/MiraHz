# Fix170 — All Pages Scroll + Pull-to-Refresh (v0.9.120)

Base: Fix169. UI only. Refresh rate, engine, permission
logic and saved settings untouched. GitHub not pushed.
Static/build proof only; phone unproven.

## Probable bugs listed before building
1. One shared header card serves App List / Categories /
   Settings / Permissions, but collapse state was App-List
   only; other pages reset rows full-height and content
   sat below the header (margin), so they could not scroll
   like the App List and returning could mismatch card and
   contents (Fix168 empty box class).
2. Collapsing only the subtitle on other pages: card
   height formula must shrink by exactly the subtitle
   height + margin (20dp), not the App List 120dp, or the
   title clips / empty space remains.
3. Settings search lived inside the scroll content; it
   would scroll away when collapsed. Moving it to the
   header risks mixing the App List and Settings queries.
4. ScrollView OnScrollChangeListener was already owned by
   the Fix141 ScrollGuard; replacing it would bring back
   ghost/press artefacts.
5. Short pages (few categories / permissions content)
   must keep the header expanded instead of half-collapsing
   with nowhere to scroll.
6. Category detail used AppBar/CollapsingToolbar with
   view-binding ids; replacing the layout without rewriting
   onCreate would crash on missing views. FAB covered the
   last row badge (bottom padding too small).
7. SwipeRefreshLayout: checked first — the APK carries
   only the META-INF version marker
   (androidx.swiperefreshlayout 1.0.0); its classes and
   resources were stripped as unused, so it cannot be
   inflated or referenced. Implemented pull-to-refresh
   originally with no library instead of adding one.
8. ViewModel reload ends in LiveData setValue (main thread
   only); calling it from a background thread would crash.
   Installed-apps query is warmed in the background, the
   existing reload runs on the main thread.
9. Pull trigger must not fight header collapse: only at
   the very top with the header fully expanded; pulling up
   / scrolling down still collapses smoothly. Spinner must
   sit below the header card, never behind header/status.
10. Smali register aliasing (params live in top registers)
    and >5-register invokes in the new classes.

## Changes
- New shared `DravionHeaderCollapse`: one fraction sets
  card height + subtitle height/margin/alpha/visibility.
  Used by `DravionMainUi` (all main pages) and category
  detail pages — no per-page copy.
- `DravionMainUi`: per-page fraction + expanded height
  (App List 120dp chips+Service; Categories/Permissions/
  Settings 20dp subtitle, title + page icon stay, Settings
  search stays in the header). Content top padding fixed
  from expanded height + 32dp on every page, pager/settings/
  permissions top margins 0, content scrolls under the
  floating header with the Fix169 soft top fade. Settings
  scroll position kept on return. Header search routes by
  page with separate saved App List / Settings queries;
  in-scroll settings search row retired (field kept for
  the existing filter). Filter button App List only.
- New `DravionScrollWatch`: Categories grid + Settings/
  Permissions ScrollViews report scroll offset (exact first
  row, pitch-accumulated after), short-page guard keeps
  header expanded, ScrollGuard delegation preserved.
- Category detail: flat AppBar/CollapsingToolbar replaced
  by the same floating rounded card (dr_dock_bg, 20dp side
  margins, 2dp elevation, title + category icon, subtitle
  hides), dr_top_fade edge-to-edge, list bottom padding
  128dp so the last row scrolls fully above the FAB.
  FAB and its function unchanged. New `DravionCategoryUi`
  installs shared collapse + pull-to-refresh.
- New `DravionPullRefresh` (no library): touch listener on
  App List grid/list and category lists; triggers only at
  the very top with header fully expanded past 72dp pull;
  theme-colour (accent primary) spinner just below the
  header card; background warm of the installed-apps query,
  then existing ViewModel reload on main thread; spinner
  stops on finish or failure (toast + diagnostics log);
  repeat pulls ignored while refreshing. Saved rates,
  search, filter, sort, tab and grid/list view untouched.
- Settings sub-pages are bottom sheets/dialogs in this app
  (Appearance, Diagnostics, Backup, pickers), not scroll
  pages; they keep their sheet scroll. Permissions page
  got the same collapsing header as the other main pages.
- Checker strengthened (`all_pages_scroll_issues` +
  category-card rule): FAILs Fix169, PASSes Fix170.

## Actually tested (static/build only)
- smali checker PASS Fix170 source; FAIL Fix169 (15
  Fix170-rule issues), FAIL Fix143/Fix160/Fix131 known
  sites (see final report numbers).
- invoke checker PASS source + re-decoded APK.
- apktool rebuild OK (pre-existing app-metadata warning),
  zipalign OK, testkey v1+v2+v3 true v4 false (min21
  verify), aapt com.rrs.dravion 0.9.120 vc2147483647
  min30/target37, no INTERNET.
- Re-decoded APK checkers PASS; new classes/layout ids
  present in the built APK.
- NOT tested on a phone: collapse feel, search routing,
  pull trigger, install/uninstall refresh, themes.

## Phone test steps
1. Settings, Categories, Permissions: slow scroll —
   header shrinks with finger, subtitle hides, title/icon
   stay; Settings search visible collapsed and filters;
   back to top expands; leave and return, scroll position
   and header state kept. Light/Dark/AMOLED screenshots.
2. Each category page: same card, title + icon, collapse,
   last row fully above the round button, FAB still opens
   its sheet.
3. App List grid + list and a category page: at top pull
   down — spinner below header, apps reload. Install an
   app, pull, confirm it appears; uninstall, pull, confirm
   it disappears. Pull while scrolled/collapsed must not
   refresh; repeat pulls while spinning ignored.
4. Search text, filter, sort, tab and grid/list view same
   after refresh; rates unchanged.

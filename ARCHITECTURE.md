# Dravion Architecture (Stage 0, audited on Fix69 v0.9.20 before Fix70 changes)

Package `com.rrs.dravion`, versionCode 2147483647 (max, kept by owner choice),
minSdk 30, targetSdk 37, testkey v1+v2+v3 / v4 off. Apktool M / smali project;
original app code is obfuscated (single-letter packages `a3,h3,m3,...`), Dravion
additions live in `smali/com/rrs/dravion/`. No Accessibility service, no
INTERNET permission. Not device tested for this audit (static code read only).

## Screens
- `views/TabActivity` (launcher, singleTop, portrait): main shell.
  `res/layout/activity_tab.xml` = root CoordinatorLayout (`?attr/drWindow`),
  ViewPager (`applications_list_fragment` App List grid + `fragment_categories`
  Categories grid), settings page (`dravion_settings.xml`), permissions page
  (`dravion_permissions.xml`), floating header panel (`dr_header`, last child,
  `dr_dock_bg`, 20dp sides, elevation 2dp + translationZ 10dp) and bottom dock
  (`dr_dock`, last child, same bg). Runtime margin sync:
  `ui/DravionMainUi$1/$2` set pager/settings/permissions top = header height
  + 20dp, bottom 88dp; `applyPage` shows search+chips only on App List and
  re-posts margin sync. UI logic: `ui/DravionMainUi`, `DravionAppList`
  (grid, search, chips, spinner, TileAdapter), `DravionSettingsUi`,
  `DravionPermissionsUi`, `DravionAppearanceSheet`, `DravionColorPicker`,
  `DravionRatePicker` + shared `DravionRateSheet` (`dr_rate_sheet.xml` /
  `dr_rate_option_row.xml`, same XML for per-app and category sheets),
  `DravionPermissionsSheet`, theming `DravionUi` (overlays after super.onCreate,
  status/nav seamless), `DravionAccent`, `DravionMotion` (ripple/shadow/haptic),
  `DravionPillStyler`, `DravionInsets`, `DravionNoSwipePager`, `DravionDiag`.
- `views/CategoryDetailActivity` (`activity_category_detail.xml`): collapsing
  toolbar + ListView of category apps + FAB (category rate sheet via `m3/c`).
- `views/PermissionsActivity`, `views/SettingsActivity` (legacy hosts),
  `views/TutorialActivity` (`activity_tutorial.xml`).
- `MainApplication`: device prefs, trial dates.

## Services / receivers / providers (manifest)
- `services/ForegroundDetectorService` (exported=false, FGS specialUse):
  monitor; battery receiver, screen/config receivers (`e3/a`), pref listener,
  `onDestroy` stops monitor then `h3/d.restoreOriginal()`.
- `services/TileSwitcherService` (QS tile, BIND_QUICK_SETTINGS_TILE,
  exported=true): cycles `refreshRateList`; lockscreen click ignored (Fix65).
- `usage/BootReceiver` (exported=false): BOOT_COMPLETED + MY_PACKAGE_REPLACED
  -> `UsageAccess.startIfGranted` (never opens settings).
- `shizuku/DravionShizukuProvider` (exported=true,
  INTERACT_ACROSS_USERS_FULL, V3_SUPPORT): Shizuku binder entry.
- AndroidX Startup provider. No other exported components.

## Engines / data flow
1. User picks per-app rate (App List tile -> rate sheet) or category rate;
   saved to prefs (below). Auto = 0 / unconfigured, category-off = 0x7fffffff,
   legacy -1 treated as unconfigured (Fix65 #21).
2. Engine choice `ui/DravionEngine`: pref `dr_active_engine` = shizuku|usage
   (default shizuku). `detectorMode()` = "none" unless selected engine ready
   (Shizuku authorised + Usage granted, or Usage only) — Fix65 #15/#16.
3. `usage/UsagePoller` (HandlerThread): every 1s while interactive
   (queryEvents last 1.5s; first poll replays 24h), 4s no-query while screen
   off, 3s after error, 1.5s delay + applied-dedupe clear on screen-on.
   Tracks visible set, held configured app (popup/floating window keeps held
   app's Hz while still visible), applied pkg/cls dedupe; calls
   `ForegroundDetectorService.d(pkg,cls)` / `isConfigured(pkg)`.
   Usage revoked -> stopSelf.
4. Service resolves rate (per-app > category > battery limit > tile mode),
   `h3/d` (refresh engine) captures originals once
   (`dravion_refresh_original_*`, `dravion_refresh_originals_saved`) and writes
   peak/user/min/global/secure refresh settings via Shizuku shell first
   (`shizuku/ShizukuShell`, 8s timeout, retry) falling back to original `su`
   path; `restoreOriginal()` on stop/destroy/unconfigured.
5. `shizuku/ShizukuAccess`, `ShizukuPermissionUi`, listeners: binder/permission
   state for Permissions page + engine gating. `usage/UsageAccess`:
   AppOps `android:get_usage_stats` check, start/stop/ensureRunning,
   `blocked` flag after explicit disable.

## Settings / prefs files (MODE_PRIVATE, allowBackup=false)
- Default prefs (`androidx.preference.e` / `<pkg>_preferences`): appearance
  `dr_theme` (light/dark/system), `dr_amoled`, `dr_dynamic`, `dr_accent`,
  `dr_accent_custom`, `dr_animation`, `dr_grid_density`, motion/shadow/ripple/
  haptic levels (`dr_motion_fx`,`dr_shadow_level`,`dr_ripple_fx`,`dr_haptic_*`),
  `dr_language`, `dr_active_engine`, `dr_refresh_method`, `dr_battery_*`
  (enabled + `dr_battery_threshold`), `dr_notification_prompted`,
  `dr_perm_page_seen`, tile rate key (string resource), originals
  `dravion_refresh_original_*`.
- `user_preferences`: per-app rates (package -> Hz).
- `categories_preferences`: category rates.
- `device_preferences`: device/trial (`expiredDate`,`freeTrialShown`).
- Service also reads `defaultPreferences`/`refreshRateSwitcher` legacy keys.
Reset (Settings) clears only the chosen file (user or categories).

## Permissions (manifest)
QUERY_ALL_PACKAGES, WRITE_SETTINGS, WRITE_SECURE_SETTINGS (setup/Shizuku
grant), moe.shizuku API_V23, VIBRATE, PACKAGE_USAGE_STATS (special access),
FOREGROUND_SERVICE + _SPECIAL_USE, POST_NOTIFICATIONS,
RECEIVE_BOOT_COMPLETED, REQUEST_IGNORE_BATTERY_OPTIMIZATIONS,
oplus/Huawei component-safe. No INTERNET, no Accessibility.

## Existing bugs before Fix70 (code audit + Fix65 28-item list status)
Fixed in Fix65-69 (do not regress): engine toggle (#15), monitor without
Shizuku auth (#16), empty rate-list crashes (#20), -1 Auto sentinel (#21),
QS tile null/lock (#22 part), manifest backup hygiene (#28), tiles-over-header
Z-order (68), dark tile blob shadows (68), dock fade/last row (68), blank
App List after Appearance (68), floating header/status band/pale icon square
(69). Deferred from Fix65, still open at Fix69:
- #17/#18 applied-dedupe not cleared on tile-off / pref edit / grant-while-
  foreground; tile-off + battery-disable don't re-apply per-app rate.
- #19 originals captured once forever; async restore can be lost on destroy;
  uninstall cannot restore.
- #20 stale in-process refresh-rate list never refreshed.
- #22 QS tile state not synced externally (`requestListeningState`).
- #23 Shizuku shell timeout/retry can block poller/teardown (~16s worst).
- #24 Permissions UI no live refresh after grant / binder listeners.
- #25 Continue gate: notification+battery required, Setup not (user decision).
- #26 Screen-off/AOD keeps forced rate; Play Store/unknown activity may leak
  previous rate (may be intentional).
- #27 `visible` entries for killed/uninstalled apps never expire.
- #5 Malay search keywords, #7 landscape squeeze, #8 accent row <348dp,
  #12 haptic preview, #14 English contentDescriptions.
New findings this audit (Fix69 code):
- A. Dock still translationZ 48dp (header reduced to 10dp in Fix69): large
  outline shadow above dock = possible muddy edge (Stage1 #6 gap).
- B. `activity_category_detail.xml` root still `?android:attr/colorBackground`
  while every other page is `?attr/drWindow`: status/page shade split on
  Category Detail (Stage1 #2 gap).
- C. `ForegroundDetectorService.onDestroy`: Kotlin lateinit throws
  (`Lx/d.g` + throw) if `defaultPreferences`/`onConfigurationChangeListener`
  null (early onCreate failure) — crash during teardown.
- D. `UsagePoller.poll()` builds + Log.d a string per usage event every 1s
  poll (1.5s window overlaps, duplicates): needless battery/log spam.
- E. Poll interval 1s + AppOps check each run is the main steady battery cost;
  screen-off already 4s no-query. Slowing risks rate-switch lag (deferred).

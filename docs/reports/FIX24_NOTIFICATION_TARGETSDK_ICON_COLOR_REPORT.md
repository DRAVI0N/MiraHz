# Fix24 — Notification permission, targetSdk 37, new icon, accent colors

Base: Fix23 source. Package/version/signing unchanged
(`com.mod.smarthertz`, versionName 0.5.6, versionCode 2147483647,
AOSP testkey v1+v2+v3, v4 off), so it installs over Fix23.

## 1. Notification permission (normal runtime dialog on first start)

Root cause found: the app already used the standard runtime request
(`Activity.requestPermissions(POST_NOTIFICATIONS)`) in
`PermissionsActivity.requestNotifications()` and
`DravionPermissionsSheet` (notification button), with the
`dr_notification_prompted` flag and a Settings deep-link only after a
denial with no rationale. But it was only triggered by tapping the
Notifications button on the Permissions page, and the full-page
"Choose what to allow Dravion to access" screen in the screenshot is
the OEM (ColorOS) permission-controller UI, which the app cannot
restyle. The old targetSdk (34) also made the app look legacy to the
system.

Fix:
- New `DravionUi.requestNotificationPermissionIfNeeded(Activity)`,
  called from `TabActivity.onResume()`: on API 33+, if not granted and
  never prompted, it marks `dr_notification_prompted` and issues the
  normal runtime `requestPermissions` dialog automatically on first
  start. No Settings redirect on first start.
- Denied once: never auto-requested again (flag). The Permissions page
  button remains the user-tapped path (re-request while rationale
  applies, otherwise notification Settings).
- Foreground service: channel is created in
  `ForegroundDetectorService` before `startForeground()` inside a
  try/catch, so a denied notification permission hides the FGS
  notification but does not crash the monitor.
- Honest caveat: the exact dialog presentation is system/OEM
  controlled. With targetSdk 37 + the standard runtime request this
  should now be the normal Android permission dialog; confirm on
  device (fresh install or clear data first).

## 2. "Built for an older version of Android" — targetSdk 34 → 37

- `apktool.yml` targetSdkVersion 34 → 37 (minSdk stays 30),
  `apktool.json` sdkInfo target 22 → 37 (so Apktool M rebuilds keep
  it), manifest compileSdk/platformBuild 31/12 → 37/17.
- Built with existing Apktool 2.10.0 / build-tools 34; resources link
  cleanly at target 37, no new toolchain needed. Existing resource
  IDs preserved via `public.xml` (new resources appended with fresh
  IDs).

Behavior-change audit (target 35/36/37):
- Edge-to-edge (35, enforced 36+): status/nav bar colors are ignored
  and content draws behind the bars. New `DravionInsets` pads the
  content root by system-bar insets (applied from
  `DravionUi.onContent`, so TabActivity shell + standalone Settings).
  Permissions/Tutorial already pad manually; CategoryDetail uses a
  `fitsSystemWindows` AppBar. All three are skipped to avoid double
  padding. Expect the header/dock to sit clear of the bars; there may
  be a slightly larger gap under the header (fixed 232dp pager margin
  now starts below the status-bar inset) — check visually.
- Predictive back (36+): `onBackPressed()` is no longer dispatched.
  New `DravionBackCallback` (extends the obfuscated
  `androidx.activity.OnBackPressedCallback`, `Lc/b`) registered on
  TabActivity's dispatcher in `onCreate`; it runs
  `DravionMainUi.handleBack()` and finishes otherwise. Tutorial's
  legacy `onBackPressed` was left (legacy/unused flow).
- Foreground service: type `specialUse` + `FOREGROUND_SERVICE_SPECIAL_USE`
  + subtype property already declared; 2-arg `startForeground` uses
  the manifest type. `specialUse` is not among the FGS types Android
  15 blocks from `BOOT_COMPLETED`; `UsageAccess.startForMode` catches
  `Exception` around `startForegroundService`, so a refused boot
  start cannot crash the receiver.
- Exact alarms: none used. Media/photo permissions: none.
  Exported components: all already explicit. Shizuku provider and
  `WRITE_SETTINGS`/`WRITE_SECURE_SETTINGS`/UsageStats unchanged.
- 16 KB page size: `lib/arm64-v8a/libtoolChecker.so` (RootBeer) has
  4 KB ELF LOAD alignment and cannot be relinked here. `zipalign -p`
  page-aligns it in the APK, and `RootBeerNative` catches
  `UnsatisfiedLinkError`, so on a 16 KB-page device the native root
  check may be unavailable but the app should not crash.
- Large screens (36+): portrait lock may be ignored on ≥600dp-wide
  devices; phones unaffected.

## 3. New app icon

Design: bold off-white "D" inside a lime refresh arc with arrowhead,
green Hz pulse waveform across the D, on dark olive-black
(#14200F) with a subtle ring — matches the in-app palette.
- Adaptive icon (`mipmap-anydpi/ic_launcher.xml` +
  `ic_launcher_round.xml`): vector background
  (`dr_launcher_background`), vector foreground
  (`dr_launcher_foreground`, content inside the safe zone), and a
  monochrome layer (`dr_launcher_monochrome`, D + arc) for themed
  icons.
- Legacy PNGs regenerated at mdpi–xxxhdpi: `ic_launcher.png`,
  `ic_launcher_round.png` (circular), `ic_launcher_foreground.png`
  (transparent). Old blue/yellow artwork replaced everywhere it was
  the launcher icon; `ic_launcher_background` color updated to
  #14200F. In-app logo/tile artwork (`dr_logo_circle_bg`,
  `@drawable/smartphone` QS tile) intentionally left.
- Preview: `Dravion_Fix24_icon_preview.png` in the output folder.

## 4. Accent color selection (Appearance)

- New "Accent color" card in `dravion_appearance.xml` (after Theme):
  six tappable circles — Lime (default), Blue, Teal, Purple, Pink,
  Orange — selected one gets a ring (`dr_accent_<name>_selected`)
  plus a ✓. Subtitle explains the Dynamic Colors interaction.
- Persisted as `dr_accent` in the existing `dravion_ui` prefs
  (default `lime`, so no change until picked).
- Applied via theme overlays `ThemeOverlay.Dravion.Accent.<Name>`
  defined in `values/styles.xml` (light: saturated primary, white
  onPrimary, pale sage/lime tints) and `values-night/styles.xml`
  (dark/AMOLED: pastel primary, dark onPrimary, dark sage tint).
  Overlays set colorPrimary/Variant/Dark, colorSecondary/Variant,
  colorAccent, colorOnPrimary/Secondary, colorControlActivated,
  drSage, drLime — covering dock pill, segments/chips, switches,
  FAB, buttons, rate pills, sheet/dialog accents (all attr-driven).
- `DravionUi.applyOverlays` rewritten with a helper
  (`applyOverlayByName`): Dynamic → AMOLED → Accent. Accent is
  skipped while Dynamic Colors is on (Dynamic overrides custom);
  picking an accent sets `dr_dynamic=false` and recreates the
  activity immediately (sheet dismisses, same as theme switching).
  Enabling Dynamic later keeps the saved accent but overrides it
  until Dynamic is turned off again.
- `DravionAppearanceSheet`: ACCENTS array, accentViews binding,
  `handleAccent`, `updateAccentSelection` (ring + check).
- Left hardcoded: `DravionPillStyler` contains literal lime hex
  values for permission-button styling; category header artwork and
  in-app logo keep their colors. Everything attr-driven follows the
  accent.

## Files changed

- `AndroidManifest.xml`, `apktool.yml`, `apktool.json` (targetSdk 37)
- `smali/com/mod/smarthertz/ui/DravionUi.smali` (accent getter,
  applyOverlays rewrite, requestNotificationPermissionIfNeeded,
  insets hook in onContent)
- `smali/com/mod/smarthertz/ui/DravionInsets.smali` (new),
  `DravionBackCallback.smali` (new)
- `smali/com/mod/smarthertz/ui/DravionAppearanceSheet.smali`,
  `smali/com/naprzod/smarthertz/views/TabActivity.smali`
- `res/layout/dravion_appearance.xml`, `res/values/styles.xml`,
  `res/values-night/styles.xml`, `res/values/strings.xml`,
  `res/values/colors.xml`, `res/values/ids.xml`,
  `res/values/public.xml`
- `res/drawable/dr_accent_*.xml` (12, new),
  `res/drawable/dr_launcher_*.xml` (3, new)
- `res/mipmap-anydpi/ic_launcher*.xml`, all `res/mipmap-*/ic_launcher*.png`

## Device test checklist (not device-verified here)

1. Fresh install / clear data: first start shows the normal
   notification permission dialog (not a full page), and no
   "built for an older version" dialog. Deny it: relaunch must not
   nag; Permissions page button still works.
2. Install over Fix23: data/settings kept.
3. Edge-to-edge: header clear of status bar, dock clear of nav bar,
   on App List/Categories/Permissions/Settings, Category detail,
   Appearance sheet; light/dark/AMOLED/dynamic.
4. Back gesture/button from Settings/Permissions page returns to the
   previous page; from App List exits.
5. Monitor/FGS still runs (notification visible if granted), Shizuku
   still works, refresh-rate switching still applies; reboot and
   confirm monitoring restarts if it was on.
6. New icon on launcher (square/circle/squircle masks, themed-icon
   mode if available).
7. Accent colors: pick each color in light, dark, AMOLED; check dock
   pill, segments, switches, FAB, buttons readable; picking a color
   turns Dynamic Colors off; turning Dynamic on overrides accent;
   choice survives relaunch.

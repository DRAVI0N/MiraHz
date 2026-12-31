# Changelog

## 0.12.14

- Popup hold, permanent rule: a popup or floating app over a forced-rate app is never counted as the foreground app, on both detection engines (Accessibility and Usage Access). No rate write and no foreground change while the popup is open. A real fullscreen or split-screen switch still applies the other app's rate.
- MiraHz's own windows hold the current rate instead of dropping it.
- A permanent checker keeps verifying the held rate and restores it if the system changes it.
- Verified by build and automated checks; on-phone proof of the popup-hold behaviour is still pending.

## 0.12.3 – 0.12.13

- Battery switches with estimated mAh/day, Event log switch, Diagnostics log auto-trim, and log date/time.
- Settings minimizable sections and vibration across the UI and sliders.
- Popup-hold fixes for both detection engines (Accessibility and Usage Access).
- Diagnostics Ultra Touch probes: no usable touch node exists on the tested OPPO phone, so the incorrect route was removed instead of claiming a toggle that does not work.

## 0.12.2

- Immersive status bar throughout the whole app: transparent edge-to-edge bars with the accent-tinted page background flowing underneath, so no separate strip appears on any screen.
- Search bars now match the app UI: card surface, accent glow, focus ring, pale icon circle and Clear pill, shared across App List, Settings and Diagnostics.
- Filter circle and unselected chips moved from white to the card surface.

## 0.12.1

- Nine new distinct category icons in one rounded-stroke family.
- Smarter categories: known-apps list, package/label guessing when the manifest category is missing, and manual category move by long-press, saved and included in backups.
- Minor fixes: empty categories show a zero count, larger refresh-rate text, long-press hint, fuller TalkBack labels, automatic list refresh on app install/uninstall, and dead strings removed.

## 0.12.0

- Support for more Android phones: Xiaomi/Redmi/POCO refresh method, 144/165 Hz panels where supported, corrected LTPO detection, and popup hold for Samsung, Xiaomi, Vivo, Huawei, Motorola, Sony and Google helpers.
- Per-brand permission guidance, foldable/tablet layout improvements, and boot improvements.

## 0.11.9

- Fixed the Accessibility service showing "Not working" on ColorOS after the popup-hold update.
- The interactive-windows flag is now applied at runtime after the service binds, and the service is crash-proof.

## 0.11.8

- Popup hold: Game Space and floating popups no longer drop a game from 120 Hz to Auto.

## 0.11.7

- Audit fixes across the engine, Wireless debugging, backup/restore, pill messages, sliders and accessibility labels.

## 0.11.6

- Navigation dock glow redesigned to match the reference: small accent dash above the dock with a soft tilted glow.
- Value Bubble sliders everywhere, including Animation Scale.

## 0.11.5

- MiraSoft Rounded is now the only font in the app; all old fonts were removed.

## 0.11.4

- Stale crash reports from older versions no longer force-open Diagnostics on a new build.

## 0.11.3

- Large bug-fix release: engine serialization, shell result checks, bounded Wireless connect, full Diagnostics information, backup validation and more.

## 0.11.2

- Appearance sheet theme matching, AMOLED option disabled in Light theme, slider and Diagnostics improvements.

## 0.11.1

- Fixes for engine log spam, glow, Diagnostics filtering and pill theming.

## 0.11.0

- MiraHz was rebuilt from scratch as an original Java + Jetpack Compose app. No other app's code, assets or branding were copied.
- Same package name, so existing settings carry over.

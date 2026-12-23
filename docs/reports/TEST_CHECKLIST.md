# Dravion v0.5.15 device checklist

Run on the OPPO Find X9 Pro (PLG110), ColorOS China, Android 17. These device checks have not been performed in this workspace.

## Launch and four-page navigation

- Fresh-launch with all requirements granted. Confirm App List opens as page 0.
- Fresh-launch with one or more requirements missing. Confirm TabActivity opens page 2 (Permissions), not a separate permission Activity or redirect loop.
- Verify page order and content: 0 App List, 1 Categories, 2 Permissions, 3 Settings.
- Tap each dock item and swipe between every adjacent page. Confirm each dock item alone is highlighted for its matching page.
- Press Back from Permissions and Settings opened by dock, Settings row, and swipe. Confirm Back returns to the preceding page and never toggles indefinitely.
- Recreate TabActivity on all four pages. Confirm the selected page, title, dock highlight, content, and Settings search state remain usable.
- Open Permissions from both the shield dock item and Settings > Permissions. Confirm both open page 2 with the shared dock visible.

## Permissions page

- Confirm Setup, Usage Access, Shizuku, Notifications, and Battery Unrestricted cards remain visible.
- Grant and revoke each available permission. Confirm statuses refresh when returning from system settings and granted rows display “Granted.”
- Stop Shizuku and verify the status directs the user to start Shizuku; restart it and verify the status refreshes.
- Deny notification permission, tap Grant again, and confirm Android's notification settings open only when the runtime prompt is no longer available.
- Confirm no automatic navigation occurs while the page is open. Continue is disabled until the existing readiness predicate is met; tapping enabled Continue opens App List.
- Verify the Battery Unrestricted button and ColorOS background/auto-launch guidance.

## Settings and spacing

- Open Settings from the dock and verify every existing setting/search control is present and responsive.
- Confirm Settings and Permissions begin immediately below the shared header, without the former 232dp gap or overlap with the dock.
- Scroll Settings, navigate away, and reopen it. Confirm the page starts at scroll position 0.
- Repeat in Light, Dark, and AMOLED modes; verify backgrounds, cards, and text remain readable.

## App List and Categories

- On a clean first load, confirm the loading indicator appears while app data loads and disappears when data arrives.
- Navigate App List > Categories > App List repeatedly. Confirm the already-loaded list renders immediately without a blank/loading flash.
- Confirm the App List's search, filter chips, view controls, app picker, and refresh-rate row still work.
- Confirm category tiles have no olive image box, show the category name centered, and retain the Hz row and category click behavior.

## Build and diagnostics

- Build/sign/install the source using Apktool M and verify a clean launch.
- Capture logcat while opening each page, swiping, pressing Back, recreating the Activity, and returning from permission settings. Check for VerifyError, missing resource/class, lifecycle, and view-binding failures.
- Record actual build/package version and device results. The source-only version string does not change `apktool.yml`.

## Verification status

- **Statically checked:** source paths and routing logic only.
- **Assembled:** clean test APK assembled successfully with Apktool 3.0.3; no APK is included in the ZIP.
- **Device-tested:** not tested. Complete the checks above on the target device before calling behavior fixed on-device.

## Fix 20 additional foreground reliability checks

- Launch a configured game and immediately open a popup; confirm the game's Hz remains active.
- Restart the monitor while the game has been running longer than 10 minutes; confirm the game is reconstructed and its rate applies.
- Open a non-launcher system activity after leaving the game; confirm System Default restoration occurs.
- Stop the service while a refresh-rate command is in flight; verify no stale command overrides restoration.
- Change per-app and category rates while the corresponding app is active; verify immediate reapplication (this behavior remains pending implementation in this initial Fix 20 patch).


## Fix 20 Part 2 — Additional checks
- [ ] Build with Apktool M 2.4.0.
- [ ] Confirm UsagePoller logs package transitions during game -> popup -> Home.
- [ ] Confirm hold log appears while selected game remains visible behind popup.
- [ ] Confirm restoration-submission log appears after leaving the game.
- [ ] Correlate ShizukuShell output/exit-code logs with restoration.
- [ ] Verify no stale command overwrites the restored system rate.

Not included: snapshot lifecycle reset, synchronous shell queue/drain, and app/category preference listener expansion. These require command-completion and preference-store mapping; speculative changes could overwrite the user's system refresh baseline or introduce shutdown deadlocks.


## Fix 21 additional validation
- [ ] Confirm `UsagePoller` logs event type, package, activity class, and timestamp for each returned UsageEvents event.
- [ ] Open a configured game, show a popup, and confirm the hold log appears with the game package while the game rate remains applied.
- [ ] Dismiss the popup and confirm the game remains correctly configured.
- [ ] Switch away from the game and confirm the hold log stops and the new foreground app is processed.
- [ ] Stop/restart the service while a refresh-rate command is in progress; confirm restoration occurs only after the poller worker exits.
- [ ] Repeat the shutdown test with Shizuku unavailable/revoked and with the screen turning off.
- [ ] Verify no service teardown hang and confirm interrupt handling if Android interrupts the destroying thread.
- [ ] Re-test popup-over-game behavior on ColorOS; do not treat stale STOPPED-event recovery as solved by this patch.

# Dravion Fix 20 — Foreground Reliability (initial patch)

Source: `Dravion_v0_5_15_fix19_PopupHold.zip`

## Changes

### `smali/com/mod/smarthertz/usage/UsagePoller.smali`
- Increased the initial UsageEvents replay window from 10 minutes to 24 hours so a service restart has a better chance of reconstructing a long-running visible activity.
- During event replay, seeds `heldPkg` and `heldCls` from a configured resumed activity. A subsequent popup resume does not replace that held package while it remains in the tracked visible set.
- If replay finds a configured visible app behind a popup, applies that held app rate before taking the normal popup early-return path.
- Uses the existing `isConfigured()` and `isVisible()` methods; no game-specific package logic was added.

### `smali/com/naprzod/smarthertz/services/ForegroundDetectorService.smali`
- Removed the launcher-whitelist early return from the package/activity handling path. ActivityInfo-resolvable non-launcher activities can now reach the configured-rate/System Default decision.
- Reordered service teardown to stop the poller before requesting original refresh-setting restoration.

## Not yet implemented / remaining risks

- The 24-hour UsageEvents replay is a bounded reconstruction strategy, not a guaranteed authoritative snapshot. OEM event retention and missing STOPPED events can still affect state.
- `UsagePoller.stop()` uses `quitSafely()` but does not join/drain an already executing poll. A shutdown race with an in-flight Shizuku command is therefore not fully eliminated.
- The original refresh-setting snapshot lifecycle is unchanged. Do not reset the saved flag blindly: doing so while Dravion has overridden system settings could capture Dravion's own values as the new baseline.
- Per-app/category preference-change invalidation is not yet implemented.
- Detailed state-transition diagnostics are not yet implemented.

## Validation status

- Static source edits applied.
- Branch-label/reference scan: passed for the edited Smali files.
- Apktool M / Apktool assembly: not run in this environment; no Apktool executable or Smali assembler is available here.
- Device testing: not performed.

# Dravion Fix 21 — Poller Diagnostics and Shutdown Drain

Source: `Dravion_v0_5_15_fix20_part2_Diagnostics.zip`

## Changes

### `smali/com/mod/smarthertz/usage/UsagePoller.smali`
- Corrected the popup-hold diagnostic branch. The message is now emitted only when the configured held package is still tracked as visible and the poller actually preserves it over a popup foreground event. The held package is included in the message.
- Replaced package-only UsageEvents logging with structured event diagnostics containing event type, package, activity class, and event timestamp.
- `stop()` now marks the poller inactive, removes queued callbacks, requests safe thread shutdown, and joins the worker before returning. This drains an in-flight poll (including its synchronous Shizuku command) before `ForegroundDetectorService.onDestroy()` proceeds to restore the original refresh settings. If interrupted, the join continues until the worker exits and the interrupt status is restored afterward.

## Deliberately unchanged
- The visible-activity tracker still retains PAUSED activities and removes them on STOPPED. Automatically expiring paused activities could break popup-over-game handling, so stale ownership remains a device-validation item rather than receiving an unsafe timeout.
- The 24-hour initial UsageEvents replay remains unchanged.
- The existing original-refresh-setting snapshot lifecycle remains unchanged.
- No package-specific game logic, UI, category adapter, Shizuku permission flow, or refresh strategy was changed.

## Validation status
- Static patch and label/reference checks performed.
- Apktool/Smali assembly and device testing have not been performed in this environment. Treat this as a patched source ZIP, not a verified installable APK.

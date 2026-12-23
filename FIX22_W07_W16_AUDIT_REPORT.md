# Dravion Fix 22 — W07 to W16 Audit Report

Baseline: `Dravion_Fix22_W01-W06_Source.zip`, carried forward from the user's verified Fix 21 baseline. Fix 21 poller diagnostics and shutdown-drain code were preserved. W01–W06 files were not altered during this audit.

## W07 — Shizuku integration audit
**Result: PASS (static inspection).**
- `DravionShizukuProvider` extends the bundled Shizuku provider and registers a sticky Binder-received listener.
- Manifest provider authority is `com.mod.smarthertz.shizuku`, exported as required by the Shizuku provider integration, protected by `INTERACT_ACROSS_USERS_FULL`, and declares V3 support.
- `ShizukuAccess.hasPermission()` requires both a live Binder (`pingBinder`) and granted app permission (`checkSelfPermission`).
- Permission request code is centralized as `0x1006`; the status listener handles the same code.
- `ShizukuShell` queues normal calls on a single-thread executor and provides a synchronous `runNow` path; refresh-setting commands call the Shizuku shell wrapper.
- Runtime Binder lifecycle, authorization prompts and command execution still require device verification.

## W08 — Foreground detection audit
**Result: PASS with device-dependent behavior unverified.**
- `UsageAccess.isGranted()` checks `OPSTR_GET_USAGE_STATS` using AppOps and handles MODE_DEFAULT with a manifest permission fallback.
- `UsageAccess.startForMode()` explicitly starts `ForegroundDetectorService`; `stop()` stops it.
- `UsagePoller` uses `UsageStatsManager.queryEvents()` and tracks resumed/paused activity events. The first poll replays a 24-hour window; subsequent polls re-read a 1.5-second overlap to reduce missed late events.
- Polling requires Usage Access. Shizuku authorizes shell execution; it does not replace Usage Access event visibility.
- Android/OEM background restrictions and real event ordering require device testing.

## W09 — Refresh-rate switching and restoration
**Result: PASS by static call-chain inspection; device execution unverified.**
- The display helper builds `settings put system` commands for `peak_refresh_rate`, `user_refresh_rate`, and `min_refresh_rate`, plus the applicable global/secure settings paths.
- Commands route through `ShizukuShell.run()`.
- Original values are captured before modification (`captureOriginals`) and restored through `restoreOriginal()` using saved preferences. The service calls restoration from `onDestroy()` after stopping the poller.
- Static inspection found no confirmed duplicate key append in the inspected `peak_refresh_rate` command builder; the apparent duplicate in an earlier combined terminal excerpt was an overlapping-output artifact.
- Must verify actual setting values and restoration on the target ColorOS device; OEM policy may ignore or rewrite settings.

## W10 — Popup-over-app handling
**Result: PASS by static inspection; multi-window behavior needs device testing.**
- Poller tracks visible package/activity identities and retains a configured `heldPkg` while that package remains in the visible set.
- During event replay it seeds the held configured package, and after replay it reapplies that package's rate if it remains visible and differs from the currently applied package.
- When another package becomes the foreground event over a still-visible configured app, the poller logs the hold path and avoids switching away from the held app.
- This is UsageEvents-based visibility inference, not a guaranteed complete picture of every OEM floating-window mode.

## W11 — Application filtering
**Result: PASS by static inspection.**
- Filter selection and normalized search query are retained in static state and notify active list instances.
- Search query is trimmed and lowercased; adapter filtering uses `contains()` matching.
- System-app classification is cached using `ApplicationInfo.flags & FLAG_SYSTEM`.
- App-list data is cached after load and refreshes the filter after the list is updated.
- Confirm filter labels, empty state, case-insensitive search, and refresh after returning from detail/settings screens on device.

## W12 — Poller and shutdown-drain regression
**Result: PASS by static inspection; deadlock/stall testing remains necessary.**
- Fix 21 structured UsageEvents diagnostics and popup-hold diagnostics are present.
- `UsagePoller.stop()` clears `active`, removes pending callbacks/messages, calls `quitSafely()`, then joins the worker thread before returning. If called from the worker itself, it avoids self-join.
- Interrupted joins retry until the worker exits, then restore the caller's interrupt flag.
- `ForegroundDetectorService.onDestroy()` calls its poller stop path before `restoreOriginal()`.
- This preserves the required ordering that prevents an in-flight poll from writing a new rate after restoration. The join is unbounded; a permanently stuck shell operation could delay service destruction, so exercise command timeout and shutdown under load on device.

## W13 — Integration
**Result: PASS by static wiring inspection.**
- Engine permission checks, Shizuku request flow, Usage Access setup, foreground service start/stop, poller, display helper and restoration paths are connected.
- The manifest declares the foreground detector service as non-exported with `specialUse` type and the required subtype property.
- No package-name, engine, poller, Shizuku provider, or Fix 21 shutdown-drain changes were made during this audit.

## W14 — Smali verification
**Result: PARTIAL PASS (structural static checks only).**
- Scanned 2,194 Smali files under the primary `smali/` tree.
- No unresolved branch labels were found by the static label-reference scan.
- This is not equivalent to assembling Smali. Register typing, invoke signatures, payload correctness, verifier constraints, and dex assembly remain unproven until Apktool/Smali assembly succeeds.

## W15 — APK compilation
**BLOCKED — build tool unavailable in this environment.**
- `apktool` and a standalone `smali` assembler are not installed or present as local JARs.
- Java is present, but the source archive does not include the build toolchain.
- No APK was generated. The project must be built in Apktool M on the user's Android device, following `BUILD_INSTRUCTIONS.md`.

## W16 — APK integrity verification
**BLOCKED — no APK exists to inspect.**
- APK ZIP structure, DEX count, manifest/package metadata, signing certificate, and installability cannot be verified without a compiled APK.
- The delivered source ZIP itself passed ZIP integrity testing (`zipfile.testzip()` returned `None`). This validates only the source archive, not an APK.

## Changed files in W07–W16
- `FIX22_W07_W16_AUDIT_REPORT.md` (this report only).
- No runtime source files were modified in this audit phase.

## Final status
W07–W13 passed static integration review. W14 passed only a branch-label structural scan. W15 and W16 are blocked by the unavailable Apktool/Smali toolchain and absence of a compiled APK. No compilation, installation, or on-device test is claimed. The Fix 21 baseline and W01–W06 implementation remain intact.

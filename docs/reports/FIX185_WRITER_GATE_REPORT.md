# Fix185 v0.9.135 — Writer Gate (Modify OR Shizuku everywhere)

Date: 2026-12-26. Base: Fix184. Phone screenshot: Active Engine
"None — needs permission", subtitle "Shizuku permission still
writes rates", toast "Shizuku must also be authorized" even
though Fix184 direct writer existed.

## Root cause
Fix184 added the direct writer + first-run gate, but the engine
gates still called isShizukuAuthorized: DravionEngine.isReady
(switch/nextForSwitch/requestSwitch/applyPending/isActiveReady),
detectorMode (Accessibility + Usage fallback; pill via
effectiveEngine), openPermission (detection granted -> Shizuku
flow), DravionSmart.applyRate + Service OFF log,
DravionAccessibilityService disconnect restore,
DravionSelfCheck fallback availability, Diagnostics writer row,
and SettingsUi toggleEngine toast split.

## Fix
All above now use DravionDirectWrite.writerReady =
canWrite (Modify system settings) OR Shizuku authorized.
Usage + Modify and Accessibility + Modify switch and run with
Shizuku off. openPermission: explicit "shizuku" still opens the
Shizuku flow; usage/accessibility with a ready writer returns
with a ready toast. Toasts/subtitles/intro updated.
Intentionally still Shizuku-only: Accessibility keep-alive
rebind, Animation Scale, overlay Panel dump, explicit Shizuku
status/setup buttons, WRITE_SECURE_SETTINGS setup grant.

## Proof (static/build only, phone proof pending)
- Checker writer_gate_issues: FAIL Fix184 (16 issues),
  PASS Fix185 source + re-decoded APK.
- Invoke checker, all-options (lost=0), rebuild, zipalign,
  apksigner v1+v2+v3, aapt, INTERNET=0: see delivery report.

## Phone test
1. Install over Fix184, settings preserved.
2. Modify ON, Shizuku stopped, Accessibility OFF, Usage
   engine: pill shows Usage Access (not None), Free Fire 120Hz.
3. Switch Usage -> Accessibility (Accessibility ON, Shizuku
   off): switches, no Shizuku toast, rate applies.
4. Switch back to Usage: works. Subtitle says Modify/Shizuku.
5. Modify OFF + Shizuku ON: fallback still switches/runs.
6. Both writers off: clear Modify-or-Shizuku toast, no crash.
7. Service OFF -> Auto with Modify only; ON resumes.
8. Diagnostics ENGINE row writer: modify/shizuku ready.

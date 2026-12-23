# Fix116 v0.9.66 — 90Hz distinct value + Accessibility not-running prompt

## Bug
Selecting 90Hz gave 120Hz. In `h3/d.f()` (FORCED path, used on
ColorOS/OPPO via Auto) any value above 65 was replaced with 1 for
both `peak_refresh_rate` and `min_refresh_rate`, so 90 and 120 both
wrote `peak=1, min=1` and the device ran at max (120).

## Fix — write paths in h3/d
- `f()` FORCED: <=65 writes actual Hz (60 -> peak/min 60, unchanged);
  >=120 writes 1/1 (unchanged, working max behaviour); between
  (66-119, e.g. 90) writes actual peak/min (90 -> 90/90), distinct.
- `e()` OnePlus: global `oneplus_screen_refresh_rate` enum kept
  exactly (auto->2, <65->1, >=65->0); the enum alone cannot tell 90
  from 120, so it now also writes actual `peak_refresh_rate`,
  `user_refresh_rate`, `min_refresh_rate`. 60/90/120 distinct.
- `a()` AOSP: already writes actual peak/user/min. No threshold.
- `g()` Samsung: already writes actual peak (k) and min; secure
  `refresh_rate_mode` is a mode flag, not the rate. No 65 threshold.
- Auto (rate 0): k()=max supported, l()=min supported; FORCED with
  max>=120 still writes 1/1 as before.

## Expected SurfaceFlinger latency (static reasoning, no device)
`dumpsys SurfaceFlinger --latency` frame interval ns = 1e9/Hz:
60Hz = 16666667, 90Hz = 11111111, 120Hz = 8333333.
Before: 90 selection wrote same 1/1 as 120 -> 8333333.
After: 90 writes peak/min 90/90 -> expect 11111111.

## Accessibility enabled but not running
New `DravionEngine.isAccessibilityStuck()` = enabled in Settings
(`accessibility_enabled` + service listed) AND service `running`
flag false.
- Settings Active Engine pill (`effectiveEngine`): stuck + Usage
  fallback -> "Usage Access — Accessibility not running, toggle it
  off/on"; stuck + no fallback -> "Accessibility not running —
  toggle it off/on".
- Settings toast once on transition into stuck state:
  "Accessibility is enabled but not running. Toggle MiraHz
  Accessibility off and on in Accessibility settings."
- Permissions sheet Accessibility status: "Enabled, not running —
  toggle off/on" instead of "Ready".
Detector fallback behaviour (Usage polling) unchanged.

## Probable bugs checked
1. v3 register in f() reused as array index 1 later — not clobbered.
2. Rate 0/auto on 90Hz-max panel writes 90/90 not 1/1 — still 90.
3. e() register count raised (.locals 9), no param aliasing.
4. Toast repeat: only when pill text changes into stuck label.
5. Stuck check null context: isAccessibilityEnabled resolves/guards.

## Test list (phone)
1. Install over 0.9.65, settings kept, app opens.
2. Per-app 60Hz -> overlay/system 60; dumpsys latency 16666667.
3. Per-app 90Hz -> 90 (not 120); latency 11111111.
4. Per-app 120Hz -> 120; latency 8333333.
5. Auto/unconfigured -> original rate restored.
6. Category 90Hz same as per-app 90Hz.
7. Accessibility on+running: engine pill Accessibility, rates apply.
8. Accessibility enabled but killed/not running (toggle in system
   settings / force-stop service): pill shows not-running message,
   toast appears, Permissions status says toggle off/on, Usage
   fallback still applies rates if granted.
9. Toggle Accessibility off/on -> running again, pill back to
   Accessibility, 90Hz still 90.
10. Refresh method AOSP and Samsung explicit: 60/90/120 distinct.

## Overlay engine (same build)
- Settings > Display: new **Overlay engine** row under Show refresh rate. Choices: Panel mode (default), Live estimate, Auto. Saved `dr_overlay_engine` in dravion_ui prefs, backup/restore included + validated (`panel|live|auto`); old backups without it keep current.
- **Panel**: background Shizuku poll ~1s, `dumpsys SurfaceFlinger --latency | head -5`, first stdout line = period ns, Hz = round(1000000000/value), snapped. 16666667->60, 11111111->90, 8333333->120. No Choreographer. Failure shows `-- Hz`.
- **Live**: existing Choreographer estimate, label `~90 Hz`; sampleTimeout divide-by-4 decay removed; no frames shows `idle`, not 1Hz.
- **Auto**: Panel first; Shizuku/command/parse failure falls back to Live, retries Panel every 5s; Settings value shows active: `Auto (Panel mode)` / `Auto (Live estimate)` (service writes `dr_overlay_active`); overlay label also differs (`90 Hz` vs `~90 Hz`/`idle`).
- Only screen on + overlay enabled: tick checks PowerManager.isInteractive, screen off stops sampling/polling and hides label. Drag/size/colour/accent unchanged. Old dumpsys-display below-60 override removed so engine value is authoritative. **No SF 1034**: toggle flow now always uses own overlay.
- Diagnostics: raw panel line + Hz, and errors (raw capture, max 120 chars), logged deduped on change only so 1s polling cannot spam.
- Honest: cannot verify here that --latency first line changes with rate on ColorOS; logic mapping above is static. Phone test: Panel at 60/90/120 check overlay + Diagnostics raw 16666667/11111111/8333333; Live shows ~ and idle on static screen; Auto with Shizuku killed falls back Live and Settings shows Auto (Live estimate), restore Shizuku returns Panel; screen off/on; backup/restore keeps engine choice.
- Changed files (overlay): res/layout/dravion_settings.xml, res/values/strings.xml, res/values/public.xml, DravionSettingsUi.smali (+$18,$22,$23), DravionRateOverlayService.smali (+$Panel), DravionBackup.smali. Also fixed Settings search arrays (indices after Show refresh rate all overwrote index 7; now 15 rows incl. Overlay engine).

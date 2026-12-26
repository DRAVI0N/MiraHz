# Fix178 v0.9.128 — Accessibility self-check + detailed Diagnostics

Approved plan (2026-12-26 voice call, plan shown in chat first,
"Plan approve hai, banao"). Base Fix177. Static/build proof only,
phone unproven, GitHub not pushed, pull-to-refresh untouched.

## What was wrong

`detectorMode()` already fell back when Accessibility was disabled,
not running, or Shizuku unauthorized — but bound-but-dead
(toggle ON, `running=true`, no events) counted as healthy, and
keep-alive stopped at `running=true`. Diagnostics log was one
monospace TextView with no level/tag/filter/search/pause.

## Changes

- New `DravionSelfCheck` (original code): on TabActivity resume,
  2.5s delayed check requires a real Accessibility event around
  resume (stamp −2s window). Fail → temporary Usage fallback
  (preference stays Accessibility), `Engine.sync()` starts Usage
  polling + keep-alive rebind, one bottom-sheet popup per episode
  ("Accessibility is not working", OK / Accessibility settings;
  honest message when Usage is also unavailable). Real event
  returning clears fallback, auto-resumes Accessibility, logs
  "working again", no second popup.
- `DravionEngine.detectorMode` consults `isFallback()`;
  `effectiveEngine` pill: "Usage Access — Accessibility not
  working"; keep-alive rebinds while fallback even if running
  (existing 45s throttle + retry cap 5 reused).
- Desired vs actual Hz snapshot on check; mismatch alone never
  triggers fallback (LTPO/game cap/override), only corroborates
  in popup/log. Diagnostics info card gains SELF-CHECK row
  (result, desired, actual, fallback state).
- Per-app failure: hooked in `DravionSmart.noteDispatch` (both
  engines, post-override rate). Desired ≥90 Hz verified after
  4s against foreground package + requested rate + actual mode
  Hz. Failure logs always; notification on new
  `mirahz_selfcheck` channel: "MiraHz could not apply 120 Hz —
  <app> is running at 60 Hz. It did not work on this app."
  Caps: same app once per 6h, max 3/day (prefs in dravion_diag).
  Accessibility dead at that point also sets fallback + sync;
  background gets notification only, popup only on app open.
- New `DravionDiagLog` (original code; LogFox screenshots were
  inspiration only): parses each log line into time, level badge
  V/D/I/W/E/F/S (letter + colour, never colour alone), tag
  (Accessibility/Engine/Self-check/Overlay/Shizuku/Usage/
  Battery/Smart/Backup/Diagnostics/MiraHz), message. Search box,
  Filters bottom sheet (Enabled checkbox, Including field,
  Log levels VERBOSE/DEBUG/INFO/WARNING/ERROR/FATAL/SILENT,
  Close; empty field = no filter), "Showing X of Y logs" count
  with active-filter summary, Pause/Play (2s live refresh, rows
  container only so search focus survives), render cap last 300
  matching rows. Copy/Export use filtered text while a filter
  is active and toast says "Filtered log copied/exported".
  MiraHz card/button drawables, theme colours, 48dp targets,
  English text, Light/Dark/AMOLED via existing colour attrs.
- New classes were written in Java, compiled, dexed and
  disassembled to smali (register-safe by construction); two
  checker wide-merge flags on dead registers were removed by
  method splits, not by weakening the checker.

## Probable bugs addressed

Fresh-process late event (2.5s grace), popup spam (per-episode
flag), fallback stuck (event auto-resume), rebind loop (existing
throttle/cap), Hz false alarm (corroborating only, post-override
desired), notification spam (6h + 3/day), log jank/search focus
(300-row cap, rows-only render), filter state reset (static
state, sheet rebuilt from state), smali VerifyError (compiled
code + checker), Usage-unavailable popup honesty.

## Proof (filled after build)

- Smali checker: FAIL fix177 (9 new-rule issues), PASS fix178
  source + re-decoded APK.
- Invoke checker + all-options check: see delivery report.
- Rebuild, zipalign, apksigner v1/v2/v3 (v4 off), aapt
  com.rrs.dravion / 0.9.128 / no INTERNET.

## Phone test pending

Accessibility healthy open (no popup); Accessibility dead/killed
open (one popup, Usage fallback, pill truthful); recovery
(auto-resume, no second popup); desired 120 mismatch case;
per-app failure notification + caps; Diagnostics levels/tags/
search/filter count, pause/play, filtered copy/export;
Light/Dark/AMOLED screenshots.

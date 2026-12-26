# Fix204 v0.9.154 - overlay late + Chowkidar 5 + developer rate

## Root cause (log mirahz-log_2_0_mnt4.txt)
overlay panel error raw=-1 while Wireless shell connect rounds
ran. Panel/Dump probes shared the single shell executor and
captureShizukuOnly routed to chosen Wireless, running full
connect/auto-enable rounds (tens of seconds) before failing.
Auto showed stale -- Hz meanwhile. Live rested 2.2s + 250ms
burst + EMA 0.65, tick 250ms, panel poll 1s, panelResult/
dumpResult posted ticker without removing it (duplicate chains),
themeKey rebuilt every tick.

## Fix
- Dedicated overlay executor; captureOverlayFast Shizuku-only,
  2s cap, never Wireless; no Shizuku = null at once.
- Auto instant Live while no panel value; panel success switches
  back. Live rest 700ms, burst 120ms/24 frames, EMA 0.8, tick
  100ms, panel poll 500ms, ticker removeCallbacks dedupe, theme
  check at most every 500ms.
- Chowkidar Fix203: plain 5555 opt-in UI warning default off;
  Forget honest clear rc + opt-in off; 5555 never overwrites TLS
  cached port; backoff failure logs once per window (capture +
  keepalive); Test/Start-without-Wi-Fi bypass plain throttle.
- Developer refresh rate: user shell try did not turn it on.
  New row writes Settings.System show_refresh_rate directly via
  Modify system settings (target22 direct route, no shell),
  readback + Diagnostics log + honest toast. If readback=1 but
  no system number, ColorOS ignores key; MiraHz overlay works.

## Proof
Checker overlay204 FAIL Fix203 (17) -> PASS Fix204 source +
re-decoded. Invoke/all-options/rebuild/sign in final report.

## Phone test
Overlay Panel/Auto/Live rate change speed; Wireless chosen +
adbd down overlay still updates; plain opt-in toggle + Test;
Forget log rc; Developer refresh rate toggle + Diagnostics
readback + system number appears or not.

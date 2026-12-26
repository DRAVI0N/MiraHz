# Fix205 v0.9.155 - plain-first + diagnostics newest first

## Root cause (log mirahz-log_3_1_tp5o.txt)
Plain 5555 connected without Wi-Fi twice (12:20, 12:22) and
developer show_refresh_rate readback=1 works. But plain was
tried only after TLS cached port 45011, mDNS and a cached
retry, behind the TLS backoff gate, always setprop-restarting
adbd behind a 5-minute throttle. Keepalive reconnect (12:23)
therefore went TLS 45011 + auto-enable rounds 1-3, failed,
backed off, and later attempts repeated the round/log spam
while the working plain route was never prioritised.

## Fix
- Plain-first: if the plain-ADB opt-in is ON, every
  connectLocked attempt (rate writer, Test, Start without
  Wi-Fi, keepalive reconnect - all share this path) tries
  plain 127.0.0.1:5555 first, before TLS cached port, mDNS,
  auto-enable rounds and the TLS backoff gate.
- Direct connect first: if 5555 already listens, connect
  directly with no setprop/adbd restart. The Shizuku setprop
  restart runs only after a direct failure, throttled to
  once per 60s; user Test / Start-without-Wi-Fi bypasses the
  throttles. Plain probe attempt lines are not logged.
- Quiet failure: a plain failure is quiet for 15s (no socket
  or log spam from rate writes), then plain is tried first
  again. TLS fallback still runs after a plain failure.
- TLS auto-enable rounds are skipped entirely while plain
  worked in the last 10 minutes (one log line says so);
  rounds only run as fallback when plain failed and has not
  worked lately. Per-round "adbd not up yet", retry-loop
  throttled and round 2/3 key-write logs removed: one
  backing-off failure line per window (existing doubling
  backoff 30s<<streak capped 5min unchanged). Keepalive
  loss/fail logs both quiet-gated once per window.
- Preserved: opt-in warning/default off, Forget clears 5555
  honestly + opt-in off + plain state reset, opt-out resets
  plain state, 5555 never overwrites cached TLS port, ANR
  guards, Fix204 overlay/developer features.
- Diagnostics: display list is newest first (newest 300 rows
  rendered in reverse; title/count say so). Copy/export stay
  chronological for debugging and the title labels that
  ("copy/export chronological"). Search/filter/pause/clear
  unchanged - only render order changed, no extra copies.

## Proof
- Checker plain205_issues: FAIL Fix204 (25 issues) -> PASS
  Fix205 source (212 files, 1475 methods, 0 issues) and PASS
  re-decoded APK (212 files, 1475 methods, 0 issues).
- invoke_target_check Fix205: 2374 bundled classes, 209
  Dravion files, 11131 invokes, 0 missing, 0 access problems.
- all_options_check Fix204->Fix205: classes 209/209,
  row_ids 376/376, pref_keys 386/386, permissions 18/18,
  components 14/14, layouts 12/12, lost=0, package
  com.rrs.dravion unchanged.
- Rebuild apktool, zipalign -c OK, testkey sign v1+v2+v3
  true, v3.1/v4 false, apksigner verify --min-sdk-version 21
  Verifies. aapt: com.rrs.dravion versionCode 2147483647
  versionName 0.9.155, sdkVersion 30, targetSdkVersion 22.
  APK 858 files (same count as Fix204), 5020045 bytes.
- Java-src mirror DravionWireless.java updated to match.
  DravionDiagLog has no Java mirror.

## Phone test (not done by Muse)
Plain opt-in ON, Wi-Fi off: Test connection logs plain-first
connected with no TLS rounds; kill/reconnect and keepalive
loss reconnect via 5555 directly (no setprop line while it
listens, no 45011 rounds); Free Fire 120Hz. Plain opt-in OFF:
TLS path as before. Diagnostics: newest log on top, search/
filter/pause/clear work, Copy/Export paste is chronological.
Forget log rc honest, opt-in off.

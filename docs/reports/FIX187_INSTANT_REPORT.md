# Fix187 v0.9.137 — Turant dispatch + toast gate
Date: 2026-12-26. Base Fix186.
- Usage poll 1s -> 500ms; same-app watchdog 30s -> 3s.
- Writer change (Modify/Shizuku) resets dedupe, current app
  re-dispatches same poll. Held dispatch sets lastDispatch.
- Usage+Modify (Shizuku off): Accessibility keep-alive retry
  and "retrying via Shizuku" toast suppressed.
- Crash audit: crash file 26_12-01-14-15 has no FATAL/AndroidRuntime
  (only Oplus NoSuchMethodException warnings, chunk 200).
  Fix186 putKey caller catchall, poller run catchall, FGS unchanged.
Proof: checker FAIL186(6)/PASS187+redecoded, invoke 0/0,
all-options lost=0, rebuild/zipalign/apksigner v1+v2+v3,
aapt 0.9.137 INTERNET=0. Phone test pending.

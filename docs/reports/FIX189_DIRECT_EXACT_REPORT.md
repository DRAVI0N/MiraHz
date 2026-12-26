# Fix189 v0.9.139 — direct-write exact failure / optional keys
Date: 2026-12-26. Base Fix188.

Phone evidence: log 02:41:52 and 02:48:19 "Rate writer: direct
system write failed, falling back to Shizuku shell"; Shizuku off
=> Free Fire dispatch 120Hz but panel stuck 60. 02:41:41 log
"Modify system settings is off", then direct attempted, so
canWrite became true between; failure was a system key
put/delete returning false in tryDirect (global/secure failure
already had its own log/success path). The per-key detail
builder (ns:key=value(failed)) was built then discarded on the
hard-fail path, so the exact key/reason never reached
Diagnostics.

Diagnosis: batch on OPPO FORCED path is system peak=1, min=1,
user=1. Suspects: (a) user_refresh_rate=1 is not a valid user
rate, ColorOS clamps/rejects it and a stale user=60 cap stays;
SmartHertz never wrote user. (b) peak/min=1 readback normalised
by ColorOS to real max (120) counted as numeric mismatch.
Either made the whole batch "fail" and fall back to a dead
Shizuku shell.

Fix (DravionDirectWrite only):
- user_refresh_rate put of sentinel 1/1.0 deletes the user key
  instead (peak/min carry max; no user cap remains).
- putKey sentinel tolerance: expected <=1 and readback >=64
  is success (normalised max); readback 60 still fails.
- Classification: system peak/min/other system = hard failure;
  user_refresh_rate + global/secure = optional. Optional fail
  + Shizuku authorised => shell redo; without Shizuku =>
  skipped, direct system write counts as success.
- Exact failure: lastFail reason (putString returned false /
  readback null / readback=X expected=Y / not numeric /
  delete readback / exception) appended per key in detail;
  hard-fail and optional logs include full detail.
- canWrite off path unchanged (logs Modify off).

Checker: direct189_issues FAIL Fix188 (11), PASS Fix189.
Phone test pending, GitHub not pushed.

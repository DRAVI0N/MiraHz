# Fix186 v0.9.136 — Direct-write stuck at 60

Date: 2026-12-26. Base: Fix185. Phone: Modify ON + Usage +
Shizuku off, Free Fire 60Hz only, nothing shown.

## Audit (dispatch -> writer)
UsagePoller.poll -> FDS.d(pkg,cls) -> h3/d.j() lambda ->
f() FORCED (ColorOS AUTO) -> ShizukuShell.run (poller thread,
runNow) -> DravionDirectWrite.tryDirect parse whitelist
(settings put system peak/min 1) -> Settings.System.putString.
Command strings, canWrite gate, brand keys, Service gate all
correct. Three real defects found:
1. f()/g() never wrote user_refresh_rate. restoreOriginal can
   leave user=60; peak/min=1/1 then still caps at 60, silently.
2. UsagePoller set appliedPkg/Cls BEFORE dispatch; dedupe never
   expired. One failed/blocked dispatch (writer off earlier,
   tile/battery gate) = never retried for that app/class.
3. putKey trusted putString=true with no readback: fake success
   possible, no fallback, no toast, no log detail.

## Fix
1. f() and g() also write user_refresh_rate (same value).
2. Poller lastDispatch + 30s same-app re-dispatch watchdog;
   clearApplied resets it.
3. putKey readback verify (numeric, "1" vs "1.0"); mismatch =
   failure -> NOT_HANDLED -> shell fallback + log/toast.

## Proof (static/build only, phone proof pending)
- Checker direct186_issues: FAIL Fix185 (4), PASS Fix186
  source + re-decoded APK. Checker also caught a wide-register
  merge in first putKey draft; fixed with dedicated pair.
- Invoke, all-options lost=0, rebuild, zipalign, apksigner
  v1+v2+v3, aapt 0.9.136, INTERNET=0: delivery report.

## Phone test
Install over Fix185; Modify ON, Shizuku stopped, Accessibility
OFF, Usage engine, Free Fire -> 120Hz (allow up to ~30s first
time). Switch app and back. Service OFF -> Auto, ON resumes.
Diagnostics: "Rate writer: direct (Modify system settings)
system:peak_refresh_rate=1 system:min_refresh_rate=1
system:user_refresh_rate=1". If still 60, export Diagnostics.

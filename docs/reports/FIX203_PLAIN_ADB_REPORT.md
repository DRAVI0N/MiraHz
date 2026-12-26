# Fix203 v0.9.153 - plain-ADB 5555 + reconnect backoff

## Phone log (2026-12-26 12:05-12:08, mirahz-log_2_0_mnt4.txt)
paired=true cachedPort=45011 grant=true adb_wifi_enabled=1
adb_enabled=1 on every attempt, yet every loopback connect
ECONNREFUSED with Wi-Fi off. ColorOS AdbService does not listen
without a Wi-Fi network, so writing Global keys alone cannot
start wireless adbd. Keepalive/rate/overlay retries re-ran full
auto-enable rounds every few seconds (130 Wireless lines in
197-line log) - spam + wasted battery, rate fallback delayed.

## Fix (original code, DravionWireless only)
- Plain-ADB loopback route: when TLS wireless is down, through
  an already-authorized Shizuku shell run fixed commands
  `setprop service.adb.tcp.port 5555; setprop ctl.restart adbd`,
  wait, connect 127.0.0.1:5555 with the existing original
  plain-ADB client (legacy AUTH, same RSA key). TCP adbd does
  not need Wi-Fi. Throttled once/5min, every step logged.
- Honest security limit: plain ADB 5555 is reachable from the
  local network while Wi-Fi is on. It only starts when TLS
  wireless is down, log says so, Forget pairing clears it
  (`setprop service.adb.tcp.port -1; ctl.restart adbd`).
  If Shizuku is not authorized, route unavailable and log says
  so; Modify/Shizuku rate fallback still applies.
- Exponential reconnect backoff: 30s doubling to 5min cap.
  Inside window connect fails fast/quiet, no rounds/log spam,
  rate writes fall back to Modify/Shizuku immediately (existing
  ShizukuShell fallback, verified). User Test/Start-without-Wi-Fi
  bypasses once. Success/Forget resets streak.
- Connect timeout 8s->2.5s, mDNS connect discovery 6s->3s.

## Proof (static/build, phone pending)
Checker plain203: FAIL Fix202 (9) -> PASS Fix203 source +
re-decoded APK (210 files/1461 methods/0). Invoke source 11062,
re-decoded 11064, 0 missing/0 access. All-options Fix202->203
source + re-decoded PASS lost=0. Rebuild ok (old app-metadata
note), zipalign, testkey v1+v2+v3, v3.1/v4 false.
aapt com.rrs.dravion 2147483647 0.9.153 min30 target22.

## Phone test
Shizuku running+authorized, Wi-Fi OFF, Wireless writer, tap
Test connection: Diagnostics should show plain-ADB setprop rc
and connected 127.0.0.1:5555 without Wi-Fi, then Free Fire
120Hz. If setprop rc!=0 or 5555 refused, send log - ColorOS may
block shell setprop, then honest limit stands. Also check log
spam gone when adbd dead.

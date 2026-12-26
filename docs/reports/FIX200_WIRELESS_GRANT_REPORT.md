# Fix200 v0.9.150 - Wireless one-time grant / auto-enable rounds

## Phone log (workspace/user/files/26_12-11-33-27_383_22_lftd.txt)
Only two MiraHz lines, 6.01s apart (the mDNS discovery timeout):
`Wireless shell failed: ... Wireless debugging not found. Turn it
on in Developer options` x2. No grant, auto-enable, connect or
keepalive lines at all.

## Root cause (Fix199 code)
1. Grant (`grantSecureSettingsLocked`) ran only at the end of a
   successful `openConnection()`. Pairing had succeeded (Fix196)
   but no connect had ever succeeded on this phone (Fix197 cert
   fix never phone-proven with Wireless on), so PREF_PORT was
   still 0 and the grant had never run.
2. `writeAutoEnableKeys` returned false silently when the grant
   was missing - no log line, generic error.
3. The auto-enable retry loop required `autoEnable && retryPort
   > 0`; with cachedPort=0 and mDNS failing (Wireless off) it
   could never run, and it never rediscovered a new adbd port.
4. Start-without-Wi-Fi dead-ended with text when grant missing.

## Fix (DravionWireless only, original)
- Every connectLocked logs state: paired, cachedPort, grant,
  adb_wifi_enabled, adb_enabled.
- One-time grant also via already-authorized Shizuku shell
  (reflection on ShizukuAccess.hasPermission + rikka Shizuku
  newProcess; deliberately NOT captureShizukuOnly, which routes
  back into Wireless capture when Wireless is the chosen writer).
  Throttled 60s, logged rc/granted, never throws.
- Auto-enable rounds run whenever grant held, even cachedPort=0:
  round>1 toggles adb_wifi_enabled 0->1 (stale-1 may not
  re-trigger AdbService), waits, tries cached/discovered ports,
  mDNS rediscovery each round. User Test / Start-without-Wi-Fi
  forces one loop past the 30s throttle.
- No grant: status + error + log give the clear one-time guide;
  Start-without-Wi-Fi runs the grant/connect flow instead of
  dead-ending. Test result states whether auto re-enable armed.
- autoEnableLoopDue() helper keeps the long throttle timestamp
  out of connectLocked (wide-register merge at loop join, caught
  by checker on first build).

## Proof (static/build only, phone pending)
- Checker secure200_issues: FAIL Fix199 (15 issues) -> PASS
  Fix200 source + re-decoded APK (see delivery report).
- Invoke + all-options Fix199->Fix200 PASS lost=0.
- Rebuild/zipalign/testkey v1+v2+v3, aapt 0.9.150 targetSdk 22.

## Phone test
1. Shizuku running+authorized, Wireless off: tap Test connection.
   Diagnostics expect state line, `pm grant via Shizuku ...
   granted=true`, auto-enable rounds, reconnect or honest
   Wi-Fi-first-start failure. 2. If grant armed: turn Wireless
   off, Wi-Fi off, Start without Wi-Fi / Test: rounds + mDNS
   rediscovery logs. 3. No Shizuku route: Wi-Fi + Wireless on
   once, Test connection, grant=true, then repeat 2.

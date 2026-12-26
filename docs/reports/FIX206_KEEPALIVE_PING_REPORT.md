# Fix206 v0.9.156 - keepalive false-fail + plain default ON, buttons removed

## Root cause (screenshot 2026-12-26 13:26)
`Wireless keepalive: connection lost (keepalive ping failed
rc=-1), reconnecting` then plain-first reconnect succeeded the
same second. rc=-1 is ShellResult's initial value: the shell_v2
exit frame (id 3) was not parsed before A_CLSE on the plain
5555 stream, so rc stayed unknown. Old keepAliveTick threw on
`rc != 0` even when the echo token was in stdout - a live
socket was declared dead and a false "connection lost" logged.
User order: false failed log bilkul band, sirf real loss pe.

## Fix
- keepAlivePingLocked206: echo token in stdout is proof of
  life, rc ignored. One retry on inconclusive (no token)
  reply. Exceptions propagate, so only a real loss reaches
  the "connection lost" log. No false failed.
- Plain ADB 5555 default ON (user order): pref default true;
  explicit opt-out / Forget still stores false and wins.
- Start without Wi-Fi button + Plain ADB button removed from
  dialog (user order); both behaviours internal default ON
  (plain-first + auto re-enable already automatic). Warning
  text short: plain 5555 ON by default, LAN reachability
  while Wi-Fi on, Forget clears it. Click classes kept so
  all-options inventory loses nothing.

## Proof
- Checker ping206_issues: FAIL Fix205 (13 issues) -> PASS
  Fix206 source (212 files, 1476 methods, 0 issues) and PASS
  re-decoded APK.
- invoke_target_check Fix206: 11123 invokes, 0 missing,
  0 access problems.
- all_options_check Fix205->Fix206: classes 209/209,
  row_ids 376/376, pref_keys 386/386, permissions 18/18,
  components 14/14, layouts 12/12, lost=0.
- Rebuild apktool, zipalign, testkey v1+v2+v3, v3.1/v4
  false, apksigner --min-sdk-version 21. aapt:
  com.rrs.dravion versionName 0.9.156 minSdk 30 targetSdk 22.

## Phone test (not done by Muse)
Idle 1-2 min: no false keepalive failed/lost log. Real loss
(adbd off) still logs once + reconnects plain-first. Dialog:
no Start-without-Wi-Fi / Plain ADB buttons, short warning.
Wi-Fi off: plain 5555 works without toggling anything.

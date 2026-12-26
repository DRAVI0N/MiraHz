# Fix191 v0.9.141 - Wireless debugging writer (second option next to Shizuku)

## User order
Two rate-writer options: Shizuku stays; if Shizuku is not there,
Wireless debugging. Wireless setup must be easy. Also try the
Shizuku-style automatic pairing-code capture via Accessibility,
original implementation, privacy-gated, manual fallback.

## What was built (original code, no copied Shizuku/LADB code)
New `com.rrs.dravion.wireless.DravionWireless` (Java -> dex ->
baksmali, Java source in the source ZIP under java-src/):
- RSA-2048 key + hand-written self-signed X.509 cert, stored in
  app-private files. ADB public-key wire format (524-byte struct).
- Pairing: mDNS `_adb-tls-pairing._tcp` discovery (or manual port),
  TLS 1.3 + ALPN "adb", TLS exporter label "adb-label\0" (64 bytes)
  appended to the 6-digit code, SPAKE2 over edwards25519 (fixed
  public M/N points, names "adb pair client\0"/"adb pair server\0",
  SHA-512 password hash, cofactor-cleared scalar), transcript
  SHA-512, HKDF-SHA256 info "adb pairing_auth aes-128-gcm key",
  AES-128-GCM PeerInfo (8192 bytes, counter nonce) exchange.
  Wrong code = GCM decrypt failure = clear message.
- Connect: mDNS `_adb-tls-connect._tcp` or saved port, loopback
  127.0.0.1 only, CNXN -> STLS -> TLS upgrade -> CNXN; legacy AUTH
  sign/public-key fallback for plain ports. Persistent connection,
  reconnect with rediscovery on failure (saved port cleared).
- Shell: `shell,v2,raw:<cmd>` streams, OKAY/WRTE/CLSE handling,
  shell_v2 frame parsing (stdout/stderr/exit code), exact
  Diagnostics log per command ("Rate writer: wireless shell rc=..").
- Writer order in ShizukuShell.runNow: direct (Modify) -> Shizuku
  -> Wireless -> original su fallback. captureShizukuOnly falls
  back to Wireless (never su), so Animation Scale/overlay/keep-alive
  capture also work without Shizuku once paired.
- writerReady = Modify OR Shizuku OR paired Wireless.
- Settings Engine group: new "Wireless debugging" row (status
  subtitle + On/Off), search keywords added (arrays 0x16 -> 0x17).
  Dialog: status, Start easy pairing, manual code + optional port,
  Pair, Test connection, Forget pairing. English, 48dp+ targets.
- Easy pairing: notification with RemoteInput code entry (type the
  code without leaving Developer options) + Accessibility auto
  capture: only after the user taps Start easy pairing (consent),
  only for 3 minutes, only on the system Settings package, only
  extracts a 6-digit code + IP:port from a screen mentioning
  pairing. Code/screen text never logged or stored. Manual entry
  always available. Accessibility config canRetrieveWindowContent
  is now true for this; description text updated honestly.
- Forget deletes the local key; user is told to also remove MiraHz
  from Wireless debugging paired devices to revoke on the phone.

## INTERNET permission (rule conflict, assessed)
Android requires INTERNET even for loopback sockets, so wireless
cannot work without it. Added INTERNET + ACCESS_NETWORK_STATE +
ACCESS_WIFI_STATE + CHANGE_WIFI_MULTICAST_STATE (mDNS). MiraHz
only connects to 127.0.0.1 (this phone's own adbd); no server, no
analytics, no other network use. Stated in manifest comment, UI
dialog and this report. all_options_check now allows INTERNET
only when the wireless writer class is present.

## Honest limits / risks (phone proof pending)
- SPAKE2/HKDF/PeerInfo constants are from public protocol
  descriptions; math self-tested on JVM (M point roundtrip exact,
  Alice/Bob shared secret equal, HKDF+GCM roundtrip). Not yet
  proven against this phone's adbd. If pairing fails, Diagnostics
  shows the exact step/reason; manual code + port entry is the
  fallback path to isolate discovery vs crypto.
- Wireless debugging turns off after restart/Wi-Fi change (Android
  rule); user must turn it on again, then MiraHz reconnects itself.
- mDNS may find another device's service on the same Wi-Fi; MiraHz
  still only connects to 127.0.0.1 with the discovered port, and
  the pairing code/TLS key only validate against this phone.
- Auto code capture depends on ColorOS Settings exposing the code
  text to Accessibility; if not, notification/manual entry works.
- Scalar multiplication is not constant-time (BigInteger); pairing
  is local and code-guessing is online-only through adbd.

## Proof (static/build only, phone pending)
- Checker wireless191_issues: FAIL Fix190 (17 issues incl. search
  array rule) -> PASS Fix191 source + re-decoded APK
  (202 files/1392 methods/0).
- Invoke: source 10267, re-decoded 10269, 0 missing/0 access.
- All-options Fix190->Fix191 source + re-decoded: PASS lost=0
  (classes 176->199, row_ids 363->370, pref_keys 370->377,
  permissions 14->18, components 13->14, layouts 12).
- JVM SPAKE2 self-test: M roundtrip exact, shared secret equal
  both sides, HKDF/AES-GCM roundtrip ok.
- Apktool rebuild ok (pre-existing app-metadata note), zipalign
  ok, apksigner v1+v2+v3 true, v3.1/v4 false, 1 testkey signer,
  aapt com.rrs.dravion 0.9.141 min30 target37.
- Diff vs Fix190: manifest, settings layout, strings,
  accessibility config, DravionSettingsUi, DravionDirectWrite
  (writerReady), ShizukuShell (wireless fallback),
  DravionAccessibilityService (capture hook), new wireless/
  classes, apktool.yml, CHANGELOG, this report.

## Phone test
1. Settings > Wireless debugging > Start easy pairing. Turn on
   Wireless debugging, tap Pair device with pairing code.
   Expect: auto capture pairs, or type code in notification.
2. Shizuku stopped, Usage engine, Service on, Free Fire 120:
   rate applies immediately; Diagnostics "Rate writer: wireless
   shell rc=0".
3. Switch apps repeatedly; restart phone, turn Wireless debugging
   back on, check reconnect without re-pairing.
4. Wrong code message; Forget + re-pair; Shizuku path unchanged.

Round 2 (Chowkidar): auto code capture now requires exact
com.android.settings package match (was substring contains
"settings"); dr_perm_accessibility_desc no longer claims screen
text cannot be read and discloses pairing-code reading; stale
writer strings/comments (Modify-or-Shizuku, Needs Shizuku, panel
rate, no-internet) updated to Shizuku-or-Wireless / no network
use. Checker wireless191_issues flags both round-2 defects.

Round 2 proof: checker FAIL Fix190 (18 issues) -> PASS Fix191
source + re-decoded APK (202/1392/0); invoke source 10267,
re-decoded 10269, 0/0; all-options Fix190->191 + re-decoded
lost=0; rebuild/zipalign/apksigner v1+v2+v3 true v4 false;
aapt 0.9.141 min30 target37, INTERNET present (loopback only).

Note: user called this a backup build, not permanent; scrap later if he says so.

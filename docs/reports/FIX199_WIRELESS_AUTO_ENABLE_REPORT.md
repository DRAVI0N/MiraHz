# Fix199 v0.9.149 - Wireless auto re-enable (WRITE_SECURE_SETTINGS)

## User order
Wireless debugging must come back by itself after Android turns it
off (restart / Wi-Fi change), like the start-without-Wi-Fi behaviour
the user showed from another app (behaviour only, original code,
nothing copied). Wi-Fi must not be forced off without consent.

## Research finding used
adb_wifi_enabled is Settings.Global. WRITE_SECURE_SETTINGS was
already declared in the manifest (line 18); it is a development
permission the shell can grant with pm grant, and the grant
persists across reboot and app update. Once held, the app can
Settings.Global.putInt adb_wifi_enabled=1 + adb_enabled=1 to ask
Android to restart Wireless debugging. AdbService may still
require Wi-Fi before adbd actually starts; that is logged and
shown honestly, never promised away.

## What was built (DravionWireless only, Java -> dex -> baksmali)
1. grantSecureSettingsLocked(): called at the end of every
   successful openConnection(). Caller holds LOCK; shellLocked
   takes no lock itself and the grant never calls connectLocked,
   so no recursion/deadlock. Runs once per process once granted
   (secureGrantDone), retries on the next connect if not granted.
   Shell: pm grant com.rrs.dravion
   android.permission.WRITE_SECURE_SETTINGS, then conditional
   settings put global adb_wifi_enabled 1 / adb_enabled 1 (only
   if not already 1, so a live adbd is not restarted under the
   socket just opened). Verifies with checkSelfPermission and
   logs exact rc + granted=true/false. Never throws; on shell
   failure the socket is dropped so normal retry/keepalive
   reconnects cleanly instead of reading stale frames.
2. connectLocked(): before cached-port/mDNS attempts, if the
   grant is held, writeAutoEnableKeys() putInt Global
   adb_wifi_enabled=1, adb_enabled=1,
   development_settings_enabled=1, logs readback, waits ~1.5s,
   then cached -> mDNS -> cached as before. If still down, an
   auto-enable loop rewrites the keys, waits 2.5s for adbd and
   retries the known port (rounds 2-3), throttled to once per
   30s so rate writes/keepalive do not stack long waits.
   keepAliveTick reconnects go through connectLocked, so they
   benefit automatically.
3. Dialog note rewritten truthfully: auto re-enable try after
   first connection, Wi-Fi may still be needed for first start,
   turn Wi-Fi + Wireless debugging on once if it does not come
   back, no re-pairing. Guide notification text updated the same
   way (was "MiraHz cannot turn it back on").
4. Optional "Start without Wi-Fi (optional)" button
   (WifiFreeClick named class, anonymous numbering preserved):
   explains turn Wi-Fi off yourself, wait ~10s, MiraHz keeps
   trying; MiraHz never turns Wi-Fi off (no setWifiEnabled
   anywhere, checker-enforced). Tap runs the auto-enable loop
   via testConnection in background and reports the result.
   Not paired / grant not yet held: status explains pair/connect
   once first instead of running a loop that cannot work.
5. sleepQuiet() keeps its long param long-typed on both paths;
   the first build merged long/ref registers at the join and the
   checker flagged it (VerifyError class), fixed in Java.

## Proof (static/build only, phone pending)
- Checker secure199_issues (new rule in smali_verify_check.py;
  keepalive198 honest-text needle updated for the new wording):
  FAIL Fix198 (29 issues, all Fix199) -> PASS Fix199 source
  (209 files / 1449 methods / 0 issues). Re-decoded APK result
  recorded below after rebuild.
- All-options Fix198 -> Fix199: PASS lost=0 (classes 205->206
  WifiFreeClick, row_ids 373, pref_keys 380->383, permissions
  18, components 14, layouts 12, package unchanged).
- Invoke Fix199 source: 10860 invokes, 0 missing / 0 access.
- Rebuild/zipalign/apksigner/aapt: see build log summary in the
  delivery report (testkey v1+v2+v3, v4 off, 0.9.149).

## Honest limits / phone test
- Not phone-tested by Muse. Whether ColorOS/Android 17 adbd
  starts from adb_wifi_enabled=1 with Wi-Fi off is exactly what
  the phone test decides; Diagnostics logs every round.
- Phone test: 1) Connect once (Test connection), check
  Diagnostics "pm grant WRITE_SECURE_SETTINGS rc=0 granted=true".
  2) Turn Wireless debugging off in Developer options (or
  restart), wait for keepalive / tap Test connection: expect
  auto-enable round logs and reconnect without pairing.
  3) Start without Wi-Fi button: turn Wi-Fi off yourself, wait
  ~10s, see result; if adbd does not start, turn Wi-Fi on once.
  4) Rate write still instant; Shizuku/Modify paths unchanged.

## Build proof (final)
- Re-decoded APK: checker PASS (209 files / 1449 methods / 0),
  all-options Fix198 -> re-decoded PASS lost=0, invoke 10863
  invokes 0 missing / 0 access.
- Apktool rebuild: ok with the pre-existing app-metadata note
  (same as Fix198). Zipalign ok + align check ok.
- apksigner testkey: v1+v2+v3 true, v3.1/v4 false, 1 signer
  (signed with --min-sdk-version 21 so all three schemes are
  present; manifest minSdk stays 30, targetSdk 22).
- aapt: com.rrs.dravion versionCode 2147483647 versionName
  0.9.149, minSdk 30, targetSdk 22.

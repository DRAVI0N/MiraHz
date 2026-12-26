# Fix207 v0.9.157 - Animation Scale via connected Wireless

## Change
- Apply/Reset (doApply, restore flag same path): Wireless
  connected ho to pehle Wireless capture, readback teeno scale
  validate; fail/mismatch/exception pe Shizuku fallback
  (captureShizukuOnly existing semantics). Connected na ho to
  seedha Shizuku/fallback route, pehle jaisa.
- DravionWireless.isConnected(): volatile connectedFlag only,
  no LOCK wait (ANR-safe).
- Backup-restore apply gate: connected Wireless bhi counts,
  sirf Shizuku permission nahi. Dono na ho to apply try nahi,
  log sach bolta hai.
- Text: layout "Uses Wireless when connected, else Shizuku.
  Your scale stays even with Service OFF." Toast/log
  Wireless/Shizuku. Search keyword wireless added.
- Service OFF scale stay: unchanged, koi AnimScale
  restoreOriginal caller nahi hai.

## Proof
- Checker anim207_issues: FAIL Fix206 (8 issues) -> PASS
  Fix207 source (212 files, 1478 methods, 0) + PASS
  re-decoded APK.
- invoke_target_check: source 11135, re-decoded 11137,
  0 missing, 0 access.
- all_options_check Fix206->Fix207 source + re-decoded:
  classes 209, rows 376, pref keys 386, permissions 18,
  components 14, layouts 12, lost=0.
- Rebuild apktool (purana app-metadata note), zipalign,
  testkey v1+v2+v3, v3.1/v4 false, apksigner
  --min-sdk-version 21. aapt: com.rrs.dravion
  versionName 0.9.157 minSdk 30 targetSdk 22.

## Phone test (not done by Muse)
Wireless connected + Shizuku off: Apply 0.50x, Diagnostics
"applying via connected Wireless" + applied log, Reset 1.0x.
Wireless disconnect + Shizuku on: Apply fallback chalega.
Service OFF: scale waisa hi rahega.

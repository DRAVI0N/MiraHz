# Fix195 v0.9.145 - Wireless pairing TLS exporter fix

Base Fix194 (target22, package com.rrs.dravion, min30).

## Phone evidence
Direct writer works (120, peak1/min1). Wireless auto capture and
notification pickup work; connecting to 127.0.0.1 pairing port,
then pairing failed with org.conscrypt.Conscrypt right after the
new key was created.

## Root cause
tlsExporter reflected Class.forName("org.conscrypt.Conscrypt").
That is the bundled-library class name; it does not exist on the
platform, so ClassNotFoundException, and shortErr logged only the
message (the bare class name), hiding the exact step.

## Fix (original code, DravionWireless only)
Exporter provider chain, each failure logged exactly and next
provider tried:
1. android.net.ssl.SSLSockets (public platform API, API 29+)
2. com.android.org.conscrypt.Conscrypt (platform Conscrypt)
3. org.conscrypt.Conscrypt (bundled, if ever present)
Label "adb-label\0", 64 bytes, unchanged. Success logs which
provider worked. shortErr now returns class + message + cause
chain (400 char cap); pairing code never logged.

## Proof (static/build, phone test pending)
- Checker exporter195_issues: FAIL Fix194 (5) -> PASS Fix195
  source + re-decoded APK (202 files/1400 methods/0).
- Invoke source 10397, re-decoded 10399, 0 missing/0 access.
- All-options Fix194->195 source + re-decoded PASS lost=0.
- Rebuild ok (pre-existing app-metadata note), zipalign ok,
  apksigner --min-sdk-version 21 v1+v2+v3 true, v3.1/v4 false.
- aapt com.rrs.dravion, versionCode 2147483647, 0.9.145,
  minSdk 30, targetSdk 22.
Not delivered/pushed; Chowkidar parent.

# Fix194 v0.9.144 - Wireless dialog text fix

Base Fix193 (target22, package com.rrs.dravion, min30).
Text only, no behaviour change.

## Fix
Wireless debugging dialog body (Java + smali):
- Was: "Second rate writer, next to Shizuku. Pair once and
  MiraHz writes rates over Wireless debugging, no Shizuku
  and no computer needed."
- Now: "Optional backup rate writer. Modify system settings
  is the main rate writer; pair once and MiraHz can also
  write rates over Wireless debugging, no computer needed."
Rest of dialog text unchanged. Matches Fix192 permission
logic (Modify = main writer, Shizuku/Wireless optional).

## Proof
- Checker text194_issues: FAIL Fix193 (4 issues) -> PASS
  Fix194 source + re-decoded APK (202 files/1400 methods/0).
- Invoke: source 10357, re-decoded 10359, 0 missing/0 access.
- All-options Fix193->194 source + re-decoded: PASS lost=0.
- Rebuild ok (pre-existing app-metadata note), zipalign ok,
  apksigner --min-sdk-version 21 v1+v2+v3 true, v3.1/v4 false.
- aapt: com.rrs.dravion, versionCode 2147483647,
  versionName 0.9.144, minSdk 30, targetSdk 22.
Static/build only; phone test pending. Not delivered/pushed.

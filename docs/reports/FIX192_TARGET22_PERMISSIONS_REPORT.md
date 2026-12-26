# Fix192 v0.9.142 - Target 22 + clear permission logic + new defaults

## Phone proof (user, 2026-12-26)
Target-22 test build: 120Hz runs without Shizuku. Fix192 makes
that the main build: base Fix191, package com.rrs.dravion,
minSdk 30, targetSdk 22 (explicit uses-sdk in manifest +
apktool.yml/json, same method as TEST_Target22).

## Permission logic (truthful everywhere)
- Modify system settings = MAIN rate writer. On = writes rates
  directly, no Shizuku needed. Shown in Permissions + Engine.
- Usage Access = detection only (polling). Accessibility =
  detection only (instant). One is enough.
- Shizuku = optional backup writer + extras (Animation Scale).
- Wireless debugging = optional backup writer (Fix191 pairing,
  auto code capture consent-gated, manual fallback).
- writerReady = Modify OR Shizuku OR paired Wireless (already
  in Fix191, verified). First-run/Permissions/Engine/toast text
  rewritten; no 'Shizuku may still be needed' / 'plus Shizuku or
  Wireless' stale gate text. Diagnostics hard-fail log keeps the
  exact Android-block reason for the fallback path.

## Defaults (fresh install only, migration careful)
- Light theme, Dynamic colours OFF, accent #ABFF19.
- Quick picks: first circle #ABFF19 (default), second
  #0042FF; tapping either saves dr_accent=custom +
  dr_accent_custom=<exact colour>, Dynamic off. Check mark
  only on the circle matching the saved custom colour.
- Saved user choices always respected (contains() checks).
  Existing installs (firstInstallTime != lastUpdateTime) with a
  never-saved key keep old behaviour: System theme, Dynamic ON,
  lime accent. Fresh installs get the new defaults.

## INTERNET note
Still present from Fix191 wireless backup (loopback only,
127.0.0.1; Android requires INTERNET even for loopback).
all_options_check allows it only with the wireless class.

## Risks
- Target 22: legacy permission/background behaviour, old-Android
  install warning, Play Store impossible at this target.
- Fresh/existing split relies on PackageInfo install times;
  error path falls back to old behaviour (not fresh).

## Proof (static/build, phone pending for this exact build)
- Checker target192_issues: FAIL Fix191 (15 issues) -> PASS
  Fix192 source + re-decoded APK (202 files/1393 methods/0).
- Invoke: source 10280, re-decoded 10282, 0 missing/0 access.
- All-options Fix191->Fix192 source + re-decoded: PASS lost=0
  (classes 199, row_ids 370, pref_keys 377, permissions 18,
  components 14, layouts 12). INTERNET present (wireless
  loopback backup only, see note above).
- Apktool rebuild ok (pre-existing app-metadata note),
  zipalign ok, apksigner --min-sdk-version 21 v1+v2+v3 true,
  v3.1/v4 false, 1 testkey signer.
- aapt: com.rrs.dravion, versionCode 2147483647,
  versionName 0.9.142, minSdk 30, targetSdk 22.

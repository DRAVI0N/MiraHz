# Fix193 v0.9.143 - Wireless dialog UI + notification pickup

Base Fix192 (target22, package com.rrs.dravion, min30).

## Bug (user screenshot 580318_10_7ye3.jpg)
Wireless dialog: body text white/invisible on light sheet,
square grey stock buttons. Root cause: plain programmatic
views + plain AlertDialog, bypassing shared bottom sheet and
theme colours.

## Fix
- Dialog via DravionUi.showBottomDialog (shared sheet: drSheet
  surface, dim, retint, motion), same as other popups.
- Text: textColorPrimary for title/status, drMuted body;
  Light/Dark/AMOLED readable.
- Buttons rounded 24dp: Start easy pairing + Pair = accent
  primary/onPrimary; Test/Forget = pale fill + outline, themed
  text. Inputs rounded, drCardInner fill, outline stroke,
  themed text/hint, 52dp targets.
- Start easy pairing kept. Notification pickup: ongoing,
  public, high-priority notification, Enter code RemoteInput
  action; receiver validates 6 digits, logs receipt only
  (code never logged), auto capture unchanged (consent, 3 min,
  exact com.android.settings).
- Permission guide on Start easy pairing: notifications off ->
  "Permission needed: Notifications" + app notification
  settings; Accessibility off -> "Permission needed:
  Accessibility" + Accessibility settings, notification code
  entry armed first so manual pickup still works.

## Proof
- Checker wireless193_issues: FAIL Fix192 (16 issues) -> PASS
  Fix193 source + re-decoded APK (202 files/1400 methods/0).
- Invoke: source 10357, re-decoded 10359, 0 missing/0 access.
- All-options Fix192->193 source + re-decoded: PASS lost=0.
- Rebuild ok (pre-existing app-metadata note), zipalign ok,
  apksigner --min-sdk-version 21 v1+v2+v3 true, v3.1/v4 false.
- aapt: com.rrs.dravion, versionCode 2147483647,
  versionName 0.9.143, minSdk 30, targetSdk 22.
Static/build only; phone screenshot + pairing test pending.

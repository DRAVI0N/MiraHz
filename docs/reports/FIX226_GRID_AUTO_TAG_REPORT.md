# Fix226 v0.9.176 — App List grid AUTO tag
Base: Fix225 v0.9.175. Parent user-key sign karega, testkey APK hai.
## Problem (phone screenshot 2026-12-26)
- App List grid me custom rate (60/90/120Hz) wala tag naam ke
  neeche dikhta tha, lekin Auto selected app pe koi tag nahi.
  User: "Agar Auto Selected he to Nhi Dikha Raha Fix kar".
- Root cause: Fix168 ne jaan-boojh ke grid AUTO badge hide kiya
  tha (sirf custom rate tag); list view me AUTO pill tha.
## Change
- TileAdapter grid bind: badge hamesha visible. Effective rate
  > 0 ya custom fallback > 0 to "60/90/120Hz" tag (pehle jaisa
  amber/teal/green); warna dr_auto_label "AUTO" neutral pill
  (styleAppBadge rate 0, list pill jaisa, light/dark readable).
- badge_hide path hata; text + visibility har bind set hota
  hai, recycled tile pe purana badge/hidden state nahi rehta.
- Diff scope sirf: DravionAppList$TileAdapter grid segment,
  version/changelog/report. Shared checker Fix168 rule Fix226
  rule se update (2 AUTO path) + 0.9.176 version add.
## Proof (static/build, phone pending)
- Checker226 FAIL Fix225 (8) -> PASS Fix226 source + PASS
  re-decoded APK.
- Smali verify 227 files/1590 methods/0 source + re-decoded
  (shared checker me 0.9.176 version + Fix226 grid AUTO rule).
- Invoke 0 missing / 0 access source (12142) + re-decoded
  (12144); all-options Fix225->226 source + re-decoded PASS
  lost=0 (permissions 18, components 14, layouts 12).
- Apktool rebuild ok (purana app-metadata note), zipalign ok,
  testkey v1+v2+v3 true, v3.1/v4 false, 1 signer.
- aapt com.rrs.dravion 0.9.176 minSdk30 targetSdk22.
- Device test Muse ne nahi kiya; phone test pending.
## Phone test
App List grid: Auto app ke naam neeche AUTO tag, 60/90/120Hz
tag pehle jaise; tez scroll pe galat tag nahi (recycle); list
view AUTO pill same; light/dark/AMOLED me AUTO readable.

# Fix217 v0.9.167 - Pill toast dedupe + animated wave + launcher

## Root cause (Fix216)
- Har pill toast naya Toast object tha, purana cancel nahi
  hota tha: tez 4-5 click = queue me duplicate toast ek ke
  baad ek dikhte the.
- Waveform static thi aur upar se kati dikhti thi (30x18dp
  box, amp height*0.32, kinare inset nahi, parent clip on).

## Fix
- Dedupe: same message 2.5s ke andar dobara post nahi hota,
  pehla wala hi dikhta hai (ek hi show). Alag message aaye
  to purana toast cancel karke naya replace karta hai.
  Fallback plain toast bhi current me store hota hai.
- Wave pull-refresh loading jaisi animated: ValueAnimator
  1150ms, reverse repeat, pehle 80% draw phir hold, segment
  clipping same points. Attach pe start, detach pe cancel.
  animator_duration_scale 0 ho to full wave static.
- Clip fix: wave box 34x22dp, 2dp inset har taraf, amp
  height*0.30, root clipChildren/clipToPadding off.
- Launcher icon screenshot jaisa: pale accent bg #F1F9DE,
  pale circle #E7F6CC ring ke saath, green M/Hz #6FAE0A
  (leaf #4E7D00). Vector adaptive, monochrome same.

## Proof (static/build, phone pending)
- Checker217: FAIL Fix216 (32 issues) -> PASS Fix217 source
  + PASS re-decoded APK.
- Smali verify: 222 files / 1566 methods / 0 issues (source
  + re-decoded). Invoke 0 missing / 0 access. All-options
  Fix216->217 PASS lost=0.
- Rebuild apktool (purana app-metadata note), zipalign OK,
  testkey v1+v2+v3 true, v3.1/v4 false.
- aapt: com.rrs.dravion, 0.9.167, minSdk 30, targetSdk 22.

Phone test: Apply 4-5 baar tez click - already-applied pill
ek hi baar, duplicate queue nahi; alag toast aaye to purana
replace; waveform animated dikhe, upar kata nahi; launcher
icon pale bg green M/Hz circle (cache ho to re-add/restart).

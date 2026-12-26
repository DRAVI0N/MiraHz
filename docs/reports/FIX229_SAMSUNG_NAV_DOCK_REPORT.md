# Fix229 — Samsung navigation-bar dock slab (v0.9.179)

User photo (Samsung, 3-button nav): dark square slab behind the
floating dock, above the navigation bar.

Root cause: dock is 72dp tall with a 36dp outline radius —
exactly half the height, so Samsung One UI falls back to a
rectangular outline shadow; Motion Glow also gave the dock
14dp elevation (+7dp translationZ), making the slab huge/dark.
Header (taller than 72dp, 2dp elevation) was fine in the photo.

Fix:
- `DravionDockBg.getOutline`: outline radius capped just under
  half the bounds height — shadow stays pill-shaped.
- `DravionMotion`: dock shadow capped like large cards —
  Subtle 2 / Strong 3 / Glow 4dp (was 8/12/14dp).
- `activity_tab.xml`: dock translationZ 10dp -> 2dp.
- Dock accent glow, top pill, bottom margin, nav-bar inset
  padding unchanged. No option/feature change.

Proof (static/build, phone pending):
- Checker229 FAIL Fix228 (7) -> PASS Fix229 source + re-decoded APK
- Smali verify 228 files / 1596 methods / 0, invoke 0/0,
  all-options Fix228->229 PASS lost=0 (source + re-decoded)
- Rebuild apktool ok (old app-metadata note), zipalign ok,
  testkey v1+v2+v3, 1 signer; parent signs with user key
- aapt com.rrs.dravion 0.9.179 minSdk 30 targetSdk 22

Phone test: Samsung 3-button nav — dock ke peeche dark square
slab nahi, sirf soft pill shadow; OPPO gesture nav pe dock
glow/pill pehle jaisa; light/dark/AMOLED.

# Fix93 - Overlay font, clear background, Developer Options data (v0.9.43)

User: still not the same as system; is it possible to get data from
Developer Options; add uploaded font to overlay; remove background
colour and rim.

## Developer Options data - routes investigated
1. SurfaceFlinger transact 1034 (the AOSP Developer Options switch):
   already tried Fix89; his log proves ColorOS denies it to shell
   uid: Parcel(Error "Operation not permitted"), rc=0, write+query.
   Settings app can do it because it runs privileged; Shizuku shell
   cannot on this ROM. No su fallback (standing rule).
2. Settings keys: AOSP has no key for the overlay (switch calls SF
   directly). peak/min_refresh_rate are policy inputs, not measured
   rate (the "1" he saw is the ColorOS force-max trick value).
   Some OEMs (OriginOS) use settings system show_refresh_rate, but
   on ColorOS it is unverifiable: the key could accept a write and
   do nothing, which would falsely report success and suppress the
   working Dravion overlay. Not used as a success route.
3. cmd display: mode/policy commands only, no live render rate.
4. dumpsys display: best passive source. Probe widened Fix93:
   mActiveRenderFrameRate, activeRenderFrameRate, mRenderFrameRate,
   mCurrentRefreshRate, currentRefreshRate, renderFrameRate,
   mRefreshRate (priority order, 0.5-240Hz, snapped, Shizuku-only,
   read-only, idle-only, 8s throttle, fresh <8s, only replaces an
   ambiguous exactly-60 sample; >60 activity never overridden).
5. dumpsys SurfaceFlinger --latency: first line is vsync period of
   the mode, not LTPO momentary rate; full SF dump every few
   seconds would block the single shell worker. Not used.
Honest limit unchanged: if ColorOS exposes no below-60 render rate
in dumpsys and frame callbacks hold the panel at 60, no app-side
source equals the system SF overlay. Frame-interval sampling with
2.2s rest + first-interval + decay + dumpsys probe is the closest
passive approximation; idle updates ~every 2.5-3.8s.

## Changes
- User font bundled as assets/dravion_bold.ttf (130K, from
  Dravion_Bold_15 upload), loaded via Typeface.createFromAsset in
  try/catch; parse failure falls back to default typeface, overlay
  never crashes for a font.
- Background colour and rim removed: no GradientDrawable pill, no
  stroke; label background transparent in onCreate and applyTheme.
  Text still follows theme (colorOnSurface, Light/Dark/AMOLED/
  System/accent/custom/Dynamic live via theme key) with a soft
  opposite-colour shadow (3dp radius, 1dp dy) for readability over
  any app. Drag, position permille persist + backup, toggle,
  permission guide, OFF, sampling unchanged.
- Dumpsys probe fields widened (above).

## Probable bugs checked
- Font asset missing/corrupt -> catch + default typeface; font in
  APK verified by listing; asset name exact match in smali.
- Transparent label hard to read -> theme text + shadow; touch
  area unchanged (>=48dp min size, padding kept) so drag still
  easy; tap threshold/clamp/permille untouched.
- Theme rebuild every tick -> key-gated as before; shadow colour
  flips with effectiveDark.
- Wider dumpsys grep matching mode-rate fields (mRefreshRate last
  priority; only below-60 fresh value can replace exactly-60, so a
  mode value >=60 is discarded by dumpResult range check).
- Wide-register/private-invoke traps: no new wide values, all
  edited methods public; checkers run source + re-decoded APK.

Not tested on phone. Phone test: install over 0.9.42 (0.9.43);
overlay text in new font, no pill/rim, readable light+dark; drag
still works, position kept; static screen falls below 60 toward
1, scrolling 90/120; theme change recolours text; OFF hides.

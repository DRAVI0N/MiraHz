# Fix209 v0.9.159 - Animation smoothness

## Causes found (inspect first)
1. Category detail + Diagnostics were separate Activities; every open
   was a window transition, header/dock rebuilt, no shared shell.
2. Motion timings were intensity-based (160/270/380ms), press
   110/120ms, sheet 220ms, tab entrance slide+pop, dock overshoot.
3. No own-window refresh request anywhere (no preferredDisplayModeId /
   preferredRefreshRate); MiraHz could sit at 60Hz under LTPO Auto.
4. App icons bound from loader item; no LruCache/off-main refresh in
   adapter. Diagnostics render() removeAllViews + up to 300 brand-new
   row views per ticker render. App List tiles already recycled
   convertView.
5. Search logs EditText was focusable by default in a ScrollView;
   first focusable descendant could take focus/keyboard on open.
6. Theme applied logged on every applyAfterCreate (every Activity
   create/recreate), same signature repeatedly.
7. Animation scale capture=-1: plain 5555 shell_v2 exit frame missing
   (Fix206 phone-proven), rc=-1 with correct readback tokens, strict
   token[0]=="0" rejected it; Shizuku fallback re-ran Wireless capture.

## Fixes (all 7 spec points)
1. Category + Diagnostics (incl. Backup/Rules modes) open as in-app
   pages in TabActivity: intent intercept in TabActivity.startActivity,
   DravionSmooth.showInAppPage hosts content between existing fixed
   header and dock; only content slides/fades. Back (incl. predictive
   callback) closes page first. Export/backup startActivityForResult
   forwarded via host; result forwarded back. Category list/FAB/rate
   sheet reuse existing adapter/viewmodel, host lifecycle + fragment
   manager. Category own header hidden, main header title updates.
2. Page open/back 250ms slide+fade decelerate (anim XML + in-app page);
   tabs 200ms fade-through; press 100ms scale 0.97; bottom sheets
   250ms slide + scrim dim fade 0->0.45; dock indicator slides 200ms
   decelerate (existing DockBg fracX animator).
3. DravionSmooth.request120 on TabActivity create/resume + in-app page:
   preferredDisplayModeId = highest >=119Hz mode + preferredRefreshRate
   120 reflection. Own window only; per-app rules untouched.
4. Icon LruCache (192) + 3-thread pool loadIcon off main, tag-checked
   bind in TileAdapter; Diagnostics rows pooled/recycled
   (stashDiag/renderDiag, newest-first max 300 preserved).
5. Search logs noAutoFocus: not focusable until tapped, then focus +
   keyboard. No auto keyboard on open.
6. Theme applied log deduped by signature (shouldLogTheme); redundant
   identical lines removed, changed theme still logs once.
7. Animation scale: rc=-1 accepted only when readback token is numeric
   and all three values exact-match (digit guard stops exception-text
   false success at 1.00); prefs save; failure still returns error and
   Run toast shows "Animation scale failed - see Diagnostics".

Design, App List grid icon, Shizuku/Usage/Accessibility engines kept.
No new libraries. New class DravionSmooth (+lambda synthetics) compiled
from java-src mirror.

## Verification status
- Statically verified: checker smooth209 FAIL Fix208 (21 issues) ->
  PASS Fix209 source (218 files/1533 methods/0) + PASS re-decoded APK.
  Invoke source 11488 / re-decoded 11490, 0 missing / 0 access.
  All-options Fix208->209 source + re-decoded PASS lost=0
  (classes 209->215, rows 376->378, pref 386->388, perm 18, comp 14,
  layouts 12).
- Assembled: apktool rebuild OK (old app-metadata note), zipalign,
  testkey v1+v2+v3 true, v3.1/v4 false, aapt com.rrs.dravion
  0.9.159 min30 target22. Parent signs with user key.
- Device-tested: NO. Phone test owed below.

## Phone test steps
1. Categories -> tap category: opens in-app, header/dock fixed, only
   list slides; Back returns; FAB + app tap rate sheet work; pull works.
2. Settings -> Diagnostics/Backup/Rules: in-app page, Back returns;
   Search logs no keyboard until tap; log scroll smooth, newest top;
   Copy/Export/backup file picker returns correctly.
3. Tabs App List/Categories/Settings: 200ms fade, dock pill slides.
4. Press rows/tiles: 0.97 scale; bottom sheet slide + scrim fade.
5. Overlay/refresh check MiraHz own window 120Hz where panel allows.
6. Animation Scale Apply via Wireless (Shizuku off): applied toast,
   no capture=-1 failure; wrong/no writer shows error toast.
7. Theme switch: one Theme applied log line per change, not repeated.

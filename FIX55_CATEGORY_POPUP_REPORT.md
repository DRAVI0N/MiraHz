# Fix55 — Category row popup + side padding/shadow, version 0.9.6

User: Maps category detail screenshot, "It doesn't popup back when
clicked"; Settings screenshot, "The side padding make shadows looks
bad"; Permissions screenshot, "Here's as well" (shadow clipping +
Granted pill square clipped shadow box).

## Plan / done-when
1. Row tap opens Refresh mode popup; rate choice saves, pill updates;
   dismiss/back/outside work; press pops back; ripple bounded;
   vibration toggles respected; scroll clean; recycling intact.
2. App List tile + Categories card + category FAB popup paths unchanged.
3. Side padding wider, shadow fades inside screen on App List,
   Categories, Settings, Permissions, category detail, dock/search.
4. Granted/Grant pill: no square shadow box.
5. Checkers 0 edited + re-decoded; signing/badging proof.

## Root cause (popup)
Category detail rows (b3/a adapter, application_list_item) are
non-clickable LinearLayouts in a ListView inside CoordinatorLayout/
AppBarLayout. The only click path was AdapterView OnItemClickListener
(k3/a d=0 -> m3/c Refresh mode sheet). After Fix54 installed the
DravionMotion Touch listener on the row, tapping the row no longer
popped up the sheet on device. Sheet code itself (m3/c, dim/retint in
onStart), FAB path (b3/d -> same m3/c), category card click and App
List tile click were read and are unchanged/working paths.

Fix: row root is now explicitly clickable with a new listener
(b3/a$c) that forwards to AdapterView.performItemClick(view,
getPositionForView(view), itemId) — live position, recycling-safe,
existing k3/a -> m3/c sheet logic untouched. Touch listener still
returns false, so ripple/press-scale/haptic run and click fires on
UP; press scale pops back on UP/CANCEL/MOVE (existing Touch release).

## Side padding / shadows
- dr_content_pad 20dp -> 24dp (Settings + Permissions cards).
- Category detail list padding 16 -> 24dp; Categories grid 18 -> 24dp.
- App List grid side padding +6dp at every column count
  (18/14/10 -> 24/20/16), initial 16 -> 22dp.
- Header padding 20 -> 24dp (search aligns with content), dock side
  margin 16 -> 20dp; header clipChildren=false.
- Settings/Permissions ScrollView + content clipChildren/clipToPadding
  false so card shadow draws into the padding and fades, instead of
  clipping hard at the card/container edge.
- Glow elevation softer: Subtle 4 / Strong 8 / Glow 10dp
  (was 4/10/14), dock +4. Shadow now fades inside the wider padding.
- Granted/Grant pill square shadow: Button/ImageButton excluded from
  DravionMotion elevation shadow (small pills rendered a square
  clipped shadow box). Ripple/press/haptic on buttons unchanged.

## Evidence (here, not phone)
- Apktool build clean (one const/4 overflow caught+fixed pre-ship),
  zipalign -p check OK, apksigner testkey v1+v2+v3 true / v4 false
  (--min-sdk-version 21, 1 signer).
- Badging: com.rrs.dravion, versionCode 2147483647, versionName
  0.9.6, sdkVersion 30, targetSdkVersion 37.
- smali_verify_check: edited 4 files/62 methods 0 issues;
  re-decoded shipped APK ui+b3 66 files/417 methods 0 issues.
- invoke_target_check: source 2260 classes 0 missing;
  re-decoded 0 missing. performItemClick present in shipped dex.

## Assumptions / couldn't test
- Couldn't test on Dravion's phone: popup opening, rate save/pill
  update, shadow look at edges, Granted pill, scroll feel.
- Assumes sheet show path (m3/c) is healthy, as FAB/category paths
  use it; the broken link was row click delivery.

## How Dravion tries it
Install over 0.9.5 (App info 0.9.6). Categories -> Maps -> tap Bolt:
Refresh mode popup should open; pick a rate, pill updates. Tap FAB:
category popup. Settings/Permissions: cards have wider side space,
shadow fades softly, Granted pill has no square box. App List grid
and Categories: shadow not clipped at screen sides.

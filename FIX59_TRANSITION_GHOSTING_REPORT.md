# Fix59 - Transition ghosting/overlap decisive fix, version 0.9.10

User video: Appearance sheet overlapping Settings header/search,
Settings rows duplicated on return, Social back -> Categories overlap,
Permissions<->Settings overlap + dock double pill.

## Root causes
1. Activity transitions were alpha crossfades: incoming 0->1 AND
   outgoing 1->0 at the same time. Both windows translucent at once =
   overlapping text (Social back, Settings/Permissions open/close).
   Fix50 "fade only, no ghosting" comment was wrong.
2. DravionMotion.enter() faded the whole incoming page alpha 0->1
   (transparent-bg page) on every tab switch; pop() dipped dock item
   alpha to 0.7. Together: Permissions<->Settings overlap, double pill.
3. Pager was INVISIBLE (not GONE) under Permissions/Settings, so it
   kept layout/draw state and showed through during fades.
4. Sheet row stagger faded rows alpha 0->1 with delays (dead code path
   today, sheetIn uncalled, but unsafe if re-enabled).

## Fix (reliability > fancy; no alpha anywhere in transitions)
- Activity anims: opaque slide + hold. Forward: incoming slides in
  from right over held opaque outgoing. Back: outgoing slides out to
  right revealing held opaque incoming. Durations by intensity:
  low 160/140ms, medium 280/250ms, high 400/360ms. Master OFF stays
  instant (dr_none). New dr_low_back_in/out (back low previously
  reused forward anims). dr_fade_in/out neutralised to hold.
- enter(): animation removed; cancel + reset alpha/scale/translation.
  Tab switch is instant, outgoing already GONE.
- pop(): scale only, no alpha dip.
- stagger(): reset-only, no alpha/translation. Sheet entrance is the
  existing opaque slide + dim 0.25, single surface.
- Pager GONE (8) instead of INVISIBLE (4) on Permissions/Settings.
Kept: ripple/press/haptic/shadow/reset/popup/sheet slide/dock pop scale.

## Evidence
- smali_verify_check: edited 3 files/112 methods 0 issues;
  re-decoded shipped APK ui 58 files/392 methods 0 issues.
- invoke_target_check: source 0 missing; re-decoded 0 missing.
- No fromAlpha="0" in any res/anim/dr_*.xml (source + shipped).
- Apktool clean, zipalign -p OK, apksigner testkey v1+v2+v3 true /
  v4 false (--min-sdk-version 21, 1 signer).
- Badging: com.rrs.dravion, versionCode 2147483647, versionName
  0.9.10, minSdk 30, targetSdk 37.
- Diff vs fix58: 14 anim XMLs (2 new), public.xml, DravionMotion,
  DravionUi (low back anim names), DravionMainUi (pager GONE),
  version, CHANGELOG, this report.

## Couldn't test
On Dravion's phone: actual slide feel, sheet over header, tab
switches, back navigation, scroll. Code/build proof only.

## How Dravion tries it
Install over 0.9.9 (App info 0.9.10). Open Appearance sheet, scroll
Settings, Social -> back, switch Permissions<->Settings tabs fast.
No overlapping/duplicated text at Low/Medium/High and master on/off.

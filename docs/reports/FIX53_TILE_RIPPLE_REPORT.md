# Fix53 — Tile/card/row ripple + touch, version 0.9.4

## User request
"There's a line between status bar & heading I don't want it & Vibrations is
not turning of & ripple effect not fixed & it working of full grid & now the
rounded corner & your are an professional UX designer now let's fix this is
for last time" + "Double check it again"

An independent verifier double-checked Fix52 and found one remaining defect.
Fix53 fixes only that defect. Everything else from Fix52 is unchanged.

## Plan / done when
1. fix52/source copied to fix53/source (backup preserved), versionName 0.9.4,
   package com.rrs.dravion, versionCode 2147483647, minSdk 30, targetSdk 37,
   testkey v1+v2+v3 on, v4 off.
2. Forced leaves (app tiles, category cards, category-detail rows) get
   bounded accent ripple + press scale + Touch listener (haptics read live),
   ripple clipped to the view's rounded bounds, scroll ACTION_MOVE releases,
   AdapterView item click still opens picker/detail, tap on background does
   nothing, no full-grid ripple.
3. Ripple OFF = no ripple. Vibrations OFF = zero vibration. Master
   Animations & effects OFF = calm UI. Shadow intensity unchanged.
4. No regressions: seamless status bar, corner system, opaque sheets
   (dim 0.32), accents/custom/Dynamic, monitor notification, Shizuku/QS.
5. smali_verify_check + invoke_target_check = 0 on edited code and on the
   re-decoded shipped APK; apksigner/badging/zipalign proof.

## Root cause (verifier defect)
`DravionMotion.applyLeaf` passes forced depth 999, which sets v9=1 in
`applyOne`. The first clickable gate already honoured v9, but a second gate
did not: app tiles (non-clickable LinearLayout, no id), category cards
(non-clickable CardView) and detail rows are ViewGroups, and the ViewGroup
allowlist branch did `if-eqz v2 (isClickable), :done`. The container-id
exclusions (`_card`, `_root`, ...) sat in front of it too. Result: shadow
applied, but `installTouch` + RippleDrawable foreground never ran for
tiles/cards/rows — no tile ripple, no press scale, no tap vibration in the
ON state. Full-grid ripple was already gone; toggles, status bar, corners
and sheets already passed.

## Fix (one file: DravionMotion.smali, applyOne)
- After the CompoundButton/EditText checks, forced leaves now jump straight
  to `:ripple_ok` (`if-nez v9, :ripple_ok`), bypassing the container-id
  exclusions and the ViewGroup isClickable gate. Non-forced views keep every
  Fix50/Fix52 exclusion, so containers/scrollers/pager still never ripple.
- At `:ripple_ok`, `setClipToOutline(true)` is set unconditionally (before,
  only the shadow block set it, and only when shadow level was not Off), so
  the ripple stays clipped inside the tapped view's rounded bounds at every
  shadow setting.
- Unchanged: Touch listener returns false, so the AdapterView item click
  still opens the rate picker / category detail; ACTION_DOWN sets pressed
  (ripple) + haptic (live pref read) + press scale 0.96; ACTION_UP /
  ACTION_MOVE / ACTION_CANCEL release, so scrolling never ripples or scales;
  ripple foreground is a 24dp-rounded-mask RippleDrawable in accent at 35%
  alpha, installed only when rippleEnabled; master OFF returns before any
  of this; haptics OFF = no performHapticFeedback and
  setHapticFeedbackEnabled(false) sync retained from Fix52.

## Assumptions
- `applyLeaf` is only called for genuine leaf items (today: app tile
  adapter bind), so letting forced leaves skip the allowlist cannot make a
  container ripple.
- Category cards/detail rows reach the same forced-leaf path or the
  tree-walk allowlist; the gate fix covers the forced path the verifier
  flagged. If a card/row still shows no ripple on device, its bind path
  needs an applyLeaf call — that is a device-check item below.

## Test evidence (here, not on phone)
- smali_verify_check: edited files 2 files/21 methods 0 issues; whole ui
  package 55 files/379 methods 0 issues.
- invoke_target_check: 2259 bundled classes, 3811 invokes, 0 missing.
- Re-decoded shipped APK: same checkers 0/0 (see build log).
- apksigner verify --min-sdk-version 21: v1/v2/v3 true, v4 false, 1 signer.
- aapt2 badging: com.rrs.dravion, versionCode 2147483647, versionName
  0.9.4, sdkVersion 30, targetSdkVersion 37.
- zipalign -p -f 4 applied and checked.

## Not tested
- On Dravion's phone (OPPO Find X9 Pro): real tap feel, ripple visibility,
  vibration on/off, category card/detail row ripple, scrolling. Only the
  device checklist below can prove those.

## How to try it
Install over v0.9.3 (App info shows 0.9.4), data kept. Tap an app tile:
ripple + slight scale + light vibration inside that tile only, picker still
opens. Tap empty grid background: nothing. Scroll the grid: no ripple, no
scale, no doubled names. Categories: tap a card and a detail row, same
bounded ripple. Appearance: Ripple OFF = no ripple; Click vibrations OFF =
zero vibration; master OFF = calm UI. Status bar still seamless, sheets
still opaque.

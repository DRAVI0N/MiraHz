# Fix57 - RadioButton-only ripple fall-through, version 0.9.8

## What changed
- Verifier defect in Fix56: in `DravionMotion.applyOne`, every
  `CompoundButton` fell through after `installTouch`. Because
  `CompoundButton` extends `Button`, plain Switch/CheckBox/Toggle
  reached `:ripple_ok` via the Button check and got an accent
  `RippleDrawable` foreground + `clipToOutline`.
- Fix57 (one branch in `DravionMotion.smali` only): after
  `installTouch`, only `RadioButton` falls through (radio rows keep
  their bounded ripple); every other CompoundButton goes to `:done`
  (old behavior: Touch/haptic only, no ripple foreground/clip).
  AppCompat/Material radio buttons subclass `RadioButton`, so they
  keep ripple. SwitchCompat/MaterialSwitch are CompoundButtons but
  not RadioButtons, so they no longer get ripple.
- Version 0.9.7 -> 0.9.8. Package `com.rrs.dravion`,
  versionCode 2147483647, minSdk 30, targetSdk 37, testkey
  v1+v2+v3 on, v4 off. Nothing else changed; fix56 preserved.

## Assumptions
- Switches should keep Touch listener (press/haptic per toggles)
  but no ripple foreground — that was the pre-Fix56 behavior.

## Test results (proof here, not on phone)
- smali_verify_check: edited files 0 issues; re-decoded shipped
  APK 0 issues.
- invoke_target_check: source 0 missing; re-decoded APK 0 missing.
- Apktool build, zipalign, apksigner verify, aapt2 badging: see
  build log `output/fix57_build.log`.

## Couldn't test
- On Dravion's phone: switch tap look, radio row ripple, haptics.

## How to try
Install over 0.9.7 (App info 0.9.8). Tap a switch (Appearance /
Battery limit): no ripple wash over the switch. Open Refresh mode
sheet: radio rows still ripple inside the row only.

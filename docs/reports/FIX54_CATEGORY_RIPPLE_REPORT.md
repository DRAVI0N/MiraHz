# Fix54 — Category card/row ripple + touch, version 0.9.5

## What changed
- Verifier round 2 found one defect in Fix53: `DravionMotion.installTouch`
  refused to install when the view's plain tag was non-null. Category card
  roots (`b3/b.smali`) and category detail rows (`b3/a.smali`) store their
  ViewHolder in the plain tag and read it back on recycle, so those leaves
  got the ripple foreground but no Touch listener — no pressed state, no
  press scale, no tap vibration. App tiles worked (no holder tag).
- Fix: `installTouch` now uses a **keyed tag** (`dr_motion_touch_tag` id,
  looked up via `DravionUi.id`, same pattern as `dr_retint_listener` /
  `dr_insets_applied`). The plain holder tag is never read or overwritten,
  so adapter recycling is untouched. The Touch instance itself is stored as
  the keyed-tag value, so re-binding a recycled view does not stack
  listeners. New id resource added to `res/values/ids.xml` and
  `res/values/public.xml` (`0x7f09021a`, next free id).
- Version 0.9.4 -> 0.9.5 (`apktool.yml` + `apktool.json`). Nothing else
  changed: toggles (master / ripple / vibrations / shadow levels), seamless
  status bar, corners, sheets, accents, notification, Shizuku/QS unchanged.
  No glass UI.

## Assumptions
- Touch returning false still lets AdapterView item clicks open the picker /
  category detail; ACTION_MOVE release still stops scroll ripple.
- Views with their own OnTouchListener: none in `com.rrs.dravion` UI or
  `b3` adapters, so installing Touch overwrites nothing.
- If the id lookup ever returned 0, installTouch does nothing (same
  fail-safe as the retint listener); the id is in the shipped resources.

## Test results (here, not on phone)
- `smali_verify_check.py` on edited DravionMotion: 0 issues.
- Full checker + invoke-target audit on source and on smali re-decoded from
  the shipped APK: see build log / builder report.
- Apktool build, zipalign, apksigner testkey v1+v2+v3 on / v4 off, badging
  com.rrs.dravion 0.9.5 (2147483647), minSdk 30, targetSdk 37.
- Could not test on Dravion's phone: actual ripple/scale/vibration feel,
  category card/row taps, recycling while scrolling, toggle behaviour.

## How to try it
Install over 0.9.4. Tap a category card and a row inside a category: ripple
inside that card/row only, small press scale, light vibration; detail /
picker still opens. Scroll categories and detail list: no ripple, no
duplicated rows. Turn vibrations off in Appearance: no vibration anywhere.
Ripple off: no ripple. Master off: calm UI.

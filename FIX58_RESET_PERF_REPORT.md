# Fix58 — Reset values + performance, v0.9.9

Autonomous task while user away. Not device tested.

## Plan / done-when
1. Reset values reachable from Settings, original semantics preserved, confirm first.
2. Cache getIdentifier hot paths; single shared row-click listener.
3. Safe audit fixes only; risky items deferred and listed.
4. Checkers 0 edited + re-decoded; testkey v1+v2+v3/v4 off; 0.9.9.

## What changed
- **Reset values row** in Settings main rows card (refresh icon, "Applications
  or categories"), included in Settings search ("reset values applications
  categories clear default auto").
- Original semantics read first: TabActivity menu (unreachable since toolbar
  removal) + k3/k cleared `user_preferences` (applications) or
  `categories_preferences` (categories) depending on tab, after a confirm
  dialog using reset_values strings. Fix58 preserves exactly that: row ->
  choose Applications/Categories -> confirm dialog (original strings) ->
  clear that one prefs file -> toast "Values reset" -> recreate so pills
  refresh. Settings/appearance/permissions prefs are separate files and are
  not touched. Cancel at either step does nothing.
- **Performance:** DravionUi.resId() caches name->id in a static HashMap;
  id() and drawableId() use it (installTouch/retint/bind hot paths).
  b3/a row-click listener is now one shared stateless instance instead of
  allocating per bind.
- **Audit:** stale comments fixed (ripple 45%, sheet dim 0.25). No dead
  dr_frosted/glass code found. Deferred (risky, not touched): caching
  str()/color()/colorAttr() lookups (same cache could serve them, but they
  have fallback/theme semantics — verify first), tile StringBuilder per bind
  (rate label, small), Accessibility engine (needs device feedback).

## Assumptions
- Reset choice dialog is the faithful way to preserve both original
  semantics from Settings; user can cancel safely.
- HashMap cache is UI-thread only (bind/retint/installTouch callers).
- recreate() after reset is acceptable (same as theme/effects toggles).

## Evidence
- smali_verify: edited 6 files/94 methods 0; ui 58 files/392 methods 0;
  re-decoded shipped APK ui 58/392 0.
- invoke_target: source 2263 classes 0 missing; re-decoded 0 missing.
- Apktool clean, zipalign -p OK, apksigner testkey v1+v2+v3 true / v4 false.
- Badging com.rrs.dravion, 2147483647, 0.9.9, minSdk 30, targetSdk 37.
- Note: DravionSettingsUi$11 already existed (Runnable); row listener is $14.
  $11 verified byte-identical to fix57 after an initial overwrite was caught
  by diff and restored.

## Couldn't test
Phone: reset row/dialogs, pills returning to Auto, toast/recreate, search
filtering, scroll smoothness improvement.

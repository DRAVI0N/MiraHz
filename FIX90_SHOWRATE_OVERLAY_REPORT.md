# Fix90 - Show refresh rate own-overlay fallback, version 0.9.40

User log: `service call SurfaceFlinger 1034 i32 1` and query both returned
`Parcel(Error: 0xffffffffffffffff "Operation not permitted")` (rc=0). ColorOS
denies transact 1034 to shell uid, so the Fix89 toggle could never turn on.

## What changed
- Toggle still tries SurfaceFlinger 1034 first (Shizuku-authorized only, no su).
- On denial/failure/mismatch when turning ON: fallback to Dravion's own overlay
  service (`DravionRateOverlayService`, SYSTEM_ALERT_WINDOW). Small top-left
  "120 Hz" label, TYPE_APPLICATION_OVERLAY, NOT_FOCUSABLE|NOT_TOUCHABLE|
  LAYOUT_IN_SCREEN, shows actual display mode refresh rate
  (Display.getRefreshRate), updated every 500ms only when text changes.
  Survives app switches (sticky service); engine sync restores it from the
  persisted choice on app open/boot/accessibility ticks.
- No overlay permission: opens MANAGE_OVERLAY_PERMISSION for Dravion, switch
  reverts, toast says allow then turn on again. Choice persisted only when
  verified on (SF verified or own overlay started).
- OFF stops own overlay immediately; SF denial on off is ignored (success).
  Shizuku unauthorized: ON still tries own overlay, OFF succeeds, query
  restores persisted overlay. Query with own overlay running shows ON.
- Persist/backup unchanged: dr_show_refresh_rate boolean already whitelisted.
- Night-mode guard (Fix89) and Accessibility engine untouched.

## Probable bugs
1. SF denied shell - FIXED via own overlay.
2. Overlay permission missing - guide + revert, no false persist.
3. Overlay service killed by ColorOS - engine sync restarts when pref on;
   phone-check.
4. Display rate vs frame rate: shows mode rate like Developer Options, not FPS.
5. Duplicate overlay on repeated start - single service instance, running flag,
   cleanup removes view/callbacks.
6. Touch blocking - NOT_TOUCHABLE, label only.
7. Restore backup with choice on but no overlay permission - sync start fails
   silently, Settings query shows off until permission granted.
8. Draggable - deferred: non-touchable requested, fixed top-left.

Not device tested.

## Round 2 - verifier FAIL: denied query persisted OFF

Verifier found `showRateSuccess()` only checked rc=0. A denied
SurfaceFlinger query returns rc=0 with stdout
`Parcel(Error: 0xffffffffffffffff "Operation not permitted")`, so it was
treated as success, `showRateChecked()` read false, and the query path
persisted OFF over a saved ON choice without restoring the overlay.

Fix (`DravionSettingsUi.smali` only):
- `showRateSuccess()` now also rejects any capture containing
  `Parcel(Error` or `Operation not permitted`, for both write and query.
- Denied query now takes the existing restore path: persisted ON restarts
  Dravion's own overlay and posts ON; if the overlay cannot start, nothing
  is persisted and the switch keeps the persisted state it was initialised
  with. Persisted OFF stays OFF, nothing written. A denied query never
  persists OFF.
- Denied ON write now reaches `fallbackShowRate()` (own overlay) instead
  of the mismatch path. Explicit OFF still stops the own overlay and
  persists OFF (user intent; SF denial on off remains ignored).
- `fallbackShowRate()` no-permission path no longer persists OFF
  (persist=0): switch reverts with guidance, saved choice untouched.

Round-1 copies in `work/fix90/round1-backup/`. Not device tested.

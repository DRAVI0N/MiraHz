# Fix92 - Overlay below-60 Hz, theme, drag (v0.9.42)

User: minimum now 60 Hz; make overlay follow theme; movable.

## Why minimum was 60
Choreographer frame callbacks are a content vote: reposting them can
hold SurfaceFlinger's render rate at 60 Hz while idle, and averaging
a 250ms burst dilutes the first long idle interval. Fix91's 700-950ms
rest was apparently not enough for this ColorOS LTPO panel to drop
below 60 before the next burst.

## Changes
1. Below 60: callback-free rest 2.2-2.45s; first interval >=20ms
   (<=50Hz) after rest is used directly; longest-interval low rate
   only for few-frame bursts (jank guard); idle timeout 1.6s so a
   real 1-10Hz interval can arrive; decay to 1Hz if none. Plus a
   passive probe: while shown <=60Hz, at most every 8s on the
   Shizuku worker (authorized only, never su), read-only
   `dumpsys display | grep -iE 'mActiveRenderFrameRate|...'`,
   parse mActiveRenderFrameRate/mCurrentRefreshRate/
   currentRefreshRate/renderFrameRate (0.5-240Hz, snapped); a fresh
   (<8s) below-60 value wins over a >=60 frame sample.
   Honest limit: if ColorOS only exposes render rate >=60 in
   dumpsys and callbacks hold the panel at 60, no app-side source
   equals the Developer Options SurfaceFlinger overlay (transact
   1034 is denied to shell). First-interval + long rest is the best
   passive approximation; label updates idle ~every 2.5-3.8s.
2. Theme: label is a rounded pill, drCard background (90% alpha),
   colorOnSurface text, 1dp accent stroke. Colors resolved through
   a ContextThemeWrapper with the same overlay order as activities
   (Dark/Light -> Dynamic/DynamicDark -> AMOLED -> Accent/
   AccentDark; custom accent via DravionAccent derived palette).
   Theme key checked on the 250ms tick; rebuild only on change, so
   Light/Dark/AMOLED/System/accent/custom/Dynamic update live.
3. Drag: NOT_TOUCHABLE removed; only the >=48dp label consumes
   touches. 12dp threshold (tap does nothing), drag clamped to
   screen, position saved on release as permille of screen size
   (dr_overlay_x/y) so rotation/resize restore proportionally;
   tick clamps visual position after rotation without overwriting
   the saved permille. Position in backup/restore appearance
   (integral 0..1000 validated; old backups without it keep the
   current position, like the engine key).

## Probable bugs checked
- Wide-register merges (checker caught 7, fixed with dedicated
  registers); private invoke-virtual (all new methods public).
- Jank frame faking low rate (few-frame guard); stale dumpsys value
  (8s freshness, cleared on >=60/unparseable); dumpsys blocking
  main thread (worker) or shell queue (only idle, 8s throttle,
  grep/head small output); log spam from capture (small output).
- Drag blocking other apps (only label area); tap moving overlay
  (12dp threshold); off-screen after rotation (clamp); theme
  rebuild every tick (key-gated); accent palette cache poisoning
  (key includes effectiveDark + config night).
- Backup: non-integer/out-of-range position rejected by validation;
  restore writes putInt via generic appearance path.

## Round 2 (verifier FAIL, fixed)
1. Stale dumpsys overrode 90/120: a fresh (<8s) below-60 dumpsys
   value won over ANY >=60 frame sample, and no probe runs while
   shown >60 to clear it, so scrolling at 90/120 could show the
   stale idle rate for up to 8s. Fix: only the ambiguous
   exactly-60 sample may be replaced by dumpsys; any >60 sample
   (72/90/120) clears dumpHz/dumpWall and is shown as-is, tick
   applies dumpsys only when displayed==60, and a dumpsys result
   arriving while displayed>60 is discarded as already stale.
2. Saved drag position not reapplied: restorePosition ran only in
   onCreate and tick only clamped current pixels, so rotation
   (clamp could move it, rotating back never restored it) and
   backup-restore while the overlay was running never moved it.
   Fix: service remembers last applied permille + screen size
   (set in restorePosition and savePosition); tick calls
   applySavedPositionIfChanged() before clampPosition, reapplying
   the saved permille whenever it or the screen size changes
   (never while dragging; remembered only after successful
   updateViewLayout so failures retry next tick).

Not tested on phone. Phone test: static screen label falls below
60 toward 1; scrolling 90/120; change theme/accent, overlay follows;
drag anywhere, release, switch apps/rotate/reopen, position kept;
backup, move, restore, position returns; OFF hides.

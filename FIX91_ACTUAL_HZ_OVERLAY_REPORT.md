# Fix91 - Actual Hz overlay, version 0.9.41

## User question
Video: Dravion overlay showed 120 -> 90 Hz while the system (Developer
Options) overlay showed 1 Hz. Why is the monitor minimum 90?

## Explanation
`Display.getRefreshRate()` returns the refresh rate of the current
display MODE, not the panel's momentary rate. This phone's modes are
90/120 Hz, so the Fix90 label could never go below 90. The panel is
LTPO: inside a 90/120 mode it can drop as low as 1 Hz when the screen
is static. The system overlay reads the real panel rate from
SurfaceFlinger, hence 1 Hz at idle. Dravion also writes
peak/min_refresh_rate = 1 for some apps (the ColorOS force-max trick),
which is a settings value, not a measured rate.

## Change
- Overlay now measures actual frame intervals with
  Choreographer.FrameCallback in short bursts: ~250 ms sample
  (or 40 intervals). On finish, timeout, or sampling failure,
  scheduleNextSample() sets nextSampleWall = now + 700 ms; the
  250 ms ticker starts the next burst only when due, so the actual
  rest with no frame callback posted is 700-950 ms. Active duty is
  therefore at most about 250/(250+700) = 26%, not round 1's ~80%.
  No label redraw unless the shown value changes.
- fps = intervals * 1e9 / (last-first frameTimeNanos), EMA smoothed
  (0.35 old + 0.65 new), snapped to common rates
  1/10/24/30/48/60/72/90/120/144/165, otherwise rounded. A single
  measured interval is enough, so very low rates still update.
- Idle: if a burst does not finish within >700 ms (detected on the
  250 ms ticker, so by ~950 ms), sampling stops, the same 700-950 ms
  rest is scheduled, and the shown rate decays by 4x (snapped)
  toward 1 Hz: 120 -> 30 -> 10 -> 1 in about three timeout cycles.
- Toggle, overlay permission guide, OFF, persist/backup
  (dr_show_refresh_rate), SurfaceFlinger-first attempt, Shizuku-only
  (no su), night-mode guard and Accessibility engine unchanged.
- New inner class DravionRateOverlayService$Frame; cleanup removes
  the frame callback. All new service methods are public (private
  invoke-virtual VerifyError lesson).

## Probable bugs list
1. Mode rate shown as actual rate (min 90) - FIXED by measuring.
2. Continuous Choreographer callbacks would keep vsync/panel awake
   and drain battery / prevent LTPO drop - round 1 still had ~80%
   duty (400 ms burst, ~100 ms rest); round 2 schedules a real
   700-950 ms callback-free rest after finish/timeout/failure.
3. Idle screen: no frames, stale 120 shown forever - decay to 1.
4. Jittery raw fps (89/91/119) - EMA + snap.
5. First sample has no value - label stays "-- Hz" ~250 ms.
6. Callback leak on destroy - removed in cleanup, sampling flag off.
7. Wide-register merge in tick() catch (checker caught ref/long in
   v0) - dedicated registers, checker 0.
8. Choreographer.getInstance() must be on a Looper thread - service
   onCreate/ticker run on main thread; startSampling only from tick.
9. Screen off: callbacks stop, timeout decays; on wake, ticker
   restarts sampling. Phone-check.
10. Measured fps is frame production rate, close to panel rate when
    content updates; a static screen in a 60 Hz app may decay below
    60 even though mode is 60 - that matches the system overlay's
    idle behaviour, by design.

## Done when
- [x] Overlay measures actual frame rate, snaps, decays idle
- [x] Round 2: 250 ms burst, next burst gated 700-950 ms after
      finish/timeout/failure; idle decay 120 -> 30 -> 10 -> 1
- [x] Toggle/permission/OFF/persist preserved
- [x] smali_verify + invoke_target (access audit) 0, re-decoded too
- [x] Apktool build, zipalign, testkey v1+v2+v3, v4 off, badging
      com.rrs.dravion 0.9.41 / 2147483647 / min30 / target37
- [ ] Phone test (not done here): idle screen label falls toward
      1 Hz like system overlay; scrolling shows 90/120; 60 Hz app
      shows ~60 while moving; OFF hides; reopen Settings state ok.

## Round 2 (verifier FAIL: sampling duty)
Verifier correctly found round 1's "~500 ms rest" was wrong in
practice: the ticker ran every 500 ms and a burst lasted ~400 ms, so
the next burst started only ~100 ms after the previous one finished
(~80% duty), potentially keeping the LTPO panel awake. Fix:
250 ms burst (40 intervals max), explicit nextSampleWall scheduled
700 ms after finish/timeout/failure, 250 ms ticker gate (actual rest
700-950 ms, no Choreographer callback posted while resting), >700 ms
idle timeout, 4x snapped decay, single-interval low-rate samples,
and a more responsive 0.35/0.65 EMA for the ~950 ms sample cadence.
Round-1 copies are in work/fix91/round1-backup/. Same version/outputs.

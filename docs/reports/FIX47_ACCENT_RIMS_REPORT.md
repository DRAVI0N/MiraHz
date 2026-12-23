# Fix47 — Accent rims, remaining ghosting, notification old-UI + minimal notification (v0.8.8)

Base: fix46/source (v0.8.7). Package com.rrs.dravion, versionCode 2147483647,
minSdk 30, targetSdk 37, testkey v1+v2+v3 on / v4 off. Not device tested yet.

## What the recording actually showed (27.8s, light, lime accent, Frosted ON)
Fix46's instant pager worked: no tab title/card overlap, no dock double pill,
no duplicated app names in steady frames. Remaining real issues:
- Hard ellipse outlines of the ambient blobs (throughout).
- Sheets flat opaque white instead of tinted glass (rate ~20s, Appearance).
- Social category header glyph clipped top/right, FAB over header (~14-17s).
- Refresh-mode sheet: heavy background darkening, white sheet (~15s).
- Settings content clipping/ghosting under the transparent fixed header
  ("Active Engine" clipped while scrolling, ~6s).

## Root causes + fixes
1. Ambient hard edges: blob shapes were `oval`, so the radial gradient was
   clipped at the ellipse boundary leaving a visible rim. Shapes are now
   `rectangle` (gradient fades to transparent before any edge), radii raised
   330-400dp -> 460-540dp, alphas softened.
2. Flat white sheets: frosted drSheet was #B3FFFFFF (70% pure white). Now
   #C2E7EFE0 (76% sage-tinted glass light) / #C20E1218 dark; frosted cards
   48% -> 54% so scrolling text no longer ghosts through tiles.
3. Legacy Refresh-mode sheet (smali/m3/c, sheet_config) never called
   applySheetGlass: default heavy dim, no blur, no retint. It now applies
   sheet glass + accent retint in onStart (L) and clears blur in
   onDestroyView (F), guarded by a new field so it runs once per view.
   Dim is now 0.15 frosted / 0.25 classic on this path too.
4. Header ghosting/clipping: the fixed title/search header was transparent,
   so scrolled content showed through and titles clipped at its edge. Header
   now has dr_header_bg (drSheet surface + bottom accent rim), so content
   slides cleanly under an opaque bar.
5. Category detail: glyph view widened 190->230dp, fitCenter, padding
   36->44dp, FAB unanchored from app bar to bottom|end with 24dp margin.
   GridView/ListView cacheColorHint set transparent (scroll ghosting).
6. Accent rims (user request): new theme attr `drRim` = accent primary at
   75% alpha, defined in base light/night themes, every preset overlay
   (light+night), and Dynamic overlays (system_accent1_600/200). Frosted
   overlays deliberately do not override it. All surfaces stroke with
   ?attr/drRim at 1.5dp (1dp inner): app tiles, category cards/header,
   search bar, chips/pills, dock, sheets, dialogs, popup sheet, settings/
   permission cards, segment track+segments, switch track, icon buttons,
   rate pills, logo/sage circles, header bottom rim.
   Custom colour: DravionAccent.mapColor now preserves caller alpha, and
   retintDrawable also recolours GradientDrawable strokes (reflective
   mStrokePaint/mStrokeWidth, own try/catch). TileAdapter and category
   adapter retint each bound view (no-op unless custom accent active), so
   scrolled/recycled tiles keep the custom rim.

## Notification opened old UI (user screenshot 21:33)
Root cause was NOT a legacy activity: the monitor notification already
targeted TabActivity, but DravionMainUi.install() had a latent NPE — when a
previous MainUi existed for a different TabActivity instance it nulled the
reference, then called getPage()/stored the page on null; the catchall
swallowed it and bind() never ran, leaving the unstyled legacy layout
(no subtitle, unselected chips, no dock pill, header under status bar —
exactly the screenshot). Fixed: page preserved from old instance, old shell
detached, new MainUi created + bound. Notification intent now
NEW_TASK|CLEAR_TOP, PendingIntent UPDATE_CURRENT|IMMUTABLE, and TabActivity
is singleTop so taps reuse the running UI instead of stacking instances.
QS tile only toggles refresh rate (does not open the app) — unchanged.

## "Remove the notification if possible"
Android requires a notification while a foreground service runs; dropping
FGS would let ColorOS kill refresh monitoring, so it cannot be removed
safely. It is now as invisible as allowed: new MIN-importance channel
`dravion_monitor_min` (existing channel importance cannot be lowered in
code; old `dravion_monitor` channel deleted), silent, no badge, no
vibration, hidden on lockscreen, priority MIN, no timestamp. It collapses
to the bottom of the shade with no status-bar icon or sound. Tapping it
opens the current UI (fix above). No other notifications exist in the app.

## Verification
- smali_verify_check.py: 58 files / 382 methods, 0 issues (edited source).
- invoke_target_check.py: 2258 bundled classes, 3596 invokes, 0 missing.
- Re-decoded shipped APK: see build log (same checks, 0/0).
- apksigner verify (v1+v2+v3, v4 off) + aapt2 badging: see build log.

## Can Shizuku remove the notification / save battery? (user question)
How it works today: ForegroundDetectorService (specialUse FGS, boot receiver)
runs UsagePoller on a HandlerThread: UsageStats queryEvents every 1s while
screen interactive, every 4s with NO query while screen off. Refresh writes
go through ShizukuShell one-shot `sh -c` via Shizuku.newProcess (shell uid)
or WRITE_SECURE_SETTINGS granted once via Shizuku `pm grant`. No
accessibility service, no Shizuku UserService exists yet.

Options evaluated:
1. Shizuku UserService (shell-uid process hosted by Shizuku): CAN run with
   no app notification. But foreground detection as shell has no clean
   event API — polling `dumpsys activity` is far heavier per wakeup than
   queryEvents, and IActivityTaskManager task-stack listeners are hidden
   API (fragile on ColorOS/Android 17). It dies whenever Shizuku stops
   (every reboot without wireless-ADB auto-start), needs binder-death
   rebind + config sync, and hand-writing AIDL binder smali unverifiable
   here risks breaking switching entirely. Deferred as a designed option,
   not shipped blind.
2. Drop FGS, background-poll with battery exemption: ColorOS kills/freezes
   cached apps; switching would silently stop. Rejected.
3. Accessibility service: event-driven (best battery, no notification) but
   not present today; adding one is a big permission/disclosure step and
   ColorOS can still kill it. Possible future opt-in.
Battery today: screen-on 3600 tiny queryEvents/hr; screen-off only a 4s
timer, no query/IPC. The notification itself costs ~zero battery; the FGS
is what keeps ColorOS from killing the poller. Shipped: minimal silent
MIN-importance notification (above). Recommendation: keep it; revisit
Shizuku UserService or accessibility only as an explicit opt-in experiment
with device testing.

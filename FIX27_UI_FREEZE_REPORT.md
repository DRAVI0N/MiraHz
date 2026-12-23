# Fix27 — UI freeze after refresh-rate picker (v0.5.9)

## Symptom (James's screen recording, Fix26)
App List opens fine (dark, Orange accent, AUTO pills tinted). Tapping an app
shows the refresh-rate bottom sheet, a toast "Could not open refresh-rate
picker." appears over it, the sheet disappears, and afterwards Dravion
ignores all taps (tabs, bottom nav, filter) while the system stays
responsive. The uploaded log contained only device info, no stack trace.

## Root cause analysis
- The toast comes from `DravionAppList.showRateDialog()`'s catch-all, which
  wraps `DravionUi.showBottomDialog(builder)` and discards its return value.
- In Fix26, `showBottomDialog` called `builder.show()` first, then styled the
  window (gravity/background/dim/layout) and called the new
  `DravionAccent.retintDialog()`, with **no try/catch of its own**.
- The recording shows the sheet presented *and* the toast, i.e. something
  threw **after** the dialog window was shown. The catch in
  `showRateDialog` only logs + toasts; it has no dialog reference, so the
  modal dialog window was never dismissed. Once its content was gone /
  dismissed visually, the leaked modal window kept consuming all touches —
  exactly the "system responsive, app dead" behaviour recorded.
- The exact throwing call cannot be identified from the supplied log (no
  stack; logcat tag would be `showRateDialog failed`). Candidates in the
  post-show path are the window styling calls and the new Fix26 retint hook
  invocation. Fix27 therefore makes the whole path leak-proof rather than
  guessing one call (see below).
- Second, independent freeze risk in Fix26 (custom accent): 
  `DravionAccent.installListener` registered a never-removed
  `OnGlobalLayoutListener` on activity/dialog decor views that re-walked
  the entire view tree on every layout pass (400 ms throttle), with
  per-view `customActive()` prefs reads, `getResourceEntryName()` lookups,
  uncached theme-attr resolution (`getIdentifier`) and HSV derivation in
  `mapColor`, and unconditional tint/text-color setters (new
  ColorStateList every walk) that invalidate the tree it just walked.
  During scroll/animation that saturates the main thread.
- Checked and cleared: picker hex/slider sync already has an `updating`
  reentrancy guard and preview only touches its own views; signature /
  `ensureFresh` recreate logic is consistent (same `signature()` stored by
  `onContent` and compared on resume, accent+custom included on both
  sides); no commit() in hot paths; retint recursion had no depth cap
  (added one).

## Fix
1. `DravionUi.showBottomDialog` rewritten leak-proof:
   - Dismisses any previously shown bottom dialog first (tracked via a
     static WeakReference), so dialogs can never stack/leak invisibly.
   - `builder.create()` + `dialog.show()` in try/catch: on throw, dismiss
     then rethrow (caller still toasts, UI stays responsive).
   - Window styling in its own try/catch: styling failure is logged and
     the dialog remains open and usable instead of dying.
   - Retint call isolated in try/catch (including class-load/verify
     failures at the call site); same isolation for `retintActivity` in
     `onContent`.
2. Global-layout retint listener removed. `RetintListener` is now a
   one-shot `Runnable` posted to the root view (catches late-inflated
   pager pages/list items once after attach), tag-guarded per root,
   custom-accent only.
3. Accent palette cached in `DravionAccent.ensurePalette()` keyed by
   accent|dynamic|dark|amoled|rawCustom; `primary/onPrimary/container/
   pale/variant` and `mapColor` read cached fields. Pill binds and retint
   walks no longer re-resolve attrs or re-derive HSV per view/item.
4. `mapCsl` returns null when no state color changed; callers already
   null-check, so retint no longer invalidates unchanged views.
5. `retintTree` checks `customActive` once at the root, accent-circle
   detection uses a cached id array (no per-view resource-name lookup),
   recursion depth-capped at 64.
6. Color picker hue spectrum bar built once instead of on every
   progress event.
7. versionName 0.5.8 -> 0.5.9 (versionCode unchanged).

All Fix26 features kept: custom color picker, pill/button accent colors,
preset/Dynamic/custom behaviour unchanged.

## Device-test checklist
- Install over Fix26 (App info 0.5.9), Orange preset, dark: tap an app in
  grid -> picker opens fully, no toast -> choose 60/90/120/Auto -> pill
  updates, UI responsive; repeat several apps in a row.
- Same in list view and in a category detail screen.
- Dismiss picker via Cancel and via outside tap; UI responsive after each.
- Settings option dialogs, Appearance sheet, Permissions sheet open/close
  repeatedly without stacking or dead touches.
- Custom color: pick/apply a color, fast-scroll App List grid and list,
  switch tabs, open picker on an app, choose a rate; no stutter/freeze.
- Light, dark, AMOLED, Dynamic Colors: picker + pills + Granted buttons.
- Color picker slider drag + hex edit: preview smooth, Apply/Cancel work.
- If the toast ever reappears, capture logcat tag `showRateDialog failed`
  (the exception is logged there) — UI should remain responsive regardless.

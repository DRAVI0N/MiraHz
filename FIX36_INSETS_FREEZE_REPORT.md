# Fix36 — Insets freeze regression fix, version 0.6.8

## User report (Fix35 / v0.6.7 on device)
"Same issues & right now the UI unresponsive" — App List, light + pink:
logo/title still under the status bar (8:09 over logo), taps dead.

## Diagnosis
Diff fix35 vs fix34 is exactly two files: `DravionInsets.smali`
(rewritten) and `DravionUi.smali` (ensureFresh hook). Fix35 introduced
four interacting mechanisms on top of the proven Fix34 listener:

1. `setFitsSystemWindows(false)` on the content root (a
   CoordinatorLayout, whose override clears/installs its own insets
   listener via `setupForInsets`) and on **every ancestor up to and
   including the decor view** — mutating AppCompat sub-decor and
   PhoneWindow decor insets handling the app does not own.
2. Listener returned `WindowInsets.Builder`-modified insets
   (systemBars/displayCutout zeroed) instead of the dispatched insets.
3. `setPadding` unconditionally on every insets dispatch.
4. `requestApplyInsets` re-issued from `ensureFresh` on every resume
   plus a posted `requestApplyInsets` runnable after install.

No single line is provably "the" loop from code alone (no device log),
and the padding still did not take effect on device — i.e. the
ancestor/decor manipulation broke the dispatch path it was meant to
fix while adding repeated dispatch/layout work on the main thread.
Per the responsiveness-first strategy, all four mechanisms are
reverted rather than debugged further on the user's device.

## Fix
- `DravionUi.ensureFresh`: Fix35 insets re-request removed (back to
  Fix34, comment only).
- `DravionInsets`: back to Fix34 semantics — skip list
  (CategoryDetail/Permissions/Tutorial), install once from
  `onContent`, tag-guarded repeat apply() is a no-op, listener pads
  root by original padding + systemBars insets, insets returned
  **unchanged**, no ancestor/decor manipulation, no Builder.
- Change-guarded `setPadding` in the listener (repeat dispatch with
  same values does no layout work).
- Deterministic overlap fix, one-shot only: an
  `OnGlobalLayoutListener` that detaches itself on first layout and
  measures the content root's on-screen top. If AppCompat's sub-decor
  already padded the root below the status bar (usual case), nothing
  changes. If the root top is above the `status_bar_height` dimen,
  exactly the deficit is added to the root's current top padding
  once, and stored as `extraTop` so a later zero-inset dispatch
  cannot overwrite it. Nothing re-posts, re-requests insets, or
  repeats — no loop is possible.
- Bottom dock, CategoryDetail AppBar, sheets, search IME: untouched
  (Fix34 behaviour).

## Diff summary
- vs fix35: `DravionInsets.smali`, `DravionUi.smali` (hook removed),
  `apktool.yml/json` (0.6.8), `CHANGELOG.md`, this report.
- vs fix34: `DravionInsets.smali` (one-shot clearance check +
  change-guarded padding + extraTop), `DravionUi.smali` comment,
  version files, changelog/report. No other code changes; Fix34
  theme-switch palette and Fix33 category icons untouched.

## Verification
- `tools/smali_verify_check.py`: 0 issues on edited files and all
  54 Dravion* files; re-checked on re-decoded shipped APK.
- Apktool build, zipalign, testkey v1+v2+v3 / v4 off, badging
  com.rrs.dravion 0.6.8 targetSdk 37 (see build log).

## Device test
Install over v0.6.7 (data kept): launch responsive immediately;
header clears status bar on cold start, dark<->light, accent change,
rotate, background/resume, every tab; no double-height gap; dock
clears nav bar; search keyboard; picker opens and applies rate.

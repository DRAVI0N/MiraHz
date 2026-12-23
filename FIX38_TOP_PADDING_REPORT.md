# Fix38 — Excessive top padding, version 0.7.1

User report: "There's too much padding on top" (App List, dark + pink).
Header cleared the status bar (Fix36 works) but floated roughly one extra
status-bar height too low.

## Padding stack (TabActivity, before)

Root is `activity_tab.xml` CoordinatorLayout `dr_main_root`, layout
padding 0 on all edges (`origTop = 0`). Header `dr_header` has
`paddingTop = 14dp`. Contributors to header-top position:

| Contributor | Amount |
|---|---|
| AppCompat sub-decor (`FitWindowsLinearLayout`, fitsSystemWindows) pads content root down | status-bar height S |
| `DravionInsets.onApplyWindowInsets` sets root top padding = `origTop(0) + insets.top(S) + extraTop(0)` | S again |
| Header design `paddingTop` | 14dp |

The listener still receives the full top inset even though the sub-decor
already offset the root, so S is counted twice: header top ≈ 2S + 14dp
from screen top, i.e. a gap of ≈ S + 14dp below the status bar instead
of the intended ~14dp. Fix36's one-shot check only *added* a deficit
when the root was above the status bar; it never removed this surplus.

Other screens: Categories/Permissions/Settings tabs share the same
TabActivity header (same stack). CategoryDetail is skipped by
DravionInsets (AppBarLayout fitsSystemWindows) — unchanged.
PermissionsActivity/TutorialActivity are skipped (manual/sub-decor
padding only, no listener double-count) — unchanged. SettingsActivity
does not call `onContent` — unchanged.

## Fix

`DravionInsets` one-shot first-layout check now **normalises** total
clearance instead of only adding a deficit:

- Desired root top padding =
  `max(origTop, statusBarHeight − rootTopOnScreen)`, clamped ≥ 0.
  - Sub-decor padded (root top = S): desired = 0 → header gap = 14dp
    design padding only. Header top = S + 14dp.
  - Sub-decor did not pad / zero inset (root top = 0): desired = S →
    header top = S + 14dp. Fix36 no-overlap guarantee preserved.
  - Partial offset: desired tops up exactly to S.
- The normalised value is stored (`fixedTop`/`hasFixedTop`); the insets
  listener then uses it for the top edge, so a later dispatch cannot
  re-add the inset. Left/right/bottom inset handling unchanged (dock
  clearance untouched).
- Still one-shot (listener detaches itself, `checked` guard),
  change-guarded `setPadding`, no re-posting, no `requestApplyInsets`
  beyond the original apply, no ancestor/decor manipulation.
  No layout/insets loop is possible (Fix35 lesson).
- If `status_bar_height` cannot be resolved (0), the check does
  nothing and previous listener behaviour stands.

After: header top = S + 14dp on all TabActivity tabs — Thor-like modest
gap, never overlapping the status bar.

## Files changed (vs fix37)

- `smali/com/rrs/dravion/ui/DravionInsets.smali` (normalising one-shot
  check + `fixedTop`/`hasFixedTop` fields + listener top-edge fix)
- `apktool.yml`, `apktool.json` (versionName 0.7.0 → 0.7.1)
- `CHANGELOG.md`, this report

## Verification

- `tools/smali_verify_check.py`: 0 issues on DravionInsets and on all
  54 Dravion* files / 355 methods in source and re-decoded shipped APK.
- Apktool build, zipalign `-p -f 4` + check, apksigner testkey
  v1+v2+v3 on / v4 off, badging com.rrs.dravion 0.7.1, minSdk 30,
  targetSdk 37. Details in `output/fix38_build.log`.
- Not device tested yet.

## Device test

Install over v0.7.0 (App info 0.7.1, data kept): header gap ~14dp
below status bar on cold start, dark↔light, accent change, rotate,
background/resume, all four tabs, category detail; no overlap, no
excess; dock, search keyboard, picker unchanged; UI responsive.

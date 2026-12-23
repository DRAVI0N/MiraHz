# Fix35 — Header intermittently overlapping the status bar (v0.6.7)

## Report
App List header (logo + title) sometimes sat at the very top edge, under the
status-bar clock/icons, with no top inset padding. Intermittent.

## Root cause (smali/layout evidence)
- targetSdk 37 => edge-to-edge enforced; content draws behind system bars
  unless insets padding is applied.
- Fix24's `DravionInsets.apply()` installed an `OnApplyWindowInsetsListener`
  on the content root (`android.R.id.content` child 0) and padded it by
  `systemBars` insets, returning insets unconsumed.
- But every activity is AppCompat (`Lh/e;`): `setContentView` wraps content
  in the AppCompat sub-decor `abc_screen_simple.xml`, whose root is
  `FitWindowsLinearLayout` with `android:fitsSystemWindows="true"`. That
  ancestor sits ABOVE the content root, so the framework's legacy
  `fitSystemWindows(Rect)` path padded the sub-decor and consumed the
  system-bar insets before dispatch reached our listener. Our listener
  therefore normally received zeros; the visible padding came from the
  sub-decor, not from DravionInsets.
- When that legacy path did not pad (recreate after theme/accent change,
  ColorOS dispatch timing/zero first dispatch), nothing else applied top
  padding => header under the status bar. Changing accent/theme recreated
  the activity and usually masked it, hence "sometimes".
- Contributing gaps: `apply()` skipped CategoryDetail/Permissions/Tutorial;
  no re-request on resume (`onContent` only ran at create/bind); no
  post-attach re-request; no fallback for a zero top inset.

## Fix (`DravionInsets.smali` rewritten, `DravionUi.ensureFresh` hook)
1. On install, `setFitsSystemWindows(false)` on the content root and every
   ancestor up to the decor view, so insets reach our listener unconsumed
   and exactly one mechanism pads. Root first, because
   `CoordinatorLayout.setFitsSystemWindows` clears the insets listener.
2. Listener pads root with original layout padding + max(systemBars,
   displayCutout) insets, absolute values (idempotent, no accumulation).
3. Returns insets with systemBars+displayCutout consumed so
   fitsSystemWindows children (CategoryDetail AppBarLayout/Toolbar) do not
   pad a second time. IME insets pass through (search uses adjustPan).
4. Zero top inset while status bar visible: fall back to
   `getInsetsIgnoringVisibility(systemBars)`, then `status_bar_height`
   dimen on SDK 35+ only (edge-to-edge enforced there; avoids double-pad
   on older Android where the decor still fits content below the bar).
   Hidden status bar (fullscreen) is respected via `isVisible(statusBars)`.
5. No activity skip list: Tab, Settings, Permissions, CategoryDetail and
   Tutorial all get root padding (Permissions/Tutorial content already had
   design padding inside the root, so totals stay correct).
6. `apply()` repeat calls (now also from `ensureFresh`, i.e. on resume)
   re-request insets; a posted runnable re-requests after attach/layout.
   Bottom inset (gesture/3-button nav) pads the root the same way, so the
   dock keeps clearing the navigation bar without double padding.
7. Bottom sheets/dialogs are separate windows and unchanged.

## Verification
- `tools/smali_verify_check.py`: 0 issues on edited files and on smali
  re-decoded from the shipped APK (see build log).
- Apktool build, zipalign `-p` check, apksigner testkey v1+v2+v3 on /
  v4 off, badging com.rrs.dravion 0.6.7 targetSdk 37.
- Not device tested yet. Checklist: cold start; dark<->light; accent
  change; AMOLED/Dynamic toggle; rotate; background/resume; every tab;
  category detail; Permissions/Tutorial; search keyboard open/close;
  gesture vs 3-button navigation if switchable. Header must always clear
  the status bar and the dock must clear the navigation bar, with no
  double-height gap.

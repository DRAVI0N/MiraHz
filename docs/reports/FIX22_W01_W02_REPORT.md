# Dravion Fix 22 — W01/W02 Worker Report

## Baseline
`Dravion_v0_5_15_fix21_PollerDiagnostics_ShutdownDrain.zip`

The original Fix 21 archive was not modified. Changes were made in a separate extracted working copy.

## W01 — Main screen focus and keyboard

### Defect addressed
The root layout contained an `EditText` search field but did not explicitly claim initial touch focus. Android may assign initial focus to the search field during Activity launch, potentially opening the keyboard unexpectedly on some device/ROM combinations.

### Changes
- `res/layout/activity_tab.xml`: root `CoordinatorLayout` is now focusable and focusable in touch mode. `descendantFocusability="beforeDescendants"` makes the root receive initial focus before the search `EditText`.
- `smali/com/mod/smarthertz/ui/DravionMainUi.smali`: `setPage(I)V` now attempts to hide the soft keyboard from the currently focused view before changing pages. It guards against missing Activity, focus view, window token, or InputMethodManager.

### Expected behavior
- Launching the main screen should not automatically open the keyboard.
- Changing pages using app navigation should dismiss an open search keyboard.
- The search field remains enabled when tapped.

## W02 — Categories grid

### Audit result
The existing grid already uses two columns, 16dp horizontal content padding, 12dp horizontal and vertical spacing, column-width stretching, and `clipToPadding=false`. Category cards use a fixed 112dp title region and a separate refresh-rate row.

No deterministic category-card sizing defect could be established from the supplied screenshots and source alone. The existing grid and card dimensions were preserved rather than changed speculatively. This avoids destabilising the working category adapter and view binding.

## Verification performed
- Edited `activity_tab.xml` parsed successfully with an XML parser.
- Edited `setPage(I)V`: no unresolved branch labels.
- All Smali methods: no duplicate labels or unresolved local branch targets.
- Edited method register references: no out-of-range v-register references.
- Poller, Shizuku, refresh-rate, and shutdown-drain classes were not modified.

## Build and runtime status
- Apktool build: **NOT RUN** — Apktool/Smali assembler is not installed in this execution environment.
- APK installation: **NOT RUN**.
- Device behavior: **UNTESTED**.
- This is a source package, not a compiled or device-verified APK.

## Files changed
1. `res/layout/activity_tab.xml`
2. `smali/com/mod/smarthertz/ui/DravionMainUi.smali`

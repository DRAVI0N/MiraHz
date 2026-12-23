# Dravion Fix 22 — W03 to W06 Worker Report

Baseline: `Dravion_v0_5_15_fix21_PollerDiagnostics_ShutdownDrain.zip`, carried forward through the W01/W02 Fix 22 source package. The original Fix 21 archive remains unchanged.

## W03 — Audio/category detail scrolling and header
File: `res/layout/activity_category_detail.xml`

- Removed the `NestedScrollView` + `LinearLayout` wrapper around the `ListView`.
- Made `applicationsList` a direct `CoordinatorLayout` child with `AppBarLayout.ScrollingViewBehavior`.
- Changed the list height to `match_parent` (`fill_parent`) so the list itself owns vertical scrolling while the collapsing app bar receives coordinated scroll events.
- Kept the app bar, collapsing toolbar, image, toolbar, FAB anchor, row padding, bottom padding and divider spacing intact.

Reason: a vertically scrolling `ListView` nested inside a `NestedScrollView` creates competing scroll containers and can prevent reliable list measurement, fling behavior and app-bar collapse.

## W04 — Application row sizing
File: `res/layout/application_list_item.xml`

- Changed the app-name `TextView` from `wrap_content` width to `0dp` with weight 1 inside the existing weighted text container.
- This constrains long app names to the available row width and allows the refresh-rate Chip to retain its own measured width.
- Existing icon, text styles, chip and card background are unchanged.

## W05 — Settings UI
File: `res/layout/dravion_settings.xml`

- Made the Settings root ScrollView focusable and focusable in touch mode.
- Set `descendantFocusability="beforeDescendants"` so the settings search EditText does not receive initial focus ahead of the root.
- This mirrors the W01 main-screen focus strategy. Settings search remains tappable.

## W06 — Popup menu surface consistency
Files:
- `res/drawable/mtrl_popupmenu_background.xml`
- `res/drawable/mtrl_popupmenu_background_dark.xml`

- Changed popup-menu background corner radii from 4dp to 16dp in both light and dark drawable variants.
- Preserved theme-driven `colorSurface`, dark overlay layer, and 8dp vertical padding.

## Static verification
- All five edited XML resources parse successfully.
- W03 assertions confirm the nested scrolling wrapper is absent and the ListView uses `AppBarLayout.ScrollingViewBehavior`.
- W04 assertion confirms the name TextView uses constrained weighted width.
- W05 assertion confirms root focus attributes exist.
- W06 assertions confirm both popup variants use the rounded corner values.
- No Smali files were changed in W03-W06.
- W01/W02 changes remain in the package.

## Build/runtime
- Apktool build: NOT RUN (Apktool/Smali assembler unavailable in this environment).
- APK installation and runtime: NOT RUN.
- Device verification: UNTESTED.
- Do not call this a compiled APK or device-verified release.

## Changed files across W01-W06
1. `res/layout/activity_tab.xml`
2. `smali/com/mod/smarthertz/ui/DravionMainUi.smali`
3. `res/layout/activity_category_detail.xml`
4. `res/layout/application_list_item.xml`
5. `res/layout/dravion_settings.xml`
6. `res/drawable/mtrl_popupmenu_background.xml`
7. `res/drawable/mtrl_popupmenu_background_dark.xml`

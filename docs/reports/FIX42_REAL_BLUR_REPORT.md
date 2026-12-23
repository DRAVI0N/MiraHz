# Fix42 — Real frosted blur for sheets/dialogs + dim fix (v0.8.3)

## User report
Frosted glass blur "not working" (sheets see-through, underlying text/icons
sharp through sheet text: rate picker, Refresh mode, Appearance screenshots),
suggested importing a library; opening a bottom sheet suddenly drops screen
brightness.

## Why no library
BlurView needs an AAR merged into apktool smali (fragile, RenderScript-era);
Haze is Compose-only and this app is Views/smali. Android native
`RenderEffect.createBlurEffect` (API 31+) does real backdrop blur with zero
imports. Guarded `SDK >= 31`, simulated glass fallback on API 30. User device
is SDK 37.

## Blur mechanism
- New `DravionUi.applySheetGlass(Dialog[, boolean])`: unwraps dialog context
  to host Activity; if Frosted ON and SDK>=31 and activity alive, applies
  `RenderEffect.createBlurEffect(40px, 40px, CLAMP)` to the activity decor
  view. Static background while sheet open = one GPU layer, no per-frame cost;
  cards/dock keep Fix41 simulated glass (gradient background, blur adds
  nothing there and continuous backdrop blur would cost every scroll frame).
- Refcounted (`sBlurCount`/`sBlurView` WeakReference): nested sheets
  (Appearance -> colour picker / language picker) share one blur; only last
  dismiss clears. `DravionSheetBlurListener` (new class) on dismiss covers
  Cancel/outside/back/swipe/programmatic. PermissionsSheet keeps its existing
  OnDismissListener (helper called with installListener=false; its listener
  now also calls `clearSheetBlur()`).
- `resetSheetBlur()` in `applyBeforeCreate`: recreate/rotation with sheet
  open can never leave UI blurred or count leaked. Helper fully try/catch,
  never throws (ColorOS-safe); finishing/destroyed checks.
- Call sites (all 6 dialog constructors in app code): DravionRatePicker
  (rate/Settings options/language), DravionAppearanceSheet,
  DravionPermissionsSheet, DravionUi.showBottomDialog (colour picker,
  TabActivity dialog), DravionAppList fallback AlertDialog.

## Brightness / dim
Before: showBottomDialog dimAmount 0.3125, BottomSheet theme 0.32.
After: frosted 0.15, classic 0.25 (both set centrally in applySheetGlass,
FLAG_DIM_BEHIND ensured). Blur + light dim replaces heavy dim; no sudden
brightness drop. Classic sheets otherwise unchanged (opaque, no blur).

## Sheet readability
New `drSheet` attr: classic = drCard value (light @color/dr_card, night
#FF1B2016, AMOLED #FF0B0D09); frosted light #A6FFFFFF (65% white), frosted
night #A60E1218 (65%). dr_bottom_sheet_bg/dr_dialog_bg, BottomSheet widget
backgroundTint, sheet/alert theme colorBackground+colorSurface now use
drSheet (was drCard 38% frosted). Inner sheet cards (dr_card_bg 38%) over
65% sheet = ~77% combined, text clean over blurred background. Glass
stroke/highlight retained.

## Pre-build audit
All dialog entry paths enumerated (6 constructors, above) and exit paths
(dismiss listener / permissions listener / reset on recreate); SDK guard;
checker 0 on edited smali before build; no new listeners/loops besides
dismiss; insets untouched; classic diff = dim 0.3125/0.32 -> 0.25 + drSheet
resolving to same classic colours.

## Verification
See build log / parent report: apktool, zipalign, apksigner testkey
v1+v2+v3 on v4 off, badging com.rrs.dravion 0.8.3 target 37, checker 0 on
all Dravion* source + re-decoded shipped APK. Not device tested yet.

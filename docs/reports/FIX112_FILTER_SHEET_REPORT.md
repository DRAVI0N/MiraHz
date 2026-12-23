# Fix112 - Filter options not working, version 0.9.62

Root cause (video trace): row tap showed pressed ripple, sheet
closed, checked stayed Sort Z-A, list unchanged. BottomSheetBehavior
drag was intercepting row taps as drag-dismiss: click cancelled,
listener never applied. Pipeline itself (which->setExtraFilter->
matchesExtra/sortExtra->adapter) was correct in code.

Fixes:
- guardSheet: behavior setDraggable(false) + setHideable(false)
  (reflection, catchall). Cancel/outside tap still dismiss.
- Sheet truly opaque: window animations 0, decor/sheet alpha 1 +
  opaque bg, dim 0.25 -> 0.45 (dock/content clearly dimmed).
- RatePicker$1: dismiss first, then forward choice; failures log
  instead of silent swallow.
- addOption: label + check children forward same click.
- refreshFilter synchronous on main thread; filter pref commit().
- List name gravity LEFT (was 0x51 centered), 15sp kept (small
  grid text size no longer overwrites in list mode).
- Header/filter/segment ripple clipToOutline.
- One shared sheet XML kept. No feature/settings loss.

Probable bugs checked: reflection on non-bottom-sheet dialogs
catchall; commit() result register; child click duplicate (single
listener instance, one tap = one call); sync refresh reentrancy
(adapter notify only); gravity constant 0x13 = LEFT|CENTER_VERTICAL.

Test: static/build only, NOT phone tested. GitHub not pushed.

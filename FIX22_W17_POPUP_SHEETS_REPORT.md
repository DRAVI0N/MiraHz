# Fix 22 W17 — Consistent bottom-sheet popup menus

## Request
Make every Dravion option popup match reference screenshot 4: a dark, full-width, bottom-anchored sheet with rounded upper corners and a dimmed background.

## Implementation
- Centralized presentation remains in `DravionUi.showBottomDialog(...)`, so all existing app-owned option dialogs using this helper receive the same treatment.
- Added `res/drawable/dravion_popup_sheet.xml`: dark surface with 28dp upper corner radii and square lower corners so the sheet meets the screen edge cleanly.
- Updated the helper to apply the sheet drawable, bottom gravity, full-width/wrap-content sizing, and 31.25% background dim.
- Existing titles, option labels, radio selection, callbacks, and cancel actions are unchanged.
- Existing app-owned callers include appearance selection, app refresh-rate selection, settings option dialogs (including refresh method and battery threshold), and the TabActivity confirmation dialog.

## Scope and limitations
- This changes dialogs routed through `showBottomDialog`. Android/system-owned dialogs opened outside this helper are not globally restyled.
- No refresh engine, Shizuku, UsageStats, poller, shutdown-drain, or filtering logic was changed.
- APK compilation and device rendering have not been performed in this environment; confirm on-device in Apktool M.

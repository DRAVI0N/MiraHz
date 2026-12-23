# Dravion Fix 22 — W01/W02 Device Test Checklist

Run after building and signing the source with Apktool M.

## W01 — Main screen/search
- [ ] Cold-launch Dravion. Keyboard must remain closed.
- [ ] Tap Search. Keyboard must open and accept text.
- [ ] Search for an installed app. Filtering must still work.
- [ ] With keyboard open, tap Categories in the dock. Keyboard must close.
- [ ] With keyboard open, navigate to Permissions. Keyboard must close.
- [ ] With keyboard open, navigate to Settings. Keyboard must close.
- [ ] Return to App List. Search text/filter behavior must remain consistent with baseline.
- [ ] Recreate the Activity; verify no crash and no forced keyboard.

## W02 — Categories
- [ ] Open Categories; verify two columns.
- [ ] Verify all category names and refresh-rate pills are visible.
- [ ] Verify cards have equal row heights and consistent spacing.
- [ ] Scroll to the bottom; last row is reachable and not hidden by the dock.
- [ ] Tap each category; correct application list opens.
- [ ] Return to Categories; grid state and navigation remain stable.
- [ ] Repeat with changed system font/display size if available.

## Regression checks
- [ ] App List loads and filters.
- [ ] Audio category opens and scrolls.
- [ ] Existing Shizuku permission flow still works.
- [ ] Refresh-rate behavior unchanged.
- [ ] Poller diagnostics and shutdown-drain behavior unchanged.

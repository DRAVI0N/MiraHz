# Dravion Fix 22 — W03 to W06 Device Tests

Build and sign the source with Apktool M before testing.

## W03 — Category detail / Audio list
- [ ] Open a category containing many apps.
- [ ] Scroll the app list; verify smooth continuous vertical scrolling.
- [ ] Verify the collapsing header collapses while scrolling the list.
- [ ] Fling to the bottom; verify the final row can be reached.
- [ ] Verify the FAB remains anchored at the app-bar bottom edge as intended.
- [ ] Expand the header by scrolling back to the top.
- [ ] Verify back navigation and category title.

## W04 — Long application names
- [ ] Find an app with a long display name.
- [ ] Verify its name ellipsizes rather than pushing the Hz chip off-screen.
- [ ] Verify the Hz chip remains fully visible and readable.
- [ ] Verify short names and icons remain aligned.

## W05 — Settings
- [ ] Open Settings from a cold launch.
- [ ] Verify the keyboard does not open automatically.
- [ ] Tap Settings search; verify keyboard opens and search works.
- [ ] Open and close the Appearance sheet.
- [ ] Test all existing Settings rows and navigation.
- [ ] Verify Settings scroll and bottom padding.

## W06 — Popups
- [ ] Open each popup/menu in light theme; verify rounded corners and readable text.
- [ ] Repeat in dark theme.
- [ ] Verify menu surface follows theme and does not become transparent.
- [ ] Verify popup items remain tappable near rounded corners.
- [ ] Verify dialogs using `dr_dialog_bg` remain unchanged.

## Regression
- [ ] Cold launch and main search behavior (W01).
- [ ] Categories grid and category selection (W02).
- [ ] App List filters and row selection.
- [ ] Shizuku connection and permission flow.
- [ ] Refresh-rate apply and System Default restoration.
- [ ] Poller diagnostics and shutdown drain.

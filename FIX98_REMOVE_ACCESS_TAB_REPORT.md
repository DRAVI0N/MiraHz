# Fix98 - Remove Access tab from navigation bar, version 0.9.48

User request: remove the Access option in the navigation bar because it is already available in the Settings page.

## Plan / done when
- Dock shows 3 tabs only: App List, Categories, Settings.
- Permissions still opens from the Settings row and from first-run setup when permissions are not ready.
- No broken page indices, deep links, search, back handling, or dock pill animation.
- Checkers 0, signing/badging correct, APK + source + log + preview saved.

## What changed
- `res/layout/activity_tab.xml`: removed the `dr_nav_permissions` dock item (shield icon + "Access" label). The remaining three items keep `layout_weight=1`, so the dock pill layout simply spreads over 3 tabs.
- `DravionMainUi.smali`: removed the `navPermissions` field, its constructor lookup, its click-listener binding, and its `updateDock()` styling block.
- Dock pill: the Settings pill is now selected for page 3 (Settings) and page 2 (Permissions), and the entrance pop targets the Settings pill on the Permissions page, since Permissions now lives under Settings.
- Internal page indices are unchanged on purpose: 0 App List, 1 Categories, 2 Permissions, 3 Settings. `showPermissions()`, `showSettings()`, `handleBack()`, previous-page restore, the Settings Permissions row (`dr_row_permissions` -> `DravionPermissionsSheet.show()`), and the TabActivity first-run check (`permissionsReady()` -> `showPermissions()`) are untouched.
- The now-unused `DravionMainUi$10` listener class is kept in the source (harmless, no references) to avoid churn.
- Manifest unchanged, no INTERNET, no shell/su. Version 0.9.48, versionCode 2147483647, minSdk 30, targetSdk 37, testkey v1+v2+v3, v4 off.

## Probable bugs checked 1 by 1
1. Null nav view crash after removing the layout item - field/lookup/binding/styling all removed together; grep shows no `navPermissions`/`dr_nav_permissions` left in layout or DravionMainUi.
2. Page index shift breaking pager/back/deep links - indices deliberately unchanged; pager still only hosts pages 0/1, Permissions/Settings remain overlay pages 2/3.
3. No dock pill selected while Permissions is open - Settings pill selected for page >= 2 and popped on entrance.
4. First-run setup lost - TabActivity still calls `showPermissions()` when permissions are not ready; back returns to the previous content page via existing `handleBack()`.
5. Settings entry/search lost - Settings Permissions row and its search keywords untouched.
6. Dock layout squeeze/clipping with 3 tabs - weight 1 each, wider targets than before; selected label has more room, not less.
7. Register/type merges in edited smali - only deletions plus one branch change (`if-ne` page 3 -> `if-lt` page 2, same registers); both checkers run on source and re-decoded APK.

## Not tested
Not tested on Dravion's phone: 3-tab dock look/pill animation, Permissions opening from Settings with Settings pill highlighted, first-run setup flow, back behaviour from Permissions.

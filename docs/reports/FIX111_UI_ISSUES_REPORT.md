# Fix111 - All video UI issues, version 0.9.61

User video issues 1-12 fixed:
1/12 Sheet ghosting (filter + rate + all sheets): sheet bg now opaque
   drSheet (was near-white drCardInner), guardSheet forces decor +
   design_bottom_sheet alpha=1 and opaque dr_bottom_sheet_bg.
2 Duplicate stacking: DravionUi.guardSheet dismisses previous sheet
   (shared sBottomDialog weak ref) before showing; wired into rate
   picker, confirm sheet, Appearance, Permissions. One shared sheet
   XML rule kept (dr_rate_sheet + dr_rate_option_row only).
3 Stuck animation: guardSheet reflection setSkipCollapsed(true),
   setFitToContents(true), setState(EXPANDED=3); slide 220ms, no alpha.
4 List view proper row: TileAdapter transforms tile every bind -
   horizontal, icon 40dp left, name weight=1 left 15sp, rate right,
   compact padding, minHeight 0. Grid mode fully restored on rebind.
5 Blank rows: stale icon/name/rate cleared before bind; alpha/scale/
   translation reset every bind.
6 Grid/list transition overlap: applyGridNow resets adapter
   (setAdapter) preserving first visible position; recycled other-mode
   tiles cannot ghost.
7 Header icon confusion: All-apps segment icon home (was same grid
   icon as view toggle); view toggle keeps list/grid icons.
8 Filter dark only when active: filter button bg dr_icon_button_bg
   (light unselected, accent selected) was always-dark sage.
9 Sort visible/clearable: filter tooltip/contentDescription shows
   "Filter: Sort Z to A" etc; sheet first option "All apps (clear
   filter, Sort A to Z)", "Sort A to Z (default)".
10 View toast removed (no dock overlap).
11 Sheet rows clipping: sheet padding 16dp, options padding 4dp,
    fading edge removed, clip on, row 56dp + 10dp margin.

Probable bugs checked:
1. Reflection behavior calls fail on non-bottom-sheet dialogs -
   catchall, dialog still shows.
2. Register type merges in new smali - checker caught float/int v5
   (icon-size skip + textSize/weight), fixed with dedicated v7 +
   init label; smali_verify 0.
3. Recycled tile mode restore - both branches set orientation,
   gravity, padding, minHeight, name params every bind.
4. Adapter reset scroll jump - first visible position restored.
5. Guard dismissing the same dialog - identity check.
6. Framework descriptors verified: setAlpha/setScale/setTranslation,
   setOrientation/setGravity/setMinimumHeight/setPadding,
   setAdapter(Adapter), setSelection(I), getFirstVisiblePosition,
   setTooltipText/setContentDescription, reflection getMethod/invoke.

Test: static/build only, NOT phone tested. Checkers source +
re-decoded, signing, no INTERNET in build log. GitHub not pushed.

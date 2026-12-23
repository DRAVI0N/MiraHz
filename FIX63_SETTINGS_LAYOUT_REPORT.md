# Fix63 Settings/Appearance layout & clipping repair (v0.9.14)

Baseline: Fix62 v0.9.13, package com.rrs.dravion (renamed Fix25; not reverted).
No refresh logic, Shizuku, permission checks, colors, navigation, or preference code changed. Layout XML + version only.

## Root cause
Fix62 added a 32dp vertical fading edge to the Appearance, Settings and
Permissions ScrollViews. Android fading edges fade scrolled content to
translucent at BOTH the top and bottom of the viewport. When the colour
card (or any card) sits near the top of the Appearance sheet viewport, its
top portion and the "Choosing one turns off Dynamic Colors." text are faded
by that gradient — the translucent layer in the screenshot. The sheet itself
is a BottomSheetDialog with an opaque background at 80% screen height; the
header/search are inside the scroll content, not fixed overlays, so nothing
else covers the card. Secondary: header/search/label side margins (20dp)
did not align with card edges (16dp content padding), and card spacing was
14dp vs 20dp first-card spacing.

## Fix
- Removed vertical fading edge from Appearance/Settings/Permissions
  ScrollViews (clipChildren/clipToPadding=false and bottom padding kept,
  so shadows still have room and last cards scroll above the dock).
- Appearance: top padding 14->20dp, bottom 48->32dp, header aligned to
  card edges, card spacing standardized 16dp, accent palette row full-width
  centered so circles align on all widths.
- Settings: search bar aligned to card edges, section label aligned,
  rows-card spacing 16dp.
- Permissions: title/intro/Continue aligned to card edges.
- Cards already share dr_card_full_bg (24dp corners), 16dp side padding,
  20dp internal padding; switches/segments unchanged.

## Static verification
See build log / parent report: XML well-formed, Apktool build, zipalign,
apksigner v1+v2+v3, badging, smali_verify + invoke_target checkers on
re-decoded APK.

## Needs phone test
Colour card fully visible at sheet top and while scrolling; text readable;
circles aligned; Settings search/card alignment; last card above dock;
font/display scaling; dark/AMOLED; all controls still work.

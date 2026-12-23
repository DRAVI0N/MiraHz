# Fix67 - Dark mode shadows, version 0.9.18

Request: dark mode App List shadows look off (pale green halo around
tiles, dock and search in screenshot), fix or improve.

## Root cause
DravionMotion.applyOne and DravionUi.applyPillElevation set both
outlineAmbientShadowColor and outlineSpotShadowColor to the raw
accent primary. In dark palettes the accent primary is pale (it must
stay readable on dark surfaces), so every tile/card/row/dock/search/
chip/segment cast a pale halo instead of a shadow. Elevation was
also the same high glow levels as light mode, spreading it wider.

## Fix (theme-aware shadows, both shadow sites in the app)
New DravionMotion helpers, used by applyOne (tiles, cards, rows,
dock, search, sheets, chips) and applyPillElevation (selected
segments/chips):
- shadowColor(context, accent, level): Light = full accent (glow
  unchanged). Dark = accent darkened to 22% (Subtle) / 32% (Strong)
  / 45% (Glow) - tasteful tint, never pale. AMOLED = 12% / 18%
  near-black; card separation from surface contrast (#141810 card
  on #000000 window), no rim added (user removed rims earlier).
- themedElevationDp(context, dp, level): Light unchanged. Dark =
  dp*3/5 (tile Glow 10->6, Strong 8->4, Subtle 4->2, dock 14->8,
  large card 2/3/4->1/1/2). AMOLED = dp/3 (tile Glow 10->3, dock
  14->4, large card ->1). Minimum 1dp when level on.
- Shadow intensity Off/Subtle/Strong/Glow still respected in every
  theme; Off = elevation 0 as before.

Audit: the two sites above are the only setElevation/outline shadow
color calls in Dravion code (grep smali/com/rrs + m3/k3/b3/h3).
XML elevations (dock 2dip, category FAB 2dip) use default black
shadow, correct in dark. Buttons/ImageButtons/CompoundButtons keep
no elevation shadow (Fix55 square-box guard unchanged).

## Bug hunt (related)
1. Motion OFF kept stale elevation: applyOne cleared ripple but not
   elevation/translationZ, so toggling Animations & effects off
   without recreate kept the glow. FIXED: clears both.
2. Shadow level Off left stale outline colors - harmless (elevation
   0), left as is.
3. Accent change recolors shadows only after recreate - Appearance
   already recreates on accent/theme change. OK.
4. AMOLED hairline rim considered, rejected: user removed rims;
   surface contrast already separates cards on pure black.

## Files changed vs fix66
- smali/com/rrs/dravion/ui/DravionMotion.smali (2 helpers, applyOne
  shadow block, Motion-OFF elevation clear)
- smali/com/rrs/dravion/ui/DravionUi.smali (applyPillElevation)
- apktool.yml / apktool.json (0.9.18), CHANGELOG.md, this report.
Package com.rrs.dravion, versionCode 2147483647, minSdk 30,
targetSdk 37, testkey v1+v2+v3 on, v4 off.

## Verification (static; NOT tested on phone)
See output/fix67_build.log: checkers edited + re-decoded shipped
APK, apktool build, zipalign, apksigner, badging.

Phone check: App List dark (no pale halo, soft dark shadow), dock/
search dark, AMOLED near-flat, Light glow unchanged, shadow levels
Off/Subtle/Strong/Glow in each theme, segments/chips selected.

## Addendum: scroll-under header/dock (light screenshot red bands)
Tiles scrolled above/under search header and dock with a visible
shadow band: pager/pages filled to screen bottom under the dock,
and clipChildren=false on root/header/pager/fragment/grid (Fix62
shadow-room change) let tiles and their shadows draw outside the
grid viewport, over the header (drawn earlier) and around the dock.

Fix: scroll viewport now ends between chips/header and dock.
- activity_tab: pager + settings + permissions pages get
  layout_marginBottom=88dp (dock 64 + 16 margin + 8 gap) and
  clipChildren/clipToPadding=true; root and header clipChildren=true
  (header bg opaque drWindow, dock opaque drDock, both unchanged).
- App List grid (smali): clipChildren=true, clipToPadding=false,
  top padding 8->12dp shadow room inside viewport, bottom padding
  120->24dp (viewport already above dock; first/last row fully
  accessible, no 120dp blank). Vertical fading edge kept, softens
  top/bottom cut instead of a hard shadow band.
- Categories grid: same clip, padding 12/24dp. Settings/Permissions
  ScrollView clipChildren=true, content bottom padding 120->24dp.
  Category detail list clipChildren=true (104dp FAB padding kept),
  root clipChildren=true. Fragment roots/host clipChildren=true,
  clipToPadding=false so card shadows still fade inside padding.
Audit: all main pages (App List, Categories, Settings, Permissions,
category detail) covered; sheets/dialogs unchanged (own window).

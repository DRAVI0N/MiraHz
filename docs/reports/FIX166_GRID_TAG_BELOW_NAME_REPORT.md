# Fix166 — Grid tag below app name (v0.9.116)

## Request
Move the AUTO / 60 / 90 / 120 tag in the App List grid from
over the icon to centred under the app name. List view, logic
and saved settings unchanged.

## Probable bugs checked first
- Badge in flow adds height: tile grows; name area now reserves
  two lines in grid (setMinLines 2) so tags align across a row,
  and list resets to one line on every bind.
- Recycled tile keeping other mode: badge visibility/text/style
  already set on every bind; list still hides the badge and
  shows the rate pill on the right.
- Centre alignment: badge is inside the texts column with
  layout_gravity center_horizontal; grid texts gravity is
  centre, list gravity change cannot affect the hidden badge.
- Package line order: badge sits between name and package;
  package is hidden in grid, badge hidden in list, so neither
  mode shows both stacked.
- Readability: same 9sp bold pill, same tier colours and
  opaque background as Fix164, now on the tile surface instead
  of over icon artwork.

## Change
- `res/layout/dravion_app_tile.xml`: badge moved out of the
  icon FrameLayout into the texts column under the name,
  centred, 4dp top margin. Same id, so adapter lookup and
  styling are untouched.
- `DravionAppList$TileAdapter.smali`: setMinLines(2) in grid,
  setMinLines(1) in list; comments updated. No register or
  logic change (existing v1/v4 pattern).
- Checker: `tools/smali_verify_check.py` grid rule now also
  fails when the tile layout badge id comes before the name
  id (tag over icon). It fails Fix165 and passes Fix166.

## Proof (static/build only, phone unproven)
- smali checker: FAIL fix143 (3 colour-wheel VerifyError sites
  plus later rules), FAIL fix165 (tag-over-icon layout rule),
  PASS fix166 source and re-decoded APK (ui scope).
- invoke checker: FAIL fix131 exact setInterpolator crash
  descriptor, PASS fix166 source and re-decoded APK.
- apktool rebuild, zipalign, testkey v1+v2+v3 (v4 off),
  aapt package/version, no INTERNET. Details in build log.

## Phone test
Grid: every tile shows AUTO/60/90/120 tag centred under the
name, nothing over the icon; 1-line and 2-line names keep tags
aligned; fast scroll shows correct tag per app. List view
unchanged (package under name, pill right). Light/Dark/AMOLED
screenshot.

# Fix105 - New MiraHz logo everywhere, version 0.9.55

## What changed
- New logo from `mirahz-icon-m.svg`: square olive gradient, bold cream M waveform with glow, green leaf top-right, bold normal Hz below, centered.
- Implemented as Android **vector drawables** (not PNG) for the adaptive icon:
  - `dr_launcher_foreground.xml` - M/leaf/Hz paths converted from SVG, scaled into the adaptive-icon safe zone (content x 22-86, y 28-80 in 108 viewport). SVG blur glow approximated with layered translucent cream strokes.
  - `dr_launcher_background.xml` - olive radial gradient approximated with layered translucent circles (vector drawable has no radial-gradient filter).
  - `dr_launcher_monochrome.xml` - same M/leaf/Hz in black for themed icons and the QS tile (TileSwitcherService icon already pointed here).
- Launcher + round icon use the adaptive icon (mipmap-anydpi-v26, unchanged XML). Legacy density PNGs regenerated from the same artwork as fallback only; on Android 8+ (minSdk 30) the vector adaptive icon is what shows.
- Header/App List top leaf replaced: `activity_tab.xml` now shows the new logo foreground (36dp) inside the existing round `dr_logo_circle_bg`, tinted `colorOnPrimary`.
- Notification small icon: `ForegroundDetectorService` setSmallIcon changed from `smartphone` (0x7f0800b0) to `dr_launcher_monochrome` (0x7f0800ca). One const change only.
- QS tile: already used `dr_launcher_monochrome`, now shows the new M logo automatically.

## Accent colour question
- In-app header logo **does follow accent**: its round background is `?attr/colorPrimary` and symbol tint is `?attr/colorOnPrimary`, so preset/custom/Dynamic accent changes recolour it (activity recreate on accent change already existed).
- Launcher icon does **not** change live with accent. That would need activity-alias icon variants + component switching, which is risky (launcher refresh delays, possible duplicate/missing icon). Not done in this build; noted for later if wanted.

## Probable bugs checked first
1. Adaptive safe-zone cropping: foreground content scaled inside 108 viewport safe area; glow stroke may touch mask edge, main symbol does not.
2. SVG gradient/glow unsupported in vector drawable: approximated with layered translucent shapes/strokes, no aapt gradient hack.
3. Monochrome/QS stale old D logo: monochrome redrawn with new M.
4. Legacy PNG stale old logo: regenerated all densities (launcher/round/foreground).
5. Header leaf stale: replaced with new logo; tint flattens to cream on accent circle (intended, accent-following).
6. Notification icon not leaf but generic smartphone: switched to monochrome logo.
7. Version bump only in apktool.yml: 0.9.54 -> 0.9.55. Package/versionCode/signing unchanged.

## Verification (static/build only, NOT device tested)
- Apktool build OK, zipalign OK, testkey sign v1+v2+v3 true, v4 false, 1 signer.
- Badging: com.rrs.dravion, versionCode 2147483647, versionName 0.9.55, minSdk 30, targetSdk 37, label MiraHz. No INTERNET permission.
- smali_verify_check: source 78 files/580 methods 0 issues; re-decoded APK 0.
- invoke_target_check: source 0 missing/0 access; re-decoded APK 0/0.
- Diff vs fix104: only apktool.yml, 3 launcher vector drawables, activity_tab.xml, legacy mipmap PNGs, 1 smali const, changelog + this report. No feature/settings changes.
- Preview is a labelled mockup, not a device screenshot.
- GitHub: NOT pushed (user tests first, per his rule).

## Phone test
Install over 0.9.54. Check: launcher icon new M logo, App info MiraHz 0.9.55, header logo new + accent change recolours header circle, QS tile shows M, monitor notification icon, settings/per-app rates kept.

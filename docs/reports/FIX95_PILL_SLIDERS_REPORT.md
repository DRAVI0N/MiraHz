# Fix95 - Pill sliders (v0.9.45)

User: make the slider like the reference screenshot (thick rounded
pill track, gradient filled portion, large white circular thumb
with soft halo/shadow). Inspiration only; all drawables drawn
from scratch, no copied assets.

## Round 2 (verifier FAIL fix)
Verifier found the thumb intrinsic size was 64dp, not 48dp: the
shadow oval declared `<size 48dp>` inside 8dp side / 11+5dp
vertical insets, and layer-list intrinsic size adds insets to the
child size. Shadow size changed 48dp -> 32dp in both pressed and
default states, so intrinsic size is now 32+8+8 = 48dp wide and
32+11+5 = 48dp high, matching the -14dp Settings margins and the
colour-picker padding math. No other change.

## Changes
- New drawables:
  - `dr_slider_thumb.xml`: 48dp selector; soft shadow oval,
    translucent white halo (44dp, stronger/larger when pressed),
    white core 32dp with hairline stroke.
  - `dr_slider_track_accent.xml`: 28dp pill layer-list; unfilled
    `?attr/drCardInner` with `?attr/drRim` stroke, filled portion
    clipped gradient `colorPrimaryVariant -> colorPrimary`, so it
    follows accent presets, custom colour, Dynamic and
    Light/Dark/AMOLED/System automatically.
  - `dr_slider_track_hue.xml`: same pill; filled portion clipped
    hue gradient red -> green -> blue for the overlay colour
    slider (far left still means Theme, as labelled).
- Settings overlay size + colour SeekBars: pill track + halo
  thumb, `splitTrack=false`, height/minHeight 56dp (>=48dp touch),
  -14dp side margins to offset the 48dp thumb travel inset so the
  pill lines up with the row text. Removed `progressTint`/
  `thumbTint` (they would tint the white thumb and gradient fill).
  Values, mapping (size 8-32sp, colour Theme/hue 0-359), live
  preview/overlay apply, persistence and backup/restore unchanged.
- Colour picker (hue/saturation/brightness, same SeekBar
  component): same white halo thumb set in `makeSeek` via cached
  `DravionUi.resId` + `getDrawable`, guarded for id 0 / null.
  Vertical padding 40dp -> 28dp so total bar height stays the
  same with the larger thumb; gradient bars unchanged.

## Probable bugs checked
1. Tint washing out the design: progressTint/thumbTint removed
   from both Settings sliders; picker never set tints.
2. Thumb clipped at track ends: default thumbOffset (half of
   48dp) keeps the whole halo inside the SeekBar bounds; -14dp
   margins only widen the view, thumb extremes stay inside the
   card padding.
3. Gradient `?attr/` colours: same theme-attr pattern already
   used by dr_switch_track solid; accent/custom/Dynamic/Dark/
   AMOLED overlays set colorPrimary, so fill recolours live on
   theme change (activity recreate) like the old tint did.
4. Clip gradient alignment: ClipDrawable reveals the left part
   of the full-width gradient, so fill colour at the thumb
   matches progress (hue slider: red at left, green mid, blue
   right; magenta hues past blue are approximated - 3-stop
   shape gradient limit, preview text shows the true colour).
5. White thumb on pale unfilled track (light theme): shadow
   oval + hairline stroke keep it visible; halo shows over the
   gradient fill like the reference.
6. Register merge in makeSeek: id kept in its own int register,
   drawable in a reference register (String/Drawable merge to
   Object), no int/object conflict; checkers confirm.
7. Picker dialog height: padding reduced by the thumb growth,
   total bar height unchanged; no layout params touched.
8. Touch/accessibility: 56dp height, content descriptions,
   max/progress/listener untouched; pressed state only grows
   the halo, no size jump of the core.
9. No new permissions, no INTERNET, manifest unchanged.

## Evidence (static only)
- smali_verify: 77 files / 564 methods / 0 issues, source and
  re-decoded shipped APK.
- invoke_target incl. access-flag audit: 0 missing, 0 access
  problems, source and re-decoded APK.
- Apktool clean, zipalign OK, testkey v1+v2+v3 true / v4 false,
  1 signer, --min-sdk-version 21 verifies.
- Badging: com.rrs.dravion, versionName 0.9.45, versionCode
  2147483647, minSdk 30, targetSdk 37.

Not tested on phone. Phone test: install over 0.9.44 (0.9.45);
Settings sliders show thick pill + white halo thumb, drag to
both ends (thumb not clipped, values/live preview unchanged);
change accent/theme (size fill follows); colour slider fill
red->green->blue; custom colour picker sliders have the same
thumb and dialog fits; backup/restore size+colour still work.

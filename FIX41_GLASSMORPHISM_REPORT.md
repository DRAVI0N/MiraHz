# Fix41 — Glassmorphism upgrade, version 0.8.2

User feedback on Fix39/40 frosted mode: "doesn't look frosted glass
enough" — cards read as opaque white tiles, ambient blobs pale. Also
visible in the screenshot: bottom dock selected pill olive green while
accent was blue. Fix41 makes frosted mode proper glassmorphism
(semi-transparency with gradient bleed-through, skinny bright border,
specular highlight) and fixes the dock pill. Simulated glass only —
still no blur/RenderEffect/animation, zero per-frame cost. Classic
(frosted OFF) remains the v0.7.1 Thor look.

## Glass values (frosted ON only, ThemeOverlay.Dravion.Frosted)

Light:
- `drCard`/`colorSurface` #61FFFFFF (38% white, was 75%),
  `drCardInner` #4DFFFFFF (30%), `drDock` #59FFFFFF (35%, was 80%).
- `drGlassStroke` #CCFFFFFF (80% white skinny edge, was 55%),
  `drGlassHi` #59FFFFFF, `drOutline` #8CFFFFFF.
- Text darkened for contrast over saturated blobs: primary #12160D,
  muted/mono #333B2C.

Dark:
- `drCard`/`colorSurface` #610E1218 (38% dark glass, was 60%),
  `drCardInner` #4D0E1218, `drDock` #660E1218 (40%, was 70%).
- `drGlassStroke` #99FFFFFF (60%, was 25%), `drGlassHi` #40FFFFFF,
  `drOutline` #73FFFFFF.
- Text lightened: primary #F2F5EA, muted/mono #D6DEC9.

Specular: card/tile/dock/search/segment-track/sheet/dialog drawables
gained a 135° linear gradient layer (`?attr/drGlassHi` → transparent)
over the translucent solid, under the inner highlight stroke — liquid
top-left sheen. Classic: drGlassHi transparent, gradient invisible.
Segment chips: unselected fill now `?attr/drGlassHi` (transparent in
classic, glass in frosted), selected solid accent + glass edge. Icon
buttons gained glass stroke (transparent in classic).

## Ambient background (richer, vivid)

`dr_ambient.xml`: base is now a 135° accent-sage (`?attr/drSage`) →
bg diagonal gradient; four radial blobs at higher alpha
(a 65%→35%, b warm yellow 35%, c 45%→20%, d 40%→18% new).
`DravionUi.applyAmbient` tints a/c with `glassShade(primary, 0°)` and
d with `glassShade(primary, +45°)` — hue-shifted secondary hue,
saturation floor 0.7, value scale 1.0 light / 0.6 dark (pale dark-mode
primaries become deep saturated blobs). Follows preset/custom/Dynamic
on recreate (accent change already recreates). AMOLED: base gradient
forced black via `GradientDrawable.setColors` (setColor would not
override a gradient), vivid glow blobs remain. Static drawable, no
animation.

## Dock pill bug

Root cause: `DravionMainUi.styleNav` set the selected pill via
`setBackgroundResource(dr_lime_pill_bg)` (`?attr/colorPrimary`). The
cached drawable kept the previous theme's olive colour after accent
change/recreate — blue accent, olive pill in the screenshot, both
modes. Fix: pill background built in code — `GradientDrawable`,
corner radius 100dp, `setColor(DravionAccent.primary())`, 1dp stroke
#66FFFFFF in frosted / transparent in classic. Correct for
preset/custom/Dynamic, light/dark/AMOLED, classic and frosted.
Label/icon colour logic (colorOnPrimary / colorOnBackground) kept.

## Contrast (computed, worst-case blob overlap under card)

- Light (38% white card over accent + hue-shift blobs at full alpha):
  primary text CR 7.2–11.7, muted CR 4.9–7.8 across
  blue/pink/orange/lime/purple/teal.
- Dark (38% dark glass over deep saturated blobs): primary text
  CR 7.0–11.0, muted CR 5.6–8.8 across all presets.

## Audit before build

- Checker 0 issues on edited smali pre-build; 0 on all Dravion*
  (52 files, 356 methods) in source and re-decoded shipped APK.
- Resource refs resolve (new `dr_ambient_blob_d` id looked up by name,
  same pattern as Fix39 ids; gradient `?attr/drGlassHi` /
  `?attr/drSage` accepted by aapt2 in this toolchain).
- No pref/signature changes (frosted pref unchanged); no recreate
  loop surface touched. Retint `mapColor` matches exact opaque
  lime-base keys only — new alpha glass colours pass through; dock
  pill colour is already the resolved primary. Adapter recycling:
  theme-attr drawables, no per-bind state; dock pill drawable created
  per styleNav call (tab switch, not per frame/bind).
- Classic diff review: only transparent-in-classic strokes/gradient
  layers and the dock pill colour source; segment unselected fill
  stays transparent in classic.
- Insets/header clearance untouched; no new listeners.

Glass intensity segmented control: skipped again — the stronger
default look is the requirement; extra overlay variants/pref surface
not worth the risk this round.

## Verification

Apktool 2.10.0 clean build, zipalign `-p` check OK, testkey
v1+v2+v3 on / v4 off (`--min-sdk-version 21`), badging
com.rrs.dravion 0.8.2 (2147483647), sdk 30, target 37. Preview
mockup: frosted light blue / frosted dark pink / classic light.
Not device tested yet.

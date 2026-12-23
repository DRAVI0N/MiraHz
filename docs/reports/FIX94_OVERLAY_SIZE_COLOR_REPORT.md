# Fix94 - Overlay size + colour sliders (v0.9.44)

User: add slider to change overlay size and colour.

## Changes
- Settings > Automation card, directly under Show refresh rate:
  - "Overlay size" slider 8-32sp (default 12sp, value label "12sp").
  - "Overlay colour" slider: far left = Theme (follow
    Light/Dark/AMOLED/System/Dynamic text colour as before), then
    hue 0-359 degrees (value label "Theme" or e.g. "210°").
  - Live preview "120 Hz" in the bundled overlay font, updating
    size/colour/shadow as sliders move; the real overlay applies
    within one 250ms tick (theme key now includes size+hue), even
    while Settings is open.
  - Both sliders minHeight 48dp, content descriptions, accent
    progress/thumb tint; rows found by Settings search
    (size/colour/color/slider/hue/text/font/sp/preview keywords).
- Colour: HSV hue with saturation/value chosen for the current
  theme (dark: S0.55 V1.0; light: S0.85 V0.72) so colours stay
  readable; shadow auto by text luminance (dark shadow behind
  light text, light shadow behind dark text). Transparent label,
  no background/rim, drag/position/toggle/permission unchanged.
- Persisted dr_overlay_text_sp / dr_overlay_hue in dravion_ui
  prefs; backup/restore whitelisted and validated (size integral
  8..32, hue integral -1..359; invalid file rejected unchanged).
  Old backups without the keys keep current size/colour (not in
  stale-clear list, like position/engine). Restore while overlay
  runs applies on next tick.

## Probable bugs checked
- Slider progress mapping off-by-one: size progress = sp-8
  (max 24), colour progress = hue+1 (max 360, 0 = Theme) both
  directions; getters clamp stored values (size 8..32, hue
  -1..359) so a corrupt/restored pref cannot break layout.
- Programmatic setProgress in bind fires listener and rewrites
  the same prefs - harmless, values identical; preview refresh
  is idempotent. Listener holds Activity+root like other rows;
  Settings recreate rebinds.
- Preview/overlay colour divergence: both call the same
  overlayTextColor/overlayShadowColor helpers; only the theme
  fallback colour source differs (activity theme vs overlay
  themed wrapper, same overlay order).
- Huge text (32sp) drag/clamp: label wrap-content, existing
  clamp keeps it on screen; min touch area unchanged.
- Float constants verified against IEEE754 (0.55/0.85/0.72,
  luminance 0.299/0.587/0.114, threshold 0.6); no wide
  registers; new cross-class methods public (no private
  invoke trap); checkers source + re-decoded APK.

Not tested on phone. Phone test: install over 0.9.43 (0.9.44);
Settings sliders move preview live; overlay on: size/colour
change live, far-left colour = theme; drag still works;
backup, change sliders, restore: size/colour return; search
"overlay colour" finds the card.

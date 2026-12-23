# Fix51 — Glow shadows, working click effects, haptics, settings, themed bars (v0.9.2)

User: shadows like reference (large soft diffuse colored glow, Tailwind
shadow-xl shadow-{color}-500/50 style), click effects still not working,
add click vibrations, settings options to customize/turn off, status bar
colors match app theme.

## 1. Glow shadows
Elevation raised by Shadow intensity setting: Off 0dp, Subtle 6dp,
Strong 14dp, Glow 22dp (dock +6dp), translationZ = elevation/2,
ambient+spot shadow color = resolved accent primary
(preset/custom/Dynamic). Parent clipChildren/clipToPadding disabled so
glow overflows card bounds diffusely instead of clipping. Applied to
tiles, category cards, search, chips, dock, sheets, buttons, rows.
Master Animations & effects OFF = no colored shadows.

## 2. Click effects root cause + fix
Adapter tiles/rows are NOT clickable (AdapterView handles item click),
so Fix49/50 ripple gate `isClickable` skipped them entirely; press
scale was Button/ImageButton only. Fix: new DravionMotion$Touch
listener installed on every leaf control (forced applyLeaf items,
clickable leaves, switches/radios): ACTION_DOWN sets pressed state
(visible accent ripple, alpha raised 35%->45%), press-scale 0.96,
haptic; ACTION_UP/CANCEL releases with overshoot. Listener returns
false, so parent item clicks / click listeners / switch toggles all
still fire, and ripple stays bounded to the tapped view only
(Fix50 container exclusions retained).

## 3. Click vibrations
performHapticFeedback on tap: Light=CLOCK_TICK, Medium=VIRTUAL_KEY,
Strong=CONFIRM. Respects system haptic settings (no ignore flag).
VIBRATE normal permission added to manifest.

## 4. Settings (Appearance, Effects)
- Animations & effects master switch (dr_motion_fx, default ON)
- Shadow intensity segmented Off/Subtle/Strong/Glow
  (dr_shadow_level, default Glow, recreates)
- Ripple effects switch (dr_ripple_fx, default ON, recreates)
- Click vibrations switch (dr_haptic_fx, default ON, live)
- Vibration strength segmented Light/Medium/Strong
  (dr_haptic_level, default Light, live)
- Animation intensity Low/Medium/High retained
Signature includes shadow level + ripple (visual); haptics live-only.

## 5. Status / navigation bar theme colors
Root cause of band mismatch: header background drSheet (sage
#E7EDDB light) vs status bar drWindow/dr_bg (cream #F3F5EC).
onContent now sets status bar = drSheet (header color) and
navigation bar = drDock, per light/dark/AMOLED overlays; v31 Dynamic
styles aligned (dr_card light / #232A1D night). Light/dark icon
appearance flags retained. Header clearance (Fix38) untouched.

## Verification
smali_verify_check 0 issues edited files + re-decoded shipped APK;
invoke_target_check 0 missing source + re-decoded. Apktool clean
(duplicate dr_light string caught+fixed pre-ship), zipalign OK,
testkey v1+v2+v3 on / v4 off, badging com.rrs.dravion 0.9.2
minSdk 30 targetSdk 37. Not device tested.

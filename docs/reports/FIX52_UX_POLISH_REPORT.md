# Fix52 — Professional UX polish (v0.9.3)

User: line between status bar and heading; vibrations not turning
off; ripple not fixed / working on full grid; rounded corners.
Video studied frame-by-frame.

## Root causes found (not guesses)

1. **Vibrations / ripple toggles dead**: in
   `DravionAppearanceSheet.onCheckedChanged`, the motion-switch
   branch jumped `if-ne -> :check_amoled`, skipping the ripple and
   haptic branches entirely — they were unreachable dead code, so
   `dr_haptic_fx` / `dr_ripple_fx` were never written. Fixed jump
   to `:check_ripple_switch`. Haptic toggle now also recreates so
   every view syncs, and `DravionMotion.applyOne` sets
   `setHapticFeedbackEnabled(master && haptics)` on every visited
   view (system switch/widget haptics included), running even when
   the master switch is off. Touch listener still reads prefs live
   on every tap. OFF = zero vibration anywhere.
2. **Full-grid ripple**: App List GridView used framework
   `list_selector_background` drawn on top of tiles, Categories /
   category-detail had default selectors, and Fix51 disabled parent
   `clipChildren/clipToPadding` for glow overflow. Selector now
   transparent / not drawn on top everywhere, parent clipping stays
   ON, `clipToOutline=true`, ripple alpha 45%->35%, and Touch
   releases on ACTION_MOVE so scrolling never ripples/scales.
   Ripple is bounded to the tapped tile/button only.
3. **Status-bar line / header band**: header background was sage
   `drSheet` with a bottom hairline stroke over cream page, status
   bar matched the sage. Header is now plain opaque `drWindow`
   (same as page), no stroke; status and navigation bars set to
   `drWindow` in `onContent`. Seamless in light/dark/AMOLED/Dynamic
   (drWindow follows each overlay). Header stays opaque so content
   never ghosts through title/search.
4. **Rounded corners**: one radius system — cards/tiles/category
   cards 24dp, inner 20dp, dialog 28dp, sheet top 28dp, dock/search/
   chips pill. Neutral strokes removed from card/tile/inner/dialog/
   dock/search/segment-track/category-header surfaces; separation
   from shadow + surface tone.
5. **Sheets / overlap**: sheet surface now distinct opaque
   `drCardInner`, dim 0.15 -> 0.32 so background text no longer
   bleeds/ghosts behind Appearance/rate/Refresh sheets. Entrance
   remains incoming-only alpha; no translation/scale duplication.
6. **Shadow professionalism**: elevation Subtle 4 / Strong 10 /
   Glow 14dp (dock +4), was 6/14/22 — accent glow retained,
   customizable, no neon overflow past clipped parents.

## UX system
Radius 24/20/28/pill; spacing unchanged 16-20dp margins, 10-14dp
grid gaps; touch targets unchanged (>=42dp header actions, 52dp
search/filter, full-tile taps); selected = solid accent; master
effects OFF = calm clean UI with haptics also off.

## Verification
smali_verify_check 0 issues (55 ui files/379 methods) source +
re-decoded shipped APK; invoke_target_check 0 missing source +
re-decoded (2259 classes). Apktool clean, zipalign -p OK, testkey
v1+v2+v3 on / v4 off (`--min-sdk-version 21` verifies), badging
com.rrs.dravion, versionCode 2147483647, versionName 0.9.3,
sdk 30, target 37. Not device tested.

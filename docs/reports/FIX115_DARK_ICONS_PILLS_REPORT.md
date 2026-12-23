# Fix115 v0.9.65 Dark icons/pills contrast

Root cause: icon circles (dr_sage_circle_bg) and segmented track
(dr_segment_track_bg) both use ?attr/drSage. values-night/styles.xml
defined ThemeOverlay.Dravion.Accent.* (the LIGHT accent overlays) with
DARK values (primary #B9D693, drSage #1B2815 near-black), and
values-night-v31 ThemeOverlay.Dravion.Dynamic was the dark dynamic
palette (drSage system_accent1_900). With phone night configuration +
app Light theme, resource resolution picked those dark variants while
the Light overlay kept cards/text light: near-black icon circles and
segment track, pastel selected pill, drMuted unselected text on black.

Fix:
- Removed Accent.* from values-night (applyOverlays already chooses
  AccentDark.* explicitly when effectiveDark; Accent.* must always be
  the light palette regardless of configuration).
- values-night-v31 Dynamic now identical light palette to values-v31;
  DynamicDark remains the dark palette.
- Dark containers lightened so track/circle read as tinted container,
  not black: AccentDark drSage (Lime/Custom #1B2815->#33451F, Blue
  #12283D->#1D3A56, Teal #0E2A27->#17403A, Purple #241A38->#372A52,
  Pink #381522->#52243A, Orange #38220E->#54341A), Dark overlay +
  values-night dr_sage #2A3520->#36452A, night Theme.Dravion drSage
  #1B2815->#33451F, AMOLED drSage #1E2519->#2A3520, DynamicDark
  drSage system_accent1_900->system_accent1_800.
- Segment unselected text drMuted->drMono (stronger both themes).
- Custom accent dark container blend factor 0.4->0.55 (lighter);
  mapColor dark base sage constant updated to #33451F.
- Olive default light look unchanged (drSage #DDE8CE, primary #4F6430).

Contrast (computed): light icon 5.16, light segment unselected 6.68,
dark icon 6.51, dark segment unselected 6.17, AMOLED segment 5.74,
dark blue icon 6.70.

## Engine recheck (same build)
effectiveEngine() now labels detectorMode() (actual), not preference:
accessibility only if enabled+running+Shizuku, else Usage fallback,
else "None — needs permission". refreshInline (every TabActivity
resume) applyPending + Engine.sync + updateDynamic; Diagnostics
onResume syncs and ENGINE row shows actual first, selected in
parentheses. sync() mode-change guarded via lastSyncedMode so resume
rechecks do not restart polling/notification or flicker; pill text
only set when changed.

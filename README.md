# MiraHz

Per-app refresh-rate control for Android. Set 60/90/120 Hz (or Auto) per app or per category, with schedules, a power-saver rule, battery limit, and a draggable actual-Hz overlay.

- Detection engines: Usage Access or Accessibility (optional, default off)
- Refresh-rate writes go through Shizuku permission
- No internet permission
- Package: `com.rrs.dravion` (kept for settings compatibility)

Source is the APKTool M / smali project. See `BUILD_INSTRUCTIONS.md` and `ARCHITECTURE.md`.

Licensed under the MIT License. Bundled fonts keep their own OFL notices in `assets/licenses/`.

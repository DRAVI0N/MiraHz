# Fix66 — System theme shows light on dark phone, v0.9.17

Package `com.rrs.dravion`, versionCode 2147483647, minSdk 30,
targetSdk 37, testkey v1+v2+v3, v4 off. Built from Fix65 v0.9.16;
Fix65 source preserved untouched.

User report: Appearance → Theme = System selected, phone in dark
mode, app still light (screenshot).

## Root cause (3 linked defects)

1. `effectiveDark()` system branch read
   `Resources.getSystem().configuration.uiMode`. Inside the app
   process that configuration reflects the previous application
   night-mode override (Light = MODE_NIGHT_NO) and the uiMode
   `wrapContext()` forced into the wrapped configuration — so after
   switching Light → System it still answered "light" on a dark
   phone.
2. `applyOverlays()` applied NO Dark/Light overlay for System,
   relying on `values-night` + configuration. With the config forced
   light (defect 1), the light palette won.
3. `applyBeforeCreate()` computed `effectiveDark()` and forced the
   night config BEFORE resetting UiModeManager application night
   mode to AUTO, re-forcing the stale light config. `wrapContext()`
   (attachBaseContext, all 5 activities) forced uiMode even earlier.

## Fix (DravionUi.smali only)

- `effectiveDark()` system branch now asks
  `UiModeManager.getNightMode()` (system-wide setting):
  2 = MODE_NIGHT_YES → dark, 1 = MODE_NIGHT_NO → light,
  0 = AUTO / 3 = CUSTOM → fall back to system uiMode night mask
  (scheduled dark). Manual Dark/Light unchanged.
- `applyOverlays()`: System now applies the Dark or Light overlay
  explicitly by `effectiveDark()`, same as manual. Overlay order
  unchanged: Dark/Light → Dynamic/DynamicDark → AMOLED →
  Accent/AccentDark. So Dynamic uses DynamicDark in system-dark,
  and AMOLED activates in system-dark (`amoledActive` and the
  Appearance AMOLED switch both already key off `effectiveDark`).
- New `syncApplicationNightMode(Context)`: sets UiModeManager
  application night mode from the saved theme (light=1, dark=2,
  system=0 AUTO), only when changed (avoids double recreate /
  black flash), SDK 31+ guarded, try/catch logged. Called at the
  start of `wrapContext()` and `applyBeforeCreate()`, before any
  effectiveDark/forceNightConfig. The old later block in
  applyBeforeCreate remains as a no-op safety net.
- `isNight()` now returns `effectiveDark()` so status/nav icon
  flags match the palette actually applied (related probable bug:
  light icons on dark bars in system-dark).
- Live system toggle: no `configChanges` declared in manifest, so
  Android recreates activities on uiMode change; new pass reads the
  new phone mode. Manual Dark/Light still force regardless of phone.

## Probable related bugs checked

1. AMOLED switch disabled in system-dark — same effectiveDark root,
   fixed by above.
2. Dynamic light palette in system-dark — DynamicDark selection
   keys off effectiveDark, fixed by above.
3. Status/nav icon contrast in system-dark — isNight fixed above.
4. AccentDark vs Accent selection in system-dark — keys off
   effectiveDark, fixed by above.
5. Stale palette cache after system toggle — applyAfterCreate
   invalidates palette; recreate on config change. OK.
6. Scheduled (AUTO) system dark after manual Light — sync to AUTO
   first + uiMode fallback; Android recreate on app-mode change
   makes the next pass read the true config. Phone-check item.

## Verification (static only, not phone)

See output/fix66_build.log: checkers on edited file + re-decoded
shipped APK, apktool build, zipalign, apksigner, badging, shipped
smali proof (getNightMode, system overlay, sync helper).

Phone checklist: phone dark + System = dark app; phone light +
System = light; toggle phone dark/light while app open (recreates,
follows); manual Dark on light phone / Light on dark phone still
force; AMOLED switch enabled + pure black in system-dark; Dynamic
ON in system-dark stays dark; status/nav icons readable.

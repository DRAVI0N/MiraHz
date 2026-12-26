# Fix222 v0.9.172 — Permissions Setup/Battery icons
Base: Fix221 v0.9.171. Parent user-key sign karega, testkey APK hai.
## Change
- Setup card: shield -> dr_ic_build (Material Symbols Rounded "build" wrench, 24dp vector, theme tint).
- Battery unrestricted card: purana battery -> dr_ic_battery_charging (battery_charging_full, bolt evenOdd cutout, 24dp vector, theme tint).
- Ab Permissions 8 cards = 8 unique icons, same 48dp sage circle tile, 22dp icon, colorPrimary tint (light/dark).
- Sirf layout src 2 jagah + 2 naye drawable + version. Text/buttons/permission checks/grant same. Settings shield/battery untouched.
## Proof (static/build, phone pending)
- Checker222 FAIL Fix221 (8) -> PASS Fix222 source + PASS re-decoded APK.
- Smali verify 226 files/1584 methods/0 (source + re-decoded); invoke 0 missing/0 access.
- All-options Fix221->222 source + re-decoded PASS lost=0.
- Apktool rebuild ok (purana app-metadata note), zipalign ok, testkey v1+v2+v3, v3.1/v4 false, 1 signer.
- aapt com.rrs.dravion 0.9.172 minSdk30 targetSdk22.
## Phone test
Permissions page: Setup wrench, Battery charging bolt, baaki 6 icons alag, light/dark tint sahi, Grant buttons kaam karein.

# Fix25 — Package rename to com.rrs.dravion, version 0.5.7, icon confirmation

## Request
James reported App info still showed the old blue/yellow logo after Fix24, and
asked to change the package name to `com.rrs.dravion`.

## Icon investigation
- The Fix24 APK already contained the new icon everywhere a launcher/App-info
  surface looks: manifest `android:icon=@mipmap/ic_launcher`,
  `android:roundIcon=@mipmap/ic_launcher_round`, adaptive-icon XML with
  `dr_launcher_background/foreground/monochrome`, and regenerated legacy PNGs
  (mdpi–xxxhdpi, square + round + foreground). The xxxhdpi PNG was visually
  checked: white D, lime refresh arc, green Hz pulse on dark olive — the new
  artwork. The old logo in the screenshot was therefore most likely Fix24 not
  yet installed, or ColorOS icon cache after install-over. The package rename
  forces a fresh install under a new identity, which clears that cache path.
- Hardening in Fix25: adaptive icon moved from `res/mipmap-anydpi/` to the
  conventional `res/mipmap-anydpi-v26/` (legacy PNGs remain as fallback;
  minSdk is 30 so v26 always applies).
- The only other old-artwork reference was the Quick Settings tile service
  icon `@drawable/smartphone` (yellow phone PNG, the old logo's phone glyph).
  It now uses `@drawable/dr_launcher_monochrome` (black D + refresh arc;
  the system tints QS tile icons). No activity-alias, shortcuts XML, or
  per-activity icon overrides exist. `smartphone.png` remains in resources
  (unused by the manifest) to avoid resource-ID churn.

## Package rename audit (com.mod.smarthertz -> com.rrs.dravion)
Grepped the whole source for `com.mod.smarthertz`, `com/mod/smarthertz`, and
`smarthertz`. Classification:
- (a) Application package — RENAMED:
  - `AndroidManifest.xml`: `package=` attribute.
  - Provider authorities: `com.mod.smarthertz.shizuku` ->
    `com.rrs.dravion.shizuku` (Shizuku provider, `<package>.shizuku`
    convention) and `com.mod.smarthertz.androidx-startup` ->
    `com.rrs.dravion.androidx-startup`.
  - Hardcoded shell grants in smali (would have granted permissions to the
    OLD app): `pm grant com.mod.smarthertz ...WRITE_SECURE_SETTINGS` in
    `DravionPermissionsSheet.smali` and `PermissionsActivity.smali`;
    `su -c pm grant com.mod.smarthertz ...WRITE_SECURE_SETTINGS/WRITE_SETTINGS`
    in `smali/k3/h.smali`. All now `com.rrs.dravion`.
  - `apktool.yml` / `apktool.json`: `renameManifestPackage: com.rrs.dravion`
    so Apktool M rebuilds keep the new package.
- (b) Smali class namespace — KEPT (class packages need not match the
  applicationId; renaming would break every reference): all
  `Lcom/mod/smarthertz/...` and `Lcom/naprzod/smarthertz/...` types,
  manifest component class names (BootReceiver, DravionShizukuProvider,
  TabActivity, services, etc.), the reflective
  `Class.forName("com.mod.smarthertz.shizuku.ShizukuAccess")` string in
  DravionEngine, Kotlin cast/enum message strings, and `Theme.SmartHertz`
  style names.
- (c) External/other — KEPT: Shizuku permission
  `moe.shizuku.manager.permission.API_V23`, OEM permissions
  (`oplus.permission...`, `com.huawei.permission...`), the legacy upstream
  update-check URL (github.com/migdiluca/smarthertzpermissions), and
  localized "SmartHertz" strings in non-English locales.
- No FileProvider, custom app permissions, app-specific intent actions,
  deep links, shortcuts, backup/data-extraction rules, or accessibility
  service config exist in the manifest to rename.
- Native check: `strings lib/arm64-v8a/libtoolChecker.so` contains no
  package-name reference; no smali self-package/signature check against the
  old name was found (self references use `getPackageName()` dynamically or
  the class namespace). RootBeer native check caveat from Fix24 (16 KB
  alignment) is unchanged.

## Version
versionName 0.5.6 -> 0.5.7 in `apktool.yml` and `apktool.json` (the latter was
stale at 0.5.4) so App info confirms the new build. versionCode stays
2147483647. minSdk 30, targetSdk 37 unchanged.

## Consequences for James
- Installs as a NEW, separate app alongside the old Dravion
  (com.mod.smarthertz); it does not upgrade it in place.
- Nothing carries over: settings, per-app/category rates, accent choice,
  notification permission, Usage Access, Write Settings, battery exemption,
  and Shizuku authorization must all be set up again in the new app.
- Do not run both apps' monitors at once — disable/uninstall the old app
  once the new one is confirmed working.

## Device test checklist
1. Fresh install: launcher + App info show the new D icon and version 0.5.7.
2. First start: normal notification permission dialog, no "built for an
   older version" dialog.
3. Re-grant Usage Access / Write Settings / Shizuku / battery exemption;
   confirm refresh-rate switching and monitor service work.
4. Accent color picker, dark/AMOLED, QS tile icon (new D glyph).
5. Uninstall old com.mod.smarthertz app afterwards.

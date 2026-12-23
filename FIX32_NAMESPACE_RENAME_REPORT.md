# Fix32 — Internal class namespace rename to com.rrs.dravion, version 0.6.4

## Request
Crash logs still showed `com.mod.smarthertz.ui.*`. Completely replace the old
internal class namespace with the new package name `com.rrs.dravion`, so class
names read e.g. `com.rrs.dravion.ui.DravionAppList`.

## Mapping
| Old | New |
|---|---|
| `com.mod.smarthertz.ui` | `com.rrs.dravion.ui` |
| `com.mod.smarthertz.shizuku` | `com.rrs.dravion.shizuku` |
| `com.mod.smarthertz.usage` | `com.rrs.dravion.usage` |
| `com.naprzod.smarthertz` (MainApplication) | `com.rrs.dravion.MainApplication` |
| `com.naprzod.smarthertz.services` | `com.rrs.dravion.services` |
| `com.naprzod.smarthertz.views` | `com.rrs.dravion.views` |
| `Theme.SmartHertz*` styles | `Theme.Dravion*` (resource IDs unchanged) |
| Synthetic `com$naprzod$smarthertz$models$RefreshOverrides$s$valueOf` | `com$rrs$dravion$models$RefreshOverrides$s$valueOf` |

Subpackages did not overlap, so the two trees merged cleanly with no filename
or class collisions (checked before moving, including inner classes).

## What changed
- 88 smali class files moved: `smali/com/mod/smarthertz/**` (65) and
  `smali/com/naprzod/smarthertz/**` (23) merged into `smali/com/rrs/dravion/**`
  (ui, shizuku, usage, services, views, MainApplication). Old directories removed.
- 122 text files rewritten in total: all class descriptors
  (`Lcom/mod/smarthertz/` and `Lcom/naprzod/smarthertz/` -> `Lcom/rrs/dravion/`)
  in every smali root including obfuscated referrers (b3, f3, g3, h3, k3, l3,
  m3, s), annotations, signatures, and string literals — including reflective
  `Class.forName("com.rrs.dravion.shizuku.ShizukuAccess")`,
  `...views.TabActivity`, `...views.PermissionsActivity`,
  `...ui.DravionAccent`, and Kotlin cast/enum message strings
  (`com.rrs.dravion.models.*`, `com.rrs.dravion.adapters.*`).
- AndroidManifest.xml: application class, all activities, services
  (ForegroundDetectorService, TileSwitcherService QS tile), BootReceiver,
  DravionShizukuProvider, and theme references now use the new names.
  Provider authorities were already `com.rrs.dravion.*` (Fix25), unchanged.
- Resources: `Theme.SmartHertz*` -> `Theme.Dravion*` in values/styles.xml,
  values-night/styles.xml, public.xml (IDs preserved), manifest theme refs,
  and Dravion accent theme parents. App-name strings "SmartHertz" -> "Dravion"
  in values, values-de, values-es strings (including de/es `app_name`, so the
  launcher label is Dravion in those locales too).
- apktool.yml/apktool.json: apkFileName -> `Dravion_v0.6.4(2147483647)_src.apk`,
  versionName 0.6.3 -> 0.6.4, renameManifestPackage stays `com.rrs.dravion`.
- Two legacy upstream URLs in `smali/k3/e.smali` (SmartHertzPermissions README
  and SmartHertz-Nonroot.apk download, legacy PermissionsActivity flow) now
  point to `https://github.com/migdiluca` so no old name remains in code;
  the deep links themselves no longer resolve to those exact pages.

## Checked, nothing to rename
- `lib/arm64-v8a/libtoolChecker.so`: no smarthertz/naprzod/dravion strings.
- `assets/dexopt/baseline.prof`: no old class names.
- No Kotlin @Metadata annotations in app classes; no Serializable/Room/
  WorkManager/Firebase class-name references found.
- Shizuku: provider class + authority + reflective ShizukuAccess name all
  consistent under the new namespace. No separate Shizuku user-service class
  name string exists (shell access goes through ShizukuAccess/ShizukuShell).

## Intentionally left
- Historical FIX*.md reports and older CHANGELOG entries still mention the old
  names — they are history. App code, manifest, and resources have zero
  `smarthertz` / `naprzod` (case-insensitive) remaining, verified by grep.
- `original/` (apktool original manifest/signature data) untouched; not shipped
  as app code.

## Verification
- `tools/smali_verify_check.py` on renamed Dravion* smali: 0 issues
  (54 files, 351 methods), and again on smali re-decoded from the shipped APK.
- Grep of source (excluding historical .md and original/) for
  `smarthertz`/`naprzod`: 0 hits. Strings scan of shipped classes*.dex for
  `smarthertz`/`naprzod`: 0 hits (see build log).
- Badging: package `com.rrs.dravion`, versionName 0.6.4, targetSdk 37,
  launchable activity `com.rrs.dravion.views.TabActivity`.
- Signed testkey v1+v2+v3 on, v4 off; installs over v0.6.3 (same package and
  signature), data kept. Note: QS tile and boot receiver component names
  changed with the class rename — Android may need the tile re-added, and the
  monitor service should be restarted once after updating.

## Device test checklist
1. Install over v0.6.3 (App info shows 0.6.4), launch — no crash.
2. App List picker opens, choose rate, pill updates, UI responsive.
3. Shizuku access still granted/working; refresh-rate switching works.
4. QS tile present/working (re-add if Android dropped it); monitor/FGS runs;
   reboot or toggle monitor to confirm BootReceiver path.
5. Custom colour pick/apply/restart; Permissions page; Settings/Appearance.
6. If any crash occurs, the log should now read `com.rrs.dravion.*`.

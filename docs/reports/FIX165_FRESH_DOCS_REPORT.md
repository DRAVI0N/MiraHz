# Fix165 — Fresh changelog and reports (v0.9.115)

## Request
Delete all old changelog entries and old build reports and start
them fresh. Documentation only; app code and logic unchanged.

## Probable bugs considered first
1. Deleting docs could remove a file the build or app reads at
   runtime (assets, resources, manifest references). Checked:
   `CHANGELOG.md` and `docs/reports/*` are not referenced by the
   manifest, resources, or smali; they are source-tree documents
   only, so removing them cannot change app behaviour.
2. A version bump could break install-over or settings if the
   versionCode changed. Only `versionName` changed
   (0.9.114 -> 0.9.115 in `apktool.yml`); versionCode, package,
   signing, and permissions are untouched.
3. Old project names could survive in the new documents or in
   other kept docs. The fresh changelog and this report were
   written from scratch, and the kept top-level docs
   (ARCHITECTURE.md, DESIGN_PLAN.md, BUILD_INSTRUCTIONS.md)
   were grepped clean.
4. The source ZIP could accidentally ship build intermediates
   or stale dex files. The ZIP is built from the source tree
   excluding `build/` and any `*.dex`, and its contents are
   listed and checked before delivery.

## What changed
- Deleted the old `CHANGELOG.md` (all entries up to 0.9.114)
  and all 145 old files in `docs/reports/`.
- Wrote a fresh `CHANGELOG.md` starting at 0.9.115 with a clean
  summary of the current app.
- This report is the first file in the fresh `docs/reports/`.
- `apktool.yml`: versionName 0.9.114 -> 0.9.115.
- Nothing else: no smali, resource, manifest, asset, or
  settings change. Diff against the previous source is docs
  plus the version name only.

## Verification (static/build only, not phone-tested)
- Smali and invoke checkers run on this source and on the
  re-decoded APK; both must PASS. The checkers still FAIL the
  known historical crash builds, so a PASS is meaningful.
- APK rebuilt with apktool, zipaligned, signed with the
  standard testkey (v1+v2+v3 on, v4 off, verified at
  min-sdk 21).
- aapt badging: package `com.rrs.dravion`, versionName 0.9.115,
  minSdk 30, targetSdk 37, no INTERNET permission.
- Source ZIP contents listed; no build intermediates or dex.

## Phone test
- Install over the previous build: settings and per-app rates
  must be preserved, app opens and behaves exactly as before.
- Nothing visual changed in this build.

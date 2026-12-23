# Fix104 — Cleanup, version 0.9.54

User request: too many MD report files cluttering the app/repo root; gather them all together in one place.

## Probable bugs checked first
1. Root docs referencing moved reports would break — CHANGELOG.md (80 references) and BUILD_INSTRUCTIONS.md (TEST_CHECKLIST.md) updated to `docs/reports/...`. ARCHITECTURE.md / DESIGN_PLAN.md had no such references.
2. Stray `build/` dir in source (noted by Chowkidar in Fix103, contained apk + resources.zip) — removed.
3. `docs/` folder could be packed into the APK by Apktool — verified after build: no `.md` / `docs/` entries in the APK (Apktool only copies `unknown/`).
4. versionName lives only in apktool.yml — bumped 0.9.53 -> 0.9.54 there; manifest has no hardcoded versionName.
5. README.md / LICENSE are not in the local source (they exist only on GitHub) — nothing to keep/move locally; when this is later pushed, root reports on GitHub need deletion there too (push_files cannot delete).

## What changed
- Moved 85 files from source root into `docs/reports/`: all `FIXnn_*_REPORT.md`, `FIXnn_*_DEVICE_TESTS.md`, `FIX20_CHANGELOG.md`, `TEST_CHECKLIST.md`.
- Root now keeps only: ARCHITECTURE.md, BUILD_INSTRUCTIONS.md, CHANGELOG.md, DESIGN_PLAN.md.
- Removed stray `build/` directory.
- versionName 0.9.53 -> 0.9.54. No app code, string, manifest, resource, or smali changes.
- Package com.rrs.dravion, versionCode 2147483647, testkey v1+v2+v3 on / v4 off, no INTERNET — unchanged.

## Verification
Static/build only, not device-tested. See build log `fix104_build.log` in output.

## Kept on purpose (unsure = keep, no feature removed)
- `.nomedia` (empty; stops media scanning of the source folder on the phone — harmless, possibly useful)
- `original/`, `unknown/`, `kotlin/`, `META-INF/`, `assets/` (incl. licences, font, device DB), `apktool.json` — build may need them
- All smali/res/manifest byte-identical to Fix103 (diff verified)

## Checker results
- smali_verify: source 78 files/580 methods 0 issues; re-decoded APK 0 issues
- invoke_target: source 0 missing/0 access; re-decoded APK 0/0
- apksigner v1/v2/v3 true, v4 false, 1 signer; badging com.rrs.dravion 0.9.54 label MiraHz, minSdk 30 targetSdk 37, no INTERNET
- APK contains no .md / docs/ entries

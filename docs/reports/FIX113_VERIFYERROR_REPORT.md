# Fix113 v0.9.63 — VerifyError crash fix

Device crash (Fix112): `VerifyError: DravionAppList.refreshFilter() [0x13] cannot access instance field Handler main from object of type Looper` at TabActivity.onCreate.

## Root cause
`refreshFilter()` declared `.registers 3` with one param, so p0 (`this`) aliased v2. `Looper.getMainLooper()` result was moved into v2, overwriting `this` with a Looper; the later `iget-object v0, p0, ->main:Handler` was then field access on a Looper. ART rejects the whole class.

## Fixes (register counts only, no logic change)
- `DravionAppList.refreshFilter` 3 -> 4 registers.
- Whole-tree param-alias audit found 4 more latent cases, all fixed:
  - `DravionRateSheet.showConfirm` 10 -> 11 (v5 overwrote p0 Activity with 0 before addOption).
  - `DravionSettingsUi.requestShowRate` 5 -> 6 (v2 overwrote p0 Activity with 0).
  - `DravionSettingsUi$13.onClick` 3 -> 5 (v0 overwrote p0 this; second iget would VerifyError).
  - `DravionAppList.setExtraFilter` 1 -> 2 (v0 overwrote p0; hi clamp compared 7 with 7 and stored 7 instead of 0).

## Checker upgrade
`tools/smali_verify_check.py` now flags (a) v-writes into the param register range that can reach a later p-read, and (b) iget/iput object type unrelated to a com.rrs.* field owner. It reports 8 issues on the Fix112 tree (including the exact crash line) and 0 on Fix113.

Package com.rrs.dravion, versionCode max, testkey v1+v2+v3/v4 off, no INTERNET, GitHub not pushed. Static/build proof only, not phone tested.

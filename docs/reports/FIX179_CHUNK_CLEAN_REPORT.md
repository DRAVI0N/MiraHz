# Fix179 v0.9.129 — "Unknown chunk type '200'" clean

User order (2026-12-26): LogFox warning
`com.rrs.dravion: Unknown chunk type '200'` x5 on
CategoryDetail open — find the exact file and clean it,
UI/icon unchanged. Base Fix178. Static/build proof only,
phone unproven, GitHub not pushed.

## Exact root

The chunk is not in MiraHz. Evidence:

- MiraHz's own `resources.arsc` chunk walk is clean: one
  table chunk, one string pool, one package chunk
  (0x0200, com.rrs.dravion); package subchunks only
  string-pool/type-spec/type, sizes end exactly.
- All 229 PNGs: only IHDR/IDAT/IEND/sBIT/sRGB/PLTE/tRNS
  chunks. All binary XML in the APK: only
  string-pool/resource-map/namespace/element chunks.
- aapt2 dump resources/badging on the Fix178 APK: no
  warning.
- Phone log (23_12 log, same warning x5 per TabActivity
  resume): `Quality: GetResourcesInfo:.../system_ext/
  priv-app/Settings/Settings.apk` immediately before the
  five warnings. The warning is Android's LoadedArsc
  parser meeting unknown subchunks inside ColorOS
  Settings.apk's resources.arsc (it prints the outer
  package chunk type, 0x200, hence '200').

Trigger in MiraHz: loader `g3/b.a()` called
`ApplicationInfo.loadLabel(pm)` for every app on every
load. loadLabel re-parses that app's resources.arsc each
time, so Settings.apk was re-parsed (and warned x5) on
every resume and every category open. Icons were already
cached (field c); labels were not.

## Change

- `smali/g3/b.smali` only: new static label cache
  (field e, HashMap package -> label), same pattern as
  the existing icon cache. Cache hit skips loadLabel()
  entirely; miss loads and caches non-empty labels only
  (a failed/empty load can still recover next time).
  a() is synchronized, so the shared map is safe.
  Registers: v14 package name, v6 label, v10 temp —
  all already live/dead at that point, no new locals.
- Checker: new `chunk_clean_issues` rule (descriptor/
  invoke-count tokens, survive re-decode): label cache
  field, label get+put, first HashMap get before
  loadLabel. Fix178 FAILs it (4 issues), Fix179 PASSes.
- versionName 0.9.129, changelog entry. Nothing else:
  diff vs Fix178 is g3/b.smali + CHANGELOG + apktool.yml
  + this report.

Honest limit: the first app-list load per process still
parses Settings.apk once for its label/icon, so the
warning can still appear once on cold start. It no
longer repeats on every resume/category open. Removing
even the first parse would mean not showing Settings'
real name/icon, which would change UI — not done.

## Proof

- Smali checker: FAIL fix178 (4 new-rule issues),
  PASS fix179 source 172 files/1225 methods/0,
  PASS re-decoded APK 172/1225/0. Old fix143/fix160/
  fix174 still FAIL; fix131 invoke still 1 missing.
- Invoke checker: source 8922 invokes 0/0,
  re-decoded 8924 0/0.
- all_options_check fix178->fix179 source and
  fix178->re-decoded: ALL OPTIONS PASS (classes 169,
  row_ids 348, pref_keys 355, permissions 14,
  components 13, layouts 12, lost 0).
- apktool rebuild OK (only pre-existing
  app-metadata.properties note), zipalign OK,
  apksigner --min-sdk-version 21: v1/v2/v3 true,
  v3.1/v4 false, 1 testkey signer.
- aapt: com.rrs.dravion, vc2147483647, 0.9.129,
  min30/target37, INTERNET 0.

## Phone test pending

Install over Fix178: open app list, Categories ->
Others -> back -> App List, resume repeatedly; LogFox
me "Unknown chunk" resume/category par repeat nahi hona
chahiye (cold start par ek baar aa sakta hai). App
names/icons same dikhne chahiye, pull-to-refresh same.

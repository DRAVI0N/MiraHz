# Fix177 v0.9.127 — Pull duplicate/ghost + not smooth fix

Static/build proof only. NOT phone tested. GitHub not pushed.
Pull-to-refresh KEPT (user: mat hata). Chowkidar verification
is done by the parent agent.

## User sequence (voice, khaas test)

- App List dikkat sahi lag rahi; log me dikhe to fix.
- Others category: pehli baar refresh theek, dusri baar
  dikkat, smooth nahi.
- Saare kaam/option add karke apne aap pass kara de:
  saare main options/features static check me shamil,
  koi option gayab/broken na ho (Chowkidar checklist me bhi).

Video: App List pull pe har app duplicate/ghost dikhta hai;
Others pull pe bhi duplicate, phir settle. Log me koi
`Tile bind failed` nahi (Fix176 phantom-row fix held).

## Probable bugs (listed before building)

1. Data duplicate again (dedupe bypass on reload).
2. Padding animation: AbsListView anchors rows, notify
   layout jumps them (ghost/duplicate look, not smooth).
3. Second-pull state leak: base/space/animator/pill
   translation left from first pull.
4. Entrance/stagger animation replaying on rebind.
5. Checker has no rule for this class.

## Root cause (exact, masla saaf)

Bug 2 + 3. Data me duplicate nahi tha (log clean, dedupe
layers intact, count settle pe same).

Pull space (`DravionPullRefresh.applySpace`) har finger
MOVE / animator frame pe AbsListView `paddingTop` =
base + space (0..52dp) likhta tha. AbsListView
`layoutChildren` default mode me existing first child ke
top pe anchor karta hai, naye paddingTop pe nahi. Isliye:

- Finger pull: rows jagah pe rehte, pill row 1 ke upar
  overlap (video frames me saaf).
- Reload `notifyDataSetChanged`: data-changed layout
  inflated padding se fill karta, saari rows ek saath
  neeche jump + rebind = har app duplicate/ghost.
- Fade: padding shrink anchored, rows neeche rehte;
  `resetVisual setSelection(0)` rows upar jump.
- Dusri pull isliye zyada kharab: pehli pull ke baad
  layout anchor/padding state badla hua tha, pehli pull
  fresh page pe comparatively theek lagi. Smooth kabhi
  tha hi nahi — teen jumps the: overlap, down, up.

## Fix (fix saaf)

- `applySpace`: paddingTop hamesha known base pe rehta
  hai; reserved pill space ab target `translationY` hai
  (pure draw transform). Rows finger + animator ke saath
  smooth chalte hain, koi relayout/rebind nahi, notify
  layout rows ko jump nahi kar sakta, pehli aur dusri
  pull bilkul same kyunki koi layout state bachta nahi.
- `captureBase` / `resetVisual`: base = paddingTop
  (space subtract band — space ab translation hai, warna
  dusri pull ka base galat hota).
- `onScrollOffset` idle heal: leftover pull translationY
  bhi zero karta hai.
- Pull logic, wave pill, dedupe, generation, header
  collapse, settings/logic untouched. Sirf ek smali file
  (`DravionPullRefresh`) + version badla.

## Saare options static check (user order)

Naya `tools/all_options_check.py OLD NEW`: hand layouts +
ids, code me referenced row ids, preference keys, manifest
permissions/components, hand class inventory — kuch bhi
lost ho to FAIL. Fix176 -> Fix177 source AND Fix176 ->
re-decoded Fix177 APK, dono PASS:

- classes 156 -> 156, lost 0
- row_ids 348 -> 348, lost 0
- pref_keys 355 -> 355, lost 0
- permissions 14 -> 14, lost 0 (INTERNET nahi)
- components 13 -> 13, lost 0
- layouts 12 -> 12, koi id lost nahi
- package `com.rrs.dravion` same

Chowkidar checklist: ye all-options check bhi chalaye,
saath me sequence test — Others pehli + dusri + teesri
pull, App List pull, dono smooth, duplicate/ghost nahi,
pill row cover nahi kare.

## Proof (actually tested, static/build only)

- Smali checker Fix176 source: FAIL, 5 issues (naya
  Fix177 rule: applySpace translationY nahi, base+space
  padding, idle heal translation nahi, captureBase/
  resetVisual space subtract). Fix177 source: PASS
  159 files/1153 methods/0.
- Smali checker re-decoded Fix177 APK: PASS 159/1153/0.
- Invoke checker Fix177 source: 8329 invokes, 0 missing,
  0 access. Re-decoded: 8331, 0/0.
- All-options check: PASS source + re-decoded (upar).
- apktool rebuild OK (pre-existing harmless
  app-metadata.properties note), zipalign OK, apksigner
  verify `--min-sdk-version 21`: v1/v2/v3 true, v3.1/v4
  false, 1 signer (testkey).
- aapt: `com.rrs.dravion`, versionCode 2147483647,
  versionName 0.9.127, minSdk 30, targetSdk 37,
  no INTERNET (14 permissions, same as Fix176).
- Old names grep (`naprzod`/`smarthertz`/`com.mod`) in
  hand code + manifest: 0.
- Diff Fix176 -> Fix177: sirf `DravionPullRefresh.smali`
  + `apktool.yml` version (+ changelog/report).
- Source ZIP: no build/dex intermediates, key files
  byte-identical to source.

## Phone test pending (unproven until video/screenshot)

Install over Fix176 (settings kept). Khaas sequence:
Others khol, pull refresh 3 baar lagatar — pehli, dusri,
teesri teeno smooth, har app ek baar, ghost/duplicate
nahi, pill row ke upar overlap nahi, Updated ke baad
rows jump nahi. Phir App List pull 3 baar, grid + list
dono. Category back -> App List -> pull. Tab switch /
background resume ke baad pull. Log export: `Tile bind
failed` nahi. Light/Dark/AMOLED screenshot. Saare main
options ek baar khol ke dekho: Service on/off, engine,
refresh method, Smart Session, battery, schedules, Touch
Adaptive (Off · LTPO), Appearance/accent/colour wheel,
overlay ke 9 options, Animation Scale, backup,
diagnostics — koi option gayab/broken nahi hona chahiye.

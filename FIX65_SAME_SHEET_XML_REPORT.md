# Fix65 — Same sheet XML + Dark/AMOLED + segments + bug hunt, v0.9.16

Package `com.rrs.dravion`, versionCode 2147483647, minSdk 30,
targetSdk 37, testkey v1+v2+v3, v4 off. Built from Fix64 v0.9.15;
Fix64 source preserved untouched.

User requests:
1. Category Refresh sheet "not exactly the same" as per-app picker —
   "use the same xml file".
2. "dark & AMOLED mode is not working at all" on v0.9.15.
3. Appearance segmented pills: white container/unselected background
   different from theme card.
4. "try harder to find probable bugs list them 1 by 1 & fix them
   before building the next app".

## 1. Both rate sheets = ONE shared XML (exactly same)

- New `res/layout/dr_rate_sheet.xml` (id `0x7f0c0099`): root
  LinearLayout, `dr_bottom_sheet_bg`, padding 8dp sides / 16dp
  top+bottom, clipChildren/clipToPadding false; title
  `@id/dr_rate_title` 20sp bold `?attr/colorOnBackground`,
  paddingBottom 12dp; ScrollView clip false, vertical fading edge
  24dp, no scrollbars; options `@id/dr_rate_options` padding
  16dp sides / 8dp vertical, clip false; Cancel `@id/cancel_button`
  16sp bold `?attr/colorControlActivated`, end|center_vertical,
  padding 8/14dp, clickable/focusable. All values are the per-app
  picker reference values.
- New `res/layout/dr_rate_option_row.xml` (id `0x7f0c009a`):
  horizontal row, `dr_card_inner_bg`, 56dp height, 16dp side
  padding, 8dp bottom margin, clip false; label `@id/dr_rate_label`
  weight 1, 16sp `colorOnBackground`; check `@id/dr_rate_check`
  40dp wide, centred, 20sp.
- Proof (grep): `DravionRatePicker.smali` contains
  `const v5, 0x7f0c0099` and `m3/c.smali` contains
  `const v0, 0x7f0c0099`. Both pass that same layout id to the new
  shared helper `DravionRateSheet.inflate(...)`; rows for both come
  from `DravionRateSheet.addOption(...)` inflating
  `dr_rate_option_row.xml`. Dimension diff between the two sheets:
  zero — there is only one copy of every dimension.
- No duplicated hardcoded styling in smali for either sheet; the
  helper only binds title/label text, ●/○ check glyph + accent/grey
  colour, selected state, and click listeners. Cancel text colour is
  re-tinted to the accent by the helper for both.
- Old `res/layout/sheet_config.xml` deleted (only m3/c used it).
- Preserved: options, order, values (per-app Auto/60/90/120
  fallback; category 60/120, Category-off `0x7fffffff`, Auto 0),
  checked state, save/dismiss/cancel behaviour, ripple/haptic via
  `DravionMotion.applyDialog`, sheet dim, scroll on small screens.
  Category row click forwards the value through the existing
  checked-change listener (`m3/d` → `r0.onCheckedChanged(null, value)`;
  listeners ignore the RadioGroup argument); save/dismiss unchanged.

## 2. Dark / AMOLED root cause + fix

Investigation: pref write/read matched (`dr_theme` =
light/dark/system), recreate happened, Dark overlay style existed
with correct items, layouts use `?attr/...`. Three real causes:

1. AppCompat DayNight delegate (follow-system; `setDefaultNightMode`
   shrunk out) resets uiMode/configuration inside `super.onCreate`,
   so overlays applied before `super.onCreate` were overridden and
   the config stayed light on a light phone.
2. Dynamic overlay (`values-v31`) is a full LIGHT palette and was
   applied after Dark, completely overriding manual Dark when
   Dynamic Colors was on.
3. `UiModeManager.setApplicationNightMode` system value was
   3 = MODE_NIGHT_CUSTOM (wrong).

Fixes:
- New `DravionUi.applyAfterCreate(Activity)` re-applies overlays
  AFTER `super.onCreate` (before inflation) in all 5 activities
  (Tab, Settings, CategoryDetail, Permissions, Tutorial),
  invalidates the accent palette, and logs diagnostics
  `theme applied dark=… dynamic=… amoled=…` (tag `Dravion`) so a
  phone logcat can prove which palette was chosen.
- New style `ThemeOverlay.Dravion.DynamicDark` (id `0x7f110311`):
  empty stub in `values`, real dark dynamic palette in
  `values-v31` (from `values-night-v31`). Overlay order:
  Dark/Light → Dynamic/DynamicDark (chosen by effectiveDark) →
  AMOLED → Accent/AccentDark (accent skipped when Dynamic on).
  Manual Dark now wins over Dynamic; Dynamic still works in Dark.
- UiModeManager system value 3 → 0 (MODE_NIGHT_AUTO).
- AMOLED overlay: added `drSage #FF1E2519`,
  `windowLightStatusBar/NavigationBar false`. AMOLED surfaces are
  pure black; Light and System unchanged in behaviour.

## 3. Segmented pills white container fix

Root cause: track `dr_segment_track_bg` and unselected
`dr_segment_bg` were both `drCardInner` near-white (#FCFDFA) on the
sage theme card.
- Track → `?attr/drSage` (light #DDE8CE, dark #2A3520,
  AMOLED #1E2519). Unselected segment → transparent, no stroke;
  selected stays solid accent + rim. Text selector was already
  themed. Chips and the view toggle share `dr_segment_bg`, so they
  are fixed too (unselected chips transparent on the header).
- Track containers clipChildren/clipToPadding false (5 in
  `dravion_appearance.xml`, 1 view-toggle in `activity_tab.xml`) so
  the selected shadow is not cut.
- Selected-only accent shadow: `DravionMotion.applyOne` skips the
  shadow for unselected segment/chip ids (ripple/haptic still
  apply); new `DravionUi.applyPillElevation(View, boolean)` applies
  shadow by intensity (Off/Subtle 4/Strong 8/Glow 10dp,
  translationZ half, accent outline shadow colours) respecting the
  Motion master + shadow level. `DravionUi.select()` uses it, so
  Theme/Grid/Animation/Shadow/Haptic segments, header chips and the
  grid/robot toggle all get accent shadow + ripple + press/haptic
  like App List tiles, respecting effects settings.

## 4. Probable-bug hunt — list 1 by 1

Two read-only audits (UI/prefs and engine/permissions) plus own
manifest/prefs audit. Severity + status for every item. Safe items
fixed before this build; risky logic/behaviour items deferred with
reason (permanent rule: don't break existing features; engine
behaviour changes need phone proof first).

### UI / prefs audit

1. Med — Header chips/segment/filter/header-action never got
   ripple/press/haptic/selected shadow (Motion ran before
   listeners; views not clickable in XML). FIXED: clickable/
   focusable in `activity_tab.xml`; `updateFilterVisuals()` applies
   pill elevation to chips + grid/robot toggle.
2. Med — Ripple/Motion OFF not respected on XML
   `selectableItemBackground` foreground rows + MaterialButtons.
   FIXED: new `DravionMotion.clearRipple(View)` on Motion-off and
   Ripple-off paths; Ripple-on always replaces the XML system
   ripple with the accent ripple.
3. Med — Shadow/Ripple/Haptic silently subordinate to Motion;
   controls looked dead. FIXED: Appearance dims (alpha 0.5) and
   disables those rows/segments when Motion is off.
4. Med — Dock destinations unlabeled for TalkBack when unselected.
   FIXED: container contentDescription set from label text.
5. Med/Low — Settings search: stray dividers, AUTOMATION
   label/version stayed, no empty state, missing keywords.
   MOSTLY FIXED: keywords extended (accent/color/colour/motion/
   shadow/ripple/haptic/vibration/effects/switch), "No results"
   empty state, automation label + version footer hidden while
   searching, dividers hidden unless a visible row is on both
   sides. Malay keywords DEFERRED (needs wording choice).
6. Low — App list showed "No apps match…" during initial loading.
   FIXED: empty state only after first load completes.
7. Low — Landscape app list squeezed (no layout-land). DEFERRED:
   needs landscape layout work; grid still scrolls.
8. Low — Accent swatch row overflow under ~348dp width. DEFERRED:
   split-screen edge case; shrinking risks ellipse swatches.
9. Low — Dynamic card + Battery row not tappable. FIXED: whole
   row tap toggles the switch (both rows).
10. Low — Switches had no accessible name. FIXED:
    contentDescription on AMOLED/Motion/Ripple/Haptic/Dynamic/
    Battery switches.
11. Low — Permissions Continue capped 170dp, left-aligned.
    FIXED: maxWidth removed.
12. Low — Haptic toggle closed sheet/recreated unnecessarily.
    PARTLY FIXED: no dismiss/recreate (pref is live-read).
    Strength preview haptic DEFERRED (minor).
13. Low — Fixed-height single-line segments/chips clip at large
    font. FIXED: segments and chips wrap_content + minHeight +
    ellipsize.
14. Low — Hardcoded English strings. PARTLY FIXED: search hints,
    reset subtitle/toast, no-results moved to string resources.
    Icon contentDescriptions still English literals (deferred).

### Engine / permissions audit

15. Med — Engine toggle could never switch away from "Shizuku":
    `DravionEngine.preference()` was hardcoded `"shizuku"` while
    `setPreference()` wrote `dr_active_engine` that nothing read.
    FIXED: `preference()` reads the pref (default shizuku,
    canonicalised). Note: with this fix the toggle now really
    switches; monitor gating below follows the chosen engine.
16. Med — Monitor ran without Shizuku authorization, falling back
    to `su` on every app switch. FIXED: `detectorMode()` returns
    "none" unless the selected engine `isActiveReady()`
    (Shizuku+Usage, or Usage for the Usage engine). Behaviour
    note: if Shizuku is not authorised and engine = Shizuku, the
    monitor now stops instead of trying `su`; switch engine to
    Usage Access or grant Shizuku to run it.
17. Med — Poller marked a rate "applied" even when nothing was
    applied (tile mode/battery/Play Store/unknown activity), so it
    stayed stale until app switch. PARTLY FIXED: new
    `UsagePoller.clearApplied()`; battery recovery clears the
    dedupe. DEFERRED remainder: tile-off, pref edits and
    grant-while-foreground clearing (needs service/poller wiring
    + phone proof).
18. Med — Battery-limit recovery and tile-off never restored the
    per-app rate. PARTLY FIXED: battery recovery now clears
    applied-dedupe so next poll re-applies. Tile-off and
    battery-disable re-apply DEFERRED with #17.
19. Med — "Original" refresh settings captured once forever;
    restore async on main thread can be lost in onDestroy;
    uninstall cannot restore. DEFERRED: re-capture timing is
    risky (could capture forced values as "original"); needs a
    careful design + phone test.
20. Med — Empty/stale refresh-rate list: silent no-apply and
    crash paths (`list.get(0)`, first/last). FIXED guards:
    battery path in service, `h3/d.k()/l()` fall back to 60,
    category sheet override rows + checked lookup skip when the
    list is empty. Stale in-process list refresh DEFERRED.
21. Low/Med — `-1` "Auto" sentinel treated as a real rate
    (forced max/min). FIXED: service treats value ≤ 0 as
    unconfigured/restore; `isConfigured()` likewise. Migration
    still writes `-1` keys but they are now harmless.
22. Low/Med — QS tile: no lock check, possible NPE on null tile,
    state not synced externally, applies with no service.
    PARTLY FIXED: `getQsTile()` null guard; click ignored while
    locked. DEFERRED: `requestListeningState()` sync and
    inactive-state when monitor is stopped.
23. Low/Med — Shizuku shell timeout/retry can block poller and
    teardown (~16s+); output drained after wait. DEFERRED:
    shell execution rewrite is high-risk without phone testing.
24. Low — Permissions UI stale/crash paths. PARTLY FIXED:
    notification/battery settings `startActivity()` wrapped in
    try/catch. DEFERRED: refresh-after-grant polling and live
    Shizuku binder/permission listeners.
25. Low — Continue hard-gated on notification + battery
    exemption but not on Setup (WRITE_SECURE_SETTINGS).
    DEFERRED: behaviour decision for the user — relaxing the
    gate changes the permissions flow he approved.
26. Low — Screen-off/AOD keeps forced rate; Play Store/unknown
    activities leak previous rate. DEFERRED: may be intentional
    AOD behaviour; changing it affects battery/rate behaviour
    and needs user decision + phone test.
27. Low — Held/visible foreground tracking can go stale.
    PARTLY FIXED: `heldCls` now set/cleared together with
    `heldPkg`. DEFERRED: expiring `visible` entries for
    killed/uninstalled apps.
28. Low — Manifest/backup hygiene. FIXED:
    `android:allowBackup="false"` (rate/original/device prefs no
    longer restore onto another device/ROM); unused SEARCH/VIEW
    intent filters + searchable meta-data removed from
    TabActivity (launcher filter kept).

Checked and OK (no change): exported components (launcher, QS
tile with BIND_QUICK_SETTINGS_TILE, Shizuku provider), no
debuggable/cleartext, notification PendingIntent immutable,
prefs file consistency, reset scoped to chosen file, defaults
match, grid density live, AMOLED/Dynamic gating, accent turns
Dynamic off, search+filter combine, sheet scrollable, Motion
depth cap, null guards.

## 5. Verification (static only — NOT tested on phone)

- `smali_verify_check.py` on ui + m3 + services + usage + h3:
  60 files, 408 methods, 0 issues. (14 pre-existing false
  positives in original obfuscated CategoryDetail/Tutorial
  onCreate remain outside this scope, unchanged from Fix64.)
- `invoke_target_check.py`: 2267 bundled classes, 96 Dravion
  files, 3956 invokes, 0 missing.
- All res XML + manifest well-formed (772+ files, 0 bad).
- Apktool build, zipalign, apksigner verify, aapt2 badging,
  re-decode of shipped APK with checkers re-run: see
  `output/fix65_build.log`.
- Previews rendered from actual palette/XML values:
  `Dravion_Fix65_Preview_Same_Sheet_XML.png` (both sheets side by
  side, identical) and
  `Dravion_Fix65_Preview_Dark_Amoled_Segments.png`.

## 6. Phone checklist (could not test here)

1. Per-app picker vs category Refresh sheet: exactly same title,
   cards, check, Cancel, spacing; both save/cancel correctly.
2. Dark on light system: all pages + sheets dark. AMOLED: pure
   black. Light on dark system. System follows phone.
3. Dynamic Colors ON + Dark: dark dynamic palette, not light.
4. Segments/chips: no white container; selected accent + shadow,
   ripple + vibration on tap; effects OFF respected.
5. Ripple OFF / Motion OFF: no ripple anywhere incl. rows.
6. Settings search: no stray dividers, "No results" shows,
   automation label/version hide while searching.
7. Engine toggle: switches Shizuku ↔ Usage Access and label
   updates; monitor stops when selected engine not authorised.
8. QS tile: no change from lockscreen; battery recovery
   re-applies foreground app rate.

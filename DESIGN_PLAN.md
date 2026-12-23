# Dravion Redesign Plan (Fix77–79, from Fix75 v0.9.26)

Baseline: `fix75/source` (NOT deobfuscated). Rollback saved first:
`output/Dravion_Rollback_PreRedesign_Source.zip` + `..._testkey.apk`
(sha256 identical to Fix75 outputs). Keep: green leaf, floating dock,
matching rounded header, Light/Dark/AMOLED, package `com.rrs.dravion`,
testkey v1+v2+v3/v4 off, no INTERNET, no Accessibility, all features
(diagnostics/backup/schedules/power/Shizuku/Usage). Inspiration only —
no copied assets, icons or branding. No heavy blur, no new libraries.

## Research (real links found via browser.search, 2026-12-23)
| Idea | Source | Screen | Why |
|---|---|---|---|
| M3 Expressive: vibrant colour, flexible components, spring motion, emphasized type for selected/headline | https://m3.material.io/get-started | all | Modern feel without new libs; use existing accent + bolder selected states |
| Motion physics: expressive scheme overshoots, standard minimal bounce; spatial vs effects springs | https://m3.material.io/m3/pages/motion-overview/ | nav, sheets | Keep existing dr_* anims, tune durations only; no layout loops |
| Emphasized type styles for selection/actions/headlines | https://m3.material.io/styles/typography/type-scale-tokens | dock, chips, picker | Selected label bolder = clear without colour-only cue |
| 48×48dp minimum touch target, unique contentDescriptions | https://developer.android.com/guide/topics/ui/accessibility/views/apps-views | header, chips, permissions, settings | Several controls were 34–46dp |
| Empty state = sentence + why + next action; loading keeps frame; error in-block with retry | https://tasteagent.vercel.app/guides/states-accessibility.html | App List | "No apps" gave no next step |
| Nav bar 3–5 destinations, active pill indicator, labels always, icon fills | https://www.designlounge.live/p/m3-navigation-bar | dock | Dravion dock already pill-based; enlarge + label contrast |
| Bottom sheet drag handle, list rows 56/72dp, chips 32dp visual/48dp target, one filled button per area | https://agenticskills.vector-ai-lab.com/skills/material-design-3-compliance-reviewer/m3-components-and-layout/ | rate picker, permissions | Sheet had no handle; rows ok, cancel target small |
| Per-app targets, profiles, low-battery guard, QS tile, local-only, no accessibility (refresh apps) | https://github.com/neveSZ/onehz | App List, settings | Confirms Dravion feature set matches peers; surface rate clearly on tile |
| Per-app profiles + search/filter, Material You, AMOLED, offline (refresh apps) | https://shizustore.com/apps/adaptive-hz | App List | Search/filter prominence justified |
| Home rate picker + AMOLED + dynamic colour (refresh apps) | https://github.com/anlaki-py/akihz | picker, appearance | Keep AMOLED/dynamic; clear selected rate |
| Borrow platform navigation/motion, keep brand colour (no wallpaper dynamic forced) | https://ui.incidental.site/kb/note/blog-claude-android-native-shell-brand-surface/ | all | Keep olive/leaf identity |

Rejected: Compose rewrite (smali project, huge risk), real blur/glass
(perf, past freeze), expressive shape-morph icons (asset copying/perf),
hide-on-scroll dock (past ghosting/clipping bugs), FAB menu (no primary
create action), wallpaper-forced dynamic colour (brand + AMOLED),
accessibility-based detection (forbidden), internet/updater (forbidden).

## Picked (usefulness/effort) — checkpoints
1. Fix77 v0.9.27 Navigation + App List: 48dp header/segment/chips,
   taller dock, nav contentDescriptions, bigger tile icon/name/rate pill,
   helpful empty text, 48dp loading. Residual safe fixes: backup-rules
   XML included (allowBackup stays false), rate check ●→✓ tick,
   clearer empty/dialog wording.
2. Fix78 v0.9.28 Picker + Permissions: sheet drag handle, 60dp rows,
   48dp cancel, permission icon discs 40→48dp, clearer intro.
3. Fix79 v0.9.29 Settings/Appearance + motion feel: 46→48dp settings
   rows, appearance swatches 36→44dp in 48dp row, pressed-state
   selectors on tile/card (instant touch feedback), sheet anim kept.

Appearance-enum residual: no enum exists in smali/XML to fix safely
(theme is string pref light/dark/system) — left, documented.
Each checkpoint: checkers 0 on edited scope, re-decoded APK checked,
testkey v1+v2+v3 true / v4 false. Not device tested.

## Fix80 v0.9.30 — verifier minor (touch targets)
- Segment buttons `dr_seg_grid`/`dr_seg_robot` 44×40 → 48×48dp
  (track 48→56dp high, icon padding 10dp).
- Accent swatches 36×44 → 48×48dp both, wrapped 4+3 rows (8dp gaps)
  so they fit narrow screens without scrolling/clipping.
- Appearance back 42×48 → 48×48dp.
- Audit of changed screens (activity_tab, appearance, settings,
  permissions, rate sheet/row, app tile, app list): `DrSegment`
  style minHeight 42→48dp (theme/grid/animation/shadow/haptic
  segments), permission grant buttons explicit min 48×48dp,
  appearance/settings switches minHeight 48dp. Chips, dock nav,
  header/filter, settings rows, rate rows already ≥48dp.
  XML-only, no smali change. Not device tested.

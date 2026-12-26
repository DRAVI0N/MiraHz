# Fix221 v0.9.171 — Diagnostics redesign + Permissions vector tiles

Base: Fix220 v0.9.170. Smali + XML only (Apktool M / MT Manager friendly).

## Icons
- 24dp Android vector drawables, Material Symbols Rounded style, theme tint
  (`?attr/colorOnBackground` + runtime colorFilter): back, refresh, copy,
  export, delete, search, filter, pause, play, success, info, warning, error.
- Permissions tiles: accessibility, usage, tune, wifi, terminal, shield,
  notifications, battery — all vector, sage circle tile, colorPrimary tint.

## Layout
- Header: slim rounded pill (dr_dock_bg), back icon + logo + Diagnostics,
  no subtitle/empty space, elevation/translationZ 0 (no dark shadow),
  status bar set to drDock colour.
- Toolbar: one row of 48dp icon buttons Refresh / Copy / Export / Delete.
  Delete red, confirmation in bottom card (showBottomDialog sheet).
- Search: rounded field (dr_search_bg) with search icon + Filter and
  Pause/Play 48dp icon buttons in the same row. Pause swaps to Play.
- Logs: small coloured level icon (success/info/warning/error), bold
  message, tag + time below, compact rows.
- Consecutive identical messages grouped as xN, tap to expand/collapse.
  Copy/Export unchanged: every entry, chronological (currentText).
- Bottom padding 96dp so last row scrolls above the dock.

## Logic
- Normal events are Info, not Warning: waiting/retry/fallback/watchdog/
  denied/could-not/overlay/raw/-> no longer force Warning/Debug.
  Warning kept for failed/stuck/not-working; Error/Fatal unchanged.
- FGS duplicate: startForMode had no guard, so Engine.sync + resume +
  Accessibility tick each issued startForegroundService and logged
  "FGS start requested" within one second. Now: already running -> return,
  start in flight (<2s) -> return, guard reset on stop/refusal.

## Rules kept
- Shizuku, refresh-rate switching, other screens untouched. All previous
  button functions kept (Refresh/Copy/Export/Clear via Delete confirm,
  Filters, Pause). Resource IDs by name lookup, no new layout IDs.
- Permissions: only icon tiles added/swapped in dravion_permissions.xml,
  no IDs/functions changed.

## Checked / built / device
- Statically checked: checker221 FAIL Fix220 (54) -> PASS Fix221 source +
  PASS re-decoded APK; smali_verify 226 files/1584 methods/0 (source +
  re-decoded); invoke 0 missing/0 access; all-options Fix220->221 PASS lost=0.
- Built: apktool rebuild OK (old app-metadata note), zipalign OK,
  testkey v1+v2+v3 true, v3.1/v4 false, 1 signer.
  aapt: com.rrs.dravion, 0.9.171, minSdk 30, targetSdk 22.
- Device: NOT tested by Muse. Phone test pending (parent signs with user key).

## Build / test steps (phone)
1. Extract source ZIP, Apktool M open folder with apktool.yml, build, sign.
2. Diagnostics: slim pill header + back, toolbar icons, delete confirm
   bottom card, search+filter+pause/play, grouped xN tap expand,
   copy/export full chronological, last row above dock.
3. Permissions: every card icon tile vector, light/dark/AMOLED tint.
4. Log: normal events Info icon, FGS start requested once per start.

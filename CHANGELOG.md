## 0.9.66 (Fix116)
- 90Hz distinct: FORCED path (h3/d.f) no longer collapses >65 to 1/1; 60 writes 60/60, 90 writes peak/min 90/90, >=120 writes 1/1 (unchanged). OnePlus path (h3/d.e) keeps its global enum and also writes actual peak/user/min Hz. AOSP/Samsung already wrote actual Hz.
- Overlay engine under Show refresh rate: Panel (default, Shizuku dumpsys SurfaceFlinger --latency 1s poll, no Choreographer), Live estimate (~ prefix, idle instead of 1Hz decay), Auto (Panel, fallback Live, shows active). Saved + backup/restore, Diagnostics raw/error log deduped, screen-on only, no SF 1034.
- Accessibility enabled-but-not-running detection: Settings pill + toast + Permissions status ask to toggle MiraHz Accessibility off/on; Usage fallback unchanged. See docs/reports/FIX116_90HZ_ACCESSIBILITY_STUCK_REPORT.md.

## 0.9.63 (Fix113)
- URGENT VerifyError crash fix: refreshFilter register count 3->4 (p0 aliased v2, Looper overwrote this). Param-alias audit fixed 4 more latent cases (showConfirm, requestShowRate, SettingsUi$13.onClick, setExtraFilter). Checker upgraded to catch param-alias writes + field-owner mismatch. See docs/reports/FIX113_VERIFYERROR_REPORT.md.

## 0.9.62 (Fix112)
- Filter/rate sheet options now apply: sheet drag disabled (was cancelling row taps), opaque sheet, dismiss-first click, sync filter refresh, list name left-aligned.

## Fix111 - All video UI issues, version 0.9.61

- Sheets opaque + single-instance guard (dismiss previous, expanded, no alpha ghost) for rate/filter/confirm/Appearance/Permissions, one shared sheet XML kept; proper compact list rows (icon left, name, rate right) with grid restore on recycle, stale-content clear, adapter reset on view switch; All-apps segment home icon (no duplicate grid icon), filter button light unless active with sort state in tooltip, clear-filter option, view toast removed, sheet padding/clipping fixed. Package com.rrs.dravion, versionCode max, testkey v1+v2+v3, no INTERNET. See docs/reports/FIX111_UI_ISSUES_REPORT.md. Not device tested yet.

## Fix110 - Header list/filter rebind + no chip flicker, version 0.9.60

- User video: list/filter taps still cycled ALL/SYSTEM/SIDELOADED chips, grid stayed 5 columns, no filter sheet, chips flickered. Trace: shipped Fix109 APK contains the new mode dispatch, so the running activity held stale pre-Fix109 listeners. Now header listeners are rebound on every onResume (bindHeaderActions), toggle applies grid columns directly to this activity + "List view"/"Grid view" toast, applyGridNow forces relayout, and the selected-chip pop in updateFilterVisuals (flicker on every header tap) is removed. Package com.rrs.dravion, versionCode max, testkey v1+v2+v3, no INTERNET. See docs/reports/FIX110_HEADER_REBIND_REPORT.md. Not device tested yet.

## Fix109 - Header options separate jobs + more filters, version 0.9.59

- Bug: list icon, grid/Android segment and filter icon all only changed the same All/System/Sideloaded filter (list+filter shared one cycle listener). Now list icon toggles Grid/List view (persisted), segment = All/System with tooltips, filter icon opens shared-sheet "Filter apps" options: All, Configured only, Auto only, 60/90/120 Hz, Sort A-Z/Z-A (persisted, combines with chips+search). Clearer selected accent states, 48dp+ targets, tooltips. Package com.rrs.dravion, versionCode max, testkey v1+v2+v3, no INTERNET. See docs/reports/FIX109_HEADER_FILTERS_REPORT.md. Not device tested yet.

## Fix108 - Subpage header shadow = Settings header, version 0.9.58

- Diagnostics/Backup/Schedules shared header now exact main header metrics: dr_dock_bg, margins 20/8/20, padding 16/14, elevation 2dp + translationZ 10dp (was missing, shadow invisible), clip settings same. No ripple; motion OFF removes shadow like main header. Package com.rrs.dravion, versionCode max, testkey v1+v2+v3, no INTERNET. See docs/reports/FIX108_HEADER_SHADOW_REPORT.md. Not device tested yet.

## Fix107 - Header logo Diagnostics/Backup/Schedules, version 0.9.57

- Shared header() now shows the round accent logo (colorPrimary circle + launcher foreground, colorOnPrimary tint) like App List/Settings on all three pages; duplicate Backup/Schedules card titles removed, descriptions kept. Permissions/Appearance audited, no duplicate. Package com.rrs.dravion, versionCode max, testkey v1+v2+v3, no INTERNET. See docs/reports/FIX107_HEADER_LOGO_REPORT.md. Not device tested yet.

## Fix106 - One sheet XML + card shadows, version 0.9.56

- All option/confirm popups (per-app rate, category, Reset values, Reset/restore confirms) use ONE shared sheet XML (dr_rate_sheet + dr_rate_option_row), rate-sheet style; unused custom_dialog.xml deleted. Diagnostics/Backup/Schedules cards get Settings-style themed shadow (respecting shadow setting/theme), no ripple. Package com.rrs.dravion, versionCode max, testkey v1+v2+v3, no INTERNET. See docs/reports/FIX106_ONE_SHEET_SHADOW_REPORT.md. Not device tested yet.

## Fix105 - New MiraHz logo, version 0.9.55

- New logo (olive gradient, bold cream M waveform glow, green leaf, bold Hz) as vector adaptive icon foreground/background/monochrome; legacy PNGs regenerated as fallback. Header leaf replaced with new logo on accent-coloured circle (follows preset/custom/Dynamic accent in-app; launcher icon fixed, no risky activity-alias switching). QS tile + monitor notification now use monochrome M logo. No feature/settings changes; package com.rrs.dravion, versionCode max, testkey v1+v2+v3, no INTERNET. See docs/reports/FIX105_LOGO_REPORT.md. Not device tested yet.

## Fix104 - Cleanup, version 0.9.54

- Moved 85 report/test MD files from source root into docs/reports/ (all FIXnn reports/device-tests, FIX20_CHANGELOG, TEST_CHECKLIST); root keeps only ARCHITECTURE, BUILD_INSTRUCTIONS, CHANGELOG, DESIGN_PLAN. References in CHANGELOG/BUILD_INSTRUCTIONS updated to docs/reports/... Removed stray build/ dir. No app code/string/manifest changes; package com.rrs.dravion, versionCode max, testkey v1+v2+v3, no INTERNET. See docs/reports/FIX104_CLEANUP_REPORT.md. Not device tested yet.

## Fix103 - MiraHz rename, version 0.9.53

- App display name Dravion -> MiraHz everywhere user-visible: launcher/App info/QS tile (app_name, all locales), header title, Accessibility label "MiraHz Accessibility", notification title/channel name, toasts and Shizuku/Permissions guidance, backup/log export filenames (mirahz-backup.json, mirahz-log.txt). Backup validation accepts both new app:"MiraHz" and legacy app:"Dravion" so old backups still restore (old builds cannot restore new backups). Package com.rrs.dravion, class/component names, pref keys, theme names, log tags and channel ID unchanged so settings/permissions/Accessibility state survive. versionCode stays max, testkey v1+v2+v3, no INTERNET. See docs/reports/FIX103_MIRAHZ_RENAME_REPORT.md. Not device tested yet.

## Fix102 - Diagnostics/Backup/Schedules split + crash fix, version 0.9.52

- Settings Backup/Schedules/Diagnostics rows all opened one page showing every card; now each opens only its own page via dr_page_mode: Diagnostics (info + Refresh/Clear + event log with Copy log and Export log SAF txt), Backup and restore (title fixed, only backup card), Schedules and power saver (only schedule/power rules). Card shadow fixed (4dp elevation, clip off). Empty log copy/export toasts, no file. Buttons 48dp. URGENT: Fix101 NoSuchMethodError String.equalsIgnoreCase(Object) in DravionRefreshMethod (2 sites) corrected to (String); whole-tree grep zero wrong, other String descriptors audited valid. See docs/reports/FIX102_DIAGNOSTICS_BACKUP_SPLIT_REPORT.md. Not device tested yet.

## Fix101 - Auto detects phone refresh method, version 0.9.51

- Refresh method AUTO now maps deterministically by manufacturer/brand (no live probe, no write on first open): OPPO/OnePlus/Realme/OPlus/ColorOS -> Forced (user-verified), Samsung -> Samsung implementation, Vivo/iQOO -> Forced (assumption), Xiaomi/Redmi/Poco/Motorola/Nothing/Google/Pixel -> AOSP, unknown brands keep existing AUTO detection. Explicit AOSP/Forced unchanged; saved/backup value stays AUTO. Settings shows Auto (Forced on ColorOS) / Auto (Samsung) / Auto (AOSP), picker Auto (detects phone), Diagnostics REFRESH METHOD and log show effective method. Also: Settings Display Home screen row removed (search/divider cleaned, other Display rows kept); vibrations default OFF on first install (saved choice preserved, backup absent keeps current). First-install defaults: theme System, AMOLED off, Dynamic colours ON, animations/effects ON, ripple ON, shadows Glow, animation Medium, vibrations OFF; saved choices preserved. See docs/reports/FIX101_AUTO_COLOROS_FORCED_REPORT.md. Not device tested yet.

## Fix100 - Engine selector Usage/Accessibility only, version 0.9.50

- Removed Shizuku as a selectable engine option: selector cycles only Usage Access <-> Accessibility. Saved legacy `shizuku` migrates to `usage` (preference write-back, label, diagnostics); old backups with `shizuku` restore as `usage` and export writes `usage`. Shizuku permission remains required as the rate writer for both engines; labels/help/toasts say so. Switching to Usage without Usage Access or Accessibility without the service on does not switch - toast guides to Permissions/settings, pending switch applies only once ready. First-run Permissions: Usage/Accessibility each optional, at least one detection permission plus Shizuku writer required; Continue blocked (dimmed, clickable) stays on Permissions with a clear toast if neither; existing ready users not trapped. Detection/fallback/no-su preserved. See docs/reports/FIX100_ENGINE_USAGE_ACCESSIBILITY_REPORT.md. Not device tested yet.

## Fix99 - Remove trial/root/license leftovers, version 0.9.49

- Removed legacy trial cleanup (expiredDate/freeTrialShown), dead Permissions purchase/root-grant click chain (k3/e, k3/h, k3/g incl. su pm-grant commands, no callers), RootBeer root detection (n3/a, n3/b, o3/a, RootBeerNative, libtoolChecker.so) and the rooted `su -c dumpsys display` probe in display-mode detection (h3/c now keeps Display API modes + device database fallback; non-rooted behaviour unchanged). No active trial/billing existed. Font OFL texts kept because JetBrains Mono/Space Grotesk are bundled and used and OFL requires the notice to accompany the fonts; they are not a licence check. Shizuku/Usage/Accessibility untouched. See docs/reports/FIX99_REMOVE_TRIAL_ROOT_LICENSE_REPORT.md. Not device tested yet.

## Fix98 - Remove Access tab, version 0.9.48

- Navigation dock now has 3 tabs only: App List, Categories, Settings. The Access tab was removed because Permissions is already in Settings (Engine > Permissions row). Permissions page itself is unchanged and still opens from the Settings row and from first-run setup when permissions are not ready; internal page indices (0/1/2/3), back handling and search are unchanged. Settings dock pill stays highlighted while the Permissions page is open. See docs/reports/FIX98_REMOVE_ACCESS_TAB_REPORT.md. Not device tested yet.

## Fix97 - Settings reorder, version 0.9.47

- Settings page reordered into labelled groups: ENGINE (Active Engine, Refresh method, Permissions), AUTOMATION (Schedules and power saver, Battery & refresh, Battery limit, Battery threshold), DISPLAY (Appearance, Home screen, Show refresh rate, Overlay size, Use accent colour, Overlay colour), DATA AND ABOUT (Backup and restore, Diagnostics, Reset values, version footer). Every option/ID/pref/listener preserved, no duplicates; search now filters each row by its own keywords and shows a card/section label only when a row inside matches; Refresh method/Battery threshold rows explicit 48dp. See docs/reports/FIX97_SETTINGS_REORDER_REPORT.md. Not device tested yet.

## Fix96 - Overlay accent switch, version 0.9.46

- Settings > Automation: "Use accent colour" switch between Overlay size and Overlay colour. ON: overlay + preview use live accent primary (presets/custom/Dynamic, themed wrapper in service, theme key includes switch) and the colour slider is greyed out and inert (disabled, desaturated, 35% alpha, unfocusable, hidden from accessibility). OFF: slider restored, previous hue untouched. Persisted dr_overlay_accent (default off), backup/restore Boolean-validated, old backups keep current state. Searchable, 48dp. See docs/reports/FIX96_OVERLAY_ACCENT_SWITCH_REPORT.md. Not device tested yet.

## Fix95 - Pill sliders, version 0.9.45

Round 2: verifier FAIL - thumb intrinsic size was 64dp, not 48dp (shadow oval size 48dp plus layer insets). Shadow size 48dp -> 32dp in both pressed and default states; intrinsic thumb now 48x48dp. See docs/reports/FIX95_PILL_SLIDERS_REPORT.md round 2. Not device tested yet.

- User reference: thick rounded pill track, gradient filled portion, large white circular thumb with soft halo/shadow (inspiration only, drawables from scratch). Settings overlay size slider fill is an accent gradient (colorPrimaryVariant -> colorPrimary, follows accent/custom/Dynamic/Light/Dark/AMOLED/System); overlay colour slider fill is a red -> green -> blue hue gradient; unfilled pill is drCardInner/drRim; 48dp white halo thumb (pressed halo grows), splitTrack off, 56dp touch height, tints removed so they cannot wash out thumb/fill. Values/mapping/live preview/persist/backup unchanged. Custom colour picker hue/saturation/brightness sliders get the same thumb (padding 40dp -> 28dp keeps total bar height). See docs/reports/FIX95_PILL_SLIDERS_REPORT.md. Not device tested yet.

## Fix94 - Overlay size + colour sliders, version 0.9.44

- Settings > Automation under Show refresh rate: Overlay size slider 8-32sp (default 12) and Overlay colour slider (far left = Theme, then hue 0-359), live "120 Hz" preview in the bundled font, 48dp sliders, searchable. Overlay applies live within one 250ms tick (theme key includes size+hue); hue saturation/value adapt to light/dark, shadow auto by luminance; transparent label/drag/theme fallback unchanged. Persisted dr_overlay_text_sp/dr_overlay_hue, backup/restore validated (8..32 / -1..359), old backups keep current values. See docs/reports/FIX94_OVERLAY_SIZE_COLOR_REPORT.md. Not device tested yet.

## Fix93 - Overlay font + clear background, version 0.9.43

- User font bundled assets/dravion_bold.ttf for the Hz overlay (try/catch, default typeface fallback); overlay background colour and rim removed - transparent label, theme text colour (colorOnSurface, live Light/Dark/AMOLED/System/accent/custom/Dynamic) with soft opposite shadow for readability. Drag/position/backup/toggle unchanged. Developer Options data: SF transact 1034 denied to shell on ColorOS (his log), no AOSP settings key, cmd display is policy only, OEM show_refresh_rate key unverifiable on ColorOS (not used - could falsely succeed); dumpsys-display render-rate probe widened (activeRenderFrameRate/mRenderFrameRate/mRefreshRate added, priority + freshness + exactly-60-only rules kept). Honest limit: no app source may equal the system SF overlay if ColorOS exposes only >=60. See docs/reports/FIX93_OVERLAY_FONT_CLEAR_REPORT.md. Not device tested yet.

## Fix92 - Overlay below-60 Hz, theme, drag, version 0.9.42

Round 2: verifier FAIL - (1) fresh below-60 dumpsys value overrode real 90/120 samples for up to 8s; now only exactly-60 may be replaced, >60 clears/discards dumpsys. (2) Saved drag position only applied in onCreate; tick now reapplies saved permille when it or screen size changes (rotation/backup-restore while running), before clamping. See docs/reports/FIX92_OVERLAY_THEME_DRAG_REPORT.md round 2. Not device tested yet.

- User: minimum now 60 Hz, overlay should follow theme and be movable. Cause of 60 floor: frame callbacks are a content vote holding render rate at 60 and burst averaging dilutes the first idle interval. Fix: 2.2-2.45s callback-free rest, first-interval (>=20ms) low-rate wins, longest-interval with jank guard, 1.6s idle timeout, decay to 1 Hz, plus throttled Shizuku-only read-only dumpsys-display render-rate probe while shown <=60 Hz (fresh below-60 wins). Honest limit: no app source may equal the system SurfaceFlinger overlay if ColorOS exposes only >=60. Overlay pill now themed (drCard/colorOnSurface/accent stroke, same overlay order, live update on theme/accent/custom/Dynamic change) and draggable (>=48dp label only, 12dp tap threshold, clamped, permille position persisted + backup/restore validated 0..1000). See docs/reports/FIX92_OVERLAY_THEME_DRAG_REPORT.md. Not device tested yet.

## Fix91 - Actual Hz overlay, version 0.9.41

Round 2: verifier FAIL - sampling duty was ~80% (400ms burst restarted by the 500ms ticker after only ~100ms rest), which could keep the LTPO panel awake. Burst shortened to ~250ms/40 intervals; finish, timeout, and sampling failure now schedule nextSampleWall = now + 700ms and the 250ms ticker starts the next burst only when due, giving a real 700-950ms rest with no frame callback posted (active duty <= ~26%). Idle timeout is >700ms with 4x snapped decay (120 -> 30 -> 10 -> 1 in about three cycles), single-interval low-rate samples count, EMA is 0.35 old + 0.65 new. See docs/reports/FIX91_ACTUAL_HZ_OVERLAY_REPORT.md round 2. Not device tested yet.

- User video: Dravion overlay 120 -> 90 Hz while system overlay showed 1 Hz. Cause: Display.getRefreshRate() returns the display MODE rate (90/120 on this phone), not the LTPO panel's momentary rate, which drops to 1 Hz when static. Fix: overlay measures real Choreographer frame intervals in short Choreographer bursts (round 2 timing above), EMA-smoothed, snapped to common rates (1/10/24/30/48/60/72/90/120/144/165), and decays toward 1 Hz when frames stop instead of holding a stale high value. Toggle/permission/OFF/persist/backup unchanged. See docs/reports/FIX91_ACTUAL_HZ_OVERLAY_REPORT.md. Not device tested yet.

## Fix90 - Show refresh rate own-overlay fallback, version 0.9.40

Round 2: verifier FAIL - denied SurfaceFlinger query (rc=0, Parcel(Error "Operation not permitted")) was treated as success, read as OFF, and persisted OFF over a saved ON choice. showRateSuccess now rejects Parcel(Error / Operation not permitted for write and query; denied query restores the persisted overlay (or persists nothing), denied ON write falls back to Dravion overlay, and the no-overlay-permission path no longer persists OFF. See docs/reports/FIX90_SHOWRATE_OVERLAY_REPORT.md round 2. Not device tested yet.

- User log: SurfaceFlinger transact 1034 write+query both returned Operation not permitted (ColorOS denies shell), so Fix89 toggle could never turn on. Toggle still tries SurfaceFlinger first via Shizuku only (no su); on denial it falls back to Dravion's own overlay service (SYSTEM_ALERT_WINDOW, small top-left non-touchable Hz label, actual display refresh rate, 500ms text-change-only updates, sticky + engine-sync restore from persisted choice). No overlay permission: opens display-over-other-apps settings, switch reverts with guidance toast. OFF stops own overlay and ignores SF denial. Persist/backup dr_show_refresh_rate unchanged. See docs/reports/FIX90_SHOWRATE_OVERLAY_REPORT.md. Not device tested yet.

## Fix89 - Night-mode warning guard + Show refresh rate toggle, version 0.9.39

- User log: Accessibility holding/apply/restore/dedupe all rc=0, but every activity logged caught NoSuchMethodError for UiModeManager.getApplicationNightMode (absent on this ColorOS SDK 37 ROM) three times with stack traces. Fix: one cached reflection probe for get+setApplicationNightMode in DravionUi; sync/applyBeforeCreate skip silently when unavailable, catch marks unavailable without logging, other failures still log. Themes unchanged: System via getNightMode, forceNightConfig and Dark/Light/Dynamic/AMOLED/Accent overlays untouched; API-present devices keep the same only-set-when-changed sync. Also Settings > Automation: Show refresh rate overlay toggle like Developer Options (AOSP SurfaceFlinger transact 1034 via Shizuku-authorized shell only, no su fallback; async query reads actual state, write verified by query, failure reverts switch with exact rc/out/err toast; choice persisted dr_show_refresh_rate and included in backup/restore). See docs/reports/FIX89_NIGHTMODE_SHOWRATE_REPORT.md. Not device tested yet.

## Fix88 - Accessibility label, version 0.9.38

- User screenshot: Downloaded apps first item read "Accessibility (optional)" and he could not find Dravion. The Fix87 manifest service was present (BIND_ACCESSIBILITY_SERVICE, exported, android.accessibilityservice meta-data -> @xml/dr_accessibility_service) but its label string was generic. Renamed dr_accessibility_title to "Dravion Accessibility" (system list + Permissions card share the string, so both match), engine guidance toast now uses the exact name. No logic/manifest/smali change; enabled state is keyed by component, not label. See docs/reports/FIX88_ACCESSIBILITY_LABEL_REPORT.md. Not device tested yet.

## Fix87 - Accessibility optional engine, version 0.9.37

Round 2: verifier FAIL - Accessibility dispatch was gated only on the selected preference, not Shizuku authorization, so revoked Shizuku meant unauthorised su-fallback writes and possible double dispatch with polling. Dispatch and battery submits now require detectorMode() == "accessibility" (selected + running + Shizuku authorized), disconnect restore requires authorized Shizuku, the 30s periodic tick re-syncs the engine (stops/starts polling FGS + notification as Shizuku/engine state changes), ForegroundDetectorService recomputes detectorMode at start and stops unless "usage", and UsagePoller rechecks detectorMode every poll and stops when no longer "usage". See docs/reports/FIX87_ACCESSIBILITY_ENGINE_REPORT.md round 2. Not device tested yet.

- User approved Accessibility as an optional, default-OFF engine (supersedes the earlier no-Accessibility rule for this opt-in only). New DravionAccessibilityService: window state/content events only, canRetrieveWindowContent=false (no screen text reading), foreground pkg/class dispatched through the same decision logic (per-app/category, schedule/power override via 30s check, battery limit transition-only, QS tile mode block, popup hold, restore-originals). Shizuku still writes rates. While active, UsageStats polling stops and the monitor notification is removed; if Accessibility is disabled/killed/not connected, detector falls back to polling (Usage Access + Shizuku) or stops as before. Settings engine cycle Shizuku -> Usage Access -> Accessibility (skips not-ready engines), Permissions Accessibility card with reboot/ColorOS guidance, backup engine validation includes accessibility, Diagnostics shows accessibility on/off + running. Polling pipeline untouched. See docs/reports/FIX87_ACCESSIBILITY_ENGINE_REPORT.md. Not device tested yet.

## Fix86 - Backup VerifyError fix, version 0.9.36

- Device log proved why backup still failed: ART rejected the whole DravionBackup class - integral() merged wide register v0 Long (Low Half) with Integer at :bad (long in v0/v1, cmp-long overwrote high half v1), so backup/restore never loaded. Fix: dedicated registers in integral() only (.locals 5; v0 int, v1/v2 long, v3/v4 const-wide bounds), logic unchanged. tools/smali_verify_check.py upgraded with wide/non-wide branch-join merge check (catch-handler dead-wide and const-wide patterns in device-proven classes not flagged): old Fix85 source fails with exactly that 1 issue in the whole Dravion tree, Fix86 passes 0. Backup format/restore-all/dedupe untouched. See docs/reports/FIX86_BACKUP_VERIFYERROR_REPORT.md. Not device tested yet.

## Fix85 - Restore dedupe, version 0.9.35

Round 2: verifier found only negative shell results cleared the restored flag and main-thread async run() always returned 0; any nonzero result now clears it, main-thread restoration runs as a sequenced task on the ShizukuShell executor that clears the flag on failure, off-main runs synchronously via runNow.

- Phone LogFox screenshot: original-refresh restoration (5 Shizuku shell commands) submitted repeatedly for unconfigured foreground apps. Root cause: restoreOriginal() had no state, and the battery receiver cleared poller dedupe on every BATTERY_CHANGED broadcast. Fix: restored flag in h3/d (set on submit/verified-in-place, cleared by every rate apply and on submission failure), restore commands filtered by current settings value (absent-original deletes and already-correct puts skipped; all-no-op submits nothing), battery apply/clear only on state transitions, identical diagnostics event-log records deduped. First restore after start/reboot still runs; configured apply, popup hold, screen off/on, battery/schedule/power recovery preserved. See docs/reports/FIX85_RESTORE_DEDUPE_REPORT.md. Not device tested yet.

## Fix84 - Restore all preferences, version 0.9.34

- Audit of export vs restore key sets: schedule/power rules (dravion_rules: sched_on/start/end/hz, power_on/hz/thresh) and active engine (dr_active_engine, validated shizuku|usage) were never backed up; both now export/restore inside JSON v1 (old files restore with rules/engine kept, old builds ignore the new rules section). Stale-key bug fixed: a present appearance/settings section now removes known keys absent from the file (engine excluded for old backups), so restore truly replaces instead of merging. Summary counts rule settings. Commit checks, strict types, unknown-key ignore, invalid-file rejection unchanged. Round 2: verifier found dr_active_engine validation unreachable (after dr_accent_custom return); moved before it so only shizuku|usage passes. See docs/reports/FIX84_RESTORE_ALL_PREFS_REPORT.md. Not device tested yet.

## Fix83 - Empty backup file fix, version 0.9.33

- Phone screenshot Fix82: dravion-backup.json completely empty. Root cause: SAF picker creates the empty file first, then the old writeTo made one openOutputStream(uri,"wt") attempt; any provider/mode/write failure (or export failure) left the 0-byte file with only a generic toast. Fix: JSON captured+validated before the picker launches (no file created on export failure, pending JSON survives recreate), write tries "wt" -> "w" -> default mode, reads the file back and verifies exact match, toast/log show byte count + per-app/category/appearance counts or the exact exception. Backup JSON v1 format unchanged (per-app, categories, appearance, settings), invalid restore still rejected unchanged. See docs/reports/FIX83_BACKUP_EMPTY_REPORT.md. Not device tested yet.

## Fix82 - VerifyError private invoke fix, version 0.9.32

- Device log proved the Diagnostics/Backup/Restore crash: DiagnosticsActivity called its own private helper methods with invoke-virtual, ART verifier rejected the whole class at load (Fix72-Fix81). All 116 such calls changed to invoke-direct; whole-tree audit (52,914 invokes, library included) found no other access-flag invoke problem, field-access audit clean. tools/invoke_target_check.py upgraded to audit invoke kind vs access flags on every bundled-target invoke in the whole smali tree (fails Fix81 with exactly 116, passes Fix82 and re-decoded APK with 0). Behaviour/backup format/settings unchanged. See docs/reports/FIX82_VERIFYERROR_PRIVATE_REPORT.md. Not device tested yet.

## Fix81 - Diagnostics/Backup crash hardening, version 0.9.31

- Phone test Fix80: Diagnostics crashed, Backup closed the app, restore-text failed (all on the Diagnostics page, which built its whole UI in code with no guards and used recreate() for Refresh/Clear/restore). Each section now builds in isolation (error card with exact exception instead of closing), Refresh/Clear/cycle/restore rebuild in place, all callbacks guarded with toast+log, SAF picker type fallback + persistable grant, pending restore survives recreate, backup close-failure/BOM handling fixed. Backup JSON v1 format unchanged; invalid files still rejected unchanged. See docs/reports/FIX81_DIAGNOSTICS_BACKUP_CRASH_REPORT.md. Not device tested yet.

## Fix80 - Redesign final touch targets, version 0.9.30

- Verifier minor: segment buttons (grid/system) 48x48dp, accent swatches 48x48dp wrapped 4+3, Appearance back 48x48dp; DrSegment minHeight 48dp, permission buttons + switches min 48dp. XML only. Includes Fix77-79 redesign (nav/app list, picker/permissions, settings/appearance). Not device tested yet.

## Fix75 - Verifier fixes, version 0.9.26

- HIGH backup own-file rejected: export only whitelisted appearance keys with valid types (engine dr_active_engine, perm/notification flags, legacy dr_frosted never exported), sanitised rates/settings; restore ignores unknown dr_* keys safely and never writes them, so old backups restore and engine choice is truly excluded.
- MEDIUM: settings validated (batteryEnabled bool, batteryLevel 0-100, refresh method AUTO/AOSP/FORCED; real overrideRefreshMode key exported, legacy dr_refresh_method alias accepted); missing sections preserved consistently (present empty still clears, present non-object rejected); commit() results checked with honest partial-failure message; export failure no longer writes {} as success.
- LOW: Diagnostics category-off sentinel shows Category off/Auto not 2147483647Hz (info + log); battery recovered preserves requested Hz; strict integral/version validation (no float/huge/string coercion); schedule/power status refreshes on switch change and resume; settings search dividers also fixed for battery card; event log methods synchronized.
- Final feature build before deobfuscation/redesign. See docs/reports/FIX75_VERIFIER_FIXES_REPORT.md. Not device tested yet.

## Fix74 - Stage3 Schedules + Power saver, version 0.9.25

- Time schedule (default OFF, 22:00-07:00, 60Hz) + power saver rule (default OFF, system saver or battery <=20%, 60Hz) with switches/tap-to-cycle values on Diagnostics page, Settings row. Precedence: battery limit > power > schedule > per-app/category > Auto; poller detects override start/end, clears dedupe, logs, restores per-app/originals after. Screen-off applies on wake, reboot via boot service. See docs/reports/FIX74_SCHEDULES_POWER_REPORT.md. Not device tested yet.

## Fix73 - Stage3 Backup/restore, version 0.9.24

- Backup/restore via SAF create/open document (Settings row + Diagnostics buttons): versioned JSON v1 with all per-app + category rates, appearance dr_* and battery/refresh-method settings; engine/originals excluded. Restore validates whole file (app/version/types/ranges/keys, 1MB cap) before writing, confirm dialog with counts, bad file rejected unchanged. No internet/storage permission. See docs/reports/FIX73_BACKUP_REPORT.md. Not device tested yet.

## Fix72 - Stage3 Diagnostics + event log, version 0.9.23

- Diagnostics page from Settings (floating header/cards): foreground app, requested Hz, actual display Hz, engine/detector, last change, last error. Local capped event log (~24k chars, truncate oldest) with view/clear; hooks on per-app/category apply, auto/restore, battery-limit state change, diag errors. No rate/behaviour change, settings preserved, no INTERNET/accessibility. See docs/reports/FIX72_DIAGNOSTICS_REPORT.md. Not device tested yet.

## Fix71 - Stage2 bug audit, version 0.9.22

- Fixed: ForegroundDetectorService.onDestroy lateinit crash if prefs/listener null after early onCreate failure (restore order unchanged). Battery/log: removed per-event Log.d string building in UsagePoller.poll (1s poll duplicates). Audited restore/popup Hz/screen off-on/reboot/lost Shizuku+permissions/polling; deferred list with reasons in docs/reports/FIX71_STAGE2_BUGAUDIT_REPORT.md. Not device tested yet.

## Fix70 - Stage0-1 checkpoint, version 0.9.21

- Stage0 ARCHITECTURE.md (screens/services/engines/prefs/manifest/data flow + existing bugs before changes). Stage1 9 UI items verified present in Fix69; gaps fixed only: dock translationZ 48->10dp (muddy shadow above dock, soft like header), Category Detail root background colorBackground -> drWindow (seamless status/page). No smali/refresh/Shizuku change. See docs/reports/FIX70_STAGE01_REPORT.md. Not device tested yet.

## Fix69 - Floating header, version 0.9.20

- Header now floating rounded panel matching dock (dr_dock_bg drDock 36dp radius, 20dp side margins, 8dp gap below status bar, wrap height, elevation 2dp). Grey band root cause was Fix68 translationZ 48dp outline shadow; now 10dp. Pager top synced to header height + 20dp so viewport starts below panel, tiles never over header/status. Status seamless: page backgrounds drWindow, contrast scrim disabled in onContent, icon flags unchanged. Pale category-icon container removed (tint only). See docs/reports/FIX69_FLOATING_HEADER_REPORT.md. Not device tested yet.

## Fix68 - Grid clip/shadows/dock fade/blank list, version 0.9.19

- Tiles over chips/search: header/dock were earlier zero-elevation siblings; elevated tiles (elevation+translationZ) painted over them and clipChildren cannot lower child Z. Header/dock now last children, translationZ 48dp, opaque header masks grid at chips bottom; applyPage re-posts margin sync to measured header height (stale small margin after page switch). Dark/AMOLED grid tiles elevation 0 (no diamond/blob overlap, surface separation); Light tile shadow capped 2/3/4dp, grid spacing 12dp. Bottom margin 102->88dp, fading edge 32->16dp short clean, last row fully above dock. Spinner always shown until load completes (sHasLoaded gate caused blank list after Appearance recreate). See docs/reports/FIX68_GRID_CLIP_SHADOWS_REPORT.md. Not device tested yet.

## Fix67 - Dark mode shadows, version 0.9.18

- Dark App List pale halo: outline shadow color was raw accent primary (pale in dark palettes) at light-mode glow elevation. New DravionMotion.shadowColor/themedElevationDp: Light full accent glow unchanged; Dark accent darkened 22/32/45% by Subtle/Strong/Glow with elevation x3/5; AMOLED 12/18% near-black, elevation /3, separation by surface contrast. Applied in applyOne (tiles/cards/rows/dock/search/sheets/chips) + applyPillElevation (segments); only two shadow sites in app code. Motion OFF now also clears stale elevation. Scroll-under fix: pager/settings/permissions viewport ends above dock (88dp bottom margin), clipChildren=true on root/header/pager/pages/grids/lists/scrollviews (clipToPadding=false keeps shadow room in padding), grid/list bottom padding 120->24dp, top 12dp; tiles/shadows no longer draw over search header or around dock, fading edge softens cut. See docs/reports/FIX67_DARK_SHADOWS_REPORT.md. Not device tested yet.

## Fix66 - System theme follows phone, version 0.9.17

- System theme showed light on a dark phone: effectiveDark read the app-process config (stale MODE_NIGHT_NO from previous Light choice + forced uiMode), applyOverlays applied no overlay for System, and the UiModeManager reset happened after forcing config.
- effectiveDark system branch now reads UiModeManager.getNightMode (YES=dark, NO=light, AUTO/CUSTOM fall back to system uiMode); System applies Dark/Light overlay explicitly; new syncApplicationNightMode runs before wrapContext/applyBeforeCreate force any config; isNight = effectiveDark for status/nav icons. AMOLED + DynamicDark + AccentDark now activate in system-dark; manual Dark/Light still force; live phone toggle recreates and follows.
- DravionUi.smali only. See docs/reports/FIX66_SYSTEM_THEME_REPORT.md. Not device tested yet.

## Fix65 - Same sheet XML + Dark/AMOLED + segments + bug hunt, version 0.9.16

- Both rate sheets now inflate ONE shared layout dr_rate_sheet.xml (0x7f0c0099) + dr_rate_option_row.xml via DravionRateSheet helper; old sheet_config.xml deleted. Exactly same title/cards/check/Cancel/spacing; options/values/save/cancel unchanged.
- Dark/AMOLED root fix: overlays re-applied after super.onCreate in all 5 activities (AppCompat delegate was overriding), new DynamicDark overlay so manual Dark wins over Dynamic light palette, UiModeManager system value 3->0, AMOLED sage/status fixes, theme diagnostics log.
- Segmented pills: track theme-matched drSage, unselected transparent (no white container), selected accent + shadow + ripple/haptic respecting effects; chips/view-toggle fixed too.
- Probable-bug hunt: 28 bugs listed 1 by 1 in docs/reports/FIX65_SAME_SHEET_XML_REPORT.md; safe ones fixed (engine toggle really switches, monitor gated on authorised engine, -1 Auto sentinel, empty rate-list crash guards, QS tile null/lock guards, battery-recovery re-apply, header ripple/shadow, ripple/motion OFF respected, settings search empty state/dividers, TalkBack labels, tappable Dynamic/Battery rows, allowBackup false, dead intent filters removed); risky engine/behaviour items deferred with reasons in report.
- Checkers clean edited; build/signing/badging/re-decode in output/fix65_build.log. Not device tested yet.

## Fix64 - Category Refresh sheet UI unify, version 0.9.15

- Social/category Refresh mode sheet now matches per-app picker: bold title, rounded option cards 56dp label-left small filled/hollow check right (new dr_radio_check), Cancel row (dismiss only), ripple/haptic via applyDialog, scroll/clip/shadow room kept. Options/order/values/checked/save logic untouched. Dark/AMOLED fix: forced Dark/Light + AccentDark overlays by saved theme, overlay order Dark/Light -> Dynamic -> AMOLED -> Accent/AccentDark (round2) (AppCompat delegate stayed follow-system, setDefaultNightMode shrunk out); sheet dismiss window animation zeroed before recreate (ghost). See docs/reports/FIX64_SHEET_UI_UNIFY_REPORT.md. Not device tested yet.

## Fix63 - Settings/Appearance layout & clipping, version 0.9.14

- Removed 32dp vertical fading edge from Appearance/Settings/Permissions ScrollViews (Fix62): it faded card tops/text translucent at viewport top — colour card obscured. Clip/padding kept.
- Header/search/labels aligned to card edges; card spacing standardized 16dp; accent palette row full-width centered; Appearance top padding 20dp.
- Layout XML + version only. No logic/Shizuku/permissions/colors/navigation/preference changes. See docs/reports/FIX63_SETTINGS_LAYOUT_REPORT.md. Not device tested yet.

## Fix61 - Rate picker still blank + rounded smaller cards, version 0.9.12

- Fix60 ScrollView removal did NOT fix blank picker on device. Likely cause: DravionMotion clipToOutline(true) on background-less RadioButtons (empty outline) clipped rows invisible. Motion now clips only with background. Picker rebuilt explicit LinearLayout rows 56dp, bg, label left/check right, fallback Auto/60/90/120, min height, added before show.
- Cards rounded & a bit smaller: side padding 0->16dp, card radius 0->24dp, internal padding 24->20dp, category rows same. Grids 12dp, dock/search unchanged. See docs/reports/FIX61_RATEPICKER_BLANK_REPORT.md. Not device tested yet.

## Fix60 - Full-bleed sections + rate picker blank fix, version 0.9.11

- Side padding removed: dr_content_pad 28->0dp, large cards/sections full-bleed square-sided (new dr_card_full_bg) in Settings/Permissions/Appearance, internal padding 24dp, search/header/dock keep margin, category rows full-bleed, grids 12dp sides. No clipped side shadow; soft bottom shadow only.
- App List rate picker blank (title+Cancel only): removed wrap-content ScrollView wrapper that measured options to zero height, explicit colorOnBackground text, visible/alpha/min-height rows. See docs/reports/FIX60_FULLBLEED_SHADOW_REPORT.md. Not device tested yet.

## Fix59 - Transition ghosting/overlap decisive fix, version 0.9.10

- Activity transitions: alpha crossfade (both windows translucent = overlapping text) replaced with opaque slide + hold, durations by intensity; master OFF instant. New dr_low_back_in/out.
- Page entrance alpha/scale removed (instant tab switch, reset only); dock pop scale-only, no alpha dip; sheet stagger reset-only.
- Pager GONE instead of INVISIBLE under Permissions/Settings.
- Checkers clean edited + re-decoded. See docs/reports/FIX59_TRANSITION_GHOSTING_REPORT.md. Not device tested yet.

## Fix58 - Reset values + performance, version 0.9.9

- Reset values back: Settings row (searchable) -> choose Applications/Categories -> confirm (original strings/semantics: clear user_preferences or categories_preferences only) -> toast + recreate. Settings/permissions/appearance untouched.
- Performance: DravionUi.resId() HashMap cache for id()/drawableId() (installTouch/retint/bind hot paths); b3/a row-click listener single shared instance.
- Audit: stale ripple/dim comments fixed; risky items deferred in report. Checkers clean edited + re-decoded. See docs/reports/FIX58_RESET_PERF_REPORT.md. Not device tested yet.

## Fix57 - RadioButton-only ripple fall-through, version 0.9.8

- Verifier defect Fix56: CompoundButton fall-through gave plain Switch/CheckBox/Toggle accent RippleDrawable foreground + clipToOutline (CompoundButton extends Button, reached ripple_ok). Fix57: only RadioButton falls through after installTouch; other CompoundButtons goto done (Touch/haptic only, old behavior). Radio rows keep bounded ripple. One branch in DravionMotion.smali + version. Checkers clean edited + re-decoded. See docs/reports/FIX57_SWITCH_RIPPLE_REPORT.md. Not device tested yet.

## Fix56 - Sheet inverted/double + padding/shadow + row click effects, version 0.9.7

- Refresh mode sheet: single surface (removed inner dr_bottom_sheet_bg + 10dp inset), radio rows label-left/radio-right (was button-left + text viewEnd), dim 0.32->0.25. Large _card elevation capped 2/3/4dp, content padding 24->28dp (Settings/Permissions/Appearance/category/Categories). Row click effects: ripple alpha 45%, MOVE release only >48px, hotspot, scale 0.97/110ms, light haptic KEYBOARD_TAP; radio rows get ripple. See docs/reports/FIX56_SHEET_PADDING_REPORT.md. Not device tested yet.

## Fix55 - Category row popup + side padding/shadow, version 0.9.6

- Category detail row tap did not popup Refresh mode sheet: row root was non-clickable, relying only on AdapterView item click inside CoordinatorLayout/AppBarLayout, which stopped delivering after Fix54 Touch install. Fix: row explicitly clickable, new b3/a$c listener forwards to AdapterView.performItemClick with live getPositionForView (recycling-safe); k3/a -> m3/c sheet, FAB, tile/card paths unchanged; Touch returns false so ripple/press/haptic + pop-back on UP/CANCEL kept. Side padding/shadows: dr_content_pad 20->24dp (Settings/Permissions), category detail list 16->24, Categories 18->24, App List grid +6dp each column count, header 20->24, dock margin 16->20, settings/permissions clipChildren/clipToPadding false so shadow fades in padding, glow elevation 4/10/14 -> 4/8/10dp. Granted/Grant pill square shadow box: Button/ImageButton excluded from DravionMotion elevation shadow. Checkers clean edited + re-decoded. See docs/reports/FIX55_CATEGORY_POPUP_REPORT.md. Not device tested yet.

## Fix54 - Category card/row ripple + touch, version 0.9.5

- Verifier round 2 defect: DravionMotion.installTouch refused any view with a non-null plain tag; category card roots (b3/b) and detail rows (b3/a) store their ViewHolder there, so they got ripple foreground but no Touch listener (no pressed state/scale/vibration). Fix54: keyed tag dr_motion_touch_tag (new id 0x7f09021a, DravionUi.id lookup like dr_retint_listener); plain holder tag never read/overwritten, recycling intact, Touch instance stored as keyed value so rebinds don't stack listeners. Tiles, toggles, status bar, corners, sheets unchanged. Checker + invoke audit clean edited and re-decoded. See docs/reports/FIX54_CATEGORY_RIPPLE_REPORT.md. Not device tested yet.

## Fix53 - Tile/card/row ripple + touch, version 0.9.4

- Independent verifier double-check of Fix52 found one defect: forced leaves (applyLeaf, depth 999) still hit the ViewGroup isClickable gate in DravionMotion.applyOne, so non-clickable app tiles/category cards/detail rows got shadow only — no ripple, press scale or tap vibration. Fix53: forced leaves jump straight to ripple_ok after CompoundButton/EditText checks, bypassing container-id exclusions and the ViewGroup gate (non-forced views keep all Fix50/52 exclusions, no full-grid ripple); setClipToOutline(true) at ripple_ok so ripple stays clipped to the tapped view's rounded bounds even with shadow Off. Touch still returns false (AdapterView item click opens picker/detail), ACTION_MOVE releases (scroll never ripples), ripple/vibration/master toggles unchanged. Checker + invoke audit clean edited and re-decoded. See docs/reports/FIX53_TILE_RIPPLE_REPORT.md. Not device tested yet.

## Fix52 - Professional UX polish, version 0.9.3

- Root cause: Appearance ripple/haptic switch handlers were unreachable dead code (motion branch jumped past them), so vibrations never turned off; fixed, haptic toggle recreates, system widget haptics synced via setHapticFeedbackEnabled on every view even with master off. Full-grid ripple: framework grid/list selectors transparent/not-on-top, parent clipping restored, clipToOutline, ripple 35%, Touch releases on move (scroll never ripples). Seamless status bar/header: header plain drWindow = page, no divider stroke, status/nav bars drWindow. Corner system 24dp cards/tiles, 20 inner, 28 dialog/sheet-top, pill dock/search/chips, neutral strokes removed. Sheets opaque drCardInner, dim 0.32. Shadow elevation toned to 4/10/14dp. See docs/reports/FIX52_UX_POLISH_REPORT.md. Not device tested yet.

## Fix51 - Glow shadows, click effects fix, haptics, settings, themed bars, version 0.9.2

- Glow shadows like reference: elevation by Shadow intensity (Off 0/Subtle 6/Strong 14/Glow 22dp, dock +6), translationZ half, ambient+spot = accent, parent clipping disabled so glow diffuses. Click effects root cause: adapter tiles/rows are not clickable (AdapterView handles item click) so ripple was skipped and press-scale was Button-only; new DravionMotion$Touch listener on leaf controls sets pressed state (accent ripple 45%), press-scale 0.96, haptic on down, returns false so item/click/switch handling still fires, bounded to tapped view. Click vibrations: CLOCK_TICK/VIRTUAL_KEY/CONFIRM by strength, system settings respected, VIBRATE permission added. Appearance Effects options: Animations & effects master, Shadow intensity segmented (default Glow), Ripple effects switch (default ON), Click vibrations switch (default ON), Vibration strength Light/Medium/Strong (default Light); signature includes shadow+ripple. Status bar now matches header (drSheet), nav bar matches dock (drDock), light/dark/AMOLED + Dynamic v31 aligned. See docs/reports/FIX51_GLOW_HAPTICS_REPORT.md. Not device tested yet.

## Fix50 - Shadows not rims, ripple only on clicked button, Categories bugs, version 0.9.1

- Accent rims removed: drRim neutral hairline (#14000000 light / #1FFFFFFF night, Dynamic too), 1dp strokes; separation from stronger accent-coloured elevation shadows (8dp cards/tiles/search/sheets, 12dp dock, preset/custom/Dynamic). Ripple root cause: GridView/ListView/ViewPager/ScrollView are clickable, so DravionMotion rippled + press-scaled the whole page (text duplication on scroll) while adapter tiles got nothing. Now hard exclusions for scrollers/pager/adapter views, container id exclusions, leaf-control allowlist, new applyLeaf for app tiles/category cards/detail rows, press-scale Button/ImageButton only. Entrance/stagger translation+scale removed (alpha only), activity anims fade-only, category header 150dp glyph inside banner, sheet dim 0.25->0.15. See docs/reports/FIX50_SHADOWS_RIPPLE_REPORT.md. Not device tested yet.

## Fix49 - Colored shadows, ripples, animations + Appearance switch, version 0.9.0

- User request: colored shadows + ripple everywhere + lots of switching/transition animation, switchable in Appearance. New DravionMotion helper: Appearance 'Animations & effects' switch (dr_motion_fx, default ON, in signature, toggle recreates); OFF = Fix48 calm UI. ON: accent-colored elevation shadows (ambient+spot shadow color = resolved accent, preset/custom/dynamic) on tiles/cards/search/chips/dock/sheets/rows; accent ripple foreground + press-scale animator on every tappable (tree walk in onContent/dialogs + per-bind in tile/category adapters); incoming-only page entrance + dock pill pop on tab switch (no ghosting), chip/segment/swatch pops, sheet row stagger, real activity slide/fade/scale transitions gated by switch, all scaled by Animation Intensity (Low 160ms/Medium 270ms/High 380ms). Checker + invoke audit clean edited and re-decoded. See docs/reports/FIX49_MOTION_EFFECTS_REPORT.md. Not device tested yet.

## Fix48 - Remove Frosted Glass UI completely, version 0.8.9

- User decision: glass UI removed entirely. Appearance Frosted switch row, dr_frosted pref handling (existing true installs land on solid classic, pref ignored), ThemeOverlay.Dravion.Frosted (light+night), drGlassStroke/drGlassHi attrs, ambient background (applyAmbient/glassShade/tintAmbientBlob/dr_ambient), and sheet backdrop blur (applySheetGlass/clearSheetBlur/resetSheetBlur/DravionSheetBlurListener, no RenderEffect) all deleted. Sheets are solid themed surfaces with single dim 0.25 via new applySheetDim (incl. legacy Refresh-mode sheet). Glass layer-list drawables simplified to solid Thor surfaces with Fix47 accent rims retained; segment unselected fill solid drCardInner; signature() drops frosted. Grep proof: no frosted/glass/RenderEffect/dr_ambient in code/resources (historical reports excepted). Checker + invoke audit clean. See docs/reports/FIX48_REMOVE_GLASS_REPORT.md. Not device tested yet.

## Fix47 - Accent rims + ghosting + notification fixes, version 0.8.8

- Accent rims everywhere (user request): new drRim theme attr (accent primary at 75% alpha) stroked 1.5dp on app tiles, category cards, search bar, chips, dock, sheets/dialogs, settings/permission cards, segment bars, switch track, icon buttons, rate pills; preset + Dynamic via theme overlays, custom colour via retint (mapColor preserves alpha, retintDrawable recolours strokes, per-bind retint in tile/category adapters).
- Ghosting: ambient blobs no longer hard ellipse outlines (rectangle shapes, larger softer gradients); frosted sheets sage-tinted 76% instead of flat white, cards 54%; legacy Refresh-mode sheet now gets sheet glass/blur/dim 0.15 + retint (it never did); fixed header gets opaque dr_header_bg so Settings content no longer ghosts/clips under it; category glyph/FAB repositioned clear of header; grid cacheColorHint transparent.
- Notification tap opened old unstyled UI: DravionMainUi.install() NPE when a previous instance existed left bind() unrun. Fixed page handover; notification intent NEW_TASK|CLEAR_TOP, TabActivity singleTop.
- Monitor notification minimised (cannot be removed while FGS runs without risking ColorOS killing monitoring): new MIN-importance silent channel, no badge/vibration/lockscreen, old channel deleted.
- Checker + invoke audit clean edited and re-decoded. See docs/reports/FIX47_ACCENT_RIMS_REPORT.md. Not device tested yet.

## Fix46 - ViewPager launch crash fix, version 0.8.7

- Fix45 v0.8.6 crashed on launch: NoSuchMethodError setCurrentItem(IZ) — the bundled androidx ViewPager only defines setCurrentItem(I) (which smooth-scrolls after first layout), no (int,boolean) overload. TabActivity initial page now uses setCurrentItem(I) (instant pre-layout); DravionMainUi.setPage reflective lookup (which silently fell back to the smooth variant — part of the remaining tab ghosting) replaced with direct w(IZZI) = setCurrentItemInternal(item,false,false,0) for a truly instant switch at every Animation Intensity. New tools/invoke_target_check.py audits every Dravion invoke against the bundled class index: flagged exactly 3 missing targets on Fix45 (the crash + latent ViewPager.<init>(Context) in DravionNoSwipePager + Fragment.getActivity() in dead DravionSettingsFragment, both also fixed), 0 on Fix46 and re-decoded APK. Smali checker clean on edited/UI files, still catches Fix43 crash pattern. See docs/reports/FIX46_VIEWPAGER_CRASH_REPORT.md. Not device tested yet.

## Fix45 - Transition/ghosting overhaul, version 0.8.6

- User recording showed ghosting unchanged: pager still smooth-scrolled App List<->Categories at Medium/High and swipe-drag showed both pages; page transformer scaled pages; entrance translation offset tiles; activity slides double-imaged translucent roots. All removed: instant page switch at every Animation Intensity, new DravionNoSwipePager (dock-only navigation), transformer/entrance no-ops, activity animations duration-0. Appearance sheet flat white fixed (drSheet 85%->70%, root transparent, inner cards visible); legacy Refresh-mode sheet_config had no background (now glass sheet bg, LTR radios); frosted cards 38%->48% + dock elevation 2dp + overscroll off to stop scroll duplication; category header glyph/FAB repositioned; Granted ripple accent-tinted; TabActivity adjustResize so keyboard doesn't cover dock. Checker clean, still catches Fix43 crash pattern. See docs/reports/FIX45_TRANSITION_REPORT.md. Not device tested yet.

## Fix44 - VerifyError launch crash fix, version 0.8.5

- Fix43 v0.8.4 crashed on launch: a script replaced the animation()/grid() invokes inside applyBackTransition/gridColumns with const-string but left move-result-object behind; ART rejected DravionUi (result0 type=Undefined). Both invokes restored; all Fix43 bug fixes retained. Checker upgraded to model result-register validity (stray move-result after void/const/branch now errors): reproduces exactly the 2 crash sites on Fix43, 0 on Fix42/Fix44, still reproduces Fix28/29/30 crashes. All 26,140 move-result instructions audited: 2 invalid in Fix43, 0 in Fix44. See docs/reports/FIX44_VERIFYERROR_REPORT.md. Not device tested yet.

## Fix43 - Full bug sweep, version 0.8.4

- From user's 42s screen recording + code audit: tab ghosting fixed (pager no longer smooth-scrolls under Permissions/Settings overlays, pager invisible on overlay pages, page fade removed), Appearance/Permissions sheet height 0.80 and frosted sheet alpha 85%, sheet double-animation removed, blur applied before show at 28px, radio/Cancel accent tint fixed (was stale olive), Permissions status "Ready" instead of duplicate "Granted", category header glyph/FAB/banner fixed, classic dark/AMOLED contrast raised, grid/animation changes apply live without recreate flash, night-mode set only when changed, Low/High activity transitions de-ghosted, dock double outline removed, Active Engine pill bound, Home row fixed, Granted label restore, double bottom padding removed, accent row fits narrow screens, Dynamic+AMOLED no longer lime. Checker clean pre-build. See docs/reports/FIX43_BUG_SWEEP_REPORT.md. Not device tested yet.

## Fix42 - Real blur sheets + dim fix, version 0.8.3

- Frosted mode sheets/dialogs now get REAL backdrop blur via Android native RenderEffect.createBlurEffect (40px, API 31+ guarded, simulated fallback API 30; no library imported - BlurView AAR merging is fragile in apktool smali, Haze is Compose-only). Blur applied to host decor view while sheet open, refcounted for nested sheets, cleared on every dismiss path and on activity recreate. Covers rate picker, Appearance, Permissions, colour picker, Settings/language pickers, fallback dialog.
- Sheet dim reduced: frosted 0.15 / classic 0.25 (was 0.3125/0.32) so opening a sheet no longer suddenly drops brightness.
- Sheet surface more opaque: new drSheet attr, frosted 65% (was drCard 38% see-through), classic resolves to previous card colours; inner cards ~77% combined. Checker clean pre/post build + re-decoded APK. See docs/reports/FIX42_REAL_BLUR_REPORT.md. Not device tested yet.

## Fix41 - Glassmorphism upgrade, version 0.8.2

- Frosted Glass mode is now proper glassmorphism: surfaces down to ~38% alpha (light white / dark glass) so a much more vivid ambient gradient (accent + hue-shifted secondary blobs, saturation floor, deep saturated dark blobs, accent-sage base gradient, AMOLED black base with vivid glow) bleeds through; skinny bright glass edge (80% white light / 60% dark), 135-degree specular gradient layer on cards/tiles/dock/search/chips/sheets/dialogs; text/muted contrast retuned (computed worst-case CR primary >=7, muted >=4.9). Simulated glass only, no blur/animation. Classic mode unchanged.
- Dock selected pill bug fixed: cached dr_lime_pill_bg drawable kept previous theme olive after accent change (blue accent, olive pill); pill now built in code with DravionAccent.primary() + glass stroke in frosted, correct for preset/custom/Dynamic in both modes.
- Checker clean edited + all Dravion* + re-decoded APK. See docs/reports/FIX41_GLASSMORPHISM_REPORT.md. Not device tested yet.

## Fix40 - Remove dead legacy GitHub links, version 0.8.1

- The two legacy upstream URLs in smali/k3/e.smali (old permissions README and Nonroot APK download, repointed to github.com/migdiluca in Fix32) are removed: both click-handler cases are now intentionally empty, like the previously removed legacy purchase case. The listener class was already orphaned dead code (nothing instantiates it; current PermissionsActivity binds its own buttons), so no UI/layout changed. No migdiluca strings remain in code/dex; testkey signing and max versionCode kept per user decision. See docs/reports/FIX40_REMOVE_LEGACY_LINKS_REPORT.md. Not device tested yet.

## Fix39 - Frosted Glass UI (switchable), version 0.8.0

- Kimi's Frosted Glass design implemented natively as an opt-in style: Appearance switch (dr_frosted, default OFF = Classic Thor UI), translucent glass surfaces with hairline stroke + inner highlight, static accent-tinted ambient blob background (no blur/animation/RenderEffect, smooth on scrolling lists, minSdk 30). Frosted overlay applied last after Dynamic/AMOLED/Accent; accents/custom/Dynamic/light/dark/AMOLED preserved; signature includes frosted. Responsive: app grid columns scale with width, categories 2/3/4 columns by smallest-width, settings/permissions/appearance content centered on wide screens, dock capped 560dp centered on wide screens. Pre-build audit done (checker, resource refs, pref migration, retint interaction, contrast, insets untouched); caught overwritten integers.xml and missing night glass-attr defaults before shipping. See docs/reports/FIX39_FROSTED_GLASS_REPORT.md. Not device tested yet.

## Fix38 - Excessive top padding, version 0.7.1

- Header no longer floats an extra status-bar height too low. The status-bar inset was counted twice: AppCompat's sub-decor padded the content root by the status-bar height and DravionInsets' listener, still receiving the full top inset, padded the same amount again inside the root (plus the header's 14dp design padding). The Fix36 one-shot first-layout check now normalises total clearance: root top padding is fixed to max(origTop, statusBarHeight - rootTopOnScreen), so header top = status-bar bottom + 14dp design gap whether or not the sub-decor padded; the insets listener then keeps that fixed top edge so later dispatches cannot re-add the inset. Still one-shot, change-guarded, no re-posting/re-requesting, no ancestor/decor manipulation; no-overlap guarantee preserved; dock/bottom insets unchanged.
- Smali checker clean on edited file, all Dravion* smali, and re-decoded shipped APK. versionName 0.7.0 -> 0.7.1. See docs/reports/FIX38_TOP_PADDING_REPORT.md. Not device tested yet.

## Fix37 - Thor-style UI redesign, version 0.7.0

- Visual redesign inspired by the Thor app recording (inspired-by only, no assets/text copied): cream background, pale sage cards, olive primary, mono micro-subtitles on every page, filled pill search, outline chips with solid selected pill, softer/larger-radius cards and tiles, mono app names, refined floating dock, rounder sheets/dialogs. Dark theme deep green-black with olive-tinted cards; AMOLED unchanged. Accent presets/custom/Dynamic preserved (primary/sage/lime retint-key colours untouched); Fix33 category icons, Fix34 theme-switch refresh, Fix36 one-shot insets clearance untouched. No functional changes.
- Smali checker clean on edited files and re-decoded shipped APK. versionName 0.6.8 -> 0.7.0. See docs/reports/FIX37_UI_REDESIGN_REPORT.md. Not device tested yet.

## Fix36 - Insets freeze regression fix, version 0.6.8

- Fix35 (0.6.7) regressed on device: header still overlapped the status bar and the UI became unresponsive. All Fix35 insets mechanisms reverted to proven Fix34 behaviour (no ancestor/decor fitsSystemWindows manipulation, insets returned unchanged, no resume/posted requestApplyInsets). Overlap now fixed deterministically by a one-shot first-layout clearance check: if the content root's on-screen top is above the status-bar height, exactly the deficit is added to its top padding once (preserved across later zero-inset dispatches); otherwise nothing changes. Listener setPadding is change-guarded. No loop possible.
- Smali checker clean on edited files and re-decoded shipped APK. versionName 0.6.7 -> 0.6.8. See docs/reports/FIX36_INSETS_FREEZE_REPORT.md. Not device tested yet.

## Fix35 - Status-bar insets / header overlap, version 0.6.7

- Header no longer intermittently slides under the status bar. AppCompat's sub-decor (FitWindowsLinearLayout, fitsSystemWindows=true) sat above the content root and consumed system-bar insets, so DravionInsets normally received zeros and padding depended on that legacy path; when it did not pad (recreate/ColorOS dispatch timing), nothing did. DravionInsets now disables fitsSystemWindows on the root and all ancestors, pads the root directly (original padding + max(systemBars, displayCutout), idempotent), consumes systemBars/cutout so AppBar children do not double-pad, passes IME through, falls back to insetsIgnoringVisibility / status_bar_height (SDK 35+) for a zero top inset while the status bar is visible, applies to all activities (no skip list), and re-requests insets on resume and after attach.
- Smali checker clean on edited files and re-decoded shipped APK. versionName 0.6.6 -> 0.6.7. See docs/reports/FIX35_STATUSBAR_INSETS_REPORT.md. Not device tested yet.

## Fix34 - Theme-mode switch refresh, version 0.6.6

- Switching dark/light (or AMOLED/Dynamic) no longer leaves category icons and Auto pills in the stale previous palette until the accent is changed. The accent palette cache could be poisoned by a bind in the old activity after the theme pref was written (new cache key, old theme colors). Palette is now invalidated in applyBeforeCreate after overlays apply, the cache key includes the resolving context's actual night configuration, and the ensureFresh signature includes effective dark state so System-mode system toggles refresh too.
- Smali checker clean on edited files and re-decoded shipped APK. versionName 0.6.5 -> 0.6.6. See docs/reports/FIX34_THEME_SWITCH_REPORT.md. Not device tested yet.

## Fix33 - Category icons match theme colors, version 0.6.5

- Category card/header icons no longer stay pale lime under a custom accent: vectors converted to monochrome evenOdd glyphs (cutouts are real holes, big-artwork background rect removed) and tinted at bind time with the resolved accent primary (preset, Dynamic, or custom), card icons on a rounded accent-container background matching the Auto pills. Gallery/News JPGs remain untinted.
- versionName 0.6.4 -> 0.6.5. See docs/reports/FIX33_CATEGORY_ICONS_REPORT.md. Not device tested yet.

## Fix32 - Internal namespace rename to com.rrs.dravion, version 0.6.4

- All internal classes renamed from com.mod.smarthertz.* and com.naprzod.smarthertz.* to com.rrs.dravion.* (ui, shizuku, usage, services, views, MainApplication), so crash logs and class names match the package. 88 class files moved/merged with no collisions; descriptors, reflective Class.forName strings, manifest components, QS tile, BootReceiver, and Shizuku provider updated consistently.
- Theme.SmartHertz styles renamed Theme.Dravion (IDs unchanged); de/es app_name and remaining SmartHertz strings now say Dravion. Zero smarthertz/naprzod remains in app code, manifest, or resources (historical reports left as history).
- Smali checker clean (0 issues) on renamed sources and re-decoded shipped APK. versionName 0.6.3 -> 0.6.4. See docs/reports/FIX32_NAMESPACE_RENAME_REPORT.md. Not device tested yet.

## Fix31 - Float-comparison VerifyError fix, version 0.6.3

- DravionAccent (added Fix26) used illegal float operands in if-* instructions (clampF, derive, onColor); ART rejects the class at load, crashing v0.6.2 on launch once earlier crashes were fixed. All float comparisons now use cmpl-float into a scratch int register + if-gez/if-lez, thresholds unchanged.
- Smali checker upgraded to exact primitive typing (int != float, long != double) plus instruction operand rules (if/arithmetic/move/return/invoke/field/array kinds). It reproduces the v0.6.0, v0.6.1 and v0.6.2 crashes on their sources and is clean on Fix31 across all Dravion* smali (54 files, 351 methods) plus the other edited files, including re-decoded shipped APK.
- versionName 0.6.2 -> 0.6.3. See docs/reports/FIX31_FLOAT_VERIFY_REPORT.md. Not device tested yet.

## Fix30 - Second launch VerifyError fix, version 0.6.2

- showRateDialog constructed the fallback listener directly in v12 inside the try; ART merges zero + uninitialized-$5 + initialized-$5 at the catch handler = Conflict, rejecting DravionAppList at load (v0.6.1 launch crash). Listener now constructed in scratch v13 and moved into v12 after <init> completes.
- Register-type checker rewritten (tools/smali_verify_check.py) to model uninitialized-object handler merges; it reproduces both the v0.6.0 (v3/v6) and v0.6.1 (v12) crashes and is clean on Fix30 across all Dravion* smali (54 files, 351 methods), including re-decoded shipped APK.
- versionName 0.6.1 -> 0.6.2. See docs/reports/FIX30_VERIFYERROR2_REPORT.md. Not device tested yet.

## Fix29 - Launch VerifyError fix, version 0.6.1

- showRateDialog reused v3 (int size, then String[]) and v6 (int, then listener) across the try/catch boundary; ART merged them to Conflict at the fallback setItems, rejecting the whole DravionAppList class at load and crashing on launch. Labels/listener now use dedicated registers v11/v12.
- Removed a latent same-class bug in DravionAccent$RetintListener.<init> (const-wide v0 with .locals 1 overwrote p0).
- Audited all Dravion* smali with a register-type dataflow checker (reproduces the v0.6.0 crash on the old code, clean on the new). versionName 0.6.0 -> 0.6.1. See docs/reports/FIX29_VERIFYERROR_REPORT.md. Not device tested yet.

## Fix28 - Picker freeze take two, version 0.6.0

- Refresh-rate picker rebuilt as a BottomSheetDialog with its own content view (like the Appearance sheet), bypassing the framework AlertDialog single-choice path that throws after its window is added on ColorOS/Android 17 and leaves dead taps. Settings option and App Language dialogs converted to the same sheet picker; no setSingleChoiceItems remains.
- Picker failure now logs a full stack trace to dravion_picker_error.log in the app external files dir (plus an accent-class probe on every picker open) and falls back to a plain list dialog so the rate can still be set; final toast includes the exception class.
- versionName 0.5.9 -> 0.6.0. See docs/reports/FIX28_PICKER_FREEZE_REPORT.md. Not device tested yet.

## Fix27 - UI freeze after refresh-rate picker, version 0.5.9

- showBottomDialog is leak-proof: previous bottom dialog dismissed first, show() failure dismisses before rethrowing, window styling and retint failures are isolated and logged instead of killing/leaking the modal dialog (the Fix26 freeze: toast after sheet shown, then all touches dead).
- Removed the never-removed global-layout retint listener that re-walked the whole view tree on every layout pass; retint is now one-shot (onContent/dialog + one posted pass), palette-cached, no-op for unchanged colors, depth-capped. Pill binds no longer re-resolve theme attrs per item.
- Color picker hue bar built once. versionName 0.5.8 -> 0.5.9. See docs/reports/FIX27_UI_FREEZE_REPORT.md. Not device tested yet.

## Fix26 - Custom color picker, pills/buttons follow accent, version 0.5.8

- AUTO/rate pills and Permissions Granted/Grant buttons no longer use hardcoded lime/pale colors; they resolve the accent (preset, Dynamic Colors, or custom) via new DravionAccent helper. Shizuku block button resolves colorPrimary by name.
- Appearance accent row gains a rainbow custom-color circle opening a hue/saturation/brightness + hex picker with live preview; custom color persisted (dr_accent=custom + dr_accent_custom), derived light/dark palettes with contrast-picked onPrimary, applied by runtime retinting. Picking custom turns Dynamic Colors off; Dynamic overrides while on.
- versionName 0.5.7 -> 0.5.8. See docs/reports/FIX26_COLOR_PICKER_PILLS_REPORT.md. Not device tested yet.

## Fix25 - Package rename to com.rrs.dravion, version 0.5.7

- Application package renamed com.mod.smarthertz -> com.rrs.dravion (manifest package, Shizuku/androidx-startup provider authorities, hardcoded pm grant strings in smali, apktool renameManifestPackage). Smali class namespaces unchanged.
- versionName 0.5.6 -> 0.5.7 (versionCode unchanged).
- Adaptive icon moved to mipmap-anydpi-v26; QS tile icon now uses the new D monochrome glyph instead of the old yellow smartphone.
- Installs as a separate new app; settings/permissions/Shizuku must be set up again. See docs/reports/FIX25_PACKAGE_RENAME_REPORT.md. Not device tested yet.

## Fix24 - Notification permission, targetSdk 37, new icon, accent colors

- First start now shows the normal runtime POST_NOTIFICATIONS dialog once (no Settings redirect, no nagging after denial; Permissions page button remains the fallback).
- targetSdk 34 -> 37 (minSdk 30) to remove the "built for an older version of Android" warning; edge-to-edge insets for main screens and a predictive-back callback for TabActivity.
- New launcher icon: D + refresh arc + Hz pulse on dark olive, adaptive + monochrome + legacy PNGs.
- Appearance gains an Accent color picker (Lime/Blue/Teal/Purple/Pink/Orange) persisted as dr_accent, applied via theme overlays in light/dark/AMOLED; picking a color turns Dynamic Colors off, Dynamic overrides accent while on.
- See docs/reports/FIX24_NOTIFICATION_TARGETSDK_ICON_COLOR_REPORT.md. Not device tested yet.

## Fix23 - UI theming fixes (screen-recording bugs)

- Category cards show their icons again (removed ImageView tint that rendered artwork as a solid rectangle; added card-sized icon crops).
- Bottom-nav selected pill icon/label visible in dark/AMOLED/dynamic (colorPrimary/colorOnPrimary pair).
- Appearance sheet and option dialogs opaque with themed backgrounds; slide-only sheet animation (no alpha overlap); night theme gained dialog/sheet themes and text/control colors.
- Screen transitions are opaque slides instead of crossfades; fragment/page roots have opaque themed backgrounds; pager fade reduced.
- Switch checked thumb visible in dark mode. See docs/reports/FIX23_UI_THEMING_REPORT.md. Not device tested yet.

## v0.5.15 fix19 - pop-up window keeps game refresh rate

- A configured app keeps its rate until all its activities are STOPPED, so a floating window no longer triggers system-default restore.
- Files: UsagePoller.smali, ForegroundDetectorService.smali. Not device tested.

## v0.5.15 crash fix

- Added missing Dravion theme colours to values-night/styles.xml (dark mode launch crash). Not device tested.
- Fixed Appearance controls: three inverted or wrong checks in DravionAppearanceSheet (segment taps, language choice).
- Fixed a VerifyError in DravionAppList.install (register v2 was reused and lost the Activity).

# Dravion source release notes

## v0.5.15 — four-page navigation and Permissions page

- **Dock selection and page order:** the main pager now exposes App List (0), Categories (1), Permissions (2), and Settings (3). Each dock item selects only its matching page. The pager adapter returns existing fragments for the first two pages and lightweight placeholders beneath the embedded Permissions and Settings layouts.
- **Permissions page:** the shield and Settings permission row now navigate to the in-TabActivity page. Startup sends a fresh launch with incomplete requirements to page 2 instead of launching a separate permission Activity; Continue goes to App List only when `permissionsReady` is true. Returning from system settings refreshes all card statuses without dismissing or redirecting the page.
- **Settings spacing:** Settings and Permissions content margins follow the measured header height after search/chips are hidden. Entering Settings resets its ScrollView to the top.
- **App List loading:** the app data list is cached in-process and immediately rendered when the page is recreated. The indicator is visible only before the first list has loaded, and `install()` now exits safely if its root view or host ID is missing.
- **Category tiles:** the generated image remains in the XML to preserve the existing view binding but is hidden; the olive frame background is transparent, leaving the category label centered and retaining the Hz row.
- **Accessibility cleanup:** removed Accessibility from the Settings permission subtitle and an obsolete UsagePoller comment. Kept the legacy engine preference migration so prior saved settings continue to select Shizuku.

### Files changed

- `res/layout/activity_tab.xml` — add the embedded Permissions page container.
- `res/layout/applications_list_fragment.xml` — add the first-load progress indicator.
- `res/layout/dravion_permissions.xml` — align page content under the shared header and hide its duplicate title.
- `res/layout/category_grid_item.xml` — hide the category image and remove the olive background.
- `res/values/public.xml` — assign unique IDs for the Permissions container and App List indicator.
- `res/values/strings.xml` — remove Accessibility from the Settings permission subtitle.
- `smali/b3/c.smali` — add Permissions and move Settings to pager index 3.
- `smali/com/mod/smarthertz/ui/DravionMainUi.smali` — page routing, history/Back handling, dock highlight, page visibility/title, header-aware margins, and Settings scroll reset.
- `smali/com/mod/smarthertz/ui/DravionPermissionsSheet.smali` — bind existing permission controls to the embedded page and handle Continue without a dialog.
- `smali/com/mod/smarthertz/ui/DravionAppList.smali` — retain loaded data and control the first-load indicator.
- `smali/com/mod/smarthertz/usage/UsagePoller.smali` — remove the obsolete AccessibilityService comment only.
- `smali/com/naprzod/smarthertz/views/TabActivity.smali` — route a fresh incomplete launch to the embedded Permissions page rather than a separate Activity.
- `CHANGELOG.md`, `BUILD_INSTRUCTIONS.md`, `docs/reports/TEST_CHECKLIST.md` — v0.5.15 release notes and build/device validation instructions.

### Verification

- **Statically checked:** four pager labels/indices, page-specific dock selection, Permissions and Settings page visibility, Back history, startup routing, status refresh, cached-list/loading state, and resource ID uniqueness. Checked 105 methods across the five edited smali files for duplicate/unresolved labels, non-range invoke register bounds, and move-result adjacency. This is not ART runtime verification.
- **Assembled:** clean test APK assembled successfully with Apktool 3.0.3; it is not included in the source ZIP.
- **Device-tested:** not tested. See `docs/reports/TEST_CHECKLIST.md`.

## v0.5.14 — embed SettingsActivity content in TabActivity

- **Blank Settings destination:** instead of relying on the ViewPager fragment to render the Settings controls, `activity_tab.xml` now includes the same `dravion_settings` UI that `SettingsActivity` uses, as a sibling base-layout page above the pager. `DravionMainUi` toggles its visibility for page 2 and binds its controls once. The ViewPager's Settings slot remains a transparent placeholder, preserving its page selection and Back behavior while avoiding the fragment's empty content view.
- **Preserve separate Activity for later:** restored `SettingsActivity`, its `$a` preference fragment, `settings_activity.xml`, and the non-exported manifest entry. The dock opens the embedded Settings page; the separate Activity remains available in source/manifest and its existing Dravion settings UI is unchanged.
- **Dark mode:** the embedded page uses the existing theme-backed window/card colors and AMOLED overlay; the page shares the TabActivity header and dock.

### Files changed

- `AndroidManifest.xml`
- `res/layout/activity_tab.xml`
- `res/layout/settings_activity.xml` (restored)
- `res/values/public.xml`
- `smali/com/mod/smarthertz/ui/DravionMainUi.smali`
- `smali/com/mod/smarthertz/ui/DravionSettingsFragment.smali`
- `smali/com/mod/smarthertz/ui/DravionSettingsUi.smali`
- `smali/com/naprzod/smarthertz/views/SettingsActivity.smali` (restored)
- `smali/com/naprzod/smarthertz/views/SettingsActivity$a.smali` (restored)
- `BUILD_INSTRUCTIONS.md`
- `CHANGELOG.md`
- `docs/reports/TEST_CHECKLIST.md`

### Verification

- **Statically checked:** Settings layout is in the TabActivity root layout, its overlay is selected only at pager index 2, and the Activity remains declared non-exported with its source/layout retained.
- **Assembled:** clean build succeeded with Apktool 3.0.3 after deleting cached intermediates; all four smali source sets were assembled and resources linked into `/tmp/dravion_v0514_test.apk`. The test APK is not included in the source ZIP.
- **Device-tested:** not tested. Verify Settings controls, page switching/Back, and the separately retained SettingsActivity on the device.

## v0.5.13 — Settings and page order

- **Blank Settings page:** `DravionSettingsFragment.onCreateView()` used `DravionUi.id()`, which searches only the `id` resource type, to resolve the `dravion_settings` layout. It therefore returned no content view. The fragment now resolves the resource as `layout` before inflating and binding it. Removed the duplicate Settings heading inside the page; the shared TabActivity header remains the page title.
- **Home and Categories order:** the initial page is now the App List, with Categories (the existing category grid) as the second page. The dock labels/icons and click handlers match that order, the category title reads “Categories,” and the Settings “open Home” action opens the first page. Settings Back returns to the last content page and defaults to App List if no valid previous page exists.
- **Dark/AMOLED styling:** the Settings page retains theme-backed backgrounds and cards (`android:colorBackground` and `drCard`); the existing AMOLED overlay sets a black window/background and dark card colors. This is a static resource check, not device confirmation.

### Files changed

- `smali/com/mod/smarthertz/ui/DravionSettingsFragment.smali`
- `smali/com/mod/smarthertz/ui/DravionMainUi.smali`
- `smali/com/mod/smarthertz/ui/DravionMainUi$8.smali`
- `smali/com/mod/smarthertz/ui/DravionMainUi$9.smali`
- `smali/com/naprzod/smarthertz/views/TabActivity.smali`
- `res/layout/activity_tab.xml`
- `res/layout/dravion_settings.xml`
- `BUILD_INSTRUCTIONS.md`
- `CHANGELOG.md`
- `docs/reports/TEST_CHECKLIST.md`

### Verification

- **Statically checked:** the settings layout lookup uses the `layout` resource type; page 0 is App List, page 1 is Categories, page 2 is Settings; dock selection/click targets and Settings Back destinations match those indices. Settings backgrounds/cards remain theme attributes, and the AMOLED overlay supplies black backgrounds.
- **Assembled:** clean build succeeded with Apktool 3.0.3 after deleting cached intermediates; all four smali source sets were assembled and resources linked into `/tmp/dravion_v0513_clean_test.apk`. The test APK is not included in the source ZIP.
- **Device-tested:** not tested. Verify Settings content and controls, App List/Categories order, navigation/recreation, and Light/Dark/AMOLED appearances on the target device.

## v0.5.12 — pager restoration

- **Blank/misplaced pages:** `b3/c.e()` routed pages 0 and 1 to the Settings fragment and passed page 2 to the original adapter. The inverted page test caused Settings content to replace App List and Categories, which explains the blank Home and category tiles under Settings. Page 2 now uses the Settings transaction, while pages 0 and 1 return to the original App List and Categories fragments.
- **Startup destination:** a fresh TabActivity now selects the existing Home destination (the original Categories grid) on initial creation. Restored activity state is left untouched, preserving the selected page across recreation.
- **Source cleanup:** removed the stale decoded `source/build/` output; the source project and `original/` build inputs are retained.

### Files changed

- `smali/b3/c.smali`
- `smali/com/naprzod/smarthertz/views/TabActivity.smali`
- `BUILD_INSTRUCTIONS.md`
- `CHANGELOG.md`
- `docs/reports/TEST_CHECKLIST.md`

### Files removed

- `build/` — stale Apktool-generated intermediate output.

### Verification

- **Statically checked:** pager dispatch now sends only index 2 to Settings and indices 0/1 to the original adapter; a fresh activity selects index 1 while saved state keeps ViewPager's restored selection.
- **Assembled:** Apktool 3.0.3 assembled all four smali source sets and linked resources into `/tmp/dravion_v0512_test.apk`; the test APK is not included in the source ZIP.
- **Device-tested:** not tested. Verify Home/App List content, Settings navigation, and recreation on the target device.

## v0.5.11 — crash-fix source ZIP

### Crash root causes

- **Settings page crash:** `b3/c.e()` created `DravionSettingsFragment` without adding or attaching it through `FragmentManager`. On Android 17, `ViewPager` later called `setMaxLifecycle` for the unattached fragment and threw `IllegalArgumentException: Cannot setMaxLifecycle for Fragment not attached to FragmentManager`. The adapter now mirrors the existing `FragmentStatePagerAdapter` transaction behavior: reuse/restored fragments by tag, add/create the Settings fragment, and set lifecycle state only for attached fragments.
- **Permissions sheet “layout missing”:** `DravionPermissionsSheet.show()` resolved `dravion_permissions` with `DravionUi.id()`, which hardcodes resource type `id`. A layout resource was therefore always reported as not found. It now resolves the resource explicitly with type `layout`.

### Files changed

- `smali/b3/c.smali`
- `smali/com/mod/smarthertz/ui/DravionPermissionsSheet.smali`
- `smali/com/mod/smarthertz/ui/DravionSettingsUi.smali`
- `CHANGELOG.md`, `BUILD_INSTRUCTIONS.md`, `docs/reports/TEST_CHECKLIST.md`

### Verification

- **Log correlation:** the supplied crash trace now maps to the adapter transaction bug and no longer retains the layout lookup bug.
- **Statically checked:** all smali source sets and XML resources assemble with Apktool 3.0.3.
- **Assembled:** clean test build succeeded; no APK is included.
- **Device-tested:** not tested. Repeat Settings navigation and opening the Permissions sheet on Android 17 and capture logcat.

## v0.5.10 — source ZIP

### Changes and root causes

- **In-app Settings navigation:** the Settings dock/menu action launched a separate `SettingsActivity`, preventing the requested shared pager navigation. The pager now has a third Settings page hosted by `TabActivity`; Back returns to the previous content page. The Settings UI binds after its fragment view is attached and refreshes engine state when the activity resumes. Existing battery threshold, refresh-mode, and search controls remain represented in the in-app layout.
- **Appearance sheet:** `DravionAppearanceSheet.show()` previously delegated to the full-screen `AppearanceActivity`. It now creates and opens the bottom sheet directly. Two inverted identity branches in the segment hit-testing helpers (`contains` and `handleSegment`) treated non-matching views as matches, so taps selected the wrong control or appeared to do nothing; both now match by identity. Bind/tap diagnostics use the `Dravion` log tag, and appearance choices continue to save in `dravion_ui` and recreate the current activity.
- **Permissions access:** full-screen `PermissionsActivity` remains the first-launch gate only. Later access from Settings or the dock opens an in-app permission sheet; returning from system settings refreshes its status. The readiness predicate uses Shizuku authorization + Usage Access, notifications, and battery exemption. The former Accessibility engine/service and UI path are removed; the legacy saved `accessibility` engine value migrates to Shizuku.
- **Register/branch correction found during validation:** first-launch permission gating reused the boolean result register as a `SharedPreferences` receiver, and removing the Accessibility row left a branch to a missing label. The preference object now has its own register, and the Shizuku click path branches to Notifications.
- **Resource cleanup:** deleted `public.xml` entries for the removed permission/settings layouts and Accessibility service XML so Apktool resource linking succeeds.

### Changed files

- `AndroidManifest.xml`
- `res/layout/dravion_permissions.xml`, `res/layout/tutorial_fragment.xml`
- `res/values/public.xml`, `res/values/strings.xml`, `res/values-bn/strings.xml`, `res/values-de/strings.xml`, `res/values-es/strings.xml`, `res/values-ms/strings.xml`
- `res/xml/root_preferences.xml`
- `smali/b3/c.smali`
- `smali/com/mod/smarthertz/ui/DravionAppearanceSheet.smali`
- `smali/com/mod/smarthertz/ui/DravionEngine.smali`
- `smali/com/mod/smarthertz/ui/DravionMainUi.smali`, `DravionMainUi$10.smali`, `DravionMainUi$11.smali`
- `smali/com/mod/smarthertz/ui/DravionPermissionsSheet.smali`, `DravionPermissionsSheet$1.smali`
- `smali/com/mod/smarthertz/ui/DravionSettingsFragment.smali`, `DravionSettingsUi.smali`, `DravionSettingsUi$4.smali`, `DravionSettingsUi$11.smali`
- `smali/com/mod/smarthertz/ui/DravionUi.smali`
- `smali/com/naprzod/smarthertz/services/ForegroundDetectorService.smali`
- `smali/com/naprzod/smarthertz/views/PermissionsActivity.smali`, `TabActivity.smali`

### Files removed

- `res/layout/activity_permissions.xml`
- `res/layout/settings_activity.xml`
- `res/xml/foreground_detector_service.xml`
- `smali/com/mod/smarthertz/services/DravionAccessibilityService.smali`
- `smali/com/mod/smarthertz/ui/AppearanceActivity.smali` and `AppearanceActivity$1.smali` through `$7.smali`
- `smali/com/naprzod/smarthertz/views/SettingsActivity.smali` and `SettingsActivity$a.smali`

### Verification

- **Statically checked:** all four smali source sets assemble; the changed source has no unresolved branch labels; stale manifest entries and dangling public resource declarations for removed components/layouts are removed; resource linking succeeds with Apktool 3.0.3.
- **Assembled:** test APK assembled successfully using Apktool 3.0.3. It is not included in the ZIP. Assembly is not an ART runtime/type verification.
- **Device-tested:** not tested. See `docs/reports/TEST_CHECKLIST.md`; navigation/recreation, permission paths, appearance behavior, engine operation, and Shizuku/Usage Access require testing on the target device.

`apktool.yml` is unchanged per the requested edit scope, so built package metadata still reports the source baseline version name. The v0.5.10 value is the source ZIP/release label.

## v0.5.9

- AppearanceActivity extended androidx AppCompatActivity, which is renamed to `h.e` in this build (log: NoClassDefFoundError). Superclass and super calls now use `h.e`. Not device-tested.

# Dravion v0.5.8

- Restore: added the missing space before the value in `h3/d.smali` restoreCommand (log showed `peak_refresh_rate1`, rc=255).
- Shell output: fixed inverted branches in `ShizukuShell.drain` that caused `<io error>`.
- Appearance: the Settings row now opens the full-screen AppearanceActivity instead of the bottom sheet. Cause of the dead sheet is not identified.
- Version metadata unchanged. Not device-tested.

# Dravion v0.5.7 source changes

Source ZIP release label: `Dravion_v0.5.7_Final.zip`. Per the requested smali/resource-only scope, `AndroidManifest.xml` and `apktool.yml` were not changed; their embedded app version metadata remains at the source baseline.

## Bug fixes

- **App List picker dialog crash:** `DrAlertDialogTheme` used self-referential `?attr/colorPrimary` and related overlay attributes that could not resolve when the shared bottom-dialog presenter inflated it. The style now inherits standard colors from the active app theme; app-owned card/foreground colors remain theme-backed for light, dark, AMOLED, and dynamic modes. Updated the shared color resources and layouts that had hardcoded on-primary colors.
- **Refresh-rate restore:** `h3/d.smali` now captures the original presence/value of each affected System, Global, and Secure key before the first write. Restore commands put back saved values or delete keys that were initially absent. The existing restore entry points and service stop/unconfigured-app paths dispatch the restore through `ShizukuShell`, including for the Shizuku + Usage Access engine.
- **Dead Shizuku shell:** `ShizukuShell` retries a failed/terminated Shizuku process once with a fresh process. Failed Shizuku/root commands now post an error toast rather than implying success. The shell output-drain limit branch was corrected so output is read up to its cap while the remainder is still drained.
- **Appearance persistence/recreation:** grid density and animation intensity are included in the appearance signature used to refresh open screens. Selecting either option now dismisses the sheet and recreates the current activity, matching the existing theme, AMOLED, dynamic-color, and language handling. Theme-backed colors were extended to segmented/chip labels and relevant layouts.

## Source files changed for v0.5.7

- `res/values/styles.xml`
- `res/color/dr_segment_text.xml`
- `res/color/dr_chip_text.xml`
- `res/layout/activity_permissions.xml`
- `res/layout/activity_tab.xml`
- `res/layout/dravion_settings.xml`
- `res/values/strings.xml`
- `res/values-ms/strings.xml`
- `res/values-bn/strings.xml`
- `smali/h3/d.smali`
- `smali/com/mod/smarthertz/shizuku/ShizukuShell.smali`
- `smali/com/mod/smarthertz/shizuku/ShizukuShell$ErrorToast.smali`
- `smali/com/mod/smarthertz/ui/DravionEngine.smali`
- `smali/com/mod/smarthertz/ui/DravionAppearanceSheet.smali`
- `smali/com/mod/smarthertz/ui/DravionUi.smali`
- `smali/com/naprzod/smarthertz/services/ForegroundDetectorService.smali`
- `BUILD_INSTRUCTIONS.md`
- `CHANGELOG.md`
- `docs/reports/TEST_CHECKLIST.md`

## Files removed for v0.5.7

- `build/` — Apktool-generated intermediate output; not needed in a decoded source ZIP. The earlier stale-build cleanup and note files remain as described in the historical notes below.

## Verification state

- **Statically checked:** shared dialog theme no longer contains self-referential color attributes; refresh writes/restores route through `ShizukuShell`; restore key capture covers the five System/Global/Secure keys; appearance signature and option callbacks include grid and animation.
- **Assembled:** Apktool 3.0.3 assembled all four smali source sets and linked resources into a test APK. The APK is not included in the source ZIP. Assembly is not equivalent to ART runtime verification.
- **Device-tested:** not tested. See the v0.5.7 checklist; picker inflation, shell retry, actual refresh-rate changes/restoration, and every appearance/dialog mode require on-device validation.

# Dravion v0.5.6 historical source notes

Source-only Apktool project for `com.mod.smarthertz`. No APK is included.

## Requirement status

1. **Appearance and recreation:** retained the saved appearance settings, corrected Dynamic/AMOLED overlay resource lookups, corrected ViewPager reflection to the dotted inner-class name, and guarded the uninitialized search menu item during recreation. The search/tab restoration behavior still needs device testing.
2. **Permission page:** corrected the navigation-bar resource lookup; added notification and battery-exemption status/actions; checks Accessibility OR Shizuku plus Usage Access, then requires notifications and battery exemption; Continue is guarded by the same readiness predicate; page refreshes on resume and does not auto-close. The page is recorded as seen when opened.
3. **Dialogs:** the five app-owned platform alert-dialog builders now use one `DravionUi.showBottomDialog` presenter. It positions the window at the bottom and full width; the shared framework/Material theme supplies the rounded background, animation, colors, and font. AndroidX preference-generated dialogs are theme-only, and choice lists remain platform radio lists rather than custom segmented controls. The strict one-component/all-dialog requirement is therefore not fully met.
4. **Notifications:** the permission request is triggered only by the Notifications button; after a prior denial with no prompt rationale, the button opens the app notification settings. The Android 13+ runtime permission is declared.
5. **Android target and refresh writes:** target SDK is 34 and min SDK remains 30. Refresh-rate system/secure/global writes, including the three legacy setter entry points and restore path, are routed through `ShizukuShell`. The Shizuku shell route is statically present; the requested Accessibility-only 1 px `preferredDisplayModeId` overlay is not implemented or device-verified. Consequently Accessibility-only refresh-rate changes are not confirmed to work on target 34.
6. **Cleanup:** removed the stale decoded `build/` output and obsolete patch/report notes listed below. `apktool.yml` and `original/` are retained.
7. **Audit:** the supplied log's named VerifyError, invalid ViewPager reflection name, `searchItem` recreation crash, and Dynamic theme lookup issue were addressed in source. Full smali assembly, comprehensive register/type verification, and the remaining log audit must be treated as incomplete unless noted in the final report.

## Root causes and source changes

- `PermissionsActivity.onCreate` omitted `"dimen"` from the navigation-bar `getIdentifier` call. The call now uses all three arguments and a free register.
- A recreation callback invoked the Kotlin `searchItem` getter before menu initialization. The callback now checks the menu item first.
- Reflection used `androidx/viewpager/widget/ViewPager$i`; `Class.forName` requires `androidx.viewpager.widget.ViewPager$i`.
- Dynamic overlay lookup used underscore spelling instead of the dotted resource name. Theme overlay lookups now use the resource names.
- Permission routing did not express the two alternative engine paths and lacked notification/battery requirements. `DravionUi` and `PermissionsActivity` now share the required readiness checks, status refresh, and explicit actions.
- Raising target SDK blocks ordinary-app writes to protected refresh settings. `h3/d.smali` now forwards legacy entry points to the existing shell-backed writers, including the global refresh-mode setting.
- The permission screen layout and strings now include notification and battery cards, a ColorOS background/auto-launch hint, and Malay/Bangla translations.
- The app-owned Appearance, per-app Hz, Settings, language, and tab-exit alert dialogs now share the bottom-window presenter.
- Receiver registrations now use the API 33+ `RECEIVER_NOT_EXPORTED` overload.
- The application declares the special-use foreground service type/permission and battery-optimization exemption permission; internal activities are explicitly non-exported.
- The source version name is now `0.5.6`; target/min SDK values are 34/30.

## Files changed

- `AndroidManifest.xml`
- `apktool.yml`
- `res/layout/dravion_permissions.xml`
- `res/values/strings.xml`
- `res/values-ms/strings.xml`
- `res/values-bn/strings.xml`
- `res/values/styles.xml`
- `smali/com/mod/smarthertz/ui/DravionUi.smali`
- `smali/com/mod/smarthertz/ui/DravionAppearanceSheet.smali`
- `smali/com/mod/smarthertz/ui/DravionAppList.smali`
- `smali/com/mod/smarthertz/ui/DravionSettingsUi.smali`
- `smali/com/mod/smarthertz/ui/AppearanceActivity.smali`
- `smali/com/mod/smarthertz/ui/DravionMainUi.smali`
- `smali/com/naprzod/smarthertz/views/PermissionsActivity.smali`
- `smali/com/naprzod/smarthertz/views/TabActivity$h.smali`
- `smali/com/naprzod/smarthertz/views/TabActivity.smali`
- `smali/com/naprzod/smarthertz/services/ForegroundDetectorService.smali`
- `smali/h/h$g.smali`
- `smali/h3/d.smali`
- `CHANGELOG.md`
- `BUILD_INSTRUCTIONS.md`
- `docs/reports/TEST_CHECKLIST.md`

## Files removed

- `build/` — stale 12 MB decoded build output.
- `DRAVION_LICENSE_REMOVAL_CHANGELOG.txt`
- `DRAVION_PATCH_NOTES.txt`
- `DRAVION_USAGESTATS_MIGRATION.md`
- `PATCH_FIXES_2026-12-20.txt`
- `PATCH_FIXES_2026-12-21.txt`
- `SHIZUKU_AUTO_RETURN_CRASH_FIX_NOTES.txt`
- `SHIZUKU_BUILD_NOTES.txt`
- `SHIZUKU_CRASH_GUARD_CHANGELOG.md`
- `SHIZUKU_INTEGRATION_REVISION_NOTES.md`
- `SHIZUKU_INTEGRATION_STATUS.txt`
- `SHIZUKU_PERMISSION_UI_CHANGELOG.md`
- `SHIZUKU_PROVIDER_METADATA_FIX.md`
- `V0.5.5_FINAL_REPORT.md`
- `smali/SHIZUKU_BINDER_REQUEST_FIX.md`
- `smali/com/mod/SHIZUKU_LISTENER_LIFECYCLE_PATCH.md`
- `smali/.dex039`, `smali_classes2/.dex039`, `smali_classes3/.dex038` — empty sidecar files ignored by Apktool.

## Verification state

- **Statically verified:** Apktool assembled all four smali source sets and linked resources; manifest components all declare `android:exported`; no legacy two-argument dynamic receiver registrations or direct `Settings.System/Global/Secure.put*` calls remain in smali; ViewPager's reflected interface exists. This is not a separate Dalvik/ART register-type verifier.
- **Assembled:** full test build with Apktool 3.0.3 succeeded. The generated APK was kept outside the deliverable and is not included.
- **Device-tested:** not tested. Test the checklist on the target device before relying on the Accessibility-only engine or refresh-rate restore.


## Fix 20 Part 2 — Diagnostics and safety review

- Added UsagePoller diagnostic logging for UsageEvents package transitions.
- Added a log when a configured visible app retains refresh-rate ownership over a popup foreground event.
- Added a restoration-submission log in the display helper.
- Original-settings snapshot semantics intentionally unchanged: clearing the saved flag before asynchronous Shizuku execution completes could cause a later session to capture Dravion-modified values.
- Shizuku execution and service shutdown ordering remain unchanged pending a safe serialized completion mechanism. The current run() API queues asynchronously on the main thread but executes directly on background threads.
- Per-app/category preference listener expansion remains pending until the exact app/category preference-store contract is mapped.

## 0.9.13 (Fix62)
- UI clipping: clip flags off on scroll containers/parents, 16dp shadow room, 120dp bottom padding, soft fading edges, scrollable rate/category sheets.

## Fix79 v0.9.29 Redesign (Fix77-79)
- Nav/AppList: 48dp targets, taller dock, bigger tiles, helpful empty state.
- Picker/Permissions: sheet drag handle, 60dp rows, 48dp discs/cancel.
- Settings/Appearance: 48dp rows, bigger swatches, pressed feedback.
- Backup rules XML included (allowBackup stays false); rate tick check.

## 0.9.64 (Fix114)
- Bottom sheet card shadows no longer clipped: full-width scroll, 20dp side / 10dp top-bottom inner padding, clip off root/scroll/options/parents, title/Cancel aligned to card edges.

## 0.9.65 (Fix115)
- Dark icon circles / segmented track in Light theme fixed: values-night Accent.* held dark values and values-night-v31 Dynamic was the dark palette, so night configuration + Light theme resolved dark accent (near-black drSage, pastel primary) on light cards. Accent.* removed from values-night (code picks AccentDark.* explicitly for dark), Dynamic is always light palette (DynamicDark is dark). Dark containers lightened (AccentDark drSage, Dark, AMOLED, DynamicDark accent1_900->800), segment unselected text drMuted->drMono, custom dark container blend lighter.
- Active Engine rechecks on every resume: pill/Diagnostics show actual detector (Accessibility off/killed -> Usage Access fallback, neither -> "None — needs permission"), polling/notification sync on mode change only (no flicker).

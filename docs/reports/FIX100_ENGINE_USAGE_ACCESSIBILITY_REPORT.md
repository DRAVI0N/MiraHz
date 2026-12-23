# Fix100 - Engine selector: Usage Access / Accessibility only, version 0.9.50

User request (voice): remove the Shizuku engine option; only Usage Access and
Accessibility should remain. Shizuku is not a detection engine - it only writes
the refresh rate, so it stays as a required permission, not a selectable option.

## Done-when checklist

- [x] Engine selector cycles only Usage Access <-> Accessibility
      (`DravionEngine.next`: usage -> accessibility, everything else -> usage).
- [x] Saved legacy `dr_active_engine=shizuku` migrates to `usage`:
      `canonical()` maps shizuku/unknown/null to usage, and `preference()`
      writes the migrated value back to prefs. Default is now usage.
- [x] Labels/help clear: Settings subtitle "Usage Access or Accessibility
      detection. Shizuku permission still writes rates."; pill default text
      "Usage Access"; need-usage / need-shizuku toasts explain detection vs
      writer; obsolete `dr_engine_shizuku` / `dr_engine_shizuku_label`
      strings removed (en/bn/ms). Search keywords updated.
- [x] Backup: old backups with `dr_active_engine=shizuku` still validate
      (accepted list unchanged) and restore as `usage`; export writes the
      migrated `usage` value, never legacy shizuku.
- [x] Diagnostics ENGINE row shows migrated preference + detector mode +
      accessibility state + `writer: shizuku authorized/not authorized`.
- [x] No-switch rule: tapping to Usage without Usage Access, or to
      Accessibility without the service on, does NOT switch
      (`requestSwitch` only writes preference when ready; pending key
      applies later only once ready). Toast says "Engine not switched..."
      and guides to Usage Access settings / Accessibility settings.
- [x] First-run Permissions gate: Usage and Accessibility each optional
      individually, at least one detection permission plus Shizuku writer
      required (`permissionsReady` = Shizuku AND (Usage OR Accessibility)).
      Continue stays clickable but dimmed when blocked; tap stays on
      Permissions with a clear toast naming what is missing. Existing
      ready users (Usage + Shizuku) remain ready, not trapped.
- [x] Detection/fallback preserved: UsageStats polling, Accessibility events
      with polling fallback, popup hold, restore dedupe untouched. No su:
      both engines require Shizuku authorization to be "ready"
      (`isReady`), so the monitor never runs without the writer.
- [x] Permission flow: Usage mode with Usage Access granted but Shizuku
      missing now routes to the Shizuku permission flow and the toast says
      Shizuku writes the rate (instead of blaming Usage Access).
      `openPermission("shizuku")` remains only as the Shizuku-permission
      action from Permissions screens, not an engine option.
- [x] Package com.rrs.dravion, versionName 0.9.50, versionCode 2147483647,
      minSdk 30, targetSdk 37, testkey v1+v2+v3, v4 off, zipalign OK.
- [x] smali_verify 0 issues, invoke_target 0 missing / 0 access problems,
      source and re-decoded shipped APK.

## Probable bugs checked 1 by 1

1. Saved shizuku showing as label or next-cycle target: canonical migration +
   label fallback to Usage Access + next() two-state cycle.
2. Backup export/restore re-saving shizuku: transform in both directions;
   validation still accepts the old value so old files restore.
3. Usage mode ready without writer starting polling/notification: isReady
   now requires Shizuku authorization for both engines (same as the old
   shizuku/accessibility readiness), detectorMode returns none otherwise.
4. Permission flow/toast blaming Usage Access when Shizuku is missing:
   openPermission(usage) falls through to Shizuku flow when Usage is
   granted; toggle toast checks Usage first, then Shizuku message.
5. nextForSwitch with two engines: other engine not ready returns it for
   its permission flow (following == current), ready other switches.
6. Diagnostics showing old engine: preference() is canonical/migrated;
   writer state appended.
7. Register merges in new branches: preference uses dedicated v0-v3;
   backup transforms reuse the int temp register; diagnostics writer
   branch merges String in v2 on both paths. Checkers confirm 0.
8. Continue disabled-button swallowing the blocked tap: Continue is now
   always enabled/clickable with dimmed alpha when blocked, in both the
   Permissions sheet and PermissionsActivity, so the toast can show.
9. Accessibility-only first run trapped by old Usage requirement:
   permissionsReady now accepts either detection permission.
10. Translated obsolete strings: removed en/bn/ms engine-shizuku strings and
   stale sub/need translations so the new English help shows.

## Not tested

Not tested on Dravion's phone. Phone check: install over 0.9.49 (App info
0.9.50), Settings engine pill shows Usage Access (migrated), tap cycles
Usage Access <-> Accessibility only, per-app apply/restore still works,
revoking Shizuku stops applying with clear toast, backup/restore keeps
engine, Diagnostics ENGINE row shows writer state, switching to an
engine without its permission does not switch, first-run Continue with
neither detection permission stays blocked with toast.

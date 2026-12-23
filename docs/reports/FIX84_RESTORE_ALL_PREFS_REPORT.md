# Fix84 — Restore writes everything back, v0.9.34

User request: look at restore, make sure it writes everything back
in saved preferences. Not tested on device; static/build proof only.

## Audit: export key set vs restore key set (round-trip)

| Section (prefs file) | Exported keys | Restored keys | Match |
|---|---|---|---|
| perApp (`user_preferences`) | every valid pkg -> int Hz | clear + putInt same | yes |
| categories (`categories_preferences`) | every valid id -> int Hz | clear + putInt same | yes |
| appearance (`dravion_ui`) | dr_theme, dr_accent, dr_accent_custom(int), dr_amoled, dr_dynamic, dr_animation, dr_grid_density, dr_language, dr_shadow_level, dr_haptic_level, dr_motion_fx, dr_ripple_fx, dr_haptic_fx, **dr_active_engine (new)** | same 14, typed putString/putBoolean/putInt; absent known keys removed (engine excluded, see below) | yes |
| settings (`<pkg>_preferences`) | batteryEnabled(bool), batteryLevel(string 0-100), overrideRefreshMode(AUTO/AOSP/FORCED) | same 3 (+ legacy dr_refresh_method alias read, written to overrideRefreshMode); absent keys removed | yes |
| rules (`dravion_rules`) **new section** | sched_on(bool), sched_start(int 0-23), sched_end(int 0-23), sched_hz(int 30-240), power_on(bool), power_hz(int 30-240), power_thresh(int 0-100) | clear + putBoolean/putInt same 7 | yes |

Intentionally never backed up (device/state, not user settings):
dr_perm_page_seen, dr_notification_prompted, event log contents,
diagnostics last-error. Restoring those would be wrong.

## Probable bugs found and fixed
1. Schedule/power rules were never exported or restored (known
   deferred item since Fix74). Added `rules` section inside JSON
   v1: old builds ignore the unknown section, old files without
   it restore with rules kept (missing section preserved).
2. Active engine (dr_active_engine) was excluded since Fix75.
   Now exported/restored, validated to shizuku|usage only. An old
   backup without the key does NOT clear the current engine.
3. Stale appearance keys survived restore: writeAppearance only
   put present keys, so e.g. a custom accent/theme from before
   stayed if the backup had no such key. Present section now
   removes absent known keys (engine excluded per #2).
4. Same stale-key bug in settings (battery/method). Fixed,
   including removing the legacy dr_refresh_method alias key.
5. Summary/confirm dialog did not mention rules. Now counts rule
   settings, or says rules kept for old files.
Checked OK already: rates clear+replace, commit() checked with
honest partial-failure message, strict type validation, unknown
keys ignored never written, invalid/plain-text rejected before
any write, missing section preserved, present non-object
rejected, Diagnostics rebuilds after restore (UI refresh),
engine/rules read prefs live in the poller (no restart needed;
theme applies on next activity recreate as before).

## Changed files
- smali/com/rrs/dravion/ui/DravionBackup.smali only (+ version,
  CHANGELOG, this report). Format stays JSON v1, backward
  compatible both ways for sections each build knows.

## Phone test
Install over 0.9.33 (App info 0.9.34). Set a schedule + power
rule + engine + theme/accent + per-app rate, Backup (toast counts
include rule settings), change everything, Restore: all values
return, including schedule/power/engine. Restore an old Fix83
backup: works, rules/engine kept. Restore plain text: rejected,
nothing changes.

## Round 2 (verifier FAIL fix)
Verifier found the dr_active_engine validation in
validAppearanceValue unreachable: it sat after the
dr_accent_custom branch's return, and non-accent keys jumped
straight to :string_key, so an invalid engine string was
accepted as a generic string. Engine check moved before the
dr_accent_custom branch (new :not_engine label); only
shizuku|usage now passes, other strings/ints rejected.
Rebuilt v0.9.34, checkers + access audit 0 on source and
re-decoded APK.

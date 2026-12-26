# Fix184 v0.9.134 — Direct Write (Modify system settings)

Date: 2026-12-26. Base: Fix183. Original MiraHz code only;
SmartHertz logic studied, nothing copied.

## What changed
- New `DravionDirectWrite` (Java -> dex -> baksmali, register-safe):
  canWrite check, ACTION_MANAGE_WRITE_SETTINGS with package data
  (+ list fallback + clear toast), Settings Engine-row bind/status,
  and tryDirect() batch writer.
- `ShizukuShell.runNow` offers every batch to tryDirect first.
  Only whitelisted refresh-rate commands are handled
  (settings put/delete system|global|secure peak/user/min/
  oneplus_screen_refresh_rate/refresh_rate_mode, validated for
  the whole batch before any write). Everything else (pm grant,
  Animation Scale, keep-alive, overlay dump via
  captureShizukuOnly) is untouched.
- System keys write directly when Modify system settings is on,
  preserving existing brand logic incl. forced 120 = 1/1.
  Global/secure failure + Shizuku authorized -> shell redo;
  without Shizuku, system part applies and failure is logged.
  System write failure -> shell fallback, never fake success.
  Deletes verify by readback (content delete, then null-put).
- Service OFF Auto restore deletes forced keys via direct path.
- Permissions: new Modify system settings card (first-run +
  in-app page + dialog), status + button, tap opens system page.
- Settings > Engine: same row/status/tap; status refreshes on
  return (updateDynamic); search keywords added (arrays 21->22,
  overlay-hide indices untouched).
- First-run gate: writer = Modify system settings OR Shizuku;
  detection = Usage Access OR Accessibility. Blocked toasts say
  so. Usage + Modify works with Accessibility/Shizuku off.
- Diagnostics logs writer path (direct / shell / fallback),
  deduped by message; failure toast once per minute max.
- No new permission (WRITE_SETTINGS already declared, count
  stays 14), no INTERNET, no new pref/backup key.

## Probable bugs checked
- Permission revoked between check and write: SecurityException
  caught, shell fallback, no fake success.
- Mixed/non-rate batch: validated first, untouched.
- Delete semantics: readback-verified.
- Toast/log spam from polling: deduped.
- Search array size/loop/gate indices: appended at index 21.
- Status stale after system page: refresh on updateDynamic +
  Permissions refresh().

## Proof (static/build only, phone proof pending)
- Checker direct_write_issues: FAIL Fix183 (28 issues),
  PASS Fix184 source + re-decoded APK.
- Invoke checker, all-options (lost=0, permissions 14),
  rebuild, zipalign, apksigner v1+v2+v3, aapt, INTERNET=0:
  see delivery report.

## Phone test
1. Install over Fix183, settings preserved.
2. Permissions card + Settings Engine row show On/Off, tap
   opens Modify system settings page.
3. Modify ON, Accessibility OFF, Shizuku stopped, Usage engine:
   Free Fire 120Hz, switch back restores.
4. Accessibility engine + Shizuku off: same.
5. Service OFF -> Auto; ON resumes.
6. Modify OFF + Shizuku ON: fallback works.
7. Both off: one clear toast/log, no spam/crash.
8. Animation Scale still needs Shizuku.
9. Diagnostics shows writer path; search modify/write/shizuku.

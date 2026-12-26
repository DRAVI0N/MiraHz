# Fix190 v0.9.140 — direct peak/min blocked by Android (root cause)
Date: 2026-12-26. Base Fix189.

Phone evidence (exact): 03:12:56 direct failed peak/min
IllegalArgumentException "You cannot keep your settings in
the secure settings"; user_refresh_rate delete ok; Shizuku
off => stuck 60.

Comparison SmartHertz vs MiraHz:
- SmartHertz ColorOS FORCED direct (h3/d.c): Settings.System
  putInt peak=1 then min=1, nothing else. targetSdk 22,
  minSdk 30.
- MiraHz OPPO AUTO->FORCED (h3/d.f): shell batch peak=1,
  min=1, user=1 parsed by DravionDirectWrite into System
  putString peak/min + user delete. targetSdk 37, minSdk 30.
- Engine dispatch, Service gate, refresh method all correct:
  Free Fire dispatch 120 fires; write itself is rejected.

Root cause: Android SettingsProvider rejects writes to
non-public Settings.System keys (peak/min_refresh_rate are
not in PUBLIC_SETTINGS) from apps targeting API 23+, with
exactly this exception. Legacy target<=22 apps, system,
shell and root are exempt. WRITE_SETTINGS (Modify toggle)
and WRITE_SECURE_SETTINGS do not lift it; putInt/putFloat
go through the same provider check; direct provider
insert/update/call are checked the same way; writing the
keys in Secure/Global namespace does nothing because
DisplayManager reads the System table. Delete succeeded
because the delete path is not gated the same way.

Conclusion: Modify-settings alone can never write peak/min
from MiraHz (target 37). Working writers: Shizuku shell
(uid 2000) or another shell-identity route (e.g. wireless
debugging pairing). Fix190 removes the false
"Shizuku not needed" promise from UI text and logs the
exact Android-block reason in Diagnostics before falling
back to Shizuku shell. No behaviour change to dispatch,
engine, Service gate or refresh method.

Checker: direct190_issues FAIL Fix189 (2), PASS Fix190
source + re-decoded APK. Invoke 0/0, all-options lost=0.
Phone test pending, GitHub not pushed.

Round 2 (Chowkidar FAIL, same v0.9.140): the Modify OFF
subtitle still said "Write rates without Shizuku" in
strings.xml (dr_modify_settings_sub, also layout default)
and the DravionDirectWrite.refreshSettings smali fallback.
Both now read "Off - Shizuku may still be needed to write
rates", matching the ON subtitle. direct190_issues now
flags that exact phrase in smali and in
res/values/strings.xml (fires on source and re-decoded
APK); it FAILed the round-1 Fix190 with 2 issues and
PASSes round 2. Rebuilt/re-signed same version.

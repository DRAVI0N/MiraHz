# Fix224 v0.9.174 — Bottom card title/button text visible
Base: Fix223 v0.9.173. Parent user-key sign karega, testkey APK hai.
## Problem (phone screenshot 2026-12-26)
- Delete event log bottom card: title "Delete event log?" pale/invisible,
  Cancel/Delete button text pale.
- Backup and restore bottom card: title pale/invisible, Close pale.
  Body/custom content dark readable tha.
## Root cause
- Dono card AlertDialog title/buttons default dialog theme attrs pe the.
  Light app + dark phone night-config mismatch me woh attrs pale resolve
  hue, sheet background pale raha = pale-on-pale.
## Change
- Shared DravionUi.showBottomDialog me fixDialogText224: sheet (drSheet)
  background luminance se title/message colour decide hota hai.
  Light sheet = dark text (#171C11/#44503A), dark/AMOLED sheet = pale
  text (#E9EFE0/#C9D4BC).
- Dialog buttons (-1/-2/-3): accent primary contrast blend (light sheet
  pe darkened, dark sheet pe lightened), allCaps off, alpha 1.
- Sirf alertTitle/message entry-name views + dialog buttons; custom
  content (Backup/Restore green buttons, rate/filter sheets) untouched.
- Immediate apply + posted re-apply (retint post ke baad), taaki retint
  dobara pale na kare. Saare bottom cards ko fayda (delete, backup,
  permission popup, wireless, filter, colour picker).
## Proof (static/build, phone pending)
- Checker224 FAIL Fix223 (12) -> PASS Fix224 source + PASS re-decoded APK.
- Smali verify 227 files/1590 methods/0 source + re-decoded.
- Invoke 0 missing / 0 access source + re-decoded.
- All-options Fix223->224 source + re-decoded PASS lost=0.
- Apktool rebuild ok (purana app-metadata note), zipalign ok,
  testkey v1+v2+v3 true, v3.1/v4 false, 1 signer.
- aapt com.rrs.dravion 0.9.174 minSdk30 targetSdk22.
## Phone test
Diagnostics Delete tap: title + Cancel/Delete saaf dikhe; Settings
Backup tap: title + Close saaf dikhe; light/dark/AMOLED teeno me;
Backup/Restore picker aur Delete confirm kaam kare.

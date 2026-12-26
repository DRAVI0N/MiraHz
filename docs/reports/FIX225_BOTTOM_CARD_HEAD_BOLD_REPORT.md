# Fix225 v0.9.175 — Bottom card head bold
Base: Fix224 v0.9.174. Parent user-key sign karega, testkey APK hai.
## Problem (phone screenshot 2026-12-26)
- Delete event log aur Backup and restore bottom card ka head/title
  normal weight tha. User: "Inka Head Bold Kar".
## Change
- Shared DravionUi.dialogTextWalk224 ke alertTitle branch me title
  pe app bold font (font(ctx,false,700) = space_grotesk_bold) +
  setTypeface(tf, BOLD=1) lagaya. Font resource na mile to DEFAULT
  fallback bhi BOLD style se bold rahega.
- Saare bottom cards ko fayda (delete, backup, permission popup,
  wireless, filter, colour picker) kyunki sab shared
  showBottomDialog se aate hain.
- Message/body normal raha (setTypeface sirf ek, alertTitle pe).
  Fix224 visible-text colours/buttons, custom content untouched.
- Diff scope sirf: DravionUi.smali (alertTitle branch),
  version/changelog/report.
## Proof (static/build, phone pending)
- Checker225 FAIL Fix224 (7) -> PASS Fix225 source + PASS
  re-decoded APK.
- Smali verify 227 files/1590 methods/0 source + re-decoded
  (shared checker me 0.9.175 version add kiya).
- Invoke 0 missing / 0 access source (12140) + re-decoded (12142).
- All-options Fix224->225 source + re-decoded PASS lost=0
  (permissions 18, components 14, layouts 12).
- Apktool rebuild ok (purana app-metadata note), zipalign ok,
  testkey v1+v2+v3 true, v3.1/v4 false, 1 signer.
- aapt com.rrs.dravion 0.9.175 minSdk30 targetSdk22.
## Phone test
Diagnostics Delete tap: "Delete event log?" head bold dikhe;
Settings Backup tap: "Backup and restore" head bold dikhe;
body normal, Cancel/Delete/Close pehle jaise saaf;
light/dark/AMOLED teeno me.

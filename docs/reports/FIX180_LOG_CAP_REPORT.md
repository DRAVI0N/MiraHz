# Fix180 v0.9.130 — Long log cap / rotation

User order (2026-12-26 voice): "bhai agar log bahut zyada
lamba ho gaya to app crash nahi kar jayega?" then "ye bhi
sahi kar de". Base Fix179. Static/build proof only, phone
unproven, GitHub not pushed.

## Check me kya mila

Storage pehle se capped tha (newest ~24000 chars), par cap
append ke BAAD lagta tha:
- Ek huge message pehle poora concat hota tha, phir trim.
- Purana stored log agar kisi wajah se oversized ho (purana
  version/corrupt/restore), append/render/copy/export sab
  usko poora memory me lete the.
- Diagnostics parse har line ka Row banata tha (24k chars me
  hazaaron chhoti lines = slow render), render last 300 tha
  par count matched dikhata tha, rendered nahi.
- Copy clipboard aur export bytes bina cap ke the.

## Change

- `DravionEventLog.capLog(String)`: null-safe, newest 24000
  chars, partial pehli line drop. `capLine(String)`: ek
  message max 1000 chars + "...[trimmed]".
- `log()`: purana log cap karke, message cap karke, phir
  concat, result phir cap. Rotation har append par.
- `get("log")`: capped newest text return — purana oversized
  log pehli read par trim, agla append storage bhi saaf
  likhega. Baaki keys untouched.
- `DravionDiagLog.parse()`: input cap + sirf last 1000 lines
  parse. `currentText()` unfiltered bhi capped (copy/export).
- Render count ab min(matched, 300) = jo asal me dikh raha.
- `DiagnosticsActivity.writeLogTo()`: export bytes se pehle
  cap, pendingLog bhi capped text hi rakhta hai.
- Checker: naya `log_cap_issues` rule. Fix179 FAIL (8),
  Fix180 PASS source + re-decoded.
- versionName 0.9.130, changelog. Diff vs Fix179: sirf
  DravionEventLog + DravionDiagLog + DiagnosticsActivity
  smali + CHANGELOG + apktool.yml + ye report.

Honest limit: SharedPreferences me pehle se pada oversized
log file disk par tab tak rahega jab tak agla log append ya
Clear na ho; read/render/copy/export pehle din se capped
hain, crash/slow path band hai.

## Proof

- Smali checker: FAIL fix179 (8 new-rule issues), PASS
  fix180 source 172 files/1227 methods/0, PASS re-decoded
  APK 172/1227/0. Purane fix143/fix160/fix174 ab bhi FAIL,
  fix131 invoke ab bhi 1 missing (setInterpolator).
- Invoke checker: source 8935 invokes 0/0, re-decoded 8937
  0/0.
- all_options_check fix179->fix180 source aur
  fix179->re-decoded: ALL OPTIONS PASS (classes 169,
  row_ids 348, pref_keys 355, permissions 14, components
  13, layouts 12, lost 0).
- apktool rebuild OK (sirf pre-existing
  app-metadata.properties note), zipalign OK, apksigner
  --min-sdk-version 21: v1/v2/v3 true, v3.1/v4 false,
  1 testkey signer.
- aapt: com.rrs.dravion, vc2147483647, 0.9.130,
  min30/target37, INTERNET 0.

## Phone test pending

Fix179 ke upar install: Diagnostics kholo (count/render
smooth), search/filter, Copy, Export, Clear, phir app
switch karke naye log aane do. Lamba purana log ho to bhi
Diagnostics turant khulna chahiye, crash/slow nahi.

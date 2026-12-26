# Fix188 v0.9.138 — clearApplied VerifyError crash fix
Date: 2026-12-26. Base Fix187.

Phone crash (user log): VerifyError, UsagePoller.clearApplied
[0x7] instance field access on High-half Constant, from
ForegroundDetectorService.onStartCommand; app crashed on open.

Root cause: clearApplied declared .locals 1, so registers were
v0 + p0(this)=v1. Fix186 added const-wide/16 v0, 0x0 +
iput-wide v0, p0, lastDispatch. The wide constant pair is
v0/v1, so its high half overwrote p0/this; iput-wide then read
this as High-half Constant -> whole class rejected.
checkWriter has no wide ops; audit scan of all hand code for
wide dest overlapping params found only this one site.

Fix: .locals 1 -> 2 in clearApplied (pair v0/v1, p0=v2).
No behaviour change otherwise.

Checker strengthened (tools/smali_verify_check.py):
- const-wide high half now tracked (WIDE2CONST token; dead
  joins merge to conflict, live read flags). Previously
  set_reg only marked high half for long/double, so
  const-wide overwriting this was invisible.
- Wide-dest implicit high half bounds-checked (r+1 < nregs).
Proof: checker FAIL Fix187 exactly 1 issue
(clearApplied iput-wide, v1 wide2const vs ref), PASS Fix188.
Proof: smali PASS Fix188 source + re-decoded APK
(179 files/1267 methods/0), invoke source 9240 / re-decoded
9242 0/0, all-options Fix187->188 + re-decoded lost=0,
rebuild OK (pre-existing app-metadata note), zipalign OK,
apksigner v1+v2+v3 true v4 false 1 testkey signer, aapt
com.rrs.dravion 0.9.138 min30 target37 INTERNET=0.
Diff vs Fix187: UsagePoller.smali, CHANGELOG, apktool.yml,
this report only. Phone test pending, GitHub not pushed.

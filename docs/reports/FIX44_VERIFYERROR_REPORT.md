# Fix44 — VerifyError launch crash fix, version 0.8.5

## Crash
Fix43 v0.8.4 crashed on launch: ART rejected `com.rrs.dravion.ui.DravionUi`
because `applyBackTransition(Activity)` and `gridColumns(Context)` each had
`[0x2] copyRes1 v0<- result0 type=Undefined` — a `move-result-object v0`
with no preceding invoke producing a result.

## Root cause
A Fix43 edit script meant to stop animation/grid-density changes from
forcing activity recreation replaced the invoke lines

    invoke-static {p0}, DravionUi;->animation(Context)String
    invoke-static {p0}, DravionUi;->grid(Context)String

inside `applyBackTransition` and `gridColumns` themselves with
`const-string v2, ""`, but left the following `move-result-object v0`
in place. Apktool assembles that happily; ART's verifier does not.
The pre-Fix44 checker modelled a missing pending result as UNKNOWN,
so it reported 0 issues on the crashing code.

## Fix
Restored both invokes (animation intensity and grid density are read
live again, exactly as in Fix42; all other Fix43 bug fixes untouched).
Diff vs Fix43: two lines in DravionUi.smali, version 0.8.4 -> 0.8.5,
this report, CHANGELOG. Checker upgraded in tools/ (outside source).

## Checker upgrade (tools/smali_verify_check.py)
Result-register validity is now modelled: pending result is tracked
as the set of values arriving from every predecessor edge (None = no
result produced). `move-result*` errors unless the set is exactly one
matching non-void type — stray move-result after void invoke, const,
branch, duplicate consumption, and paths that skip the invoke are all
reported as Undefined result, matching ART.

Proof:
- Fix43 DravionUi: exactly 2 issues, applyBackTransition + gridColumns
  (the crash), 55 files / 367 methods.
- Fix42: 0 issues. Fix44 source: 0 issues.
- Regression: Fix28 10 issues, Fix29 9, Fix30 8 (previous crashes
  still reproduced).
- Full syntactic audit of all 26,140 move-result instructions in all
  smali roots: Fix43 exactly 2 invalid (the crash sites), Fix44 0.

## Device test
Launch (must not crash), tab switches, grid density change in
Appearance (Compact/Default/Large apply), back transition from
category detail at Low/Medium/High animation, sheets open/dismiss.

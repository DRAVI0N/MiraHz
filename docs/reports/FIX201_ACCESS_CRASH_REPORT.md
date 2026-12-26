# Fix201 v0.9.151 - IllegalAccessError onUnbind crash

## Crash (phone, 2026-12-26)
java.lang.IllegalAccessError: Field
'com.rrs.dravion.ui.DravionEngine.unbindKeepAlivePending' is
inaccessible to DravionAccessibilityService, at onUnbind.

## Root cause
Field declared `.field static` (package-private) in ui package;
AccessibilityService in services package sget/sput it (3 sites).
apktool assembly does not check ART access rules; first unbind
killed the process. This predates Fix200 (keep-alive debounce).

## Fix
- Field now `.field public static`. No behaviour change.
- Full-tree audit script over every smali class (2318 classes,
  111295 refs): private / package-private / protected
  cross-package field+method refs and non-public class refs to
  com.rrs.dravion targets. Only those 3 sites were illegal.
- Checker access201_issues added to smali_verify_check.py with
  the same audit; FAIL Fix200 (3 issues) -> PASS Fix201.

## Proof (static/build, phone pending)
See delivery report: checker, invoke, all-options, rebuild,
zipalign, testkey v1+v2+v3, re-decoded checker.

## Phone test
Install over Fix200, toggle Accessibility off/on, update-install
rebind, Service on/off: no crash, keep-alive rebind still works,
Free Fire 120Hz. Wireless Fix200 test still owed (Shizuku
authorized + Wireless off, Test connection, grant log).

# Fix210 v0.9.160 - LinkageError final override crash

## Cause
Fix209 in-app hosting added `getApplication()` overrides to
CategoryDetailActivity and DiagnosticsActivity to delegate to the
host. `Activity.getApplication()` is final; ART throws LinkageError
at class load (phone crash, ViewPager measure -> fragment attach).

## Fix
- Removed both overrides.
- Category ViewModel caller now reads Application from host209 when
  hosted, else from itself (in-app instance is unattached, so its
  own getApplication() would be null).
- Diagnostics had no internal getApplication caller.
- Checker `final210_issues`: audits every bundled class hierarchy
  plus known framework finals (Activity/ContextWrapper/View) for
  final-method overrides.

## Proof (static/build, phone pending)
- Checker: FAIL Fix209 (2 final210) -> PASS Fix210 source
  (218 files/1532 methods/0) + PASS re-decoded APK.
- Invoke 0 missing / 0 access. All-options Fix209->210 lost=0.
- Rebuild + zipalign + testkey v1+v2+v3 (parent signs user key).

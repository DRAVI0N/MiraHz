# Fix40 — Remove dead legacy GitHub links (v0.8.1)

## User decision
"Just remove the two dead legacy GitHub links." Testkey signing and max
versionCode (2147483647) kept unchanged, per the same decision.

## What the links were
Both URLs lived in `smali/k3/e.smali`, a synthetic `View.OnClickListener`
for the legacy `PermissionsActivity`, dispatched by an int field `d`
(packed-switch 0..5):

- `d=2` (:pswitch_3) opened the old upstream permissions README
  (originally `github.com/migdiluca/SmartHertzPermissions/.../README.md`,
  repointed to `https://github.com/migdiluca` in Fix32).
- `d=0` (:pswitch_5) opened the old Nonroot APK download
  (originally `.../releases/latest/download/SmartHertz-Nonroot.apk`,
  likewise repointed in Fix32).

Other cases open system settings (write-settings, app details, usage
access) or start the grant thread; `d=3` was already an intentionally
empty legacy purchase action.

## Reachability
The listener class is orphaned dead code: nothing in any smali root
instantiates `Lk3/e;` (grep across smali, smali_classes2/3/4 hits only
the class itself — already true in the original W17 source). The current
`PermissionsActivity` is hand-written, binds its own buttons
(`dr_perm_*_btn`) to itself as listener, and never references `k3/e`.
No layout contains the legacy buttons. So there were no visible dead-end
taps to remove; the URLs were unreachable strings in shipped dex.

## Removal approach
Both switch cases are now intentionally empty `return-void`, following
the existing precedent of the removed legacy purchase case in the same
method. The class and the rest of the legacy flow are untouched (user
asked for links only); no layout changes, so no layout risk.
Orphaned strings (`download_button`, `unsupported_*`) were left in place:
they contain no URLs and removing them would churn `public.xml` IDs for
no benefit.

## Verification
- `tools/smali_verify_check.py`: 0 issues on edited `k3/e.smali`, all
  Dravion* smali, and smali re-decoded from the shipped APK.
- Grep proof: no `migdiluca` in fix40 source (excluding historical
  reports/original apktool data), re-decoded APK, or dex strings.
  Remaining `github.com` strings are font licence URLs in
  `assets/licenses/` (JetBrains Mono, Space Grotesk OFL notices).
- Apktool build, zipalign `-p -f 4`, testkey v1+v2+v3 on / v4 off,
  badging: com.rrs.dravion, versionCode 2147483647, versionName 0.8.1,
  minSdk 30, targetSdk 37. Installs over v0.8.0, data kept.

## Files changed (vs fix39)
- `smali/k3/e.smali` (two cases emptied)
- `apktool.yml` / `apktool.json` (0.8.0 -> 0.8.1)
- `CHANGELOG.md`, this report

# Fix99 - Remove trial/root/license leftovers, version 0.9.49

User request (voice, Roman Hinglish): check for trial, permission/license check and
store code; first find and report, then delete root and all license/trial things.
Font licence: remove if not needed, keep if needed. (Clarified: font, not phone.)

## Done-when checklist

- [x] Legacy trial cleanup removed (`expiredDate` / `freeTrialShown` in MainApplication).
- [x] Empty legacy purchase action removed (dead Permissions click chain k3/e, k3/h, k3/g,
      including its `su -c pm grant ...` / deviceidle whitelist commands; no callers existed).
- [x] RootBeer root detection removed: n3/a + n3/b (root package lists incl. billing/license
      package names), o3/a logger, com/scottyab/rootbeer/RootBeerNative, native
      lib/arm64-v8a/libtoolChecker.so.
- [x] Only caller (h3/c display-mode detection) no longer root-checks and no longer runs the
      legacy `su -c dumpsys display` probe; it keeps the modes detected via Display API and
      continues to the existing device-database fallback. No unauthorised su is introduced;
      behaviour on a non-rooted phone is unchanged (the su probe only ran when rooted and
      <=2 modes were detected).
- [x] No active trial/billing/subscription/premium code existed; none added. Manifest has no
      billing/store service; no INTERNET permission.
- [x] Font OFL texts KEPT on purpose: JetBrains Mono and Space Grotesk fonts are bundled
      (res/font/*.ttf) and used across the UI, and the SIL Open Font License requires the
      licence/copyright notice to accompany redistributed copies of the fonts. Removing the
      texts while shipping the fonts would break the licence terms. They are plain text
      notices, not a licence check. The user's own overlay font (assets/dravion_bold.ttf)
      is unchanged.
- [x] Refresh engines preserved: Shizuku, Usage Access, Accessibility untouched. The only
      remaining `"su"` strings are shell-type enum names inside the bundled Shizuku library
      (p3), not root detection or a root command path used by Dravion.
- [x] Grep proof clean for expiredDate/freeTrialShown/rootbeer/scottyab/checkForRoot/
      toolChecker/InAppBilling/legacy purchase in source and re-decoded APK.
- [x] smali_verify 0 issues (edited files + non-views Dravion tree), invoke_target
      0 missing / 0 access problems, source and re-decoded shipped APK.
- [x] Package com.rrs.dravion, versionName 0.9.49, versionCode 2147483647, minSdk 30,
      targetSdk 37, testkey v1+v2+v3, v4 off, zipalign OK.

## Probable bugs checked 1 by 1

1. Dangling references to deleted classes: grep for Ln3/, Lo3/, Lk3/e;, Lk3/h;, Lk3/g;,
   rootbeer in whole tree = none; invoke_target 0 missing confirms.
2. Register merge at the edited h3/c branch: v9 set to p2 on both paths before :cond_9;
   smali_verify 0 on h3/c.
3. MainApplication locals: reduced to 0 after removing the prefs block; DravionEngine.init
   still called.
4. Native lib removal breaking loadLibrary: the only loader was RootBeerNative, also deleted;
   no other loadLibrary/toolChecker reference remains.
5. Baseline profile referencing deleted classes: grep of assets/dexopt/baseline.prof = 0 hits.
6. Display-mode detection losing rates: only the rooted su-dumpsys extra probe is gone;
   Display API modes + device database fallback unchanged. On the user's non-rooted
   ColorOS phone this path never ran.
7. Permissions flow losing a grant path: deleted k3/e chain had no callers (dead code);
   current Permissions UI, Shizuku grants and Settings entry untouched.
8. Font licence removal breaking terms: kept, see above.

## Not tested

Not tested on Dravion's phone. Phone check: install over 0.9.48 (App info 0.9.49), app opens,
App List rates still show, per-app rate apply/restore, Shizuku/Usage/Accessibility engines,
overlay still works.

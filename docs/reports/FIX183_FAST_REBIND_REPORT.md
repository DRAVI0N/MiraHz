# Fix183 v0.9.133 — Fast Accessibility rebind

Base: fix182. Static/build proof only, phone unproven, GitHub nahi.
Chowkidar parent karega.

## Problem (phone log 01:55)
Update ke baad Accessibility kuch second dead: system unbind
karta hai, keep-alive rebind khud fast (~1-3s) par trigger
late tha — pehla boot/package self-check 20s, retries 30s,
shell sleep 1, post-rebind re-sync 2s, 45s throttle dusre
disconnect (01:56:06) ko block karta tha, onUnbind par koi
trigger nahi tha. Minimize karke wapas aana trigger bana.

## Fix (approved plan)
1. Boot/package self-check pehla 20s -> 3s, retries 10s/30s.
   FGS start path same, sirf timing.
2. Rebind shell sleep 1 -> sleep 0.3, phir enabled list
   verify; component missing ho toh sleep 1 fallback retry.
3. Post-rebind re-sync 2s -> 500ms. onServiceConnected pehle
   se immediate sync karta tha, rakha + checker-guarded.
4. Throttle bypass disconnect/package ke liye, max 3/5min
   window; 45s throttle baaki sab par waisa hi.
5. onUnbind se debounced 1s keep-alive schedule.
   Bypass gate: component enabled list me ho (manual
   toggle-off se ladai nahi), engine=Accessibility aur
   Service ON keepAliveAccessibility me check hote hain.
6. Checker naya fast_rebind_issues rule.

Expected: dead window ~20s+ se ~2-4s. Phone proof pending:
update karke bina app khole Diagnostics log, restart test,
manual Accessibility toggle-off par re-enable nahi hona
chahiye.

## Proof
- Smali checker: FAIL fix182 12 issues (naya rule),
  PASS fix183 177 files/1250 methods/0; re-decoded APK PASS
  177/1250/0. Checker ne pehle ek wide-register trap bhi
  pakda (v3 = v2 wide pair ka high half), v5 se fix.
- Invoke checker: source 9088 invokes 0/0, re-decoded 9090 0/0.
- all_options fix182->fix183 source aur fix182->re-decoded
  dono ALL OPTIONS PASS: classes 174, row_ids 353,
  pref_keys 360, permissions 14, components 13, layouts 12,
  lost 0.
- apktool rebuild OK (sirf pre-existing app-metadata.properties
  note), zipalign -c OK, apksigner --min-sdk-version 21:
  v1/v2/v3 true, v3.1/v4 false, 1 testkey signer.
- aapt: com.rrs.dravion, vc2147483647, 0.9.133, min30/
  target37, INTERNET 0. Old-names grep 0 code/manifest/res.
- Diff 182->183: DravionBootStart, DravionEngine,
  DravionEngine$KeepAlive, DravionAccessibilityService,
  CHANGELOG, apktool.yml, report.

## Chowkidar FAIL round (same version)
Throttle branch ulta tha: elapsed<45s par :done (bypass
unreachable), elapsed>=45s par bypass cap consume hota tha
aur normal sync bhi rukta tha. Fix: if-gez :throttle_ok,
bypass block fallthrough (elapsed<45 reachable), >=45 cap
consume kiye bina throttle_ok. Checker fast_rebind_issues
me reachability rule: FAIL old183 1 issue, PASS new183 +
re-decoded.

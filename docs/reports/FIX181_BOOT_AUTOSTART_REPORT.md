# Fix181 v0.9.131 — Boot auto-start (background, no screen)

Base: fix180. Static/build proof only, phone unproven, GitHub nahi.
Chowkidar parent karega.

## Probable bugs (pehle list, phir fix)
1. FGS DidNotStartInTime crash (Fix119/120): boot se delayed/Handler
   FGS start = background ban + promotion timeout. Fix: start sirf
   synchronously BootReceiver.onReceive ke andar (BOOT_COMPLETED /
   MY_PACKAGE_REPLACED FGS-exempt), service promote-first (existing
   g() ladder), boot-wait already-promoted recheck.
2. Shizuku/Accessibility boot pe ready nahi: detectorMode "none" ->
   pehle app open tak kuch nahi. Fix: boot-wait FGS, 5s recheck,
   max 36 (3 min), phir stop. Accessibility healthy -> FGS stop,
   usage ready -> polling start.
3. Engine.sync stop() boot-wait FGS ko beech me maar deta (keep-alive
   retry sync). Fix: UsageAccess.stop guard (bootWaitActive + toggle
   ON + Service ON + mode != accessibility -> skip).
4. Service OFF / toggle OFF par start: dono gate onBoot, boot-wait
   recheck aur self-check me.
5. Bound-but-dead Accessibility after boot: boot self-check 20s/50s/
   90s event proof; dead -> markFallbackFromBoot + Usage fallback +
   ek notification (mirahz_selfcheck channel), popup duplicate nahi.
6. Settings toggle search/backup se gayab: filter arrays index 20,
   backup whitelist + boolean list dono me dr_boot_autostart.
7. Smali wide-register merge naye Java class me: eventAgeSec alag
   method, checker 0.

## Kya bana
- Naya DravionBootStart (+Recheck/$1/$2/ServiceRecheck, Java compile
  -> dex -> baksmali): pref dr_boot_autostart default ON, onBoot,
  boot self-check, notification, Settings bind (row tap = toggle).
- BootReceiver: DravionBootStart.onBoot delegate (guarded).
- UsageAccess: bootWindow/bootWaitActive fields, startForMode boot
  gate, startBootWait (sirf boot window), stop guard.
- ForegroundDetectorService: bootWait/bootWaitAttempts, dr_boot_wait
  extra, bounded recheck schedule, bootRecheck().
- DravionSelfCheck: markFallbackFromBoot/clearFallbackFromBoot.
- Settings: Engine group me "Start after restart" row + jelly switch
  (English, subtitle "Run in the background after phone restart"),
  search keywords boot/restart/reboot.
- Backup: dr_boot_autostart include (purana backup bina key = ON).

## Proof
- Smali checker: FAIL fix180 17 issues (naya boot_autostart rule),
  PASS fix181 177 files/1248 methods/0; re-decoded APK PASS 177/1248/0.
  Purane fix143/fix160/fix174 ab bhi FAIL, fix131 invoke ab bhi 1 missing.
- Invoke checker: source 9076 invokes 0/0, re-decoded 9078 0/0.
- all_options fix180->fix181 source aur fix180->re-decoded dono PASS:
  classes 169->174, row_ids 348->353, pref_keys 355->360,
  permissions 14, components 13, layouts 12, lost 0.
- apktool rebuild OK (sirf pre-existing app-metadata.properties note),
  zipalign -c OK, apksigner --min-sdk-version 21: v1/v2/v3 true,
  v3.1/v4 false, 1 testkey signer.
- aapt: com.rrs.dravion, vc2147483647, 0.9.131, min30/target37,
  INTERNET 0. Old-names grep 0.

## Phone test pending
Fix180 ke upar install, Settings toggle ON dikhe; phone restart,
app mat kholo, 1-2 min baad Free Fire/other app rate check +
Diagnostics log (Boot auto-start mode, self-check result); toggle
OFF restart (start nahi); Service OFF restart (start nahi);
Accessibility band karke restart (fallback + notification);
Light/Dark/AMOLED Settings screenshot.

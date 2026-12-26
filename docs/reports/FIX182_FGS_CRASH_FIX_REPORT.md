# Fix182 v0.9.132 — FGS DidNotStartInTime crash fix

Base: fix181. Static/build proof only, phone unproven, GitHub nahi.
Chowkidar parent karega. Boot toggle rakha (unchanged).

## Crash evidence
Phone: ForegroundServiceDidNotStartInTimeException,
ForegroundDetectorService. Log me "FGS promotion ok" kai baar,
boot deferred purana, crash ke aas-paas naya boot start nahi —
yani crash boot path se nahi, repeated start se hai.

## Har startForegroundService path audit
Sirf 2 sites, dono UsageAccess me:
1. startForMode (Engine.sync -> usage mode; gates: usage +
   granted + appForeground/bootWindow/Activity, warna deferred)
2. startBootWait (sirf bootWindow ke andar)
Koi aur caller nahi (grep poora smali tree). Service side:
onCreate g() first, onStartCommand g() first — par do hole:

## Root
1. g() fgStarted=true par bina startForeground() call kiye
   return true karta tha. Android har startForegroundService()
   ko fresh contract maanta hai: service pehle se foreground
   ho tab bhi onStartCommand ko startForeground() dobara call
   karna padta hai, warna ~5s baad DidNotStartInTime process
   kill. Repeated sync/fallback starts (mode flip, self-check,
   keep-alive) exactly yahi hit karte the — promotion ok log
   ke baad bhi crash, isiliye boot log nahi dikha.
2. fgFailed latch: onStartCommand fgFailed dekh ke bina
   promote kiye h()+stopSelf return karta tha — wahi crash.
3. onCreate promotion fail par stopSelf(): onStartCommand
   retry succeed ho tab bhi service mar sakta tha; aur heavy
   init skip hone se retry-success path me prefs/receivers
   null rehte.

## Fix
- g(): hamesha promotion ladder chalao (3-arg specialUse full,
  3-arg minimal, 2-arg last resort); fgStarted sirf log dedupe.
  Success par fgFailed clear.
- onStartCommand: fgFailed short-circuit hata, hamesha g()
  pehle, phir disable/mode/boot-wait/polling decide.
- onCreate: promotion fail par stopSelf nahi; latch + return,
  onStartCommand retry karta hai.
- initOnce(): heavy init alag method, guard flag; onCreate
  success par wahi, warna polling se pehle onStartCommand me.
- Checker naya fgs_repromote_issues rule (2 start sites audit,
  g early-return, fgFailed-before-g, onCreate stopSelf,
  initOnce) — tokens re-decode survive karte hain.

## Proof
- Smali checker: FAIL fix181 5 issues (naya rule),
  PASS fix182 177 files/1249 methods/0; re-decoded APK PASS.
- Invoke checker, all_options, rebuild, zipalign, apksigner,
  aapt: build ke baad neeche update.
- Invoke checker: source 9075 invokes 0/0, re-decoded 9077 0/0.
  Purane fix143/fix160/fix174 ab bhi FAIL, fix131 invoke ab
  bhi 1 missing.
- all_options fix181->fix182 source aur fix181->re-decoded
  dono ALL OPTIONS PASS: classes 174, row_ids 353,
  pref_keys 360, permissions 14, components 13, layouts 12,
  lost 0.
- apktool rebuild OK (sirf pre-existing app-metadata.properties
  note), zipalign -c OK, apksigner --min-sdk-version 21:
  v1/v2/v3 true, v3.1/v4 false, 1 testkey signer.
- aapt: com.rrs.dravion, vc2147483647, 0.9.132, min30/
  target37, INTERNET 0. Old-names grep 0.
- Diff 181->182: sirf ForegroundDetectorService.smali +
  CHANGELOG + apktool.yml + report. Boot toggle untouched.

## Phone test pending
Fix181 ke upar install; app baar-baar open/close, engine
switch Usage<->Accessibility, Service ON/OFF, restart bina
app khole 1-2 min, phir Diagnostics log — DidNotStartInTime
crash nahi aana chahiye, "FGS promotion ok" ek baar per
service start, rate kaam kare.

# Fix215 v0.9.165 - Log spam dedupe

## User log (16:42)
- Theme applied same signature baar baar (process restart pe
  in-memory shouldLogTheme reset ho jata tha).
- Har app switch pe Auto/restore line.
- Pull refresh: apps reloaded 1-2s gap pe repeat.

## Fix (sirf log, function same)
- DravionEventLog.log(): Theme applied signature diag prefs
  last_theme_sig me persistent; same signature dobara log
  nahi, change pe log. Pull refresh success last_pull_ms,
  60s ke andar repeat suppress.
- DravionEventLog.record(): prev fg/req padh ke Auto->Auto
  (alag app, same Auto/restore) pe log line suppress; fg/req/
  reason/time state phir bhi update. Hz->Auto, Auto->Hz,
  Category off/Auto transitions aur pehla record log hota hai.
- clear() last_theme_sig + last_pull_ms remove karta hai,
  taaki clear ke baad theme/pull ek baar phir log ho.

## Proof (static/build, phone pending)
- Checker log215: FAIL Fix214 (12 issues) -> PASS Fix215
  source (219 files/1549 methods/0) + PASS re-decoded APK.
- Invoke 0 missing / 0 access. All-options Fix214->215 PASS
  lost=0.
- Rebuild/zipalign/testkey v1+v2+v3, parent user key sign.
- aapt com.rrs.dravion 0.9.165 min30 target22.

Phone test: app band-khol/theme same - Theme applied ek hi
baar; Auto apps switch - Auto/restore repeat nahi, Free Fire
120Hz aur wapas Auto pe line aaye; pull refresh baar baar -
60s me ek hi success line.

# Fix216 v0.9.166 - Anim idempotent + pill toasts

## Root cause (Fix215)
- Animation Scale: har Apply/Reset click naya thread, koi
  in-flight guard nahi, same value par bhi shell write dobara.
  2-3 click = concurrent Wireless/Shizuku capture race,
  rc/readback mismatch = fail toast, value same hone par bhi.
- Toast: 14 plain makeText sites (13 com.rrs + k3/f), har jagah
  purani system style.

## Fix
- Apply pehle current scale readback (Settings.Global w/t/a
  check). Same hai to shell write skip, prefs save,
  "Animation scale already applied" toast. Alag hai to hi
  Wireless-first capture, fail par Shizuku fallback (same).
- In-flight guard (synchronized claim) + latest-value pending
  queue: Apply chal raha ho to repeat click naya thread/shell
  nahi chalata; same pending drop, alag pending current ke
  baad ek hi worker loop me apply (toast context bhi pending
  wala). Apply/Reset/backup-restore/restore sab ek queue se.
- Shell capture fail/rc=-1/readback garbled par bhi final
  readback match hai to success, fail toast nahi.
- Service OFF par scale rehta hai (restore route change nahi,
  sirf queue se guzarta hai).
- Saare toast ek shared DravionPillToast helper se:
  pull-refresh waveform pill style - drCard accent-mapped
  surface, 20dp fully rounded, accent waveform left,
  colorOnBackground 13sp semibold, Light me soft elevation
  (Motion shadows on), Dark/AMOLED elevation 0, AMOLED
  #0C0C0C/#EDEDED. Duration har site ka same rakha.
  Plain makeText sirf helper ke andar exception fallback hai.
  Background thread se aaye to main thread par post hota hai.

## Proof (static/build, phone pending)
- Checker216: FAIL Fix215 (56 issues) -> PASS Fix216 source
  + PASS re-decoded APK (0 issues).
- Smali verify: 222 files / 1560 methods / 0 issues
  (Fix215: 219/1549/0). Invoke: 0 missing / 0 access
  (source 11833 invokes, re-decoded 11835).
- All-options Fix215->216 PASS lost=0 (classes 216->219,
  row_ids 386, pref_keys 396, permissions 18, components 14).
- Rebuild apktool, zipalign OK, testkey v1+v2+v3 true,
  v4 false (apksigner --min-sdk-version 22 se sign/verify,
  warna minSdk30 par v1/v2 strip ho jata hai).
- aapt: com.rrs.dravion, versionName 0.9.166,
  versionCode 2147483647, minSdk 30, targetSdk 22.

Phone test: same value Apply 2-3 baar - har baar "already
applied" pill toast, fail nahi; value badal ke tez-tez Apply -
last value lage, fail toast nahi; alag-alag jagah toast
(Settings/Permissions/Diagnostics/wireless) - sab waveform
pill style, Light/Dark/AMOLED + accent change par rang match.
Custom-view toast Android par targetSdk 22 ki wajah se allowed
hai, phir bhi background (service) toast phone par confirm
karna hai; pill na bane to plain fallback aayega.

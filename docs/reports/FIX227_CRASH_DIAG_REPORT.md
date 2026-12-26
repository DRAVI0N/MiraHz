# Fix227 v0.9.177 — Crash pe Diagnostics + Backup
Base: Fix226 v0.9.176. Parent user-key sign karega, testkey APK hai.
## Problem (user 2026-12-26)
- "Agar kisi karan se app crash bhi ho to Diagnostic page
  kholna chahiye aur uspe backup options hona chahiye."
- Pehle koi uncaught-exception handler nahi tha: crash pe app
  band, Diagnostics/Backup tak pahunchne ka koi rasta nahi agar
  crash launch pe hi ho. Backup card sirf backup mode/sheet me
  tha, Diagnostics page pe nahi.
## Change
- Naya DravionCrash227 (Thread.UncaughtExceptionHandler),
  MainApplication.onCreate me engine init se pehle install,
  prev default handler wrap karke hamesha last me delegate
  (system crash dialog/process kill behaviour same; prev null
  ho to killProcess+exit fallback).
- Crash pe: crash_pending227/time/info SharedPreferences me
  commit() sync (kill ke baad bhi bache), DravionDiag.logError
  se Diagnostics log + LAST ERROR, phir application context se
  standalone DiagnosticsActivity launch NEW_TASK|CLEAR_TASK
  (TabActivity in-app intercept bypass, crashing Tab neeche
  build nahi hota).
- Launch block ho (background restriction) to pending flag se
  next TabActivity launch Diagnostics kholta hai aur Tab
  finish hota hai (consumePending227, super.onCreate ke baad).
- Loop guard: pending rehte 15s ke andar dusra crash
  (Diagnostics khud crash) relaunch nahi, pending clear +
  crash_loop227 flag; in-process double crash bhi ek hi baar
  handle. App crash-loop me brick nahi hoga; Settings >
  Diagnostics/Backup manual rasta hamesha khula.
- Diagnostics page: info card ke baad "Backup and restore"
  card (Backup/Restore buttons, same picker/restore-confirm
  flow), phir toolbar + event log. Fallback page pe bhi
  Backup/Restore + Back. Backup sheet me title duplicate nahi
  (title sirf diagnostics mode me).
- Standalone Diagnostics onCreate stale host209/instance209
  clear + pending consume, taaki views/pickers/Backup isi
  real Activity se chalein.
- Diff scope: naya DravionCrash227, MainApplication,
  TabActivity onCreate guard, DiagnosticsActivity
  (onCreate/buildContent/backupCard/fallback), version/
  changelog/report. Shared checker me 0.9.177 version add.
## Proof (static/build, phone pending)
- Checker227 FAIL Fix226 (24) -> PASS Fix227 source + PASS
  re-decoded APK.
- Smali verify 228 files/1596 methods/0 source + re-decoded
  (wide-register merge + nested catchall assembler issues
  checker/build ne pakde, handle227 alag method karke fix).
- Invoke 0 missing / 0 access source + re-decoded;
  all-options Fix226->227 source + re-decoded PASS lost=0
  (permissions 18, components 14, layouts 12).
- Apktool rebuild ok (purana app-metadata note), zipalign ok,
  testkey v1+v2+v3 true, v3.1/v4 false, 1 signer.
- aapt com.rrs.dravion 0.9.177 minSdk30 targetSdk22.
- Device test Muse ne nahi kiya; phone test pending.
## Phone test
Diagnostics kholo: info ke neeche Backup and restore card,
Backup/Restore picker kaam kare. Crash test (agar koi crash
mile): Diagnostics page khud khule, LAST ERROR + log me crash
entry, Backup/Restore wahi se kaam kare; Back ke baad app
normal khule, baar-baar Diagnostics na khule (loop nahi).

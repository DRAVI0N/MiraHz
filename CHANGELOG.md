## 0.12.2 — 2026-12-28
- Immersive status bar throughout the whole app (transparent edge-to-edge, accent-tinted background flows under the bars, every screen).
- Search bars match the app UI (shared card-surface search field with accent glow/focus ring on App List, Settings, Diagnostics); filter circle and unselected chips on card surface.
- MiraHz scratch se banaya gaya hai — built from scratch as an original Java + Jetpack Compose app (since 0.11.0); no copied code/assets/branding.

## 0.12.1 — 2026-12-28
- 9 new distinct category icons; categories accuracy (known-apps list, package/label guess, manual move with backup); minor fixes (empty count, larger text, hint, TalkBack, auto list refresh, dead strings removed).

## 0.12.0 — 2026-12-28
- All-Android-phones improvements: Xiaomi method, 144/165Hz panels, LTPO fix, popup hold for all brands, per-brand permission guidance.

## 0.11.9 — 2026-12-28
- Accessibility "Not working" fix (proven config restored, interactive-windows flag set at runtime after bind, crash-proof service).

## 0.11.8 — 2026-12-28
- Popup hold: Game Space/floating popups no longer drop Free Fire from 120Hz to Auto.

## 0.11.7 — 2026-12-27
- New-skills audit: 21 confirmed bugs fixed (engine/wireless, backup/data, UI).

## 0.11.6 — 2026-12-27
- Navigation dock glow matching reference (accent dash + soft tilted glow), Value Bubble sliders everywhere.

## 0.11.5 — 2026-12-27
- MiraSoft Rounded font everywhere, old fonts deleted.

## 0.11.0 – 0.11.4 — 2026-12-27
- Scratch rebuild in Java + Jetpack Compose, same package/settings; diagnostics, pill, AMOLED, backup and crash-report fixes.

## 0.9.179 (Fix229) — 2026-12-26
- Samsung phone navigation bar ke saath dock ke peeche dark
  square slab fix (user photo). Root cause: dock 72dp tall,
  outline radius 36dp = exactly half height (One UI rectangular
  shadow fallback) + Motion Glow dock elevation 14dp.
  Ab outline radius half-height se just under capped, dock
  shadow Subtle 2 / Strong 3 / Glow 4dp capped, XML dock
  translationZ 2dp. Dock glow/pill/nav inset unchanged.
- Checker229 FAIL228 PASS229 source + re-decoded APK.

## 0.9.178 (Fix228) — 2026-12-26
- Diagnostics log ke end wala bada grey shadow blob fix (user
  screenshot: "Logs ke end me Iye shadows ko fix kar"). Root
  cause: event-log card page ka sabse tall (300 rows) aur last
  card hai; uski 4dp elevation + Motion glow walk (dr_diag_card
  naam me _card, Glow level) shadow ko 96dp bottom padding me
  dock ke upar huge grey blob bana deti thi. Ab log card FLAT:
  buildCard elevation/translationZ 0, aur DravionMotion flat
  list me dr_diag_card (retint walk shadow wapas nahi layega).
  Bottom padding (dock clearance) aur baaki cards same.
- Checker228 FAIL227 (7) PASS228 source + re-decoded APK.

## 0.9.177 (Fix227) — 2026-12-26
- Crash recovery: kisi bhi karan app crash ho to Diagnostics
  page khulega aur uspe Backup/Restore options honge (user
  order). MainApplication me sabse pehle uncaught-exception
  handler (DravionCrash227): crash pending/time/info sync
  commit, Diagnostics log me crash entry, phir standalone
  Diagnostics launch (NEW_TASK|CLEAR_TASK, app context).
  Launch block ho to next app launch Tab ki jagah Diagnostics
  kholega. Loop guard: 15s ke andar dusra crash (Diagnostics
  khud crash) relaunch nahi karega, pending clear — crash
  loop se app brick nahi hoga. Prev handler ko hamesha
  delegate (system crash handling same).
- Diagnostics page pe Backup and restore card (info ke baad,
  log se pehle); fallback page pe bhi Backup/Restore buttons.
  Standalone Diagnostics stale in-app host clear karta hai.
- Checker227 FAIL226 (24) PASS227 source + re-decoded APK.

## 0.9.176 (Fix226) — 2026-12-26
- App List grid me AUTO tag dikhega: Auto selected app ke naam
  ke neeche neutral AUTO pill (list view jaisa), custom rate pe
  60/90/120Hz tag pehle jaisa. Fix168 ka grid AUTO hide reverse
  (user: "Agar Auto Selected he to Nhi Dikha Raha Fix kar").
  Text + visibility har bind set, recycled tile stale nahi.
- Checker226 FAIL225 (8) PASS226 source + re-decoded APK.

## 0.9.175 (Fix225) — 2026-12-26
- Bottom card head bold: Delete event log / Backup and restore
  (aur saare bottom cards) ka title (alertTitle) ab app bold font
  (weight 700) + BOLD style me hai. Message/body normal raha,
  Fix224 visible-text colours/buttons same.
- Checker225 FAIL224 (7) PASS225 source + re-decoded APK.

## 0.9.174 (Fix224) — 2026-12-26
- Bottom card title/button text visible: Delete event log aur
  Backup and restore card ka title + Cancel/Delete/Close pale
  invisible tha (light app + dark phone dialog theme mismatch).
  Ab shared showBottomDialog sheet luminance se title/message
  dark/pale aur buttons contrast accent set karta hai, retint
  ke baad posted re-apply bhi. Custom content untouched.
- Checker224 FAIL223 (12) PASS224 source + re-decoded APK.

## 0.9.172 (Fix222) — 2026-12-26
- Permissions page icons complete: Setup = build (wrench),
  Battery unrestricted = battery_charging_full (bolt cutout),
  dono naye 24dp vector, theme tint. Ab 8 cards ke 8 alag icons:
  accessibility/usage/tune/wifi/terminal/build/notifications/
  battery_charging. Text/buttons/grant actions same.
- Checker222 FAIL221 (8) PASS222 source + re-decoded APK.

## 0.9.171 (Fix221) — 2026-12-26
- Diagnostics redesign: vector icons, slim pill header + back, icon toolbar (Refresh/Copy/Export/Delete confirm bottom card), rounded search + Filter/Pause-Play, grouped log rows xN tap expand, level icons, dock bottom padding.
- Normal log events Info (not Warning); FGS duplicate start guard.
- Permissions cards: vector icon tiles (accessibility/usage/tune/wifi/terminal/shield/notifications/battery).

## 0.9.170 (Fix220) — 2026-12-26
- Backup/Rules page bada BACK button hata, Diagnostics Back bhi
  hata (Refresh/Clear rahe); wapas system Back/dock se.
- In-app pages (Backup/Diagnostics/Rules/Category) seamless:
  container full-bleed opaque background, peeche Settings/AppList
  duplicate nahi dikhega; content header ke neeche/dock ke upar
  padding se, header shrink ke baad post-adjust.
- Title duplicate fix: in-app page open ho to onResume applyPage
  Settings title/search overwrite nahi karega; dock tap pe in-app
  page band hoke sahi page khulega.
- Reset values: Applications / Categories capital (subtitle bhi).
- Service text chhota 13sp, 2 line pura: line1 Active + detection,
  line2 Writing + writing engine + Hz, dots/truncate nahi.
- Checker220 FAIL219 PASS220 source + re-decoded APK.

## 0.9.169 (Fix219) — 2026-12-26
- Har perform/action ke baad same waveform pill toast, applied
  info ke saath: per-app/category/refresh sheet/QS tile rate
  "60Hz applied"/"90Hz applied"/"120Hz applied"/"Auto applied",
  service/touch/boot/battery/overlay/appearance switches ON/OFF,
  theme/grid/accent/language/filter/colour/view-mode/animation
  mode+preset, schedule/power/log pause/filter - sab pill.
- Log copy/export/clear, backup/restore, engine/writer selection,
  animation apply pehle se pill the, activate confirm.
- Slider drag pe pill spam nahi (sirf release pe), navigation
  (page/tab open) pe pill nahi, auto foreground rate dispatch pe
  pill nahi (spam hota). Duplicate dedupe/replace same.
- Checker219 FAIL218 (49) PASS219 source + re-decoded APK.

## 0.9.168 (Fix218) — 2026-12-26
- Pill toast M waveform pill ke upar overflow fix: peak
  -0.85f ke sahi float bits (pehle galat bits se peak
  -5.2 guna upar ja raha tha). Wave chhota 30x18dp,
  clip on, poora M pill ke andar fit.
- Animation slow ek baar draw (1600ms, pehle 80% draw
  phir hold), repeat loop band.
- Duplicate-toast band + launcher icon same.
- Checker218 FAIL217 PASS218 source + re-decoded APK.

## 0.9.167 (Fix217) — 2026-12-26
- Pill toast duplicate band: same message 2.5s me dobara post
  nahi (ek hi show), alag message purane ko cancel/replace.
- Waveform pull-refresh loading jaisi animated (1150ms loop),
  inset/amp/clip fix, upar kata nahi.
- Launcher icon pale accent bg + pale circle + green M/Hz.
- Checker217 FAIL216 (32) PASS217 source + re-decoded APK.

## 0.9.166 (Fix216) — 2026-12-26
- Animation Scale idempotent: Apply pehle current scale readback
  check, same value hai to shell write skip + "Animation scale
  already applied" toast, fail nahi. Concurrent/repeat clicks
  in-flight guard + latest-value pending queue, double shell
  race nahi. Shell capture fail par bhi readback match = success.
  Wireless-first + Shizuku fallback same, Service OFF pe scale
  rehta hai.
- Saare toast pull-refresh waveform pill style: ek shared
  DravionPillToast helper (drCard accent-mapped surface, 20dp
  rounded, accent waveform, themed text, Light/Dark/AMOLED),
  koi purana plain toast site nahi bacha.
- Checker216 FAIL215 (56) PASS216 source + re-decoded APK.

## 0.9.165 (Fix215) — 2026-12-26
- Log spam dedupe: Theme applied same signature persistent
  dedupe (process restart pe bhi repeat nahi), Auto->Auto app
  switch pe log line nahi (fg/req/time state phir bhi update,
  Hz->Auto / Auto->Hz / Category off log hota hai), Pull
  refresh success 60s throttle. Clear log dedupe reset karta
  hai. Function same, sirf log lines kam. Checker log215
  FAIL214 PASS215.

## 0.9.164 (Fix214) — 2026-12-26
- Modify system settings + Wireless debugging rows Settings se
  hata ke Permissions page Writing engine section me (Detection
  engine section: Accessibility + Usage Access; Writing:
  Modify + Wireless + Shizuku; More: Setup/Notifications/
  Battery). Settings search modify/wireless ab Permissions row
  dikhata hai, duplicate nahi.
- Writing engine card Detection card se exact match (52dp sage
  icon circle, bolt, 18sp title, 13sp sub, 48dp pill).
- Detection + Writing dono same app-style popup sheet; permission
  na ho to popup Permissions page le jata hai, option select
  nahi hota. Checker perm214 FAIL213 PASS214.

## 0.9.163 (Fix213) — 2026-12-26
- Diagnostics log text readable Light/Dark/AMOLED (pooled rows themed colours), buttons accent pill readable, Copy/Export log upar title ke neeche.

## 0.9.162 (Fix212) — 2026-12-26
- Diagnostics themed UI restored in-app (all sections host
  context ctx212), Event log ClassCast fixed (Copy/Export
  listener = DiagnosticsActivity, not host), launcher adaptive
  vector icon #ABFF19 accent + dark glyph. Checker diag212
  FAIL211 PASS212.

## 0.9.161 (Fix211) — 2026-12-26
- Logo glyph exact accent (preset/custom/Dynamic), accent-container
  circle; hosted Diagnostics/Category dialogs/toasts use host
  context (filter sheet WindowManager crash); Diagnostics filter
  sheet themed rounded/accent. Checker logo211 FAIL210 PASS211.

## 0.9.160 (Fix210) — 2026-12-26
- Crash fix: removed final Activity.getApplication() overrides
  (Category + Diagnostics) that caused LinkageError; Category
  reads Application from host. Checker final210 FAIL209 PASS210.

## 0.9.159 (Fix209) — 2026-12-26
- Smoothness: Category/Diagnostics in-app pages fixed header/dock,
  250ms page slide+fade, 200ms tab fade-through + dock slide,
  100ms press 0.97, 250ms sheet+scrim, own-window 120Hz request,
  icon LruCache off-main, Diagnostics row recycling, Search logs
  no auto-focus, Theme applied log dedupe, Animation scale
  Wireless rc=-1 readback fix. Checker smooth209 FAIL208 PASS209.

## 0.9.158 (Fix208) — 2026-12-26
- Service pill me writing engine bhi: Active / detection /
  writing (Modify/Wireless/Shizuku) / Hz. Autosize fit,
  ellipsize fallback.
- Checker pill208: FAIL Fix207 (7) -> PASS Fix208.

## 0.9.157 (Fix207) — 2026-12-26
- Animation Scale Apply/Reset: Wireless connected ho to
  Wireless se, fail pe Shizuku fallback. Backup-restore gate
  me connected Wireless bhi counts. Text update; Service OFF
  scale stay unchanged.
- Checker anim207: FAIL Fix206 (8) -> PASS Fix207 source +
  re-decoded APK.

## 0.9.156 (Fix206) — 2026-12-26
- Keepalive false-fail band: echo token proof hai, rc=-1
  (exit frame parse nahi hua) pe connection lost nahi bolega.
  Inconclusive reply pe ek retry; sirf real loss log hoga.
- Plain ADB 5555 default ON; Start without Wi-Fi + Plain ADB
  buttons dialog se removed, dono internal default ON.
  Warning text short. Forget clears + off karta hai.
- Checker ping206: FAIL Fix205 (13) -> PASS Fix206 source +
  re-decoded APK.

## 0.9.155 (Fix205) — 2026-12-26
- Wireless plain-first: with plain ADB 5555 opt-in ON, every
  connect/reconnect/keepalive tries 127.0.0.1:5555 first,
  before TLS cached port/mDNS/auto-enable rounds/backoff.
  Direct connect when 5555 already listens (no setprop adbd
  restart); setprop via Shizuku only after direct failure,
  60s throttle, Test/Start-without-Wi-Fi bypass. Plain
  failure quiet 15s; TLS rounds skipped while plain worked
  in last 10min, otherwise TLS fallback after plain failure.
  No per-round/throttled log spam, one backing-off line per
  window. Opt-in warning, honest Forget clear, 5555 never
  overwrites TLS cached port preserved.
- Diagnostics log list newest first (title/count labelled);
  copy/export stay chronological for debugging. Search/
  filter/pause/clear unchanged.
- Checker plain205: FAIL Fix204 (25) -> PASS Fix205 source +
  re-decoded APK.

## 0.9.154 (Fix204) — 2026-12-26
- Overlay late fix: panel/dump probes on dedicated overlay
  executor; captureOverlayFast is Shizuku-only, 2s, never triggers
  Wireless connect rounds. Auto shows Live instantly while no
  panel value; Live rest 700ms, burst 120ms, EMA 0.8; tick 100ms,
  panel poll 500ms, ticker dedupe, theme check throttled 500ms.
- Chowkidar Fix203 points: plain ADB 5555 is opt-in only with UI
  warning (default off), Forget reports clear rc honestly and
  turns opt-in off, 5555 never overwrites TLS cached port,
  backoff failures log once per window, Test/Start-without-Wi-Fi
  bypass plain throttle.
- Developer refresh rate row: direct Modify system settings
  Settings.System show_refresh_rate putInt + readback + log, no
  shell. Shell write did not turn it on on ColorOS; if no system
  number appears after readback=1, ColorOS ignores the key and
  MiraHz overlay remains the working route.

## 0.9.153 (Fix203) — 2026-12-26
- Wireless: plain-ADB 127.0.0.1:5555 via authorized Shizuku shell when TLS adbd is down without Wi-Fi; Forget clears it.
- Wireless reconnect exponential backoff (30s-5min), no round/log spam; rate fallback Modify/Shizuku.

## 0.9.152 (Fix202) — 2026-12-26
- ANR fix: TabActivity input timeout audit. Wireless LOCK is held
  for a whole connect (grant wait, mDNS, auto-enable sleeps,
  socket timeouts), but statusText synchronized(LOCK) from UI
  refresh/dialog and forget() waited for LOCK on the dialog
  click, freezing input during background connects. Now UI reads
  volatile connectedFlag/pairedCache only; pair/test/runCommands/
  forget/log queue in background from the main thread, capture
  refuses on main with a log, ShizukuShell.runNow queues and
  captureShizukuOnly refuses on main, UsagePoller.stop() join is
  bounded on main, and dialog callbacks check activityAlive.
  Checker anr202_issues: FAIL Fix201 (26) -> PASS Fix202.

## 0.9.151 (Fix201) — 2026-12-26
- Crash fix: IllegalAccessError in AccessibilityService.onUnbind.
  DravionEngine.unbindKeepAlivePending was package-private static
  in ui/, read/written from services/ - ART access check killed
  the process on unbind. Field is now public static. Full-tree
  access audit (all smali classes): that was the only illegal
  cross-class access; checker access201_issues now flags
  private/package-private/protected cross-package field, method
  and class references to com.rrs.dravion targets.

## 0.9.150 (Fix200) — 2026-12-26
- Wireless one-time grant fix (phone log: bare "not found" x2, no
  grant/auto-enable lines). Root cause: the WRITE_SECURE_SETTINGS
  grant only ran after a successful wireless connect, which had
  never happened on that phone (cached port 0), so auto-enable
  silently skipped and its retry loop needed a known port.
  Now: every connect logs paired/cachedPort/grant/Global keys;
  the one-time grant is also tried through an already-authorized
  Shizuku shell; auto-enable rounds toggle adb_wifi_enabled and
  rediscover the port by mDNS even with no cached port; without
  the grant the status/error is a clear one-time guide (Wi-Fi +
  Wireless debugging on once, Test connection, or authorized
  Shizuku), never a bare not-found.

## 0.9.149 (Fix199) — 2026-12-26
- Wireless auto re-enable: after the first successful wireless
  connection, MiraHz uses the wireless shell to grant itself
  WRITE_SECURE_SETTINGS (already declared in the manifest; the
  grant persists across reboot/update). Before reconnecting it
  writes Settings.Global adb_wifi_enabled/adb_enabled/
  development_settings_enabled = 1, waits for adbd and retries
  (auto-enable loop, throttled), so Wireless debugging can come
  back by itself after Android turns it off. Android may still
  need Wi-Fi on for the first start after a restart; the dialog,
  guide notification and Diagnostics log say so honestly.
- Optional "Start without Wi-Fi" button in the Wireless dialog:
  turn Wi-Fi off yourself, wait about 10 seconds, MiraHz keeps
  trying to turn Wireless debugging on by itself. MiraHz never
  turns Wi-Fi off.

## 0.9.148 (Fix198) — 2026-12-26
- Wireless persistent connection: keepalive ping every 45s when
  idle, TCP keepalive, cached loopback port never cleared on
  failure (mDNS needs Wi-Fi), reconnect cached -> mDNS -> cached.
  Once connected it should keep working with Wi-Fi off. If Android
  itself turns Wireless debugging off, a guide notification opens
  Developer options (MiraHz cannot turn adbd back on).

## 0.9.147 (Fix197) — 2026-12-26
- Wireless connect TLS: custom X509KeyManager always presents the
  paired client certificate. Platform default KeyManager filtered
  by adbd's acceptable-issuer list and offered no cert, so STLS
  connect died with TLSV1_ALERT_CERTIFICATE_REQUIRED after pairing
  succeeded. Cert now carries BasicConstraints/KeyUsage/EKU
  clientAuth extensions (same key, regenerated deterministically).
  Handshake log shows protocol + negotiated ALPN.
- Engine options: Detection engine (Accessibility/Usage Access)
  and Writing engine (Modify/Wireless/Shizuku) cards with
  descriptions + battery guidance (best: Accessibility + Modify).
  Option without permission cannot be selected; tap guides to
  that permission. Chosen writer runs first, other ready writers
  fallback with Diagnostics log. One detection + one writing
  permission is enough.
- Wireless dialog: "Open developer settings" button arms the
  notification code entry on top and opens Developer options.
  Start easy pairing with Accessibility off does the same
  (notification code entry, no Accessibility needed).

## 0.9.146 (Fix196) — 2026-12-26
- Wireless pairing SPAKE2 password scalar now reduces full 64-byte SHA-512 hash mod L (was first 32 bytes), matching adbd/BoringSSL.

# MiraHz Changelog

## 0.9.145 (Fix195) — 2026-12-26
- Wireless pairing TLS exporter fixed: phone log showed pairing
  dying right after the new key with org.conscrypt.Conscrypt
  (bundled-library class name, absent on the platform). Now tries
  public android.net.ssl.SSLSockets first, then platform
  com.android.org.conscrypt.Conscrypt, then org.conscrypt.
- Pairing errors now log exact class + message + cause chain and
  which exporter provider worked/failed (code never logged).

## 0.9.144 (Fix194) — 2026-12-26
- Wireless debugging dialog text corrected: "Optional backup
  rate writer. Modify system settings is the main rate writer"
  (was "Second rate writer, next to Shizuku"). Text only;
  no behaviour change.

## 0.9.143 (Fix193) — 2026-12-26
- Wireless debugging dialog UI fixed: shared bottom-sheet style,
  readable themed text in Light/Dark/AMOLED, accent rounded
  buttons and rounded inputs (was white text on light + square
  grey buttons).
- Start easy pairing kept. Notification code pickup: ongoing
  high-priority notification with Enter code (RemoteInput);
  6-digit validation, code never logged.
- Permission guide: Accessibility off -> short ask + guide to
  Accessibility settings (notification entry still armed);
  notifications off -> short ask + guide to notification settings.

## 0.9.142 (Fix192) — 2026-12-26
- Target SDK 22 (min 30, package unchanged): phone-proven direct
  refresh-rate writes work without Shizuku (120Hz).
- Permission logic clear everywhere: Modify system settings =
  main rate writer; Usage Access / Accessibility = detection
  only; Shizuku and Wireless debugging = optional backups.
  writerReady = Modify OR Shizuku OR paired Wireless.
- Fresh-install defaults: Light theme, Dynamic colours OFF,
  accent #ABFF19 (first quick-pick circle; second quick pick
  #0042FF; taps save the exact custom colour). Saved choices respected; existing installs with no
  saved key keep old System/Dynamic/lime behaviour.

## 0.9.141 (Fix191) — 2026-12-26
- Second rate writer: Wireless debugging, next to Shizuku.
  Original ADB pairing (SPAKE2/TLS) + shell writer; pair once,
  no Shizuku and no computer needed. Easy pairing: notification
  code entry plus consent-gated Accessibility auto code capture
  from the Settings pairing screen (3 minutes, code never
  logged), manual code/port fallback, auto reconnect, exact
  Diagnostics. Settings Engine group gets a Wireless debugging
  row. INTERNET permission added because Android requires it
  even for loopback; MiraHz only connects to 127.0.0.1 (this
  phone's own adbd), no server or analytics. Static/build proof
  only; phone pairing proof pending. Round 2: auto code
  capture matches com.android.settings exactly (not substring),
  Accessibility permission text discloses pairing-code reading,
  stale writer text/comments updated to Shizuku or Wireless.

## 0.9.140 (Fix190) — 2026-12-26
- Direct-write root cause found from exact phone log
  (03:12:56): peak/min direct writes fail with
  IllegalArgumentException "You cannot keep your settings in
  the secure settings"; user key delete succeeds. Android
  SettingsProvider rejects non-public Settings.System keys
  (peak/min_refresh_rate) from apps targeting API 23+.
  SmartHertz targeted API 22 (exempt), MiraHz targets 37.
  Modify system settings alone cannot write peak/min;
  putInt/putFloat/provider insert/WRITE_SECURE_SETTINGS do
  not lift the block. UI text and Diagnostics log now say
  this honestly; Shizuku shell remains the working writer.
  Round 2: Modify OFF subtitle no longer promises writing
  rates without Shizuku (strings + smali fallback); checker
  flags that phrase.

## 0.9.139 (Fix189) — 2026-12-26
- Direct-write exact failure + optional keys. Phone log showed
  generic "direct system write failed" (detail discarded) and
  60Hz stuck with Shizuku off. user_refresh_rate=1 sentinel now
  deletes the user key (no stale 60 cap), peak/min=1 readback
  normalised to real max counts as success, user/global/secure
  failures are optional (skipped without Shizuku, shell redo
  with it), system peak/min success = success, and Diagnostics
  shows exact key + reason (putString false / readback value).

## 0.9.138 (Fix188) — 2026-12-26
- Crash fix: app crashed on open (VerifyError in
  UsagePoller.clearApplied). .locals was 1, so the const-wide
  zero for lastDispatch overwrote this (p0) with its high
  half. .locals 2 now. Checker now tracks const-wide high
  half and fails Fix187 at the exact site.

## 0.9.137 (Fix187) — 2026-12-26
- Turant dispatch: Usage poll 1s -> 500ms, same-app watchdog
  30s -> 3s, writer (Modify/Shizuku) change resets dedupe so
  current app re-applies same poll. Crash audit of Fix186:
  putKey caller catchall, poller run catchall, FGS unchanged.

## 0.9.136 (Fix186) — 2026-12-26
- Direct-write stuck-at-60 fix. Phone: Modify system settings
  ON + Usage Access + Shizuku off, Free Fire stayed 60Hz with no
  error. Three causes fixed: (1) FORCED/Samsung writers never
  wrote user_refresh_rate, so a stale user=60 left by restore
  capped the panel despite peak/min=1/1 — both now write user
  too; (2) UsagePoller marked the app applied before dispatch
  and dedupe never expired, so one failed/blocked dispatch
  stuck forever — same-app re-dispatch watchdog every 30s;
  (3) direct Settings writes trusted putString success without
  readback — now verified numerically, mismatch falls back and
  logs instead of fake success. No new permission, no INTERNET.

## 0.9.135 (Fix185) — 2026-12-26
- Writer gate fix: Fix184 wrote rates directly with Modify
  system settings on, but engine switching, detector mode and
  the Active Engine pill still demanded Shizuku, so the pill
  showed "None - needs permission" and switching was blocked.
  Every gate now accepts Modify system settings OR Shizuku:
  engine switch (Usage + Modify and Accessibility + Modify),
  detector/pill, Smart apply + Service OFF restore,
  Accessibility disconnect restore, self-check Usage fallback,
  Diagnostics writer row. Toasts/subtitles updated to say
  Modify system settings or Shizuku writes the rate.
  Keep-alive, Animation Scale, overlay Panel and the explicit
  Shizuku buttons stay Shizuku-only. No new permission, no
  INTERNET, no new preference/backup key.

## 0.9.134 (Fix184) — 2026-12-26
- Modify system settings direct writer: with the user-granted
  WRITE_SETTINGS toggle on, refresh-rate keys (peak/user/min,
  incl. forced 120 = 1/1) write directly via Settings.System -
  no Shizuku needed. Usage Access + Modify system settings now
  works with Accessibility off and Shizuku off; Accessibility
  engine too. New card in Permissions and same option in
  Settings > Engine group, both with On/Off status and tap to
  the system page; Settings search finds it (modify/write/
  shizuku/usage). First-run gate accepts Modify system
  settings OR Shizuku as the rate writer. Shizuku stays as
  fallback (global/secure keys, Animation Scale, Accessibility
  keep-alive, overlay Panel dump unchanged, Shizuku-only).
  Service OFF deletes the forced keys back to Auto through
  the direct path too. Diagnostics logs the writer path;
  failure toast deduped to once a minute. No new permission
  (WRITE_SETTINGS was already declared), no INTERNET, no new
  preference/backup key (permission state is system-held).
  Phone proof pending.

## 0.9.133 (Fix183) — 2026-12-26
- Faster Accessibility recovery after app update / restart /
  system disconnect. The dead window was mostly waiting:
  first boot/package self-check after 20s, 30s retries, 1s
  shell sleep in the rebind, 2s post-rebind re-sync, and a
  45s keep-alive throttle that blocked a second disconnect.
  Now: first self-check at 3s with 10s/30s retries, shell
  sleep 0.3 with a verified 1s fallback retry, post-rebind
  re-sync at 500ms (connect already syncs immediately),
  disconnect/package-update throttle bypass capped at
  3 per 5 minutes, and a debounced 1s keep-alive scheduled
  from onUnbind. Bypass only runs when the component is
  still in the enabled list, the Accessibility engine is
  selected and Service is ON, so manual toggle-off is never
  fought. Expected dead window ~2-4s; phone proof pending.

## 0.9.132 (Fix182) — 2026-12-26
- ForegroundServiceDidNotStartInTime crash fix: every
  startForegroundService() call is a fresh contract, even when
  the monitor is already foreground. The promotion helper used
  to return success without calling startForeground() again
  when already promoted, and a latched promotion failure made
  onStartCommand return without promoting at all — either way
  Android killed the process seconds later (phone log showed
  "FGS promotion ok" many times, then the crash with no new
  boot start). Now every start path promotes first, onCreate
  no longer stopSelf()s before onStartCommand can retry, and
  heavy init deferred by a failed first promotion runs before
  polling starts. Boot auto-start toggle unchanged.

## 0.9.131 (Fix181) — 2026-12-26
- Start after restart: MiraHz now starts in the background after
  phone restart (screen never opens), for both Accessibility and
  Usage Access engines. The foreground monitor is started only
  synchronously inside the boot receiver (exempt from the
  background FGS ban) and promotes first, so the Fix119/120
  DidNotStartInTime crash path stays closed. If Shizuku or
  Accessibility is not ready yet, a bounded boot-wait monitor
  rechecks for up to 3 minutes instead of waiting for the app to
  be opened. A boot self-check then proves Accessibility with a
  real event; if dead, it falls back to Usage Access and shows
  one notification. New Settings toggle "Start after restart"
  (Engine group, default ON, in backup); Service OFF is always
  respected.

## 0.9.130 (Fix180) — 2026-12-26
- Long log can no longer crash or slow the app: storage was
  capped at the newest 24000 chars only after appending, so one
  huge message or an old oversized stored log could still blow
  up append, Diagnostics render, copy and export. Now the old
  log is trimmed before appending, one message is capped at
  1000 chars, reading the log returns the capped newest text
  (old logs trim on first read), Diagnostics parses only the
  last 1000 lines and renders the last 300, the count shows
  what is actually rendered, and copy/export are capped too.

## 0.9.129 (Fix179) — 2026-12-26
- "Unknown chunk type '200'" warning clean: the warning came
  from ColorOS Settings.apk's resources.arsc, re-parsed on
  every app-list load because labels were loaded with
  loadLabel() for every app every time (icons were already
  cached). Labels are now cached once per process too, so
  resume/category opens no longer repeat the warning.
  MiraHz's own resources.arsc, PNG and binary-XML chunks were
  checked and are clean. UI/icons/names unchanged.

## 0.9.128 (Fix178) — 2026-12-26
- Accessibility self-check on app open: 2.5s after resume
  MiraHz requires a real Accessibility event as proof. Toggle
  ON but bound-but-dead (no events) now falls back temporarily
  to Usage Access (preference stays Accessibility), shows one
  popup per episode, keep-alive rebind is attempted, and
  Accessibility auto-resumes when events return. Engine pill
  says "Usage Access — Accessibility not working".
- Desired vs actual Hz is checked and shown in Diagnostics
  SELF-CHECK row; mismatch alone never triggers fallback
  (LTPO/game cap/overrides), it only corroborates.
- Per-app failure check: desired 90/120 Hz dispatch verified
  after 4s; if the app still runs far below, a notification
  says it did not work on this app (cap: same app once per
  6 hours, max 3 per day; every failure is logged).
- Diagnostics detailed log: level badge V/D/I/W/E/F/S, time,
  tag, message; search; Filters sheet (Enabled, Including,
  Log levels VERBOSE..SILENT); "Showing X of Y logs" count;
  Pause/Play live refresh; Copy/Export use the filtered log
  while a filter is active and say so.

## 0.9.127 (Fix177) — 2026-12-25
- Pull-to-refresh kept; duplicate/ghost rows + not-smooth
  pull fixed, khaas Others dusri pull. Pull space used to
  grow list paddingTop every frame; AbsListView anchors
  rows on the old first-child top, so rows stayed while
  the pill overlapped row 1, then reload notify jumped
  every row down (duplicate look) and reset jumped them
  back. Space is now list translationY: rows follow the
  finger smoothly, no relayout/rebind jump, first and
  second pull identical.
- Saare main options static check: new all-options check
  (layouts/ids, row ids, preference keys, permissions,
  components, classes) — nothing lost vs Fix176.
- Checker now fails this bug class. Logic/settings same.

## 0.9.126 (Fix176) — 2026-12-25
- Duplicate app + huge blank gap root fix: pull-to-refresh
  kept. In touch mode the App List GridView selection is
  -1, and setSelectionFromTop made the grid bind a phantom
  row -1; the failed bind left the previous app on the tile
  (1DM twice) and the first-row position stayed -1, so no
  gap heal ever ran. Position resets now use setSelection,
  grid/list switch no longer re-sets the adapter, heal
  gates treat -1 as top, and the tile adapter binds a
  blank tile for any out-of-range position.
- Checker now fails this bug class (setSelectionFromTop in
  hand code, adapter re-set in applyGridNow, missing tile
  position guard).
- Nothing else changed. Logic and settings unchanged.

## 0.9.125 (Fix175) — 2026-12-25
- Crash fix: Fix174 put the ViewModel dedupe HashSet in
  a register that later had to hold an integer, so the
  verifier rejected the class on resume. Dedupe now uses
  dedicated registers; the constants below it are intact.
- Checker now also scans the hand-edited obfuscated
  dedupe files (ViewModel, loader, category adapter), so
  this crash class fails the check instead of passing.
- Nothing else changed. Logic and settings unchanged.

## 0.9.124 (Fix174) — 2026-12-25
- Pull-to-refresh kept. Duplicate apps fixed at every
  layer: loader, ViewModel, App List update, filter and
  both final adapters now keep one row per package and
  replace the list, never append; only one load runs at
  a time and a second load is ignored.
- Blank gap fixed: pull space is clamped, the list top
  padding always returns to the measured header base on
  finish, fail, cancel, tab switch and page leave, and
  any leftover gap heals itself on scroll/header measure
  instead of growing pull after pull.
- Empty App List recovery unchanged. Nothing else
  changed. Logic and settings unchanged.

## 0.9.123 (Fix173) — 2026-12-25
- Category pull-to-refresh fixed: clickable category rows
  were consuming the touch before the list pull listener
  saw it; rows now forward the pull (tap/scroll unchanged).
- Duplicate-then-empty after returning from a category
  page fixed: pull reload is one synchronous replace path
  (no background warm/generation discard), an empty
  delivery never replaces a non-empty list, and the
  adapter dedupes by package as a final guard.
- Nothing else changed. Logic and settings unchanged.

## 0.9.122 (Fix172) — 2026-12-25
- Refresh duplicates fixed: one row per package (apps with
  two launcher activities no longer appear twice), reload
  replaces the list, only one load runs at a time and a
  late result from an older/cancelled load is ignored.
- Blank gap fixed: when refresh finishes, fails, is
  cancelled or the page is left, pull offset and list
  position reset to zero with no leftover space.
- Empty App List fixed: the list shows as soon as loading
  completes, without needing a pull or tab switch.
- Waveform pill: wave and tick clipped inside the pill,
  pill keeps its own space above the first row, and the
  tick now says "Updated".
- Category headers: real category icon shows in the
  circle and the subtitle hides when collapsed.
- Nothing else changed. Logic and settings unchanged.

## 0.9.121 (Fix171) — 2026-12-25
- Pull-to-refresh waveform pill replaces the spinner on the
  App List and every category page: rounded pill centred
  just below the header card, short MiraHz-style waveform
  with "Refreshing apps". While pulling the wave draws in
  step with the finger and the list moves down to give the
  pill its own space (it never covers a row); while loading
  the wave loops; when done a tick shows briefly and the
  pill fades as the space closes. Light: pale pill, dark
  text; Dark/AMOLED: dark raised pill, white text, no
  shadow; wave follows the accent colour. System animation
  scale is respected.
- App List opened with no apps: the pill shows while
  loading and the list reloads itself if it stays empty,
  instead of a blank page.
- Category pages (Others, Social and all others): header
  card stays below the status bar, the category icon shows
  in the header circle, and the subtitle hides when the
  header collapses.
- Refresh logic, saved rates, search, filter, sort, tab and
  grid/list view unchanged. Logic and settings unchanged.

## 0.9.120 (Fix170) — 2026-12-25
- Every page now scrolls like the App List: Settings,
  Categories, Permissions and every category page (Games,
  Audio, Maps, Productivity, Social, Video, Others) use the
  same floating rounded header card, spacing, shadow and
  shared collapse code. The header collapses smoothly with
  the finger and expands again at the top; collapsed it
  keeps the title and page icon and hides the subtitle.
  Settings keeps its search field in the header, visible
  when collapsed. Category pages replace the flat header
  with the same card, keeping title and category icon.
  Short pages keep the header expanded, scroll position is
  kept when going back, and the last category row scrolls
  fully above the round button.
- Pull-to-refresh on the App List (grid and list) and every
  category app page: pull down at the very top with the
  header fully expanded to reload installed apps, so newly
  installed or removed apps update. Theme-coloured spinner
  just below the header card, background load, repeat pulls
  ignored while refreshing. Saved rates, search, filter,
  sort, tab, grid/list view and the round category button
  are unchanged.
- Logic, saved settings and rates unchanged.

## 0.9.119 (Fix169) — 2026-12-25
- Top band fixed: the rectangular strip with a shadow behind
  the rounded header card, just below the status bar, is gone.
  The opaque cover view behind the header top was removed
  (background, elevation and shadow with it, not recoloured)
  and replaced by a soft fade in the exact page-background
  colour: solid only through the header corner zone so rows
  never show above or around the rounded top corners, then
  fading out softly as the list scrolls under it. No solid
  bar, hard edge or shadow.
- Edge-to-edge top: transparent status bar with the page
  background continuing behind the clock and icons. The
  header card still sits below the status bar using the real
  status-bar inset (no hardcoded height). Dark status icons
  in Light theme, light icons in Dark and AMOLED.
- Header card shape and every feature unchanged. Logic,
  saved settings and rates unchanged.

## 0.9.118 (Fix168) — 2026-12-25
- Empty header box fixed: one collapse value now sets both
  the header card height and its contents, and it is
  re-applied after layout whenever App List becomes visible,
  the grid/list view changes, or the app resumes. Scrolling
  App List, opening Settings and coming back no longer
  leaves collapsed contents inside an expanded card
  covering the apps.
- App List grid: AUTO apps show no badge. Only custom
  60/90/120 rates show the tag under the app name. List
  view is unchanged (AUTO pill on the right, package name
  under the app name).
- Grid app names: a single long word now stays on one line
  with an ellipsis instead of breaking mid-word; names
  with spaces wrap between words, maximum two lines.
- Top edge: app rows no longer peek above the header or
  around its rounded top corners while scrolling (opaque
  window-background cover behind the header top, all
  themes).
- Logic, saved settings and rates unchanged.

## 0.9.117 (Fix167) — 2026-12-25
- Category header title (Audio, Games, and every category) is
  readable again in Light, Dark and AMOLED: the title colour
  now follows the active theme instead of a fixed white that
  could sit on the pale Light header card. Expanded and
  collapsed (scrolled) titles both fixed.
- Category header artwork: decorative layer slightly stronger
  and a little more breathing room from the header edges, so
  it no longer looks washed out or clipped.
- Logic, saved settings and category rates unchanged.

## 0.9.116 (Fix166) — 2026-12-25
- App List grid: the AUTO / 60 / 90 / 120 tag now sits centred
  under the app name instead of overlaid on the icon. Colours
  unchanged (AUTO neutral, 60 amber, 90 teal, 120 green).
- Grid name area reserves two lines so tags line up across a
  row. List view, logic and saved settings unchanged.

## 0.9.115 (Fix165) — 2026-12-25
- Documentation reset: all old changelog entries and old build
  reports removed. This changelog and the reports folder start
  fresh from this version.
- No app code, logic, settings, or UI changed in this build.
  The app is identical to 0.9.114 apart from the version name.

## Current app summary (as of 0.9.115)
- MiraHz is a per-app refresh-rate control app
  (package `com.rrs.dravion`, minSdk 30, targetSdk 37,
  no INTERNET permission).
- Engines: Usage Access and Accessibility. Shizuku is used only
  to write refresh rates (and animation scale), never as an
  engine, and there is no root/`su` fallback.
- Per-app rates (Auto / 60 / 90 / 120 Hz), categories, schedules,
  battery and power-saver rules, Smart Session suggestions, and
  Touch Adaptive / Idle for non-LTPO displays (greyed out with a
  clear "Off · LTPO" state on LTPO panels).
- Refresh-rate overlay: Panel / Live / Auto modes, pill
  background, drag to move, opacity, colour by refresh rate,
  and dim when idle. Overlay options hide in Settings while
  "Show refresh rate" is OFF and keep their saved values.
- Animation Scale card: Simple and Advanced modes, presets
  Fast 0.25x / Smooth 0.5x / Normal 1.0x, +/- step 0.01,
  applied through Shizuku; the applied scale stays even with
  Service OFF.
- App List: grid and list views, package name under each app
  name in list view, rate tag under the name on grid tiles
  with a custom rate only (AUTO shows no grid badge; list
  view keeps the AUTO pill), filter sheet with Show + Sort
  chips, header that collapses smoothly on scroll, and a
  slim Service row.
- Appearance: Light / Dark / AMOLED / System themes, accent
  presets, custom colour-wheel picker, and Dynamic colours.
  Jelly switches and the inside-circle slider style are used
  throughout.
- Settings are grouped (Engine, Battery, Automation,
  Appearance, Refresh overlay, Animation, Data and about)
  with search. Diagnostics has copy/export; backup/restore
  covers settings including overlay and animation options.
- Service ON/OFF switch: OFF stops detection, overlay, and
  notification and restores the display to Auto.

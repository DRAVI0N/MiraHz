# Fix214 v0.9.164 - Permissions sections + engine sheets

## User orders (screenshot 15:41 + follow-ups)
- Modify system settings + Wireless debugging rows Settings se
  hata ke Permissions page pe, apne sections me: Detection
  engine aur Writing engine.
- Writing engine card UI Detection card se exact match icon layout.
- Writing engine sheet UI app style match, Detection sheet audit.
- Detection engine me bhi same popup sheet.
- Permission nahi to Permission page leke jane popup bhi.

## Kya change hua
- Settings layout se `dr_modify_settings_row` +
  `dr_wireless_row` removed, bind/refresh calls removed, search
  arrays 23->21. Search keywords modify/wireless ab Permissions
  row pe hain (search me Permissions dikhega), engine card
  keywords me writing/modify/wireless add. Duplicate nahi.
- Permissions page sections:
  - Detection engine: Accessibility card, Usage Access card.
  - Writing engine: Modify system settings, Wireless debugging
    (naya card, status Ready/Not granted, Set up button wireless
    dialog kholta hai), Shizuku.
  - More: Setup, Notifications, Battery.
  - PermissionsSheet (in-app page + legacy) aur
    PermissionsActivity dono me wireless bind/status/click.
- Writing card exact Detection layout: 20dp padding,
  dr_card_full_bg, 52dp sage icon circle, 24dp bolt tint accent,
  18sp bold title, 13sp muted sub, 48dp pill (runtime accent
  primary/onPrimary, readable custom/Dynamic me bhi).
- Detection + Writing dono same app-style popup sheet: handle,
  20sp title, muted intro, rounded option rows (title +
  description + battery/permission line + check selected pe),
  selected accent, Close accent. Detection pill tap-to-toggle
  ki jagah sheet kholta hai; select requestSwitch se hota hai.
- Permission na ho to option select nahi hota; popup
  "Permission needed: X" + Open Permissions button Permissions
  page le jata hai (dono engines).

## Proof (static/build, phone pending)
- Checker perm214: FAIL Fix213 (22 issues) -> PASS Fix214
  source (219 files/1549 methods/0) + PASS re-decoded APK.
- Invoke source 11733 / re-decoded 11735, 0 missing / 0 access.
- All-options Fix213->214 source + re-decoded PASS lost=0
  (classes 215->216 WriterChoice$3, row ids 382->386,
  pref keys 392->396, permissions 18, components 14,
  layouts 12). Moved/replaced layout ids checker me explicit.
- Rebuild ok (purana app-metadata note), zipalign ok, testkey
  v1+v2+v3 true, v3.1/v4 false. Parent user key se sign karega.
- aapt com.rrs.dravion 0.9.164 min30 target22.

Phone test: Settings me Modify/Wireless rows nahi; search
"wireless"/"modify" -> Permissions row; Permissions page
Detection/Writing sections + Wireless Set up dialog; Writing
card Detection jaisa; dono pill sheets; permission off option
tap -> popup -> Open Permissions page.

# Fix220 v0.9.170 — Seamless in-app pages + BACK hata

## User report (screenshot 580496)
Backup page: upar Settings header + search, header ke neeche
peeche duplicate text strip, bada BACK button. Voice follow-up:
duplicate peeche hata, Settings peeche, Diagnostics same check,
background seamless, Reset Application Categories capital,
Active text dots pura 2 line chhota, detection/writing do line.

## Root cause
1. showInAppPage container topMargin = header.bottom+8 (search
   hide hone se PEHLE measured), bottomMargin dock zone: gap
   strips + header corners ke peeche Settings page dikhta tha.
   Search/chips/service hide ke baad header shrink, gap aur bada.
2. MainUi.onResume -> applyPage title/search/chips/service
   overwrite karta tha, in-app page open hote hue bhi:
   "Settings" title + search Backup ke upar duplicate.
3. buttonsRow backup/rules me sirf Back (weight 1, bada full
   width), Diagnostics me bhi redundant Back.
4. reset_values_applications/categories lowercase strings.
5. dr_service_sub singleLine + ellipsize + autosize 11-14:
   "Active - Usage - Modify - 120Hz" dots se cut.

## Fix
- Container full-bleed (margins 0/0), opaque drWindow bg
  (color fail ho to bhi opaque fallback). Content padding:
  top = header.bottom+8, bottom = dock zone, original padding
  preserve. Search hide ke baad header shrink ho to
  InAppPad220 post-runnable top padding dobara sahi karta hai.
  Backup/Diagnostics/Rules/Category sab same showInAppPage.
- applyPage guard: in-app open + same page = return (title/
  search overwrite nahi); page badla = closeInAppPageNow pehle.
  setPage (dock tap, same tab bhi) in-app band karta hai.
- Back button buttonsRow se hata; Backup/Rules buttons row
  add hi nahi hota. Diagnostics Refresh/Clear rahe.
  fallbackContent (error page) Back rakha.
- Strings: Applications/Categories capital (en+es, de pehle
  capital tha), subtitle "Applications or Categories".
- Service text 13sp maxLines 2, autosize/singleLine hata;
  builder: line1 "Active - <detection>", line2
  "Writing - <writing> - <Hz>".

## Assumptions
- Rules page BACK bhi hata (Backup jaisa hi bada button tha).
- Diagnostics Back hata, Refresh/Clear rakhe.
- Service line2 me "Writing" label joda taaki detection/
  writing alag saaf dikhe.

## Proof (static/build, phone pending)
- Checker220 FAIL Fix219 -> PASS Fix220 source + re-decoded.
- Smali/invoke/all-options numbers parent handoff me.
- Phone: Backup/Diagnostics kholo - title Backup/Diagnostics,
  search nahi, peeche Settings strip nahi, BACK button nahi,
  system Back se wapas; dock Settings tap pe Settings khule;
  Reset sheet Applications/Categories capital; Home service
  text 2 line pura dots bina.

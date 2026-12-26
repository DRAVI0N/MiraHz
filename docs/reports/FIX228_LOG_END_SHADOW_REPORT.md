# Fix228 — Diagnostics log-end shadow (v0.9.178)
User: "Logs ke end me Iye shadows ko fix kar" (screenshot 19:41).
## Root cause
Event-log card (dr_diag_card) Diagnostics page ka last aur sabse
tall card hai. buildCard 4dp elevation deta tha aur DravionMotion
glow walk naam me "_card" dekh ke Glow level pe elevation +
translationZ dobara lagata tha. Tall card ka spot shadow 96dp
bottom padding (dock clearance) me huge grey blob ban ke dikhta
tha, dock ke upar.
## Fix
- DravionDiagLog.buildCard: elevation 0 + translationZ 0 (flat).
- DravionMotion: dr_diag_card flat_no_shadow list me, retint/
  motion walk elevation wapas nahi layega.
- Bottom padding, log functions, baaki cards unchanged.
## Proof (static/build, phone pending)
- Checker228 FAIL Fix227 (6) -> PASS Fix228 source + re-decoded.
- Smali/invoke/all-options: report final numbers parent handoff me.
- Device test Muse ne nahi kiya; phone test pending.
## Phone test
Diagnostics kholo, log ke bilkul end tak scroll karo: card ke
neeche grey shadow blob nahi, sirf page background + dock.
Light/Dark/AMOLED teeno me check karo.

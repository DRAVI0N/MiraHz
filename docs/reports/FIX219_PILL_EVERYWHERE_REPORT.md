# Fix219 v0.9.169 — Pill toast har action pe

User: har setting/action perform karne ke baad same pill aana
chahiye (log export samet), rate pill info "60Hz applied",
"120Hz applied", "Auto applied".

## Kya kiya
- DravionPillToast me 3 helper: showRate (0/-1=Auto applied,
  MAX=Category rate applied, warna "<rate>Hz applied"),
  showOnOff ("<label> ON/OFF"), showLabelApplied ("<label> applied").
  Sab same pill, Fix217 dedupe/replace, Fix218 wave fit/animation.
- Rate pill: per-app picker, category/refresh-mode sheet (m3/d),
  QS tile cycle + service-on, Smart Session suggestion (90Hz),
  schedule/power Hz cycle.
- Settings pill: Service, Touch adaptive, suggestion dismiss,
  Start after restart, Battery saver, Refresh method, Battery
  threshold, overlay pill/colour-by-Hz/dim/accent/engine/slider
  (release pe), vibration strength (release pe).
- Appearance pill: Motion/Ripple/Vibration/AMOLED/Dynamic ON/OFF,
  theme/grid/animation/shadow/haptic segment (tapped label applied),
  accent, language.
- Baaki: Filter applied/reset, colour picker Accent applied,
  Grid/List view, animation Simple/Advanced mode + preset selected,
  schedule/power switch + setting, Log paused/resumed/filter.
- Pehle se pill activate confirm: log copy/export/clear, backup/
  restore, detection/writing engine selection, animation apply/
  already-applied, wireless pair/test/forget feedback, reset values,
  pull-refresh Updated wave pill.

## Assumptions (spam rokne ke liye)
- Navigation (page/tab/sheet open, back) pe pill nahi - perform
  nahi hai.
- Auto foreground rate dispatch (app switch pe 120Hz) pe pill
  nahi - har app switch pe spam hota; overlay + service pill
  info dete hain. Manual rate select pe pill hai.
- Slider drag/stepper +/- pe har tick pill nahi; release/preset/
  Apply pe hai. Permission button se system Settings khulta hai,
  wahan pill nahi bheja.
- Bind time setChecked listener se pehle hai (verify kiya), page
  open pe pill spam nahi hona chahiye - phone test pending.

## Proof (static/build, phone pending)
- Checker219 FAIL Fix218 (49) -> PASS Fix219 source + re-decoded.
- Smali verify, invoke, all-options Fix218->219: report me final
  numbers parent handoff me.

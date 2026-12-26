# Fix212 v0.9.162 - Diagnostics themed UI + event log cast + launcher #ABFF19

## Causes (screenshot 580439)
- Event log missing, "This section failed to load:
  ClassCastException: TabActivity cannot be cast to
  View$OnClickListener": Fix211 made DravionDiagLog.buildCard
  replace its Activity with the host (TabActivity) for themed
  views/dialogs, but Copy/Export buttons cast that same activity
  to OnClickListener. Only DiagnosticsActivity implements it
  (tags 6/7); the cast threw and addSafe replaced the whole log
  section with the error card.
- White/plain Diagnostics page (white background, outline
  buttons, no cards): Fix211 only host-contexted the log card +
  filter sheet. The main DiagnosticsActivity still built every
  view (header/info/backup/rules/buttons/fallback/root) with the
  unattached in-app instance as context, so theme attrs/drawables
  resolved to defaults.

## Fix
- DravionDiagLog.buildCard keeps the original
  DiagnosticsActivity in v8 as the Copy/Export listener; host
  context still used for all views/dialogs/theme.
- DiagnosticsActivity.ctx212() = host Activity when in-app, self
  when standalone. All sections audited and switched to it:
  dp/col/text/card/button helpers, header, infoCard reads,
  backupCard, switchRow (incl. prefs/resources/motion),
  cycleRow, ruleInt, statusText, buttonsRow, fallbackContent
  (also now sets content209 in-app instead of setContentView on
  the unattached instance), buildContent root. The
  DiagnosticsActivity itself remains click/checked listener;
  startActivity/result forwarding unchanged. Pehle jaisa themed
  card UI (dr_card_full_bg, dr_pill_selected accent buttons,
  drWindow background) restored in-app.
- Launcher logo: adaptive vector icon background now new accent
  #ABFF19 (dr_launcher_background), foreground M/Hz glyph dark
  #1A2405 + darker leaf (dr_launcher_foreground), monochrome
  unchanged. Legacy mipmap PNGs untouched (minSdk 30 uses
  adaptive). In-app header logo tint (Fix211) unchanged.

## Proof (static/build, phone pending)
- Checker diag212: FAIL Fix211 (7 issues) -> PASS Fix212 source
  (218 files/1538 methods/0) + PASS re-decoded APK.
- Invoke source 11574 / re-decoded 11576, 0 missing / 0 access.
- All-options Fix211->212 source + re-decoded PASS lost=0
  (classes 215, rows 382, pref keys 392, permissions 18,
  components 14, layouts 12).
- Rebuild ok (old app-metadata note), zipalign ok, testkey
  v1+v2+v3 true, v3.1/v4 false. Parent signs with user key.
- aapt com.rrs.dravion 0.9.162 min30 target22.

Phone test: Diagnostics khule themed cards/accent buttons
(Light/Dark/AMOLED), Event log dikhe newest-first, Copy/Export
chale, Filters sheet themed bina crash; Backup + Rules pages
themed; launcher icon #ABFF19 lime dark M/Hz.

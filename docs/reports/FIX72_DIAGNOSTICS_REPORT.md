# Fix72 Diagnostics (Stage3 A) v0.9.23 - NOT device tested
Baseline Fix71 v0.9.22. Settings preserved; no INTERNET/accessibility change.
- New Diagnostics page (Settings > Diagnostics, searchable): floating Thor header
  (dr_dock_bg, 20dp sides), cards (dr_card_full_bg): foreground app (last seen),
  requested Hz / Auto-restore, actual display Hz (Display.getRefreshRate now),
  engine preference + detector mode, last change time/reason, last error.
- Local event log: private prefs dravion_diag, capped newest ~24000 chars
  (truncate on append), view selectable + Clear log + Refresh on page.
- Logging hooks: service per-app/category apply + auto/restore, battery-limit
  state changes only (no per-poll spam; poller dedupe already gates d()),
  DravionDiag.logError also sets last error.
- Defaults: log starts empty; no behaviour/rate change.
Phone tests: install over Fix71 (settings kept), Settings search "diagnostics",
open page light/dark/AMOLED, switch configured/unconfigured apps, Refresh shows
fg/requested/actual/engine, log grows, Clear empties, battery limit toggle logs.
Deferred: live auto-refresh on page (Refresh button instead, safer); actual Hz
is display mode rate, not a measured frame rate.

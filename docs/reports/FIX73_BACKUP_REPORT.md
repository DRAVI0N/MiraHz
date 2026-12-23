# Fix73 Backup/restore (Stage3 B) v0.9.24 - NOT device tested
Preserves Fix72 Diagnostics. Entry: Settings > Backup and restore (searchable)
and Backup/Restore buttons on Diagnostics page.
- SAF only: ACTION_CREATE_DOCUMENT (dravion-backup.json, application/json) /
  ACTION_OPEN_DOCUMENT (*/*); no storage/internet permission added.
- JSON v1 {app:Dravion,version:1,perApp,categories,appearance,settings}:
  all per-app rates, category rates (incl Auto/-1/category-off sentinel),
  appearance dr_* from dravion_ui, batteryEnabled/batteryLevel/dr_refresh_method.
  Excluded on purpose: engine choice, tile mode, refresh originals, diag log.
- Restore: file capped 1MB, app/version/type/range/key validation of the whole
  file BEFORE any write; summary confirm dialog; then per-app+categories
  replaced (clear+put, commit), appearance/settings merged (other prefs kept).
  Bad file -> toast + error log, nothing changed.
Phone tests: backup to Downloads, inspect JSON, change a rate/theme, restore
(confirm counts), rate/theme back; restore a text/wrong file (rejected);
cancel pickers; backup with no per-app rates.
Deferred: scheduled/auto backup, cloud (no internet by design).

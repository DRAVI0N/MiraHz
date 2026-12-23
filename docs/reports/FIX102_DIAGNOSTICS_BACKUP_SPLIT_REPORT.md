# Fix102 - Diagnostics / Backup / Schedules split + equalsIgnoreCase crash fix, v0.9.52

## What changed
- Root cause of duplicates: Settings rows Backup, Schedules and Diagnostics all opened the same DiagnosticsActivity, which always showed info + backup + rules + log cards.
- Settings now passes `dr_page_mode` (diagnostics/backup/rules). Diagnostics page: header "Diagnostics", info card, Refresh/Clear log/Back, event log with new Copy log + Export log. Backup page: header "Backup and restore", only backup card + Back. Schedules page: header "Schedules and power saver", only rules card (time schedule + power saver rule) + Back. Backup/restore and rules functionality unchanged.
- Diagnosis card shadow: cards had no elevation; card() now sets 4dp elevation + clipToOutline, ScrollView clipChildren/clipToPadding off so shadow is not clipped.
- Copy log: ClipboardManager plain text, toast "Log copied"; empty log toast, nothing copied.
- Export log: SAF CREATE_DOCUMENT text/plain `dravion-log.txt`, pending log saved across recreate, write UTF-8 (wt then default stream), toast with byte count or failure; empty log toast, no file created.
- Buttons min height 48dp.
- URGENT crash fix: DravionRefreshMethod had 2x `String.equalsIgnoreCase(Ljava/lang/Object;)Z` (NoSuchMethodError on Fix101). Corrected to `(Ljava/lang/String;)Z`. Whole-tree grep: zero wrong descriptor. All other String method descriptors in Dravion tree audited (charAt/concat/contains/equals/format/getBytes/indexOf/length/replace/startsWith/substring/toLowerCase/toUpperCase/trim/valueOf) - all valid. Note: invoke_target_check does not validate framework-target descriptors (3312 framework invokes), which is why it did not catch this; grep audit is the proof here.

## Probable bugs checked
1. Mode extra missing/unknown -> defaults to diagnostics page.
2. Backup/rules pages still showing Refresh/Clear -> buttonsRow conditional, only Back.
3. Header title stale "Diagnostics" on backup page -> mode title/subtitle.
4. Shadow clipped by ScrollView -> clip off.
5. Copy/export empty log -> toast, no clipboard/file.
6. Export picker cancel -> pendingLog cleared only on result; cancel leaves it for next export, overwritten then.
7. Recreate during export picker -> pendingLog in saved state.
8. Write failure -> toast "Log export failed", error logged.
9. Register merges in new methods -> dedicated registers, smali_verify 0.
10. equalsIgnoreCase wrong descriptor elsewhere -> grep zero whole tree.

## Evidence (static only, not device tested)
- smali_verify edited 4 files/108 methods 0 issues.
- invoke_target: 0 missing, 0 access (21001 bundled access-checked).
- Build/signing/badging in output/fix102_build.log.

## Phone test
Install over 0.9.51 (App info 0.9.52). Settings > Diagnostics: only diagnostics + log, card shadow visible, Copy log pastes, Export log saves txt. Settings > Backup and restore: title correct, only backup/restore. Settings > Schedules and power saver: only schedule/power rules. Refresh method Auto label opens Settings without crash.

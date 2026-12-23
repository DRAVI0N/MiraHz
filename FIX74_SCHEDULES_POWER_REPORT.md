# Fix74 Schedules + Power saver (Stage3 C) v0.9.25 - NOT device tested
Preserves Fix72 Diagnostics + Fix73 Backup. Entry: Settings > Schedules and
power saver (searchable); controls on Diagnostics page card.
Defaults OFF (existing behaviour unchanged): schedule 22:00-07:00 at 60Hz,
power rule 60Hz, low-battery threshold 20%.
- UI (smali-safe): switches + tap-to-cycle values (start/end +1h wrap,
  rate 60/90/120Hz, threshold 0/10/15/20/30/50%, 0=saver-only).
  Hour granularity only; start==end = never active.
- Power rule: system PowerManager.isPowerSaveMode() OR battery <= threshold.
- Precedence: existing battery limit (lowest rate) > power saver rule >
  time schedule > per-app/category > Auto/restore.
- Integration: service resolves override after per-app/category; poller
  checks override each 1s interactive poll (only if a rule is/was on),
  transition clears dedupe + logs, so same-app foreground re-applies and
  ending restores per-app/category or originals. Screen-off: applied on
  screen-on re-apply. Reboot: prefs persist, BootReceiver service start
  applies on first dispatch. Diagnostics shows override + log events.
Phone tests: enable schedule covering now (60Hz in configured 120Hz app,
log "time schedule"), move end to now (restores 120Hz), overnight window,
power saver on/off in system settings, threshold above current battery,
both rules on (power wins), defaults off = Fix73 behaviour, reboot.
Deferred: minute granularity, per-day schedules, multiple schedules.

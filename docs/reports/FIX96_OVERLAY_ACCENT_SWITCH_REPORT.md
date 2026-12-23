# Fix96 - Overlay accent switch, version 0.9.46

User: add a switch to use accent colour for the Hz overlay; when the
switch is on, the colour slider should be greyed out and not work.

## What changed
- Settings > Automation, between Overlay size and Overlay colour:
  "Use accent colour" switch (48dp, searchable: accent/switch/use).
- Switch ON: overlay text + Settings preview use the live accent
  primary (presets, custom colour and Dynamic all resolve through
  DravionAccent.primary; the overlay service passes its themed
  ContextThemeWrapper so colours match activities). Preview value
  label reads "Accent". Theme key includes the switch, so the real
  overlay updates within one 250ms tick.
- Switch ON: colour slider is greyed out and inert - disabled,
  desaturated (saturation-0 colour filter on track + thumb), faded
  to 35% alpha, unfocusable, hidden from accessibility. No touch,
  no keyboard/accessibility changes possible.
- Switch OFF: slider fully restored (enabled, filter cleared, alpha
  1, focusable, accessibility auto); previous hue is untouched
  (slider progress never changed while disabled; size-slider writes
  rewrite the same hue value).
- Persisted dr_overlay_accent (default off, so existing users keep
  their hue/theme choice). Backup/restore: whitelisted boolean,
  validated Boolean-only; old backups without the key keep the
  current switch state (not in stale-clear list, like hue/position).
  Restore while overlay runs applies on next tick; Settings switch
  refreshes on rebind.
- Manifest unchanged, no INTERNET, no shell/su. Diff vs Fix95:
  settings layout, strings, DravionSettingsUi + new $21 listener,
  overlay service themeKey/themed-context call, DravionBackup,
  version/report/changelog.

## Probable bugs checked 1 by 1
1. Binding rewrites pref: checked set before listener attached. OK.
2. Accent resolves wrong in service (unthemed context): themed
   wrapper passed to overlayTextColor. Palette cache key already
   carries accent/dynamic/dark/amoled/rawCustom. OK.
3. Toggle not live: switch in theme key + preview update. OK.
4. Disabled slider still changeable by touch/keyboard/a11y:
   enabled/focusable off + importantForAccessibility=NO. OK.
5. Grey only faded, hue still colourful: saturation-0 filter on
   progress drawable and thumb, cleared on re-enable. OK.
6. Hue lost while accent on: progress/pref never written by the
   switch path; size writes same hue back. OK.
7. Backup type confusion: Boolean-only validation, invalid file
   rejected unchanged. Old backup keeps current state. OK.
8. Register merges in new smali: dedicated int/ref registers,
   no wide values, public cross-class methods (no private
   invoke-virtual). Checkers below.
9. Restore while Settings open: overlay updates next tick, switch
   position refreshes on rebind (same as sliders, Fix94 note).

## Evidence
See output/fix96_build.log (smali_verify + invoke_target/access
audit on source and re-decoded APK, zipalign, apksigner testkey
v1+v2+v3/v4 off, badging). Not tested on Dravion's phone.

## Phone test
Install over 0.9.45 (App info 0.9.46). Settings: turn Use accent
colour ON - preview turns accent, colour slider grey and cannot be
moved; overlay text accent. Change accent preset/custom/Dynamic:
overlay follows. Turn OFF: slider colourful again, previous hue
back. Backup, toggle switch, Restore: state returns.

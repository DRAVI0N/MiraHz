# Fix61 - Rate picker still blank + rounded smaller cards, v0.9.12

## Honest note
Fix60 did NOT fix the blank rate picker on Dravion's phone
(Adaptive Hz sheet: title + Cancel only). Removing the ScrollView
was the wrong root cause.

## Likely root cause
DravionMotion.applyOne set clipToOutline(true) on every ripple
view. Picker RadioButtons have no background, so their outline is
empty and clipToOutline clips the whole row invisible, while its
measured space remains (blank middle, Cancel at bottom).
Category Refresh radios are in XML with compound drawable; same
guard now protects them.

## Fix
- DravionMotion: clipToOutline only when background != null.
- DravionRatePicker rebuilt: no RadioGroup/RadioButton/ScrollView.
  Explicit LinearLayout rows added before show(): 56dp fixed
  height, dr_card_inner_bg background, label TextView left
  (explicit colorOnBackground, 16sp, visible, alpha 1), check
  right (accent filled / grey empty), clickable/focusable,
  ripple/haptic via applyDialog, select forwards index + dismiss,
  Cancel/dismiss unchanged. Root minimum height from row count.
  Fallback labels Auto/60/90/120 if labels null/empty; checked
  index clamped; null label -> Auto.
- Cards rounded & a bit smaller: dr_content_pad 0 -> 16dp,
  dr_card_full_bg radius 0 -> 24dp, internal card padding
  24 -> 20dp (Settings/Permissions/Appearance), category detail
  list padding 0 -> 16dp, row internal 24 -> 20dp. Grids keep
  12dp, dock/search unchanged, large-card shadow cap 2/3/4dp
  fits 16dp padding.

## Checklist
- [x] Picker rows explicit, fallback, select/cancel paths read
- [x] Category Refresh sheet radios protected by clip guard
- [x] Rounded 24dp cards, 16dp side padding, 20dp internal
- [x] Checkers 0 edited + re-decoded (see build log/report)
- [ ] Device test: picker options visible/select, cards look

## Couldn't test
Phone: picker visibility, tap select/pill, card shadow look.

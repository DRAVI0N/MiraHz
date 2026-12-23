# Fix108 - Subpage header shadow = Settings header, v0.9.58

User: Backup header (427018) still no shadow; wants EXACTLY Settings header (427019).

Audit main dr_header (activity_tab.xml): bg dr_dock_bg (36dp radius, drDock), margins 20/8/20, padding 16/14/16/14, elevation 2dp, translationZ 10dp, clipChildren true, clipToPadding false.
Subpage header() was: same bg, padding 20 all, elevation 2dp, NO translationZ, margins 20/12/20/16. Root cause: missing translationZ -> shadow invisible.
DravionMotion: dr_header (not clickable, name matches no shadow keyword) keeps XML elevation/translationZ; motion OFF zeroes both. Subpage header has no id/not clickable -> same path, respects motion setting, no ripple.

Fix (shared header(), Diagnostics+Backup+Schedules): exact main metrics above; bottom margin 16 kept as gap to card in scroll flow. Parent ScrollView/LinearLayout clip off (Fix106) so shadow draws.

Probable bugs: 1) translationZ shadow over card below - same as main header over content, bottom gap 16. 2) Motion OFF kills shadow both headers equally. 3) Shadow level setting does not affect main header either (XML Z), exact match requested. 4) Long Schedules title wraps in weight column, unchanged. 5) Dark/AMOLED: same drawable/Z as main, identical rendering.

Not device tested. No GitHub push.

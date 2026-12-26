# Fix223 v0.9.173 — Diagnostics polish + Backup bottom card
Base: Fix222 v0.9.172. Parent user-key sign karega, testkey APK hai.
## Change
- Diagnostics header empty space: root cause header-collapse fixed height; search/chips/service GONE ke baad bhi tall empty pill. showInAppPage + pad220 ab header height wrap + requestLayout, pad re-post.
- Icons remake: refresh/copy/export/delete/search/filter/pause/play/back rounded stroke vector 24dp, accent tint (?attr/colorPrimary); iconBtn runtime DravionAccent.primary + sage circle bg (black/white old hata). Delete red raha.
- Search bar: naya dr_diag_search_bg223 sage pill + rim, search icon accent tint, title "Event log" chhota (chronological label count line me).
- Backup page hata: Settings Backup row ab bottom card (Backup and restore + Backup/Restore + Close), same picker/result/restore-confirm flow.
- Settings order: Diagnostics Backup se upar.
## Proof (static/build, phone pending)
- Checker223 FAIL Fix222 (22) -> PASS Fix223 source + PASS re-decoded APK.
- Smali verify 226 files/1585 methods/0 (source + re-decoded; pad220 register/move-object bug checker ne pakda, fix kiya).
- Invoke 0 missing/0 access; all-options Fix222->223 source + re-decoded PASS lost=0 (drawable replacement map shared checker me).
- Apktool rebuild ok (purana app-metadata note), zipalign ok, testkey v1+v2+v3, v3.1/v4 false, 1 signer.
- aapt com.rrs.dravion 0.9.173 minSdk30 targetSdk22.
## Phone test
Diagnostics kholo: header slim, neeche empty nahi, card header ke peeche nahi; toolbar/search icons accent rounded; search field sage pill alag dikhe; Settings me Diagnostics upar, Backup tap = bottom card, Backup/Restore picker kaam kare; light/dark/AMOLED.

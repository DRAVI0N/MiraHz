# Fix208 v0.9.158 - Service pill writing engine

## Change
- Pill text: "Active - detection - writing - Hz", e.g.
  Active / Accessibility / Wireless / 90Hz (dot separators).
  Writing short label: Modify / Wireless / Shizuku
  (DravionWriterChoice.choice, actual selected writer).
- Fit: longest "Active - Accessibility - Wireless - 120Hz"
  14sp pe narrow width me cut ho sakta tha. Layout autosize
  uniform 11-14sp, singleLine + ellipsize=end fallback.
  Hz cut nahi hoga, text thoda chhota ho jayega zarurat pe.
- Writer change ke baad Home return pe pill refresh hota hai
  (existing MainUi refreshServiceButton path).

## Proof
- Checker pill208_issues: FAIL Fix207 (7) -> PASS Fix208
  source (212 files, 1478 methods, 0) + re-decoded APK.
- invoke: source 11140, 0 missing, 0 access.
- all_options Fix207->208: lost=0 (209/376/386/18/14/12).
- Rebuild, zipalign, testkey v1+v2+v3, v3.1/v4 false.
  aapt com.rrs.dravion 0.9.158 min30 target22.

## Phone test (not done by Muse)
Home pill: writing engine dikhe, poora text fit, Hz visible.
Writer badal ke Home aao, label update ho.

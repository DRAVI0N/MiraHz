# Fix88 - Accessibility label, version 0.9.38

## User report
Screenshot of system Accessibility > Downloaded apps: first item
"Accessibility (optional) Off". User asked whether the Accessibility
permission/service was added to the Android manifest, because he could
not see Dravion in the list.

## Answer / root cause
Yes, it was added in Fix87 and it WAS in his screenshot - the first
item. The manifest service label pointed at
`@string/dr_accessibility_title`, whose value was the generic
"Accessibility (optional)", so the service did not carry the Dravion
name and was not recognisable.

Manifest verified in source (and re-decoded APK):
- service `com.rrs.dravion.services.DravionAccessibilityService`
- `android:permission="android.permission.BIND_ACCESSIBILITY_SERVICE"`
- `android:exported="true"`
- intent-filter action
  `android.accessibilityservice.AccessibilityService`
- meta-data `android.accessibilityservice` ->
  `@xml/dr_accessibility_service` (window events only,
  `canRetrieveWindowContent=false`)

## Probable bugs list
1. Generic service label hides Dravion in Downloaded apps. FIXED:
   `dr_accessibility_title` = "Dravion Accessibility".
2. Permissions card title could disagree with the system list name.
   CHECKED: card uses the same `dr_accessibility_title` string, so it
   now shows the exact same name automatically.
3. Engine guidance toast said "Turn on Dravion in Accessibility
   settings" without the exact list name. FIXED: "Turn on Dravion
   Accessibility in Accessibility settings, then return here...".
4. Renaming a label could reset the user's Accessibility on/off
   state. CHECKED: Android keys the enabled-services list by component
   name, not label, so an already-enabled service stays enabled.

## Changes (no logic change)
- `res/values/strings.xml`: `dr_accessibility_title`
  "Accessibility (optional)" -> "Dravion Accessibility";
  `dr_engine_need_accessibility` guidance uses the exact name.
- `apktool.yml`: versionName 0.9.37 -> 0.9.38.
- This report + CHANGELOG entry.
- Zero smali, zero manifest, zero layout changes.

## Verification (static only, not device tested)
See output/fix88_build.log: Apktool build, zipalign, apksigner
testkey v1+v2+v3 true / v4 false, aapt2 badging
com.rrs.dravion 0.9.38 / 2147483647 / minSdk 30 / targetSdk 37,
smali_verify + invoke_target (access-flag audit) 0 on source and
re-decoded APK, decoded manifest label/permission/meta-data checked.

## Phone test
Install over 0.9.37 (App info 0.9.38). Settings > Accessibility >
Downloaded apps: item now reads "Dravion Accessibility". Turn it on,
Permissions card title matches, select Accessibility engine,
notification disappears, 60Hz app applies.

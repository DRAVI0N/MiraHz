# Build Dravion v0.5.15 source with Apktool M

This is a decoded source project only. `Dravion_v0_5_15.zip` does not contain an APK or the generated `source/build/` output.

1. Extract the ZIP on the phone.
2. In Apktool M, open the extracted `source` folder containing `apktool.yml`.
3. Compile/build the project. Keep the supplied `apktool.yml` and `original/` files unchanged.
4. If Apktool M reports a framework/resource error, install or select the Android framework required by the decoded project and build again.
5. Sign the resulting APK in Apktool M or MT Manager. Installing with a different signing key may require uninstalling the previous app, which clears app data and Shizuku authorization.

The source build settings remain unchanged (`minSdkVersion: 30`, `targetSdkVersion: 34`). Since `apktool.yml` is intentionally untouched, the package version metadata remains the baseline value in that file; v0.5.15 identifies this source ZIP.

Build on the device with Apktool M and complete the device checks in `docs/reports/TEST_CHECKLIST.md`. Do not distribute or treat an untested build as device-verified.

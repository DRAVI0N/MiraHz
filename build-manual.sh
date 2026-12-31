#!/bin/bash
# MiraHz manual build (no Gradle): aapt2 + kotlinc + javac + R8 + zipalign
# + apksigner. Package com.rrs.dravion, minSdk 30, targetSdk 22.
# versionCode 2147483647 is already the maximum int; it must NOT change
# or the APK will not install over the previous build. Only versionName
# moves (VERSION below, keep app/build.gradle in sync).
#
# SIGNING: this script signs with the Android test key only, so the APK
# it writes is NOT the deliverable. The deliverable must be re-signed
# with the owner's own key (same key every build, install-over) by the
# coordinator/parent after this script finishes, overwriting
# output/MiraHz_$VERSION.apk. The key password is never stored in this
# script, in chat, or in the repo; it is supplied interactively / via
# the secure route at re-sign time. Re-sign shape (password prompt):
#   apksigner sign --ks <owner-keystore> --out output/MiraHz_$VERSION.apk \
#       build/manual/aligned.apk
# WARNING: re-running this script overwrites output/MiraHz_$VERSION.apk
# with a fresh TEST-KEY build. If the owner-signed deliverable is already
# there, copy it aside first or re-sign again after the rebuild.
set -e; cd "$(dirname "$0")"; ROOT=$PWD
VERSION=0.12.14
export JAVA_HOME=$HOME/workspace/tools/jdk17; export PATH=$JAVA_HOME/bin:$PATH
BT=$HOME/workspace/tools/android-sdk/build-tools/35.0.0
AJAR=$HOME/workspace/tools/android-sdk/platforms/android-35/android.jar
KOTLINC=$HOME/workspace/tools/kotlinc/bin/kotlinc
STDLIB=$HOME/workspace/tools/kotlinc/lib/kotlin-stdlib.jar
COMPOSE_PLUGIN=$ROOT/tools/kotlin-compose-compiler-plugin-embeddable-2.0.21.jar
DEPS=$ROOT/deps; OUT=$ROOT/build/manual
if [ -f "output/MiraHz_$VERSION.apk" ]; then
  echo "WARNING: output/MiraHz_$VERSION.apk already exists and will be"
  echo "overwritten with a TEST-KEY build. If it is the owner-signed"
  echo "deliverable, stop now (Ctrl-C) and copy it aside first."
fi
rm -rf $OUT; mkdir -p $OUT/res $OUT/gen $OUT/libs $OUT/dex $OUT/classes
for a in $DEPS/*.aar; do n=$(basename $a .aar); mkdir -p $OUT/libs/$n; (cd $OUT/libs/$n && unzip -qo $a); done
# AAR manifest components: there is no manifest merger in this build, so
# every provider/receiver/service/activity/meta-data/permission that a
# deps AAR declares must already be declared in the app manifest
# (InitializationProvider + initializers, ProfileInstallReceiver,
# CoreComponentFactory, DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION, ...).
# Fail loudly if a future deps change adds one that is missing.
python3 - "$OUT" <<'PYEOF'
import glob, os, re, sys
out = sys.argv[1]
app = open('app/src/main/AndroidManifest.xml').read()
missing = []
for man in sorted(glob.glob(os.path.join(out, 'libs', '*', 'AndroidManifest.xml'))):
    s = open(man, errors='ignore').read()
    names = re.findall(
        r'<(?:provider|receiver|service|activity|meta-data|permission)\b[^>]*'
        r'android:name="([^"]+)"', s)
    factory = re.findall(r'android:appComponentFactory="([^"]+)"', s)
    for name in names + factory:
        resolved = name.replace('${applicationId}', 'com.rrs.dravion')
        if resolved not in app:
            missing.append('%s (from %s)' % (resolved, os.path.basename(
                os.path.dirname(man))))
if missing:
    print('ERROR: AAR manifest components missing from app manifest:')
    for m in sorted(set(missing)):
        print('  ' + m)
    print('Declare them in app/src/main/AndroidManifest.xml first.')
    sys.exit(1)
print('AAR manifest components: all declared in app manifest')
PYEOF
for d in $OUT/libs/*/res; do [ -d "$d" ] || continue; n=$(basename $(dirname $d)); $BT/aapt2 compile --dir $d -o $OUT/res/$n.zip; done
$BT/aapt2 compile --dir app/src/main/res -o $OUT/res-app.zip
python3 -c "import re; s=open('app/src/main/AndroidManifest.xml').read(); s=re.sub(r'<manifest', '<manifest package=\"com.rrs.dravion\"', s, count=1); open('$OUT/AndroidManifest.xml','w').write(s)"
PKGS=$(for d in $OUT/libs/*/; do grep -o 'package="[^"]*"' $d/AndroidManifest.xml 2>/dev/null | head -1 | sed 's/package="//;s/"//'; done | sort -u | paste -sd: -)
echo "extra packages: $PKGS"
$BT/aapt2 link -o $OUT/resources.apk -I $AJAR --manifest $OUT/AndroidManifest.xml --java $OUT/gen -A app/src/main/assets \
  --min-sdk-version 30 --target-sdk-version 22 --version-code 2147483647 --version-name $VERSION \
  --extra-packages "$PKGS" --auto-add-overlay \
  $(for z in $OUT/res/*.zip; do echo -R $z; done) $OUT/res-app.zip
JARS=$(find $OUT/libs -name "*.jar" ! -name "lint.jar" | paste -sd: -):$(ls $DEPS/*.jar | paste -sd: -)
echo "== kotlinc compose =="
find app/src/main/java -name '*.kt' > $OUT/kt-sources.txt
find app/src/main/java -name '*.java' > $OUT/java-sources.txt
# Kotlin needs Java sources for symbol resolution; pass them (kotlinc won't emit Java bytecode)
java -cp $ROOT/tools/kotlin-compiler-embeddable-2.0.21.jar:$STDLIB:$HOME/workspace/tools/kotlinc/lib/trove4j.jar:$HOME/workspace/tools/kotlinc/lib/annotations-13.0.jar:$DEPS/kotlinx-coroutines-core-jvm-1.7.3.jar org.jetbrains.kotlin.cli.jvm.K2JVMCompiler -classpath $AJAR:$STDLIB:$JARS -jvm-target 17 -no-stdlib -no-reflect \
  -Xplugin=$ROOT/tools/kotlin-compose-compiler-plugin-embeddable-2.0.21.jar \
  -d $OUT/classes.jar @$OUT/kt-sources.txt @$OUT/java-sources.txt $(find $OUT/gen -name '*.java')
echo "== javac java + R =="
mkdir -p $OUT/javaclasses
javac -encoding UTF-8 -cp $AJAR:$STDLIB:$JARS:$OUT/classes.jar -d $OUT/javaclasses @$OUT/java-sources.txt $(find $OUT/gen -name '*.java')
jar cf $OUT/java.jar -C $OUT/javaclasses .
echo "== r8 shrink =="
cat app/proguard-rules.pro $(find $OUT/libs -name proguard.txt) > $OUT/r8-rules.pro
# Manifest-only classes (declared in the merged AAR components above) are
# not referenced from code, and R8 here gets no manifest input, so keep
# them explicitly or they would be shrunk away.
cat >> $OUT/r8-rules.pro <<'EOF'
-keep class androidx.startup.InitializationProvider { *; }
-keep class androidx.core.app.CoreComponentFactory { *; }
-keep class androidx.profileinstaller.ProfileInstallReceiver { *; }
-keep class androidx.emoji2.text.EmojiCompatInitializer { *; }
-keep class androidx.lifecycle.ProcessLifecycleInitializer { *; }
-keep class androidx.profileinstaller.ProfileInstallerInitializer { *; }
EOF
# -Xmx1024m + SerialGC: 1536m was OOM-killed under shared RAM
# (0.12.9 build); 1024m completes, just slower.
java -Xmx1024m -XX:+UseSerialGC -cp $BT/lib/d8.jar com.android.tools.r8.R8 --release --min-api 30 --lib $AJAR --pg-conf $OUT/r8-rules.pro --output $OUT/dex.zip $OUT/classes.jar $OUT/java.jar $STDLIB $(find $OUT/libs -name "*.jar" ! -name "lint.jar") $DEPS/*.jar
mkdir -p $OUT/dex && (cd $OUT/dex && unzip -qo ../dex.zip)
cp $OUT/resources.apk $OUT/unsigned.apk
(cd $OUT/dex && zip -q ../unsigned.apk *.dex)
# Native libs from AAR jni/ (e.g. libandroidx.graphics.path.so): stage as
# lib/<abi>/*.so, stored uncompressed; manifest has
# extractNativeLibs=false, so zipalign -p page-aligns them for direct
# loading from the APK.
mkdir -p $OUT/apk-lib
for so in $(find $OUT/libs -path '*/jni/*/*.so'); do
  abi=$(basename $(dirname $so)); mkdir -p $OUT/apk-lib/lib/$abi
  cp $so $OUT/apk-lib/lib/$abi/
done
if [ -d $OUT/apk-lib/lib ]; then
  echo "native libs:"; find $OUT/apk-lib/lib -name '*.so' | sort
  (cd $OUT/apk-lib && zip -q -0 -r ../unsigned.apk lib)
else
  echo "native libs: none in deps AARs"
fi
$BT/zipalign -f -p 4 $OUT/unsigned.apk $OUT/aligned.apk
mkdir -p output
$BT/apksigner sign --min-sdk-version 21 --key $HOME/workspace/tools/android/testkey.pk8 --cert $HOME/workspace/tools/android/testkey.x509.pem \
  --v1-signing-enabled true --v2-signing-enabled true --v3-signing-enabled true --v4-signing-enabled false \
  --out output/MiraHz_$VERSION.apk $OUT/aligned.apk
$BT/apksigner verify --min-sdk-version 21 output/MiraHz_$VERSION.apk && echo BUILD_OK
$BT/aapt dump badging output/MiraHz_$VERSION.apk | head -5
unzip -l output/MiraHz_$VERSION.apk | grep -E '\.so$' || echo "WARNING: no .so in APK"
ls -lh output/MiraHz_$VERSION.apk
# Source zip: includes deps/ AND the tools/ jars this script itself
# needs (kotlin-compiler-embeddable + compose compiler plugin, used
# above) plus the checker, so the zip is rebuildable. Still external:
# JDK 17, Android SDK build-tools/platform, kotlinc stdlib/trove/
# annotations and the test key, at the $HOME/workspace/tools paths
# at the top of this script (fix round 2: jars were missing before).
rm -f output/MiraHz_${VERSION}_Source.zip
zip -q -r output/MiraHz_${VERSION}_Source.zip \
  app/src app/build.gradle app/proguard-rules.pro \
  build.gradle settings.gradle gradle.properties build-manual.sh deps \
  tools/kotlin-compiler-embeddable-2.0.21.jar \
  tools/kotlin-compose-compiler-plugin-embeddable-2.0.21.jar \
  tools/check_01214.py \
  -x 'deps/*.zip'
echo "source zip (with deps/ + tools jars):"; ls -lh output/MiraHz_${VERSION}_Source.zip
echo "NOTE: APK above is TEST-KEY signed. Re-sign with the owner key"
echo "before delivery (see header). Do not deliver the test-key build."

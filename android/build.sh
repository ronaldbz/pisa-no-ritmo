#!/usr/bin/env bash
# Builds the signed APK with the plain Android SDK tools (no Gradle).
# Needs: BT (build-tools dir), PLATFORM (android.jar), javac/java/keytool on PATH.
# Usage: android/build.sh <versionName> <versionCode>
set -euo pipefail
cd "$(dirname "$0")"
NAME="${1:-1.0}"; CODE="${2:-1}"; EXE="${EXE:-}"; SEP=":"; [ -n "$EXE" ] && SEP=";"
rm -rf build; mkdir -p build/assets build/classes build/dex
cp "../Pisa no Ritmo.html" build/assets/index.html
"$BT/aapt2$EXE" compile --dir res -o build/res.zip
"$BT/aapt2$EXE" link -o build/base.apk -I "$PLATFORM" --manifest AndroidManifest.xml -A build/assets \
  --min-sdk-version 24 --target-sdk-version 35 --version-name "$NAME" --version-code "$CODE" build/res.zip
javac -encoding UTF-8 -Xlint:-options -source 8 -target 8 -bootclasspath "$BT/core-lambda-stubs.jar$SEP$PLATFORM" -d build/classes src/app/pisanoritmo/*.java
java -cp "$BT/lib/d8.jar" com.android.tools.r8.D8 --release --min-api 24 --lib "$PLATFORM" --output build/dex build/classes/app/pisanoritmo/*.class
(cd build/dex && jar uf ../base.apk classes.dex)
"$BT/zipalign$EXE" -f 4 build/base.apk build/aligned.apk
java -jar "$BT/lib/apksigner.jar" sign --ks signing.p12 --ks-type PKCS12 --ks-pass pass:pisanoritmo --out build/PisaNoRitmo.apk build/aligned.apk
java -jar "$BT/lib/apksigner.jar" verify --verbose build/PisaNoRitmo.apk

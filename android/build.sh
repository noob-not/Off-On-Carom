#!/bin/bash
set -eu
cd "$(dirname "$0")/.."
out="$PWD/Off-On-Carom.apk"
work=$(mktemp -d)
mkdir "$work/assets" "$work/classes"
cp index.html "$work/assets/"
if [ -n "${ECJ:-}" ]; then
 java -jar "$ECJ" -1.8 -proc:none -bootclasspath "$ANDROID_JAR" -d "$work/classes" android/Game.java
else
 javac -source 8 -target 8 -bootclasspath "$ANDROID_JAR" -d "$work/classes" android/Game.java
fi
d8 --min-api 26 --lib "$ANDROID_JAR" --output "$work" "$work"/classes/io/github/noobnot/offoncarom/*.class
aapt2 compile --dir android/res -o "$work/res.zip"
aapt2 link -I "$ANDROID_JAR" --manifest android/AndroidManifest.xml -A "$work/assets" -o "$work/base.apk" "$work/res.zip"
cd "$work"
zip -q base.apk classes.dex
zipalign -f 4 base.apk aligned.apk
apksigner sign --ks "$KEYSTORE" --ks-pass "file:$PASSWORD_FILE" --out "$out" aligned.apk
apksigner verify --verbose "$out"
zipalign -c 4 "$out"

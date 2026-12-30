#!/bin/bash
# Java로만 쓴 앱을 만든다: KS=<키 저장소> KSPASS=<암호 파일> ALIAS=<키 이름> tools/app.sh <앱 폴더> <apk 경로> [<서비스 jar 경로>]
# 앱 폴더: java/, AndroidManifest.xml(@CODE@, @NAME@은 꾸러미 버전으로 바뀜), 있으면 smali/, res/, assets/
set -e; export JAVA_TOOL_OPTIONS= _JAVA_OPTIONS=; T=$(cd "$(dirname "$0")"; pwd); : "${KS:?}" "${KSPASS:?}" "${ALIAS:?}"; KS=$(realpath "$KS"); KSPASS=$(realpath "$KSPASS"); D=$(realpath "$1"); A=$(realpath -m "$2"); J=${3:+$(realpath -m "$3")}
AJ=${ANDROID_JAR:-/usr/lib/android-sdk/platforms/android-23/android.jar}; B=$(mktemp -d); mkdir -p $B/cls $B/smali
V=$(sed -n 's/^package-version=//p' "$D/package/NEMESIS.data"); C=$(echo "$V" | awk -F. '{print $1*10000+$2*100+$3}')
javac -encoding UTF-8 -nowarn -source 8 -target 8 -bootclasspath "$AJ" ${LIB:+-cp "$LIB"} -d $B/cls $(find "$D/java" -name '*.java') 2>&1 | grep -A3 'error' && exit 1 || true
bash "$T/bake.sh" $B/cls $B/smali; [ -d "$D/smali" ] && cp -rn "$D/smali/." $B/smali/
smali a --api 19 -o $B/classes.dex $B/smali; touch -d 2026-01-01 $B/classes.dex
sed "s/@CODE@/$C/; s/@NAME@/$V/" "$D/AndroidManifest.xml" > $B/AndroidManifest.xml
aapt package -f -M $B/AndroidManifest.xml -I "$AJ" $([ -d "$D/res" ] && echo -S "$D/res") $([ -d "$D/assets" ] && echo -A "$D/assets") -F $B/a.apk
(cd $B; zip -qX9 a.apk classes.dex; zipalign -f -p 4 a.apk z.apk)
apksigner sign --ks "$KS" --ks-pass file:"$KSPASS" --ks-key-alias "$ALIAS" --v1-signer-name KMLAUNCH --min-sdk-version 19 --v1-signing-enabled true --v2-signing-enabled false --v3-signing-enabled true --out $B/s.apk $B/z.apk
mkdir -p "$(dirname "$A")"; cp $B/s.apk "$A"; [ -z "$J" ] || { mkdir -p "$(dirname "$J")"; (cd $B; zip -qX9 j.jar classes.dex); cp $B/j.jar "$J"; }
echo "$(basename "$A") $V"

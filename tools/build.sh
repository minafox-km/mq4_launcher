#!/bin/bash
# code/ 의 smali로 홈런처를 다시 만들어 base/ 에 넣는다: KS=<키 저장소> KSPASS=<암호 파일> ALIAS=<키 이름> tools/build.sh <버전>
# 필요: smali, zipalign, apksigner, zip, python3. 서명키는 각자 만든 것을 쓴다(다른 키로 서명한 앱 위에는 덮어 설치되지 않음).
set -e; cd "$(dirname "$0")/.."; R=$PWD; : "${KS:?}" "${KSPASS:?}" "${ALIAS:?}"; KS=$(realpath "$KS"); KSPASS=$(realpath "$KSPASS"); B=$(mktemp -d); A=base/launcher/app/Gen5WLauncher.apk
dex(){ mkdir -p $B/$1; smali a --api 19 -o $B/$1/classes.dex code/$1; touch -d '2026-01-01' $B/$1/classes.dex; }
dex homesvc; (cd $B/homesvc; zip -qX9 $B/svc.jar classes.dex); cp $B/svc.jar base/launcher/svc/home-switcher.jar
dex home; cp $A $B/home.apk; (cd $B/home; unzip -qo ../home.apk AndroidManifest.xml; python3 $R/tools/addscreen.py AndroidManifest.xml m.xml; mv m.xml AndroidManifest.xml; zip -qX9 ../home.apk AndroidManifest.xml)
zip -qd $B/home.apk 'META-INF/*' classes.dex; (cd $B/home; zip -qX9 $B/home.apk classes.dex)
[ -n "$ASSETS" ] && (cd "$(dirname "$ASSETS")"; find assets -type f | sort | zip -qX9 $B/home.apk -@)
zipalign -f -p 4 $B/home.apk $B/z.apk
apksigner sign --ks "$KS" --ks-pass file:"$KSPASS" --ks-key-alias "$ALIAS" --v1-signer-name KMLAUNCH --min-sdk-version 19 --v1-signing-enabled true --v2-signing-enabled false --v3-signing-enabled true --out $B/s.apk $B/z.apk; cp $B/s.apk $A
sed -i "s/^package-version=.*/package-version=$1/" base/launcher/NEMESIS.data; echo "끝. 이제 tools/pack.sh <결과 폴더>"

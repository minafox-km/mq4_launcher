#!/bin/bash
# 네 앱의 꾸러미(base/launcher, side, obd, bt-volume)를 설치 USB zip으로 묶는다: tools/pack.sh <결과 폴더>
set -e; cd "$(dirname "$0")/.."; O=$(realpath "$1"); U=$(mktemp -d); mkdir $U/packages; cp base/usb-NEMESIS.data $U/NEMESIS.data; cp LICENSE NOTICE.md $U/
one(){ V=$(sed -n 's/^package-version=//p' $1/NEMESIS.data); T=$(mktemp -d); cp -r $1/. $T; cp LICENSE $T/LICENSE.txt; cp NOTICE.md $T/; chmod 755 $T/bin/* $T/scripts/*.sh $T/svc/*.sh 2>/dev/null || true; find $T -exec touch -d '2026-01-01 00:00:00' {} +
 (cd $T; zip -qrX9 $U/packages/$2-$V.zip .); sed -i -E "s/($2-)[0-9.]+\.zip/\1$V.zip/; s/^(name=$3 )[0-9.]+/\1$V/" $U/NEMESIS.data; }
one base/launcher km.mq4-launcher 'MQ4 홈런처'; one side/package km.mq4-side 'MQ4 사이드 패널'; one obd/package km.mq4-obd 'MQ4 OBD'; one bt-volume/package km.bt-car-volume '블루투스 차 음량'
F=$O/MQ4-Launcher-USB-$(sed -n 's/^package-version=//p' base/launcher/NEMESIS.data).zip; [ -e "$F" ] && { echo "$F 이미 있음"; exit 1; }
(cd $U; zip -qX "$F" NEMESIS.data LICENSE NOTICE.md; zip -qrX0 "$F" packages); echo "$F"

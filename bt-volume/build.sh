#!/bin/bash
# bt-volume/build.sh <결과 폴더>: ARM 프로그램을 만들고 USB zip으로 묶는다 (pip install ziglang).
set -e; cd "$(dirname "$0")"; V=$(sed -n 's/^package-version=//p' package/NEMESIS.data); mkdir -p package/bin; O="$(realpath "$1")/KM-BT-CarVolume-USB-$V.zip"; [ -e "$O" ] && { echo "$O 이미 있음"; exit 1; }
python3 -m ziglang cc -target arm-linux-musleabi -mcpu=cortex_a7 -Os -static -s -Wall -Wextra "-DVERSION=\"$V\"" -o package/bin/btvol src/btvol.c
grep -qF "$V" package/bin/btvol || { echo "프로그램의 버전이 꾸러미($V)와 다름"; exit 1; }
T=$(mktemp -d); mkdir $T/packages; (cd package; zip -qXr $T/packages/km.bt-car-volume.zip NEMESIS.data bin files scripts svc); cp usb/* $T/; (cd $T; zip -qXr "$O" .); echo "$O"

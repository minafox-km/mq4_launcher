#!/bin/bash
# java/ 의 소스를 컴파일해 code/ 의 smali로 넣는다: LIB=<dex2jar로 바꾼 n_home.jar, n_homesvc.jar가 있는 폴더> tools/java.sh
set -e; cd "$(dirname "$0")/.."; B=$(mktemp -d); : "${LIB:?앱을 jar로 바꾼 폴더를 LIB에 적어 주세요}"
AJ=${ANDROID_JAR:-/usr/lib/android-sdk/platforms/android-23/android.jar}
JC="javac -encoding UTF-8 -nowarn -source 8 -target 8 -bootclasspath $AJ"
one(){ d=code/$1; p=$2; shift 2; mkdir -p $B/$d/src $B/$d/cls $B/$d/stub $B/$d/ss; for f in "$@"; do sed "s/@PKG@/$p/" java/$f.java > $B/$d/src/$f.java; done
 case "$*" in *KmRoute*) for y in FlatMap MapCard NaviStrip; do sed "s/@PKG@/$p/" java/stub/$y.java > $B/$d/ss/$y.java; done; $JC -cp $LIB/n_$(basename $d).jar -d $B/$d/stub $B/$d/ss/*.java;; esac
 $JC -cp $B/$d/stub:$LIB/n_$(basename $d).jar -d $B/$d/cls $B/$d/src/*.java
 bash tools/bake.sh $B/$d/cls $B/$d/out; cp -r $B/$d/out/. $d/; }
one homesvc com.gen5w.launcher.svc KmCall KmRoad KmOut KmPath KmPhone KmCaller KmScene KmFast KmMark KmTurn KmPlay KmBta KmWifi KmProc KmPanDo KmBusy KmWait KmAsk KmSpeed KmTally; one home com.gen5w.launcher.render KmGuide KmWay KmRoute KmZoom KmStock KmShare KmHush KmDial KmName KmPaint KmHold KmPile KmTop KmSoon KmNames KmMode KmAgain KmCar KmObd KmFrom KmPan; echo ok

#!/system/bin/sh
# MQ4 side panel: the service that says when the panel may stand (km.mq4.side.svc.Main), as root for [service.0]
D=/data/nemesis/apps/km.mq4-side
[ -d "$D" ] || D=$PWD
L=/data/local/tmp/km-side.log
N=0
while [ "$(getprop sys.boot_completed)" != 1 ] && [ $N -lt 180 ]; do sleep 1; N=$((N + 1)); done
[ -f $L ] && mv -f $L $L.1
export CLASSPATH=$D/svc/side.jar
exec /system/bin/app_process -Djava.class.path=$CLASSPATH /system/bin --nice-name=km-side km.mq4.side.svc.Main > $L 2>&1

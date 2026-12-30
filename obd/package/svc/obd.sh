#!/system/bin/sh
# MQ4 OBD: the service that talks to the adapter (km.obd.Main), as root for [service.0]
D=/data/nemesis/apps/km.mq4-obd
[ -d "$D" ] || D=$PWD
N=0
while [ "$(getprop sys.boot_completed)" != 1 ] && [ $N -lt 180 ]; do sleep 1; N=$((N + 1)); done
mkdir -p /data/local/tmp/km-obd; chmod 755 /data/local/tmp/km-obd
export CLASSPATH=$D/svc/obd.jar
exec /system/bin/app_process -Djava.class.path=$CLASSPATH /system/bin --nice-name=km-obd km.obd.Main >> /data/local/tmp/km-obd/start.txt 2>&1

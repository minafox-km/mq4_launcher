#!/system/bin/sh
chmod 755 svc/obd.sh scripts/*.sh
mkdir -p /data/local/tmp/km-obd; chmod 755 /data/local/tmp/km-obd
rm -f /data/local/tmp/km-obd/start.txt /data/local/tmp/km-obd/check.txt
[ -s /data/local/tmp/km-obd/adapter ] || echo "MQ4 OBD 앱을 열어 어댑터를 골라 주세요"
exit 0

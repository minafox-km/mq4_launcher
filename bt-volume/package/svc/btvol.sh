#!/system/bin/sh
D=/data/nemesis/apps/km.bt-car-volume
chmod 755 $D/bin/btvol 2>/dev/null
exec $D/bin/btvol run /data/local/tmp/km-btvol.off /data/local/tmp/km-btvol.state /data/local/tmp/km-btvol.hide

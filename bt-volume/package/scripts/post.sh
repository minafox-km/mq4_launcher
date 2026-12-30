#!/system/bin/sh
chmod 755 bin/btvol bin/toggle.sh svc/btvol.sh scripts/*.sh
./bin/btvol version >/dev/null 2>&1 || { echo "btvol does not run on this unit"; exit 1; }
# an update keeps what was chosen (NEMESIS before 1.18 has no settings: on)
rm -f /data/local/tmp/km-btvol.off
[ "$(nemesis setting get km.bt-car-volume on 2>/dev/null)" = 0 ] && : > /data/local/tmp/km-btvol.off
# "quiet" of 1.5.0 to 1.5.3 was on from the start and is not asked any more
sh scripts/changed.sh hide "$(nemesis setting get km.bt-car-volume hide 2>/dev/null)"
exit 0

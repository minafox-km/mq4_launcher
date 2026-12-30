#!/system/bin/sh
# before an update as well: then the chosen adapter and the switch stay
ps 2>/dev/null | while read u pid ppid vsize rss wchan pc st name; do
    case "$name" in km-obd*) kill "$pid" >/dev/null 2>&1 ;; esac
done
case $(cat /proc/$PPID/cmdline 2>/dev/null) in
    *uninstall*) ;;
    *) grep '^id=km.mq4-obd$' /data/local/tmp/nemesis/stage/km.mq4-obd/NEMESIS.data >/dev/null 2>&1 && exit 0 ;;
esac
rm -r /data/local/tmp/km-obd >/dev/null 2>&1
exit 0

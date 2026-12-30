#!/system/bin/sh
am force-stop km.mq4.side >/dev/null 2>&1
ps 2>/dev/null | while read u pid ppid vsize rss wchan pc st name; do
    case "$name" in km-side*) kill "$pid" >/dev/null 2>&1 ;; esac
done
rm /data/local/tmp/km-side.log /data/local/tmp/km-side.log.1 >/dev/null 2>&1
exit 0

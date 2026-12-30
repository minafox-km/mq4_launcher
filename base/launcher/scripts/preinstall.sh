#!/system/bin/sh
# Stops a running home-switcher before install/update (reads the whole ps list: no early pipe exit).
ps 2>/dev/null | while read u pid ppid vsize rss wchan pc st name; do
    case "$name" in *home-switcher*|*HomeSwitcher*) kill "$pid" >/dev/null 2>&1 ;; esac
done
exit 0

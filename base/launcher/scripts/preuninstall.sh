#!/system/bin/sh
# Removes the launcher app and gives the stock home screen back.
# NEMESIS also runs this before an update, with the new package already staged in
# /data/local/tmp/nemesis/stage/<id>: then the app stays installed (pm install -r updates it in
# place and keeps it as the home screen); only the root service is stopped. Never when the nemesis
# command running this is an uninstall (a stage left by an interrupted install mustn't block it).
caller=$(cat /proc/$PPID/cmdline 2>/dev/null)
case $caller in
    *uninstall*) ;;
    *)
        if grep "^id=km.mq4-launcher\$" "/data/local/tmp/nemesis/stage/km.mq4-launcher/NEMESIS.data" >/dev/null 2>&1; then
            ps 2>/dev/null | while read u pid ppid vsize rss wchan pc st name; do
                case "$name" in *home-switcher*|*HomeSwitcher*) kill "$pid" >/dev/null 2>&1 ;; esac
            done
            echo "update: km.mq4-launcher stays installed, the new package updates it"
            exit 0
        fi ;;
esac

PKG="com.gen5w.launcher"
am force-stop "$PKG" >/dev/null 2>&1
ps 2>/dev/null | while read u pid ppid vsize rss wchan pc st name; do
    case "$name" in *home-switcher*|*HomeSwitcher*) kill "$pid" >/dev/null 2>&1 ;; esac
done
rm /data/local/tmp/km-map/mq4map2d.pack /data/local/tmp/km-map/mq4map2d.tmp >/dev/null 2>&1   # the launcher's own copy of the 2D map
rmdir /data/local/tmp/km-map >/dev/null 2>&1
case "$(pm path "$PKG" 2>/dev/null)" in package:*) pm uninstall "$PKG" >/dev/null 2>&1 ;; esac
if [ "$(getprop sys.boot_completed)" = 1 ]; then
    am start -a android.intent.action.MAIN -c android.intent.category.HOME >/dev/null 2>&1
    am broadcast -a com.hkmc.intent.action.TOAST -e com.hkmc.intent.extra.TOAST_MESSAGE "MQ4 홈런처 제거: 순정 홈으로 돌아갔어요" --ez com.hkmc.intent.extra.TOAST_POPUPSHOWING true >/dev/null 2>&1
fi
exit 0

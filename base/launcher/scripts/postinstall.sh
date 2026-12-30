#!/system/bin/sh
# The launcher app is installed (or updated in place, keeping its settings and its place as the home
# screen) by the package's own root service, home-switcher: it installs app/Gen5WLauncher.apk from a
# readable copy when the app is missing or the APK file is newer than the installed app, and puts the
# launcher back as the home screen. Installing here as well raced that service (two pm installs at once
# failed with INSTALL_PARSE_FAILED_INCONSISTENT_CERTIFICATES), so this script only marks the APK new.
# The APK is not a NEMESIS [app] entry: NEMESIS uninstalls an [app] APK before every update.
rm -f /data/local/tmp/km-boot* 2>/dev/null  # the records of the connection test of 2.9.53
DIR="/data/nemesis/apps/km.mq4-launcher"
[ -d "$DIR" ] || DIR="$PWD"
APK="$DIR/app/Gen5WLauncher.apk"
chmod 0755 "$DIR/bin/run-svc.sh" "$DIR/bin/open.sh" 2>/dev/null
# KM 1.0.1: the app is now signed with the launchers' own key (before: a test key shared with another
# app). Android cannot update an app across a signer change, so once, the old app is removed here and
# the service installs the new one as a missing app (the launcher's own settings start fresh).
MARK="/data/local/tmp/km-mq4-launcher.signer"
if [ "$(cat "$MARK" 2>/dev/null)" != "kmlauncher2" ]; then
    if pm path com.gen5w.launcher 2>/dev/null | grep -q package; then
        am force-stop com.gen5w.launcher >/dev/null 2>&1
        # Its own settings (widget layout, colours ...) are kept and put back by the root service. NEMESIS's root
        # can't open another app's files, so a short process takes that app's uid for it (see KmKeep).
        CLASSPATH="$DIR/svc/home-switcher.jar" /system/bin/app_process /system/bin com.gen5w.launcher.svc.KmKeep save com.gen5w.launcher </dev/null 2>&1
        pm uninstall com.gen5w.launcher >/dev/null 2>&1
    fi
    echo kmlauncher2 > "$MARK"
fi
touch "$APK" 2>/dev/null || { cat "$APK" > "$APK.t" && mv "$APK.t" "$APK"; }
echo "MQ4 Hybrid Launcher: its service installs or updates the app within a minute (or at the next restart)."
if [ "$(getprop sys.boot_completed)" = 1 ]; then
    am broadcast -a com.hkmc.intent.action.TOAST -e com.hkmc.intent.extra.TOAST_MESSAGE "MQ4 홈런처: 1분 안에 설치·업데이트돼요" --ez com.hkmc.intent.extra.TOAST_POPUPSHOWING true >/dev/null 2>&1
fi
exit 0

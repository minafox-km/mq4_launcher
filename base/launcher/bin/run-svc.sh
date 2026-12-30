#!/system/bin/sh
# KM MQ4 Hybrid Launcher (NEMESIS, no HMG-API): root daemon home-switcher for [service.0] (mode=restart).
# The daemon (svc/home-switcher.jar) is built from Gen5WLauncher's MIT source (Digilog-ELM HomeLauncher 0.9.1):
# home switching, EQ Engine live keeper, and the car's own services read directly (see LICENSE-Gen5WLauncher-MIT.txt).
umask 077
DIR="/data/nemesis/apps/km.mq4-launcher"
[ -d "$DIR" ] || DIR="$PWD"
JAR="$DIR/svc/home-switcher.jar"
LOG="/data/local/tmp/km-mq4-launcher.log"
[ -f "$JAR" ] || { echo "[home-switcher] missing $JAR" >> "$LOG" 2>&1; sleep 5; exit 1; }
# Settings > 홈 설정 > 블루투스 테더링 앱 끄기 (render.KmPan): NEMESIS starts bluetooth.pan at every start of the car, also when it was stopped. Stopped here
# before Bluetooth is on (second 30), a few times: NEMESIS may still be starting its list. What the package has started itself is ended too.
PANOFF=/data/data/com.gen5w.launcher/files/km_pan_off
PAN=/data/nemesis/apps/bluetooth.pan
if [ -f "$PANOFF" ] && [ -d "$PAN" ]; then
    (
    N=/data/nemesis/bin/nemesis; [ -x "$N" ] || N=nemesis
    for W in 0 3 5 8; do
        sleep $W
        "$N" service stop bluetooth.pan/pan-supervisor >/dev/null 2>&1
        for P in /proc/[0-9]*; do
            grep -q "$PAN/" "$P/cmdline" 2>/dev/null && kill "${P#/proc/}" 2>/dev/null
        done
    done
    read -r U R < /proc/uptime
    echo "[pan] $U s up: switched off in the settings, $("$N" service status bluetooth.pan/pan-supervisor 2>&1)" >> "$LOG" 2>&1
    ) </dev/null >/dev/null 2>&1 &
fi
TRIES=0
while [ "$(getprop sys.boot_completed)" != "1" ]; do
    sleep 1
    TRIES=$((TRIES + 1))
    [ "$TRIES" -ge 180 ] && break
done
if [ -f "$LOG" ]; then
    set -- $(ls -l "$LOG" 2>/dev/null)
    case "$4" in *[!0-9]*|"") ;; *) [ "$4" -gt 262144 ] && mv -f "$LOG" "$LOG.1" ;; esac
fi
export HOMELAUNCHER_DIR="$DIR"
export CLASSPATH="$JAR"
exec /system/bin/app_process -Djava.class.path="$JAR" /system/bin --nice-name=home-switcher \
    com.gen5w.launcher.svc.HomeSwitcher "$DIR" >> "$LOG" 2>&1

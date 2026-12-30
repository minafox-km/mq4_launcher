#!/system/bin/sh
# The Bluetooth tethering package (bluetooth.pan 3.0.0) on or off now, without a restart of the car: sh pan.sh. What is wanted is the switch in the settings
# (files/km_pan_off). Called by the home service (svc.KmPan) as root; says one word for the launcher: on, off, none, failed.
# The car's own PanService is not touched while it runs: started a second time or ended, it can take Bluetooth down with it (12-28, start 3).
T=${KM_T:-}
OFF=$T/data/data/com.gen5w.launcher/files/km_pan_off
PAN=$T/data/nemesis/apps/bluetooth.pan
APP=org.egmp.bluetoothpan
SET=$T/data/data/$APP/shared_prefs/pan.xml
CTL=$APP/$APP.PanControllerService
CAR=com.android.bluetooth/.pan.PanService
UNIT=bluetooth.pan/pan-supervisor
LOG=${KM_LOG:-/data/local/tmp/km-mq4-launcher.log}
N=$T/data/nemesis/bin/nemesis; [ -x "$N" ] || N=nemesis
say(){ read -r U R < /proc/uptime; echo "[pan] $U s up: $*" >> "$LOG" 2>&1; }
runs(){ dumpsys activity services "$1" 2>/dev/null | grep -q ServiceRecord; }
super(){ for P in $T/proc/[0-9]*; do grep -q "$PAN/" "$P/cmdline" 2>/dev/null && return 0; done; return 1; }
# what the package has started itself: its script and the reader of the log that belongs to it
clear(){ for P in $T/proc/[0-9]*; do grep -q -e "$PAN/" -e "BluetoothPanApp:I" "$P/cmdline" 2>/dev/null && kill ${1:-} "${P##*/}" 2>/dev/null; done; }
[ -d "$PAN" ] || { echo none; exit 0; }

if [ -f "$OFF" ]; then
    if ! super && ! runs "$CTL"; then echo off; exit 0; fi
    # first the script, so that nothing starts the rest again
    "$N" service stop $UNIT >/dev/null 2>&1
    clear
    W=0; B=
    if runs "$CTL"; then
        grep -q 'name="requested_connect" value="true"' "$SET" 2>/dev/null && W=1
        am startservice -n $CTL --es command disconnect >/dev/null 2>&1
        sleep 2
        for I in 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16; do
            B=1
            grep -q -e '>CONNECTED<' -e '>CONNECTING<' -e '>CONFIGURING_NETWORK<' -e '>DISCONNECTING<' "$SET" 2>/dev/null || { B=; break; }
            sleep 1
        done
        am stopservice -n $CTL >/dev/null 2>&1
        sleep 1
    fi
    am force-stop $APP >/dev/null 2>&1
    clear -9
    # it was to be connected: so it is again when it is switched on. The same file, for its owner
    if [ $W = 1 ] && [ -f "$SET" ]; then
        X=
        while IFS= read -r L || [ -n "$L" ]; do
            case "$L" in *'name="requested_connect" value="false"'*) L='    <boolean name="requested_connect" value="true" />';; esac
            X="$X$L
"
        done < "$SET"
        case "$X" in *'</map>'*) print -rn -- "$X" > "$SET";; esac
    fi
    if super || runs "$CTL"; then say "could not be switched off"; echo failed; exit 1; fi
    say "switched off${B:+, the phone did not answer}"
    echo off; exit 0
fi

if super && runs "$CTL"; then echo on; exit 0; fi
if runs "$CAR"; then
    # switched off since the start: only its own part again, the script that looks after it comes with the next start of the car
    am startservice -n $CTL >/dev/null 2>&1
else
    # as at the start of the car: it waits ten seconds, then starts PanService and its own part
    "$N" service start $UNIT >/dev/null 2>&1
fi
for I in 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25; do
    if runs "$CTL"; then say "switched on"; echo on; exit 0; fi
    sleep 1
done
say "could not be switched on"
echo failed; exit 1

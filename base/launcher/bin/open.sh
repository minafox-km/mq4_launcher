#!/system/bin/sh
# Opens the MQ4 Hybrid Launcher (runs as root).
[ "$(getprop sys.boot_completed)" = 1 ] || { echo "Android is still starting; try again in a moment"; exit 1; }
case "$(pm path com.gen5w.launcher 2>/dev/null)" in package:*) ;; *) echo "The launcher app isn't installed yet"; exit 1 ;; esac
out="$(am start -a android.intent.action.MAIN -n com.gen5w.launcher/.MainActivity 2>&1)"
case "$out" in *Error:*|*Exception*) echo "Failed to open the launcher: $out"; exit 1 ;; esac
echo "Launcher opened"
exit 0

#!/system/bin/sh
T=${T:-/data/local/tmp}
case "$1" in
  on) if [ "$2" = 0 ]; then : > $T/km-btvol.off; else rm -f $T/km-btvol.off; fi ;;
  # 1: not something with a volume; the phone then makes its sound louder and softer itself, so the car is as loud as the phone was set (the driver, 12-30).
  # Else as stock: the phone leaves that to the car and sends all it has, and the car takes no notice of what it says. Only the trial has a mark: one that
  # is lost, or a setting that can not be read, is the usual way
  hide)
    if [ "$2" = 1 ]; then : > $T/km-btvol.hide; else rm -f $T/km-btvol.hide; fi
    rm -f $T/km-btvol.hold $T/km-btvol.free $T/km-btvol.tell ;;
esac
exit 0

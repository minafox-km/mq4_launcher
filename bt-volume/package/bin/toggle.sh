#!/system/bin/sh
# The shortcut: one press turns "the car's volume only" off or on and says on the screen how it is now.
export PATH=/sbin:/vendor/bin:/system/sbin:/system/bin:/system/xbin
ID=km.bt-car-volume
OFF=/data/local/tmp/km-btvol.off
STATE=/data/local/tmp/km-btvol.state
say() {
  echo "$1"
  am broadcast -a com.hkmc.intent.action.TOAST -e com.hkmc.intent.extra.TOAST_MESSAGE "$1" --ez com.hkmc.intent.extra.TOAST_POPUPSHOWING true >/dev/null 2>&1
}
if [ -e $OFF ]; then new=1; want=on:; else new=0; want=off:; fi
nemesis setting set $ID on $new >/dev/null 2>&1
# the same by hand: NEMESIS before 1.18 has no settings
if [ $new = 0 ]; then : > $OFF; else rm -f $OFF; fi
n=0
while [ $n -lt 7 ]; do
  s=$(cat $STATE 2>/dev/null)
  case "$s" in $want*) break ;; esac
  sleep 1; n=$((n+1))
done
case "$s" in
  $want*) if [ $new = 1 ]; then say "블루투스 음량: 차 음량만 바뀝니다 (켜짐)"; else case "$s" in *restart*) say "블루투스 음량: 재시작하면 모두 순정으로 돌아갑니다 (꺼짐)" ;; *) say "블루투스 음량: 폰 음량과 함께 바뀝니다 (꺼짐)" ;; esac; fi ;;
  other*) say "이 내비의 블루투스 앱에는 적용할 수 없습니다" ;;
  *) if [ $new = 1 ]; then say "블루투스 음량: 켜짐. 블루투스가 켜지면 적용됩니다"; else say "블루투스 음량: 꺼짐"; fi ;;
esac
exit 0

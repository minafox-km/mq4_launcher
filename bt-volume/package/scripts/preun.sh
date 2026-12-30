#!/system/bin/sh
# the service is stopped by now: put the running app back to stock
/data/nemesis/apps/km.bt-car-volume/bin/btvol off
case $? in
  # 0 all of it, 2 the app does not run, 4 another program that was never changed
  0|2|4) ;;
  *)
    m="블루투스 차 음량: 재시작해야 모두 순정으로 돌아갑니다"
    echo "$m"
    am broadcast -a com.hkmc.intent.action.TOAST -e com.hkmc.intent.extra.TOAST_MESSAGE "$m" --ez com.hkmc.intent.extra.TOAST_POPUPSHOWING true >/dev/null 2>&1 ;;
esac
exit 0

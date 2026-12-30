#!/system/bin/sh
T=${T:-/data/local/tmp}
if [ -e $T/km-btvol.off ]; then echo on=0; else echo on=1; fi
if [ -e $T/km-btvol.hide ]; then echo hide=1; else echo hide=0; fi
s=$(cat $T/km-btvol.state 2>/dev/null)
# the car's volume: what this program has done in the car
case "$s" in
  on:*) c="켜짐: 폰의 음량 명령으로 차 음량이 바뀌지 않습니다" ;;
  off:*restart*) c="꺼짐: 차 쪽은 순정으로 돌아왔습니다" ;;
  off:*) c="꺼짐: 순정 그대로입니다" ;;
  other*) c="지원 안 됨: 이 내비의 블루투스 앱은 확인된 것과 달라 아무것도 바꾸지 않았습니다" ;;
  waiting*) c="준비 중: 블루투스 앱을 기다리고 있습니다" ;;
  "") c="확인 전" ;;
  *) c="실패: $s" ;;
esac
# the phone's bar: what the car tells the phone; what the phone makes of it is not known here
case "$s" in
  on:*other\ stack*) p="지원 안 됨: 이 버전에서는 폰 게이지 끄기 시험을 못 합니다" ;;
  on:*stack\ not\ taken*) p="확인 못 함: 폰에 알리는 쪽을 읽지 못했습니다. 재시작해 주세요" ;;
  on:*late*) p="재시작 필요: 이번 연결에는 늦게 적용됐습니다" ;;
  on:*no\ stack\ yet*) p="준비 중: 블루투스가 켜지기를 기다리고 있습니다" ;;
  on:*not\ presented*) p="폰이 직접 줄일 수 있음: 소리 크기가 폰 음량을 따라갈 수 있습니다" ;;
  on:*presented*) p="차에 맡김: 크기는 차에서만 바뀝니다. 폰 버튼을 누르면 폰 게이지는 움직일 수 있습니다" ;;
  off:*restart*) p="재시작 필요: 이번 연결에는 끄기 전 방식이 남아 있을 수 있습니다" ;;
  off:*) p="순정 그대로입니다" ;;
  *) p="확인 전" ;;
esac
echo "state=$c"
echo "phone=$p"
exit 0

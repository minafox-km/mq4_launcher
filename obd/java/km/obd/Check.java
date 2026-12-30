package km.obd;

import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.TreeSet;

/** The car check: what was read once, each value beside what is usual, in words. The home launcher shows the file this writes. */
final class Check {
    private static final int GOOD = 0;
    private static final int LOOK = 1;
    private static final int INFO = 2;
    private static final int FAULT = 0;
    private static final int ENGINE = 1;
    private static final int HYBRID = 2;
    private static final int BODY = 3;
    private static final String[] GROUPS = {"고장 진단", "엔진", "하이브리드", "변속·차체"};
    private static final String[] WHERE = {"앞 왼쪽", "앞 오른쪽", "뒤 왼쪽", "뒤 오른쪽"};
    private static final double NONE = Double.NaN;

    private final Look l;
    private final List<List<String>> items = new ArrayList<List<String>>();
    private int group;

    private Check(Look l) {
        this.l = l;
        for (int i = 0; i < GROUPS.length; i++) {
            items.add(new ArrayList<String>());
        }
    }

    static void step(int percent, String words) {
        Place.write(Place.check(), "state=run\npct=" + percent + "\nstep=" + words + "\n");
    }

    static void done(String stage, String head, Look l) {
        Place.write(Place.check(), "state=done\nstage=" + stage + "\nhead=" + flat(head) + "\n" + (l == null ? "" : words(l)));
    }

    static String words(Look l) {
        StringBuilder s = new StringBuilder();
        Check c = new Check(l);
        try {
            c.faults();
            c.battery();
            c.engine();
            c.body();
        } catch (Throwable e) {
            c.add(INFO, "판정", "일부만", "값을 푸는 중 오류: " + flat("" + e));
        }
        for (int i = 0; i < GROUPS.length; i++) {
            s.append("group\t").append(GROUPS[i]).append('\n');
            for (String t : c.items.get(i)) {
                s.append(t).append('\n');
            }
        }
        return s.toString();
    }

    private static String flat(String s) {
        return s.replace('\n', ' ').replace('\t', ' ').trim();
    }

    private void add(int level, String name, String value, String words) {
        items.get(group).add("item\t" + level + "\t" + name + "\t" + flat(value) + "\t" + words);
    }

    private static String f(String format, double v) {
        return String.format(Locale.US, format, v);
    }

    /** Good within from and to, worth a word within least and most, else to be looked at. Nothing without a value. */
    private void range(String name, double v, String format, double from, double to, double least, double most, String words) {
        judge(name, v, f(format, v), from, to, least, most, words);
    }

    private void judge(String name, double v, String shown, double from, double to, double least, double most, String words) {
        if (!Double.isNaN(v)) {
            add(v >= from && v <= to ? GOOD : v >= least && v <= most ? INFO : LOOK, name, shown, words);
        }
    }

    private void info(String name, double v, String format, String words) {
        if (!Double.isNaN(v)) {
            add(INFO, name, f(format, v), words);
        }
    }

    private double pid(int pid) {
        return Pid.value(pid, l.pids.get(pid));
    }

    /** A two byte value with a factor that only the check needs. */
    private double word(int pid, double factor) {
        int[] b = l.pids.get(pid);
        return b == null || b.length < 2 ? NONE : Pid.word(b, 0) * factor;
    }

    private double at(int pid, int i, double factor, double plus) {
        int[] b = l.pids.get(pid);
        return b == null || b.length <= i ? NONE : b[i] * factor + plus;
    }

    private double more(String name) {
        String s = l.more.get(name.startsWith("obd") ? name : "k." + name);
        return s == null ? NONE : Double.parseDouble(s);
    }

    private void codes(String name, String kind, String words) {
        TreeSet<String> c = l.faults.kinds.get(kind);
        StringBuilder s = new StringBuilder();
        for (String code : c) {
            s.append(' ').append(code);
        }
        add(c.isEmpty() ? GOOD : LOOK, name, c.isEmpty() ? "없음" : c.size() + "개" + s, words);
    }

    private void faults() {
        group = FAULT;
        if (l.faults != null && l.faults.read) {
            codes("저장된 고장코드", "03", "없어야 정상이에요");
            codes("대기 중 고장코드", "07", "없어야 정상이에요. 한 번 감지됐지만 아직 확정되지 않은 코드예요");
            codes("영구 고장코드", "0A", "없어야 정상이에요");
        }
        int[] b = l.pids.get(1);
        if (b != null && b.length >= 4) {
            add(l.lamp ? LOOK : GOOD, "엔진 경고등", l.lamp ? "켜짐" : "꺼짐", "꺼져 있어야 정상이에요");
            // for each test the car has: whether it is still to be done
            int open = Integer.bitCount(b[1] & b[1] >> 4 & 7) + Integer.bitCount(b[2] & b[3]);
            add(open == 0 ? GOOD : INFO, "배출가스 자가진단", open == 0 ? "모두 완료" : open + "개 진행 전", "고장코드를 지운 뒤에는 며칠 주행해야 모두 완료돼요");
        }
        add(l.asked - l.pids.size() <= 3 ? GOOD : INFO, "차량 응답", l.pids.size() + "/" + l.asked + "개", "차가 있다고 알린 값 가운데 실제로 답한 개수예요");
        double miss = more("misE") + more("misC");
        judge("실화 횟수", miss, miss == 0 ? "없음" : f("%.0f회", miss), 0, 0, 0, 100000, "엔진이 헛도는 횟수예요. 정상 차에서도 가끔 몇 번 세어져요");
        info("코드 지운 뒤 거리", pid(0x31), "%,.0f km", "고장코드를 마지막으로 지운 뒤 달린 거리라 판정하지 않아요");
        range("경고등 켜고 달린 거리", pid(0x21), "%,.0f km", 0, 0, 0, 0, "경고등이 꺼져 있으면 0 km가 정상이에요");
        info("지운 뒤 예열 횟수", pid(0x30), "%.0f회", "고장코드를 지운 뒤 엔진이 식었다가 예열된 횟수예요. 255에서 멈춰요");
    }

    private void battery() {
        group = HYBRID;
        range("12V 배터리 전압", pid(0x42), "%.1f V", 12.4, 15.2, 11.8, 15.5, "보통 12.4~15.2 V. 충전 중에는 14 V대가 많아요");
        double soc = more("obdHevSoc");
        range("하이브리드 배터리", Double.isNaN(soc) ? pid(0x5B) : soc, "%.0f %%", 25, 85, 15, 95, "보통 25~85 %에서 오르내려요");
        range("하이브리드 배터리 전압", more("obdHevV"), "%.0f V", 215, 305, 200, 312, "하이브리드 배터리는 보통 215~305 V예요");
        range("하이브리드 배터리 최고 온도", more("obdHevT"), "%.0f °C", 0, 45, -20, 55, "보통 0~45 °C. 겨울에 처음 탈 때는 더 낮을 수 있어요");
        double lo = more("cellsLo");
        double hi = more("cellsHi");
        if (hi > 0) {
            judge("하이브리드 배터리 셀 " + f("%.0f", more("cells")) + "개", hi - lo, f("%.2f", lo) + f("~%.2f V", hi), 0, 0.101, 0, 0.201,
                "셀 전압이 서로 0.10 V 안에 모여 있으면 고른 편이에요");
        } else {
            range("하이브리드 배터리 셀 차이", more("cellMax") - more("cellMin"), "%.2f V", 0, 0.101, 0, 0.201, "가장 높은 셀과 낮은 셀의 차이. 0.10 V 이하면 고른 편이에요");
        }
        range("하이브리드 배터리 절연 저항", more("insul"), "%,.0f kΩ", 500, 65000, 100, 65000, "보통 1,000 kΩ예요. 많이 낮아지면 정비소에서 확인하세요");
        range("구동 모터 온도", more("motT"), "%.0f °C", -40, 120, -40, 150, "보통 120 °C 이하예요");
        range("시동 모터(HSG) 온도", more("hsgT"), "%.0f °C", -40, 120, -40, 150, "보통 120 °C 이하예요");
        range("전력 변환기 온도", more("gcuT"), "%.0f °C", -40, 85, -40, 100, "보통 85 °C 이하예요");
        double is = more("pumpRpm");
        double should = more("pumpTo");
        if (!Double.isNaN(is + should)) {
            add(should < 100 || Math.abs(is - should) < should / 4 ? GOOD : INFO, "전기 워터펌프", is < 100 && should < 100 ? "쉬는 중" : f("%,.0f rpm", is),
                "지시한 회전수와 실제 회전수가 비슷해야 해요");
        }
        range("하이브리드 배터리 최저 온도", more("batTmin"), "%.0f °C", 0, 45, -20, 55, "가장 차가운 자리예요. 최고 온도와 5 °C 안쪽이면 좋아요");
        info("하이브리드 충전 가능 출력", more("chgMax"), "%.0f kW", "지금 하이브리드 배터리가 받을 수 있는 힘이에요. 추우면 줄어요");
        info("하이브리드 방전 가능 출력", more("disMax"), "%.0f kW", "지금 하이브리드 배터리가 낼 수 있는 힘이에요. 추우면 줄어요");
        double inverter = more("invV");
        range("인버터 전압", inverter > 50 ? inverter : NONE, "%.0f V", 200, 420, 100, 450, "하이브리드 배터리 전압과 비슷해야 해요");
        info("구동 모터 회전수", more("motRpm"), "%,.0f rpm", "서 있으면 0이에요");
        info("구동 모터 토크", more("motNm"), "%.0f Nm", "양수는 밀어 주는 힘, 음수는 회생제동이에요");
        info("시동 모터(HSG) 회전수", more("hsgRpm"), "%,.0f rpm", "엔진에 벨트로 물려 같이 돌아요");
        info("엔진 클러치 압력", more("clutch"), "%.1f bar", "엔진과 모터를 붙이는 클러치예요");
        info("하이브리드 배터리 릴레이 온도", more("praT"), "%.0f °C", "하이브리드 배터리 연결 장치의 온도예요");
        info("에어컨 압축기", more("compRpm"), "%,.0f rpm", "에어컨이 쉬면 0이에요");
        info("전기 오일펌프", more("oilPump"), "%,.0f rpm", "필요할 때만 돌아요");
        info("하이브리드 배터리 누적 충전", more("chgKwh"), "%,.0f kWh", "지금까지 하이브리드 배터리에 들어간 전기의 합이에요");
        info("하이브리드 배터리 누적 사용", more("disKwh"), "%,.0f kWh", "지금까지 하이브리드 배터리가 내준 전기의 합이에요. 판정하지 않아요");
        info("하이브리드 배터리 사용 시간", more("batH"), "%,.0f시간", "지금까지 하이브리드 장치가 켜져 있던 시간이에요");
    }

    private void engine() {
        group = ENGINE;
        double rpm = pid(0x0C);
        double air = pid(0x33);
        boolean runs = rpm > 300;
        double water = l.pids.containsKey(0x67) ? pid(0x67) : pid(0x05);
        range("냉각수 온도", water, "%.0f °C", -40, 108, -40, 114, water < 70 ? "예열되면 보통 80~105 °C. 지금은 아직 예열 전이거나 식은 상태예요" : "예열되면 보통 80~105 °C예요");
        range("엔진오일 온도", more("oilT"), "%.0f °C", -40, 125, -40, 140, "예열되면 보통 80~120 °C예요");
        range("흡기 온도", pid(0x0F), "%.0f °C", -40, 65, -40, 90, "보통 바깥보다 조금 높고 65 °C 이하예요");
        range("엔진 회전수", rpm, "%,.0f rpm", 0, 6500, 0, 6800, runs ? "보통 6,500 rpm 이하예요" : "하이브리드라 멈춰 있을 때 0이어도 정상이에요");
        range("단기 연료 보정", pid(0x06), "%.1f %%", -10, 10, -20, 20, "보통 ±10 % 안이에요");
        range("장기 연료 보정", pid(0x07), "%.1f %%", -10, 10, -20, 20, "보통 ±10 % 안이에요");
        if (runs || Double.isNaN(air)) {
            range("흡기 압력", pid(0x0B), "%.0f kPa", 15, 250, 10, 280, "주행에 따라 15~250 kPa로 변해요");
        } else {
            range("흡기 압력", pid(0x0B), "%.0f kPa", air - 6, air + 6, 20, 250, "엔진이 멈추면 대기압과 같아야 해요");
        }
        range("대기압", air, "%.0f kPa", 85, 106, 70, 110, "평지에서는 보통 100 kPa 안팎이에요");
        range("공기 유량", pid(0x10), "%.1f g/s", runs ? 0.8 : 0, runs ? 400 : 1, 0, runs ? 500 : 5, runs ? "엔진이 돌면 0보다 커야 해요" : "엔진이 멈추면 0이 정상이에요");
        range("연료 분사 압력", pid(0x23) / 1000, "%.1f MPa", runs ? 3 : 0, 40, 0, 45, runs ? "엔진이 돌면 보통 3~40 MPa예요" : "엔진이 멈춰도 압력이 남아 있을 수 있어요");
        range("저압 연료 압력", more("railLow"), "%.0f kPa", runs ? 250 : 0, 800, 0, 1000, "탱크 쪽 펌프 압력이에요. 보통 300~600 kPa예요");
        range("노킹 보정", runs ? more("knock") : NONE, "%.1f°", 0, 4, 0, 12, "점화를 늦춘 정도예요. 0에 가까울수록 좋아요");
        double low = 9;
        double high = 0;
        for (int i = 1; i <= 4; i++) {
            low = Math.min(low, more("inj" + i));
            high = Math.max(high, more("inj" + i));
        }
        judge("인젝터 보정", Math.max(high - 1, 1 - low), f("%.2f", low) + f("~%.2f", high), 0, 0.1, 0, 0.25, "실린더 4개의 분사량 보정이에요. 1.00에 가까울수록 고른 거예요");
        range("촉매 온도", pid(0x3C), "%.0f °C", -40, 900, -40, 1000, "주행 중 보통 300~900 °C예요");
        range("스로틀 센서 차이", Math.abs(pid(0x11) - pid(0x47)), "%.1f %%", 0, 5, 0, 100, "센서 두 개가 거의 같은 값을 내야 해요");
        range("가속 페달 센서 차이", Math.abs(pid(0x49) / 2 - pid(0x4A)), "%.1f %%", 0, 4, 0, 100, "센서 두 개의 비율이 서로 맞아야 해요");
        double nm = pid(0x62) * pid(0x63) / 100;
        info("엔진 토크", nm, "%.0f Nm", "지금 엔진이 내는 힘이에요. 하이브리드라 엔진이 쉬면 0이에요");
        info("엔진 부하", pid(0x04), "%.0f %%", "지금 얼마나 힘을 쓰는지예요");
        info("절대 부하", word(0x43, 100 / 255.0), "%.0f %%", "배기량에 견준 흡입 공기량이에요");
        range("터보 압력", more("boostUp") / 1000 - air / 100, "%.2f bar", -0.1, 1.8, -0.2, 2.2, "대기압보다 얼마나 높은지예요. 힘을 쓸 때 올라가요");
        info("터보 목표 압력", more("boostTo") / 1000 - air / 100, "%.2f bar", "엔진이 원하는 압력이에요. 음수는 터보가 필요 없다는 뜻이에요");
        if (runs) {
            info("엔진 출력", nm * rpm / 7022, "%.0f마력", "토크와 회전수로 계산한 값이에요");
            info("점화 시기", pid(0x0E), "%.1f°", "상황에 따라 계속 바뀌어요");
            range("목표 공연비", word(0x44, 2 / 65536.0), "%.2f", 0.7, 1.3, 0.6, 2, "보통 1.0 안팎이에요");
            range("실제 공연비", word(0x34, 2 / 65536.0), "%.2f", 0.75, 1.3, 0.6, 2, "보통 1.0 안팎이고, 가속할 때 낮고 감속할 때 높아요");
        }
        info("냉각수 온도 2", at(0x67, 2, 1, -40), "%.0f °C", "두 번째 센서예요. 라디에이터 쪽이라 더 낮은 것이 보통이에요");
        info("후단 산소센서", at(0x15, 0, 0.005, 0), "%.2f V", "촉매 뒤 센서예요. 엔진이 돌면 보통 0.1~0.9 V예요");
        range("후단 보정(단기)", at(0x55, 0, 100 / 128.0, -100), "%.1f %%", -10, 10, -25, 25, "보통 ±10 % 안이에요");
        range("후단 보정(장기)", at(0x56, 0, 100 / 128.0, -100), "%.1f %%", -10, 10, -25, 25, "보통 ±10 % 안이에요");
        info("EGR 밸브", pid(0x2C), "%.0f %%", "배기가스를 다시 넣는 밸브의 지시값이에요");
        String[] egr = l.pids.containsKey(0x6B) ? Table.read("egrT", l.pids.get(0x6B)) : null;
        info("EGR 온도", egr == null ? NONE : Double.parseDouble(egr[1]), "%.0f °C", "다시 들어가는 배기가스의 온도예요");
        info("증발가스 밸브", pid(0x2E), "%.0f %%", "연료 탱크의 증기를 태우는 밸브의 지시값이에요");
        double steam = word(0x54, 1);
        info("증발가스 압력", steam > 32767 ? steam - 65536 : steam, "%.0f Pa", "연료 탱크 쪽 압력이에요. 0 근처에서 오르내려요");
        info("배기 유량", word(0x9E, 0.2), "%.0f kg/h", "엔진이 멈추면 0이에요");
    }

    private void body() {
        group = BODY;
        range("연료 잔량", pid(0x2F), "%.0f %%", 12, 100, 0, 100, "12 % 아래면 주유가 필요해요");
        range("외기온", pid(0x46), "%.0f °C", -40, 55, -40, 65, "센서가 도로 열을 받으면 날씨보다 높을 수 있어요");
        java.util.Map<String, String> box = Car.gearbox(l.gearbox);
        range("미션오일 온도", box.containsKey("obdAtf") ? Double.parseDouble(box.get("obdAtf")) : NONE, "%.0f °C", -40, 110, -40, 125, "보통 110 °C 이하예요");
        double[][] w = Car.tyres(l.wheels);
        boolean any = false;
        for (int i = 0; i < 4; i++) {
            if (!Double.isNaN(w[i][0])) {
                any = true;
                add(w[i][0] < 30 || w[i][1] >= 85 ? LOOK : w[i][0] <= 44 ? GOOD : INFO, "타이어 " + WHERE[i],
                    f("%.0f psi", w[i][0]) + (Double.isNaN(w[i][1]) ? "" : f(" · %.0f °C", w[i][1])), "보통 30~44 psi. 정확한 값은 운전석 문틀의 표를 보세요");
            }
        }
        if (!any) {
            add(INFO, "타이어 공기압", "값 없음", "시동 직후에는 몇 분 달려야 값이 나와요");
        }
        info("엔진 누적 가동", more("engH"), "%,.0f시간", "지금까지 엔진이 돈 시간이에요. 판정하지 않아요");
        info("엔진 가동 시간", word(0x1F, 1 / 60.0), "%.0f분", "이번에 시동을 건 뒤 지난 시간이에요");
        if (!box.isEmpty()) {
            info("변속기 입력 회전수", Double.parseDouble(box.get("k.inRpm")), "%,.0f rpm", "서 있으면 0이에요");
            info("변속기 출력 회전수", Double.parseDouble(box.get("k.outRpm")), "%,.0f rpm", "서 있으면 0이에요");
        }
        info("뒷바퀴 구동 힘(AWD)", more("awdNm"), "%.0f Nm", "뒷바퀴로 보내는 힘이에요. 2륜 차에는 없어요");
        double doors = more("door");
        if (!Double.isNaN(doors)) {
            String open = "";
            for (int i = 0; i < 4; i++) {
                open += ((int) doors >> i & 1) == 0 ? "" : (open.length() > 0 ? ", " : "") + WHERE[i];
            }
            add(doors == 0 ? GOOD : INFO, "문", doors == 0 ? "모두 닫힘" : open + " 열림", "점검한 순간의 상태예요");
        }
        double trunk = more("trunk");
        if (!Double.isNaN(trunk)) {
            add(trunk == 0 ? GOOD : INFO, "트렁크", trunk == 0 ? "닫힘" : "열림", "점검한 순간의 상태예요");
        }
        double brake = more("epb");
        if (!Double.isNaN(brake)) {
            add(INFO, "주차 브레이크", brake == 1 ? "걸림" : "풀림", "점검한 순간의 상태예요");
        }
        info("송풍구 온도(위)", more("ventT"), "%.0f °C", "조수석 쪽 위 송풍구예요");
        info("송풍구 온도(발밑)", more("footT"), "%.0f °C", "조수석 쪽 발밑 송풍구예요");
        info("누적 주행거리", more("odo"), "%,.0f km", "계기판의 총 주행거리와 같아야 해요");
    }
}

package km.obd;

import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

/** Everything the check judges, read once. */
final class Look {
    final Map<Integer, int[]> pids = new HashMap<Integer, int[]>();
    int asked;
    boolean lamp;
    Faults faults;
    int[] battery;
    int[] gearbox;
    int[] wheels;
    Map<String, String> more = new HashMap<String, String>();

    static Look at(Car car, Table.Steps steps) throws IOException {
        Look l = new Look();
        steps.step(3, "고장코드 읽는 중");
        l.faults = Faults.ask(car);
        for (int[] b : Reply.all(car.ask(Car.ALL, "0101"), "0101").values()) {
            l.lamp |= b.length > 0 && (b[0] & 128) != 0;
        }
        l.asked = car.has.size();
        int n = 0;
        for (int pid : car.has) {
            int[] b = car.engine(pid);
            if (b != null) {
                l.pids.put(pid, b);
            }
            steps.step(8 + 32 * ++n / l.asked, "엔진 값 읽는 중");
        }
        steps.step(42, "변속기와 타이어 읽는 중");
        l.gearbox = Reply.from(car.ask("7E1", "2201A0"), "7E9", "2201A0");
        l.battery = Reply.from(car.ask("7E4", "220101"), "7EC", "220101");
        l.wheels = Reply.from(car.ask("7A0", "22C00B"), "7A8", "22C00B");
        l.more = Table.once(car, steps);
        steps.step(95, "정리하는 중");
        return l;
    }
}

package km.obd;

import java.io.IOException;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.Locale;
import java.util.Map;
import java.util.Set;

/**
 * Holds the connection and the newest values. One thread does all the talking to the adapter; the others only leave wishes here.
 * An adapter that is not there is looked for during five minutes, then not until the driver asks, switches it on again, or the unit wakes up.
 */
final class Live {
    static final long SEARCH = 5 * 60000;
    private static final long PAUSE = 15000;
    private static final int CHECK = 1;
    private static final int CLEAR = 2;

    /** What is outside of this class: the time, the radio, the files. The tests have their own. */
    interface World {
        long now();

        /** The time without the time the unit slept. */
        long awake();

        void sleep(long ms);

        /** Whether the radio is on and the phone had its turn. since: when the unit started or woke up. */
        boolean calm(long since);

        /** The chosen adapter, or null. */
        String address();

        boolean off();

        /** Ready to be asked; throws when there is no connection. */
        Link link(String address) throws IOException;

        String prefs();
    }

    interface Link extends Talk {
        void end();
    }

    private static final class Entry {
        final String value;
        final long until;

        Entry(String value, long until) {
            this.value = value;
            this.until = until;
        }
    }

    /** Asked in every turn: number, name, decimals. */
    private static final Object[][] FAST = {{0x0C, "obdRpm", 0}, {0x0D, "obdSpeed", 0}, {0x0B, "obdMap", 0}, {0x04, "obdLoad", 0}, {0x9D, "obdFuel", 2}};
    /** One of these in every turn. */
    private static final Object[][] SLOW = {{0x05, "obdCoolant", 0}, {0x11, "obdThr", 0}, {0x0E, "obdTiming", 1}, {0x62, "obdTorque", 0}, {0x10, "obdMaf", 1}, {0x0F, "obdIat", 0},
        {0x06, "obdStft1", 1}, {0x07, "obdLtft1", 1}, {0x23, "obdRail", 0}, {0x42, "obdBatV", 1}, {0x33, "obdBaro", 0}, {0x2F, "obdFuelPct", 0}, {0x3C, "obdCat1", 0}, {0x46, "obdAmb", 0},
        {0x31, "obdClrDist", 0}};
    /** Litres in a full tank of the Sorento Hybrid. */
    private static final double TANK = 67;

    private final World w;
    private final Map<String, Entry> values = new LinkedHashMap<String, Entry>();
    private volatile String state = "starting";
    private volatile String fault = "";
    private volatile long search;
    private long up;
    private long slept;
    private int job;
    private Table table = new Table();
    private long tripAt = -1;
    private long goneAt;
    private double tripOdo = Double.NaN;
    private long gearAt;
    private long tyresAt;
    private long voltAt;
    private int slow;
    private String prefs = "";
    private Set<String> wanted = new HashSet<String>();

    Live(World w) {
        this.w = w;
        search = w.now();
        slept = w.now() - w.awake();
    }

    // ---- what the others ask

    /** All values as name=value; */
    String text() {
        StringBuilder s = new StringBuilder("obd=").append(state).append(';');
        if (fault.length() > 0) {
            s.append("obdErr=").append(fault.replace(';', ',').replace('=', ' ').replace('\n', ' ')).append(';');
        }
        synchronized (values) {
            long now = w.now();
            for (Map.Entry<String, Entry> e : values.entrySet()) {
                if (e.getValue().until > now) {
                    s.append(e.getKey()).append('=').append(e.getValue().value).append(';');
                }
            }
            if (tripAt >= 0) {
                s.append("runTime=").append((now - tripAt) / 1000).append(';');
            }
            if (!Double.isNaN(tripOdo)) {
                s.append("startOdo=").append(Math.round(tripOdo)).append(';');
            }
        }
        String no = table.none();
        return no.length() > 0 ? s + "k.no=" + no + ";" : s.toString();
    }

    /** Looks for the adapter for another five minutes. */
    void again() {
        search = w.now();
    }

    synchronized String wish(boolean clear) {
        if (job != 0) {
            return "이미 진행 중입니다";
        }
        if (!"on".equals(state)) {
            return "disabled".equals(state) ? "OBD 연결이 꺼져 있어요. 설정 > OBD에서 켠 뒤 다시 해 주세요."
                : "nocar".equals(state) ? "차가 응답하지 않아요. 시동을 켠 뒤 다시 해 주세요." : "OBD 어댑터에 연결되어 있지 않아요. 연결된 뒤 다시 해 주세요.";
        }
        job = clear ? CLEAR : CHECK;
        Check.step(1, "준비하는 중");
        return "시작했습니다";
    }

    /** From somewhere else in the car than the adapter. */
    void put(String name, String value, long keep) {
        if (value != null && value.length() > 0) {
            synchronized (values) {
                values.put(name, new Entry(value.replace(';', ' ').replace('=', ' '), w.now() + keep));
                if (name.equals("odo") && tripAt >= 0 && Double.isNaN(tripOdo)) {
                    try {
                        tripOdo = Double.parseDouble(value);
                    } catch (NumberFormatException e) {
                        // not a number: the next one
                    }
                }
            }
        }
    }

    String state() {
        return state;
    }

    // ---- the thread

    void run() {
        String last = null;
        while (true) {
            try {
                String address = w.address();
                if (address != null && !address.equals(last)) {
                    last = address;
                    search = w.now();
                }
                woke();
                if (w.off()) {
                    rest("disabled", "");
                    search = w.now();
                } else if (address == null) {
                    rest("none", "MQ4 OBD 앱에서 쓸 어댑터를 골라 주세요");
                } else if (w.now() - search > SEARCH) {
                    rest("idle", fault);
                } else if (!w.calm(up)) {
                    rest("starting", "");
                    search = w.now();
                } else {
                    round(address);
                }
            } catch (InterruptedException e) {
                return;
            } catch (Throwable e) {
                Place.log("round: " + e);
                rest("connecting", "");
            }
        }
    }

    /** A sleep shows as time that went by without being awake. */
    private boolean woke() {
        long s = w.now() - w.awake();
        if (s - slept > 20000) {
            slept = s;
            up = w.now();
            search = up;
            Place.log("the unit slept");
            return true;
        }
        slept = s;
        return false;
    }

    private void rest(String s, String words) {
        state = s;
        fault = words;
        w.sleep(1000);
    }

    private void round(String address) throws InterruptedException {
        state = "connecting";
        Link link;
        try {
            link = w.link(address);
        } catch (IOException e) {
            Place.log("no connection: " + e.getMessage());
            fault = "어댑터가 꺼져 있거나 멀리 있어요";
            long from = search;
            for (long end = w.now() + PAUSE; w.now() < end && search == from && !w.off() && address.equals(w.address()); ) {
                w.sleep(500);
            }
            return;
        }
        fault = "";
        boolean car = true;
        try {
            car = talk(link, address);
        } catch (IOException e) {
            Place.log("connection lost: " + e.getMessage());
        } finally {
            link.end();
            lost();
            synchronized (this) {
                if (job != 0) {
                    job = 0;
                    Check.done("lost", "어댑터 연결이 끊겨서 끝내지 못했어요. 다시 해 주세요.", null);
                }
            }
        }
        // the car is off: nobody has to look for the adapter now
        search = car ? w.now() : w.now() - SEARCH - 1;
    }

    private void lost() {
        if (!"nocar".equals(state)) {
            goneAt = w.now();
        }
        state = "connecting";
        synchronized (values) {
            values.clear();
        }
    }

    /** Until the connection is not wanted any more. False: the car did not answer for five minutes. */
    private boolean talk(Link link, String address) throws IOException {
        Car car = new Car(link);
        long none = w.now();
        while (true) {
            if (w.off() || !address.equals(w.address())) {
                return true;
            }
            if (!car.meet()) {
                state = "nocar";
                if (w.now() - none > SEARCH) {
                    return false;
                }
                w.sleep(4000);
                continue;
            }
            Place.log("the car answers: " + car.has.size() + " values" + (Car.ENGINE.equals(car.engine) ? "" : ", asked with 7DF"));
            begin();
            while (car.silent < 12) {
                if (w.off() || !address.equals(w.address()) || woke()) {
                    return true;
                }
                int j;
                synchronized (this) {
                    j = job;
                }
                if (j != 0) {
                    job(car, j);
                } else {
                    turn(car, link);
                }
            }
            none = w.now();
            lost();
        }
    }

    private void begin() {
        long now = w.now();
        synchronized (values) {
            if (tripAt < 0 || now - goneAt > 10 * 60000) {
                tripAt = now;
                tripOdo = Double.NaN;
            }
        }
        gearAt = tyresAt = voltAt = -1000000;
        table = new Table();
        fault = "";
        state = "on";
    }

    private void turn(Car car, Talk talk) throws IOException {
        for (Object[] f : FAST) {
            pid(car, f, 4000);
        }
        pid(car, SLOW[slow++ % SLOW.length], 60000);
        long now = w.now();
        if (now - gearAt > 900) {
            gearAt = now;
            for (Map.Entry<String, String> e : Car.gearbox(Reply.from(car.ask("7E1", "2201A0"), "7E9", "2201A0")).entrySet()) {
                put(e.getKey(), e.getValue(), 4000);
            }
        }
        if (now - tyresAt > 60000) {
            tyresAt = now;
            double[][] t = Car.tyres(Reply.from(car.ask("7A0", "22C00B"), "7A8", "22C00B"));
            for (int i = 0; i < 4; i++) {
                if (!Double.isNaN(t[i][0])) {
                    put("obdTp" + Car.WHEELS[i], String.format(Locale.US, "%.1f", t[i][0]), 200000);
                }
                if (!Double.isNaN(t[i][1])) {
                    put("obdTt" + Car.WHEELS[i], String.valueOf(Math.round(t[i][1])), 200000);
                }
            }
        }
        if (now - voltAt > 30000) {
            voltAt = now;
            put("obdVolt", talk.say("ATRV", 2000).replaceAll("[^0-9.]", ""), 90000);
            String p = w.prefs();
            if (wanted.isEmpty() || p != null && !p.equals(prefs)) {
                prefs = p;
                wanted = Table.wanted(p);
            }
        }
        for (Table.Question q : table.turn(wanted)) {
            table.ask(car, q, new Table.Sink() {
                @Override
                public void value(String name, String value) {
                    put(name, value, 240000);
                }
            });
        }
    }

    private void pid(Car car, Object[] f, long keep) throws IOException {
        int pid = (Integer) f[0];
        if (pid == 0x05 && !car.has.contains(pid)) {
            // the Sorento Hybrid has the water's temperature only with two sensors in one answer
            pid = 0x67;
        }
        if (!car.has.contains(pid)) {
            if (pid == 0x9D && car.has.contains(0x10)) {
                // without its own number the fuel follows from the air: 14.7 parts of air for one of petrol
                double air = Pid.value(0x10, car.engine(0x10));
                if (!Double.isNaN(air)) {
                    put("obdFuel", String.format(Locale.US, "%.2f", air / 14.7 * 3600 / 745), keep);
                }
            }
            return;
        }
        double v = Pid.value(pid, car.engine(pid));
        if (Double.isNaN(v)) {
            return;
        }
        put((String) f[1], String.format(Locale.US, "%." + f[2] + "f", v), keep);
        if (pid == 0x2F) {
            put("obdFuelL", String.format(Locale.US, "%.0f", v * TANK / 100), keep);
        }
    }

    private void job(Car car, int j) throws IOException {
        state = "paused";
        Table.Steps steps = new Table.Steps() {
            @Override
            public void step(int percent, String words) {
                Check.step(percent, words);
            }
        };
        try {
            String head = null;
            if (j == CLEAR) {
                head = clear(car);
                if (head.startsWith("!")) {
                    Check.done("no", head.substring(1), null);
                    return;
                }
            }
            Look l = Look.at(car, steps);
            if (l.pids.isEmpty()) {
                Check.done("nocar", "차가 응답하지 않아요. 시동을 켠 뒤 다시 해 주세요.", null);
                return;
            }
            if (head == null) {
                int n = Check.words(l).split("\nitem\t1\t", -1).length - 1;
                head = n == 0 ? "살펴볼 항목이 없어요" : "살펴볼 항목이 " + n + "개 있어요";
            }
            Check.done("ok", head, l);
        } finally {
            state = "on";
            synchronized (this) {
                job = 0;
            }
        }
    }

    /** What came of it; with ! first when nothing was cleared and there is no more to say. */
    private String clear(Car car) throws IOException {
        Check.step(2, "차가 서 있는지 보는 중");
        double speed = Pid.value(0x0D, car.engine(0x0D));
        if (Double.isNaN(speed) || speed > 0) {
            return Double.isNaN(speed) ? "!차가 응답하지 않아서 지우지 않았어요" : "!차가 움직이고 있어서 지우지 않았어요. 세운 뒤 다시 해 주세요.";
        }
        Faults before = Faults.ask(car);
        if (!before.read) {
            return "!고장코드를 읽지 못해서 지우지 않았어요. 잠시 뒤 다시 해 주세요.";
        }
        int n = before.clearable();
        if (n == 0) {
            return "지울 고장코드가 없어요";
        }
        Place.log("clearing " + before.kinds);
        String s = car.clear();
        w.sleep(2000);
        Faults after = Faults.ask(car);
        if (!after.read) {
            return "지우기 명령은 보냈지만 결과를 확인하지 못했어요. 차량 점검을 다시 해 주세요.";
        }
        Place.log("cleared: " + s.trim().replace('\r', ' ') + ", left " + after.kinds);
        int left = after.clearable();
        return left == 0 ? "고장코드 " + n + "개를 지웠어요" : "고장코드가 " + left + "개 남아 있어요. 시동을 끄고 전원만 켠 상태에서 다시 해 보고, 또 남으면 정비가 필요해요.";
    }
}

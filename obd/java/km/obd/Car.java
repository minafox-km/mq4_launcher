package km.obd;

import java.io.IOException;
import java.util.LinkedHashMap;
import java.util.Locale;
import java.util.Map;
import java.util.TreeSet;

/** The car behind the adapter: who is asked, and only questions that change nothing. */
final class Car {
    static final String ALL = "7DF";
    static final String ENGINE = "7E0";
    private final Talk talk;
    private String to = "";
    /** Whether the engine unit answers when only it is asked. That is quicker: with 7DF the adapter waits for others that may follow. */
    String engine = ENGINE;
    final TreeSet<Integer> has = new TreeSet<Integer>();
    /** How long the car has not answered anything, in questions. */
    int silent;

    Car(Talk talk) {
        this.talk = talk;
    }

    /** Services that only read: 01, 03, 07, 0A, 22. Clearing the codes has its own way. */
    static boolean reads(String q) {
        return q.matches("01[0-9A-F]{2}|03|07|0A|22[0-9A-F]{4}");
    }

    String ask(String unit, String q) throws IOException {
        if (!reads(q)) {
            throw new IllegalArgumentException("not a question: " + q);
        }
        return send(unit, q);
    }

    /** Clears the fault codes of all units. Only for the driver, who was asked. */
    String clear() throws IOException {
        return send(ALL, "04");
    }

    private String send(String unit, String q) throws IOException {
        if (!unit.equals(to)) {
            to = "";
            String s = talk.say("ATSH" + unit, 2000);
            if (!s.contains("OK")) {
                throw new IOException("ATSH" + unit + ": " + s.trim());
            }
            to = unit;
        }
        String s = talk.say(q, 5000);
        silent = answered(s) ? 0 : silent + 1;
        return s;
    }

    /** A refusal (7F) is an answer as well: somebody is there. */
    static boolean answered(String s) {
        for (String l : s.split("[\\r\\n|]+")) {
            if (l.replace(" ", "").matches("7[0-9A-Fa-f]{2}[0-9A-Fa-f]{4,}")) {
                return true;
            }
        }
        return false;
    }

    int[] engine(int pid) throws IOException {
        String q = q(pid);
        return Reply.from(ask(engine, q), "7E8", q);
    }

    static String q(int pid) {
        return String.format(Locale.US, "01%02X", pid);
    }

    /** Which values the engine unit has. False: the car does not answer. */
    boolean meet() throws IOException {
        has.clear();
        engine = ENGINE;
        if (engine(0) == null) {
            engine = ALL;
            if (engine(0) == null) {
                return false;
            }
        }
        for (int from = 0; from <= 0xA0; from += 0x20) {
            int[] m = engine(from);
            if (m == null || m.length < 4) {
                break;
            }
            for (int i = 0; i < 32; i++) {
                if ((m[i / 8] >> 7 - i % 8 & 1) == 1) {
                    has.add(from + i + 1);
                }
            }
            if (!has.contains(from + 0x20)) {
                break;
            }
        }
        for (int i = 0x20; i <= 0xC0; i += 0x20) {
            has.remove(i);
        }
        return true;
    }

    /** The gearbox: revolutions, lever, gears, oil. Bit places as OBDb has them for the Sorento. */
    static Map<String, String> gearbox(int[] b) {
        Map<String, String> m = new LinkedHashMap<String, String>();
        if (b == null || b.length < 23) {
            return m;
        }
        if (b[13] > 0 && b[13] < 255) {
            m.put("obdAtf", String.valueOf(b[13] - 40));
        }
        m.put("k.inRpm", String.valueOf(Math.round(Pid.word(b, 9) / 4f)));
        m.put("k.outRpm", String.valueOf(Math.round(Pid.word(b, 11) / 4f)));
        String lever = lever(b[20]);
        if (lever != null) {
            m.put("obdLever", lever);
        }
        if ("D".equals(lever)) {
            if (b[21] >= 1 && b[21] <= 8) {
                m.put("obdGearX", String.valueOf(b[21]));
            }
            if (b[22] >= 1 && b[22] <= 8) {
                m.put("k.gearTo", String.valueOf(b[22]));
            }
        }
        return m;
    }

    private static String lever(int v) {
        switch (v) {
            case 0: case 11:
                return "P";
            case 5: case 8: case 12:
                return "D";
            case 6: case 9:
                return "N";
            case 7: case 10:
                return "R";
            default:
                return null;
        }
    }

    static final String[] WHEELS = {"Fl", "Fr", "Rl", "Rr"};

    /** Pressure in psi and temperature in degrees of each wheel, NaN for one the car does not know. Places as OBDb has them for the Sorento. */
    static double[][] tyres(int[] b) {
        double[][] r = {{Double.NaN, Double.NaN}, {Double.NaN, Double.NaN}, {Double.NaN, Double.NaN}, {Double.NaN, Double.NaN}};
        for (int i = 0; b != null && i < 4 && 5 * i + 5 < b.length; i++) {
            int p = b[5 * i + 4];
            int t = b[5 * i + 5];
            if (p > 0 && p < 255) {
                r[i][0] = p / 5.0;
                r[i][1] = t > 0 && t < 255 ? t - 50 : Double.NaN;
            }
        }
        return r;
    }
}

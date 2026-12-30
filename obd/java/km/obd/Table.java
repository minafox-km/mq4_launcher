package km.obd;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;

/**
 * The values that are asked one after the other: engine, hybrid battery, motors, doors. What the driver has on the screen comes round more often.
 * A question the car never answered three times is left out.
 */
final class Table {
    /**
     * Who is asked, the question, who answers, then the values in the answer: name : first bit : bits : kind : factor : plus : decimals : least : most.
     * Kind: u number, s signed, l and m the same with the low byte first; as a capital letter 0 means that there is no value.
     */
    private static final String[][] TABLE = {
        {"7E0", "0101", "7E8", "mil:0:1:u:1:0:0:0:1", "dtc:1:7:u:1:0:0:0:127"},
        {"7E0", "0103", "7E8", "fuelSys:0:8:u:1:0:0:0:16"},
        {"7E0", "0115", "7E8", "o2v:0:8:u:0.005:0:2:0:1.28"},
        {"7E0", "011F", "7E8", "runE:0:16:u:0.0166667:0:0:0:1100"},
        {"7E0", "0121", "7E8", "milKm:0:16:u:1:0:0:0:65535"},
        {"7E0", "012C", "7E8", "egr:0:8:u:0.392157:0:0:0:100"},
        {"7E0", "012E", "7E8", "purge:0:8:u:0.392157:0:0:0:100"},
        {"7E0", "0130", "7E8", "warm:0:8:u:1:0:0:0:255"},
        {"7E0", "0134", "7E8", "lam:0:16:u:0.0000305176:0:2:0.5:1.99"},
        {"7E0", "0143", "7E8", "absLoad:0:16:u:0.392157:0:0:0:400"},
        {"7E0", "0144", "7E8", "lamT:0:16:u:0.0000305176:0:2:0.5:1.99"},
        {"7E0", "0149", "7E8", "pedD:0:8:u:0.392157:0:0:0:100"},
        {"7E0", "014C", "7E8", "thrCmd:0:8:u:0.392157:0:0:0:100"},
        {"7E0", "0154", "7E8", "evap:0:16:s:1:0:0:-9000:9000"},
        {"7E0", "0155", "7E8", "trimS:0:8:u:0.78125:-100:1:-100:99.3"},
        {"7E0", "0156", "7E8", "trimL:0:8:u:0.78125:-100:1:-100:99.3"},
        {"7E0", "0163", "7E8", "refNm:0:16:u:1:0:0:50:1000"},
        {"7E0", "0167", "7E8", "coolant2:16:8:u:1:-40:0:-40:150"},
        {"7E0", "016B", "7E8", "egrT"},
        {"7E0", "018E", "7E8", "fric:0:8:u:1:-125:0:-125:130"},
        {"7E0", "019E", "7E8", "exh:0:16:u:0.2:0:1:0:2000"},
        {"7E0", "01A6", "7E8", "odo:0:32:u:0.1:0:0:1:2000000"},
        {"7E4", "220101", "7EC", "obdHevSoc:32:8:u:0.5:0:1:0:100", "obdHevA:80:16:s:0.1:0:1:-500:500", "obdHevV:96:16:u:0.1:0:1:100:450",
            "obdHevT:112:8:s:1:0:0:-40:90", "batTmin:120:8:s:1:0:0:-40:90", "chgMax:40:16:U:0.01:0:0:0:150", "disMax:56:16:U:0.01:0:0:0:150",
            "cellMax:184:8:u:0.02:0:2:1.5:4.6", "cellMaxNo:192:8:u:1:0:0:1:200", "cellMin:200:8:u:0.02:0:2:1.5:4.6", "cellMinNo:208:8:u:1:0:0:1:200",
            "chgKwh:304:32:u:0.1:0:0:0:1000000", "disKwh:336:32:u:0.1:0:0:0:1000000", "batH:368:32:u:0.000277778:0:0:0:200000",
            "invV:408:16:u:1:0:0:0:500", "motRpm:424:16:s:1:0:0:-20000:20000", "hsgRpm:440:16:s:1:0:0:-25000:25000", "insul:456:16:U:1:0:0:1:65000"},
        {"7E4", "220106", "7EC", "compRpm:96:8:u:20:0:0:0:5100", "praT:160:8:S:2:0:0:-40:200"},
        {"7E2", "22E003", "7EA", "clutch:288:16:l:0.000976578:0:1:0:40"},
        {"7E3", "22E002", "7EB", "motNm:64:16:m:0.1:0:0:-400:400", "motT:96:16:M:0.01:0:0:-40:220"},
        {"7E3", "22E003", "7EB", "hsgT:96:16:M:0.01:0:0:-40:220", "gcuT:112:16:M:0.01:0:0:-40:200"},
        {"7E3", "22E009", "7EB", "pumpTo:88:8:u:24:0:0:0:6120", "pumpRpm:96:8:u:24:0:0:0:6120", "oilPump:112:8:u:20:0:0:0:5100"},
        {"7E0", "22E001", "7E8", "oilT:272:8:U:0.75:-48:0:-47:160"},
        {"7E0", "22E003", "7E8", "boostUp:280:16:L:0.078:0:0:300:4000", "boostTo:312:16:L:0.078:0:0:100:4000"},
        {"7E0", "22E006", "7E8", "railLow:352:16:L:0.1:0:0:20:1500"},
        {"7E0", "22E007", "7E8", "inj1:208:16:L:0.0000305180:0:3:0.5:1.5", "inj2:224:16:L:0.0000305180:0:3:0.5:1.5",
            "inj3:240:16:L:0.0000305180:0:3:0.5:1.5", "inj4:256:16:L:0.0000305180:0:3:0.5:1.5"},
        {"7E0", "22E00A", "7E8", "knock"},
        {"7E0", "22E00D", "7E8", "misE:432:16:l:1:0:0:0:65535", "misC:448:16:l:1:0:0:0:65535"},
        {"7E0", "22E00E", "7E8", "engH:80:16:L:0.1:0:0:0:6553"},
        {"770", "22BC03", "778", "door", "trunk:32:1:u:1:0:0:0:1", "epb:36:1:u:1:0:0:0:1", "beltP:45:1:u:1:0:0:0:1", "beltD:46:1:u:1:0:0:0:1"},
        {"7B3", "220101", "7BB", "ventT:64:8:U:0.5:-40:0:-30:80", "footT:72:8:U:0.5:-40:0:-30:80"},
        {"740", "2201A1", "748", "awdNm:128:16:s:0.125:0:0:-2000:2000"},
    };
    /** Values the launcher works out from others: they count as wanted when it wants these. */
    private static final String[][] NEEDS = {
        {"engNm", "refNm"}, {"engPs", "refNm"}, {"cellDiff", "cellMax"}, {"motKw", "motNm"}, {"batKw", "obdHevV"}, {"batV", "obdHevV"},
        {"batA", "obdHevV"}, {"batT", "obdHevV"}, {"hevSoc", "obdHevV"}};

    interface Sink {
        void value(String name, String value);
    }

    static final class Question {
        final String unit;
        final String ask;
        final String from;
        final String[] fields;
        final Set<String> ids = new HashSet<String>();
        boolean answered;
        boolean dead;
        int missed;

        Question(String[] row) {
            unit = row[0];
            ask = row[1];
            from = row[2];
            fields = Arrays.copyOfRange(row, 3, row.length);
            for (String f : fields) {
                ids.add(f.split(":")[0]);
            }
            for (String[] n : NEEDS) {
                if (ids.contains(n[1])) {
                    ids.add(n[0]);
                }
            }
            if (ids.contains("inj1")) {
                ids.add("inj");
            }
        }
    }

    final List<Question> all = new ArrayList<Question>();
    private int turns;
    private int hot;
    private int cold;

    Table() {
        for (String[] row : TABLE) {
            all.add(new Question(row));
        }
    }

    /** What the driver chose for the launcher's screen and gauges, from its settings file. Without a choice: what it shows then. */
    static Set<String> wanted(String prefs) {
        Set<String> r = new HashSet<String>();
        for (String key : new String[]{"obd_slots", "obd_watch"}) {
            String open = "name=\"" + key + "\">";
            int at = prefs == null ? -1 : prefs.indexOf(open);
            int end = at < 0 ? -1 : prefs.indexOf('<', at);
            if (end > 0) {
                for (String id : prefs.substring(at + open.length(), end).split(",")) {
                    r.add(id.trim());
                }
            }
        }
        if (prefs == null || !prefs.contains("\"obd_slots\"")) {
            r.addAll(Arrays.asList("hevSoc", "batKw", "batT"));
        }
        r.remove("");
        return r;
    }

    /** The questions of this turn: up to two that are wanted, and now and then one of the others. */
    List<Question> turn(Set<String> wanted) {
        turns++;
        List<Question> first = new ArrayList<Question>();
        List<Question> rest = new ArrayList<Question>();
        for (Question q : all) {
            if (!q.dead) {
                boolean want = false;
                for (String id : q.ids) {
                    want |= wanted.contains(id);
                }
                (want ? first : rest).add(q);
            }
        }
        List<Question> r = new ArrayList<Question>();
        for (int i = 0; i < Math.min(2, first.size()); i++) {
            r.add(first.get(hot++ % first.size()));
        }
        if (!rest.isEmpty() && (turns <= all.size() || turns % 2 == 0 || first.isEmpty())) {
            r.add(rest.get(cold++ % rest.size()));
        }
        return r;
    }

    void ask(Car car, Question q, Sink sink) throws IOException {
        String unit = Car.ENGINE.equals(q.unit) ? car.engine : q.unit;
        int[] b = Reply.from(car.ask(unit, q.ask), q.from, q.ask);
        if (b == null) {
            // while the car is off nobody answers: that says nothing about this value
            if (!q.answered && car.silent < 4 && ++q.missed >= 3) {
                q.dead = true;
            }
            return;
        }
        q.answered = true;
        q.missed = 0;
        for (String f : q.fields) {
            String[] v = read(f, b);
            if (v != null) {
                sink.value(v[0], v[1]);
            }
        }
    }

    /** All of it once, for the check. */
    static Map<String, String> once(Car car, Steps steps) throws IOException {
        final Map<String, String> r = new LinkedHashMap<String, String>();
        Sink sink = new Sink() {
            @Override
            public void value(String name, String value) {
                r.put(name, value);
            }
        };
        Table t = new Table();
        int n = 0;
        for (Question q : t.all) {
            t.ask(car, q, sink);
            steps.step(45 + 45 * ++n / t.all.size(), "하이브리드와 차체 값 읽는 중");
        }
        cells(car, sink);
        return r;
    }

    interface Steps {
        void step(int percent, String words);
    }

    /** The voltage of every cell of the hybrid battery: three answers with 32 cells each. */
    private static void cells(Car car, Sink sink) throws IOException {
        int n = 0;
        double low = 9;
        double high = 0;
        for (String q : new String[]{"220102", "220103", "220104"}) {
            int[] b = Reply.from(car.ask("7E4", q), "7EC", q);
            for (int i = 4; b != null && i < Math.min(36, b.length); i++) {
                double v = b[i] * 0.02;
                if (v >= 1.5 && v <= 4.6) {
                    n++;
                    low = Math.min(low, v);
                    high = Math.max(high, v);
                }
            }
        }
        if (n >= 64) {
            sink.value("k.cells", String.valueOf(n));
            sink.value("k.cellsLo", String.format(Locale.US, "%.2f", low));
            sink.value("k.cellsHi", String.format(Locale.US, "%.2f", high));
        }
    }

    /** Name and value, or null when there is none in this answer. */
    static String[] read(String field, int[] b) {
        String[] f = field.split(":");
        if (f.length == 1) {
            String v = special(f[0], b);
            return v == null ? null : new String[]{"k." + f[0], v};
        }
        int bit = Integer.parseInt(f[1]);
        int bits = Integer.parseInt(f[2]);
        char kind = f[3].charAt(0);
        char k = Character.toLowerCase(kind);
        if (bit + bits > b.length * 8) {
            return null;
        }
        long v = 0;
        if (bits < 8) {
            v = b[bit / 8] >> 8 - bit % 8 - bits & (1 << bits) - 1;
        } else {
            for (int i = 0; i < bits / 8; i++) {
                boolean lowFirst = k == 'l' || k == 'm';
                v |= (long) b[bit / 8 + i] << (lowFirst ? 8 * i : bits - 8 - 8 * i);
            }
        }
        if (kind != k && v == 0) {
            return null;
        }
        if ((k == 's' || k == 'm') && (v >> bits - 1 & 1) == 1) {
            v -= 1L << bits;
        }
        double d = v * Double.parseDouble(f[4]) + Double.parseDouble(f[5]);
        // a little more than the limits: 255 of 255 is 100.00004 %
        if (d < Double.parseDouble(f[7]) - 0.001 || d > Double.parseDouble(f[8]) + 0.001) {
            return null;
        }
        String s = String.format(Locale.US, "%." + f[6] + "f", d);
        if (s.matches("-0(\\.0+)?")) {
            s = s.substring(1);
        }
        return new String[]{f[0].startsWith("obd") ? f[0] : "k." + f[0], s};
    }

    private static String special(String name, int[] b) {
        if (name.equals("egrT")) {
            if (b.length < 2 || (b[0] & 17) == 0) {
                return null;
            }
            int v = ((b[0] & 1) != 0 ? 1 : 4) * b[1] - 40;
            return v <= 900 ? String.valueOf(v) : null;
        }
        if (name.equals("knock")) {
            int v = 0;
            for (int i = 12; i < 16 && b.length >= 16; i++) {
                v = Math.max(v, Math.abs((byte) b[i]));
            }
            return b.length < 16 || v > 100 ? null : String.format(Locale.US, "%.1f", v / 5.0);
        }
        if (name.equals("door") && b.length >= 5) {
            // front left 1, front right 2, rear left 4, rear right 8
            return String.valueOf(b[4] >> 5 & 1 | (b[4] >> 4 & 1) << 1 | (b[4] & 1) << 2 | (b[4] >> 2 & 1) << 3);
        }
        return null;
    }

    /** The values this car does not have. */
    String none() {
        StringBuilder s = new StringBuilder();
        for (Question q : all) {
            for (String id : q.dead ? q.ids : new HashSet<String>()) {
                if (!id.startsWith("obd") && !id.matches("inj\\d")) {
                    s.append(s.length() > 0 ? "," : "").append(id);
                }
            }
        }
        return s.toString();
    }
}

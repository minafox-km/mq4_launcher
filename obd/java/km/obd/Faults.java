package km.obd;

import java.io.IOException;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.TreeSet;

/** Fault codes of every control unit that answers: stored (03), pending (07), permanent (0A). */
final class Faults {
    final Map<String, TreeSet<String>> kinds = new LinkedHashMap<String, TreeSet<String>>();
    boolean read;

    static Faults ask(Car car) throws IOException {
        Faults f = new Faults();
        for (String q : new String[]{"03", "07", "0A"}) {
            TreeSet<String> codes = new TreeSet<String>();
            Map<String, int[]> all = Reply.all(car.ask(Car.ALL, q), q);
            for (int[] b : all.values()) {
                codes.addAll(codes(b));
            }
            f.read |= !all.isEmpty();
            f.kinds.put(q, codes);
        }
        return f;
    }

    /** The first byte says how many, then two bytes each. */
    static List<String> codes(int[] b) {
        List<String> r = new ArrayList<String>();
        for (int i = 1; b.length > 0 && i + 1 < b.length && r.size() < b[0]; i += 2) {
            r.add("PCBU".charAt(b[i] >> 6) + "" + (b[i] >> 4 & 3) + Integer.toHexString(b[i] & 15).toUpperCase() + String.format("%02X", b[i + 1]));
        }
        return r;
    }

    /** Without the permanent ones: those go away by themselves only. */
    int clearable() {
        return kinds.get("03").size() + kinds.get("07").size();
    }
}

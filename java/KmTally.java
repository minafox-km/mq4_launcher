package @PKG@;

import android.os.SystemClock;
import java.io.FileWriter;
import java.util.Map;
import java.util.TreeMap;

/** How often this service asks the car something and how long that takes, counted in memory and told with the "[busy]" lines (GitHub issue 1).
 * The side launcher's service leaves its numbers in a small file once a minute for the first eleven minutes, where the home service finds them. */
final class KmTally {
    static final String SIDE = "/data/local/tmp/km-side-tally";
    private static final boolean LEAVES = KmTally.class.getName().startsWith("com.mq4.");
    private static long leftAt = SystemClock.elapsedRealtime();
    private static final Map<String, long[]> ALL = new TreeMap<String, long[]>();

    private KmTally() {
    }

    /** since: System.nanoTime() before it. */
    static void add(String what, long since) {
        long took = System.nanoTime() - since;
        synchronized (ALL) {
            long[] n = ALL.get(what);
            if (n == null) {
                n = new long[2];
                ALL.put(what, n);
            }
            n[0]++;
            n[1] += took;
        }
        if (LEAVES) {
            leave(SystemClock.elapsedRealtime());
        }
    }

    private static void leave(long now) {
        long over;
        synchronized (ALL) {
            over = now - leftAt;
            if (over < 60000 || now > 660000) {
                return;
            }
            leftAt = now;
        }
        String s = tell(over);
        try {
            FileWriter w = new FileWriter(SIDE);
            w.write(now / 1000 + " s up: " + s + "\n");
            w.close();
        } catch (Throwable e) {
            // only numbers
        }
    }

    /** Since the last time, over these milliseconds: a second so and so often, and how many milliseconds of each second. */
    static String tell(long over) {
        StringBuilder s = new StringBuilder();
        synchronized (ALL) {
            for (Map.Entry<String, long[]> e : ALL.entrySet()) {
                long[] n = e.getValue();
                if (n[0] > 0 && over > 0) {
                    s.append(s.length() == 0 ? "" : ", ").append(e.getKey()).append(' ').append(tenth(n[0] * 10000 / over)).append("x ")
                            .append(tenth(n[1] / 100000 * 1000 / over)).append(" ms");
                }
                n[0] = n[1] = 0;
            }
        }
        return s.toString();
    }

    private static String tenth(long n) {
        return n / 10 + "." + n % 10;
    }
}

package km.obd;

import java.util.LinkedHashMap;
import java.util.Locale;
import java.util.Map;

/** Puts the CAN frames an ELM327 prints (headers on, 11 bit) together again, for each control unit that answered (ISO 15765-2). */
final class Reply {
    private Reply() {
    }

    /** The bytes after the service and the identifier, of one unit; null when it did not answer that. */
    static int[] from(String text, String unit, String request) {
        return all(text, request).get(unit);
    }

    static Map<String, int[]> all(String text, String request) {
        Map<String, Join> open = new LinkedHashMap<String, Join>();
        Map<String, int[]> done = new LinkedHashMap<String, int[]>();
        String want = head(request);
        for (String line : text.split("[\\r\\n|]+")) {
            String s = line.replace(" ", "").toUpperCase(Locale.US);
            if (s.length() < 7 || (s.length() & 1) == 0 || !hex(s)) {
                continue;
            }
            String unit = s.substring(0, 3);
            int[] b = bytes(s.substring(3));
            if (done.containsKey(unit)) {
                continue;
            }
            int kind = b[0] >> 4;
            Join j = open.get(unit);
            if (kind == 0) {
                j = new Join(b[0] & 15);
                j.add(b, 1);
            } else if (kind == 1) {
                j = new Join((b[0] & 15) << 8 | b[1]);
                j.next = 1;
                j.add(b, 2);
                open.put(unit, j);
            } else if (kind == 2 && j != null) {
                if ((b[0] & 15) != j.next) {
                    // one is lost: what would follow is at the wrong place
                    open.remove(unit);
                    continue;
                }
                j.next = j.next + 1 & 15;
                j.add(b, 1);
            } else {
                continue;
            }
            if (j.used == j.data.length && j.data.length > 0) {
                int[] body = body(j.data, want);
                if (body != null) {
                    done.put(unit, body);
                }
                open.remove(unit);
            }
        }
        return done;
    }

    private static final class Join {
        final int[] data;
        int used;
        int next;

        Join(int length) {
            data = new int[length];
        }

        void add(int[] b, int from) {
            for (int i = from; i < b.length && used < data.length; i++) {
                data[used++] = b[i];
            }
        }
    }

    /** "010C" is answered with 41 0C, "22C00B" with 62 C0 0B, "03" with 43. */
    static String head(String request) {
        return Integer.toHexString(Integer.parseInt(request.substring(0, 2), 16) + 0x40).toUpperCase(Locale.US) + request.substring(2);
    }

    private static int[] body(int[] data, String want) {
        int[] w = bytes(want);
        if (data.length < w.length) {
            return null;
        }
        for (int i = 0; i < w.length; i++) {
            if (data[i] != w[i]) {
                return null;
            }
        }
        int[] r = new int[data.length - w.length];
        System.arraycopy(data, w.length, r, 0, r.length);
        return r;
    }

    private static boolean hex(String s) {
        for (int i = 0; i < s.length(); i++) {
            if (Character.digit(s.charAt(i), 16) < 0) {
                return false;
            }
        }
        return true;
    }

    private static int[] bytes(String s) {
        int[] b = new int[s.length() / 2];
        for (int i = 0; i < b.length; i++) {
            b[i] = Integer.parseInt(s.substring(2 * i, 2 * i + 2), 16);
        }
        return b;
    }
}

package km.mq4.side.svc;

import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** Whether the panel may stand now, from the names of the surfaces on the screen and the reverse gear. When in doubt it may not. */
final class Judge {
    /** The window of the stock split screen's right part. */
    static final String PANE = "com.mobis.splitscreen.right";
    private static final Pattern WINDOW = Pattern.compile("^\\s*Window #\\d+ Window\\{\\S+ (?:u\\d+ )?(.*?)\\}:?\\s*$");
    private static final Pattern SHOWN = Pattern.compile("mHasSurface=(true|false) .*isReadyForDisplay\\(\\)=(true|false)");
    private static final Pattern FRAME = Pattern.compile("^\\s*mFrame=\\[(-?\\d+),(-?\\d+)\\]\\[(-?\\d+),(-?\\d+)\\]");

    private Judge() {
    }

    static boolean camera(String name) {
        String s = name.toLowerCase(Locale.US);
        return s.contains("camera") || s.contains("avm") || s.contains("rvm") || s.contains("svm") || s.contains("parking");
    }

    static boolean pane(String name) {
        return name.equals(PANE) || name.startsWith(PANE + "/");
    }

    /** "stop", "clear", or "pane" when the split screen is there and its place has to be looked up. */
    static String of(List<String> names, Boolean reverse) {
        if (reverse == null || reverse || names == null || names.isEmpty()) {
            return "stop";
        }
        boolean pane = false;
        for (String n : names) {
            if (camera(n)) {
                return "stop";
            }
            pane |= pane(n);
        }
        return pane ? "pane" : "clear";
    }

    /** What SurfaceFlinger lists, a name on each line. */
    static List<String> list(String text) {
        List<String> r = new ArrayList<String>();
        for (String l : text == null ? new String[0] : text.split("\n")) {
            if (l.trim().length() > 0) {
                r.add(l.trim());
            }
        }
        return r;
    }

    /** The same from the window manager: the windows that can be seen. */
    static List<String> windows(String text) {
        List<String> r = new ArrayList<String>();
        String name = null;
        for (String l : text == null ? new String[0] : text.split("\n")) {
            Matcher m = WINDOW.matcher(l);
            if (m.matches()) {
                name = m.group(1);
                continue;
            }
            m = SHOWN.matcher(l);
            if (name != null && m.find()) {
                if (m.group(1).equals("true") && m.group(2).equals("true")) {
                    r.add(name);
                }
                name = null;
            }
        }
        return r;
    }

    /** "show left top right bottom" for the pane, or null while it can not be seen. */
    static String place(String text) {
        boolean mine = false;
        boolean seen = false;
        for (String l : text == null ? new String[0] : text.split("\n")) {
            Matcher m = WINDOW.matcher(l);
            if (m.matches()) {
                mine = pane(m.group(1));
                seen = false;
                continue;
            }
            m = SHOWN.matcher(l);
            if (mine && m.find()) {
                seen = m.group(1).equals("true") && m.group(2).equals("true");
                continue;
            }
            // where it was laid out: what is shown can still be sliding in
            m = FRAME.matcher(l);
            if (mine && seen && m.find()) {
                int[] p = new int[4];
                for (int i = 0; i < 4; i++) {
                    p[i] = Integer.parseInt(m.group(1 + i));
                }
                return p[2] - p[0] >= 200 && p[3] - p[1] >= 200 ? "show " + p[0] + " " + p[1] + " " + p[2] + " " + p[3] : null;
            }
        }
        return null;
    }
}

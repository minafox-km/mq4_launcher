package com.gen5w.launcher.svc;

import java.io.File;
import java.util.HashMap;
import java.util.Map;

/**
 * Where an app runs. While the car starts, several watchers here ask that up to four times a second, and each read the name of every process (two hundred)
 * for it: a tenth of the whole car in the seconds in which Bluetooth comes up (12-28, start 1: 428 of 4000). Now one list for all, at most once a second,
 * and only the names that are new; a process that is just born has the name of its mother for a moment and is looked at again.
 */
final class KmProc {
    private static final Map<String, Integer> KNOWN = new HashMap<String, Integer>();
    private static Map<String, String> names = new HashMap<String, String>();
    private static long listed = Long.MIN_VALUE / 2;
    static String dir = "/proc";

    private KmProc() {
    }

    /** Its process, -1 when it is not there. */
    static int of(String app) {
        return of(app, 1000);
    }

    /** old: how many milliseconds the list may have; only new names are read. */
    static synchronized int of(String app, long old) {
        Integer k = KNOWN.get(app);
        if (k != null) {
            if (app.equals(name("" + k))) {
                return k;
            }
            KNOWN.remove(app);
        }
        long now = System.nanoTime() / 1000000;
        if (now - listed >= old || now < listed) {
            if (now - listed > 5000) {
                // a number may have gone to another process since
                names = new HashMap<String, String>();
            }
            listed = now;
            list();
        }
        for (Map.Entry<String, String> e : names.entrySet()) {
            // the list may be a second old
            if (app.equals(e.getValue()) && app.equals(name(e.getKey()))) {
                int p = Integer.parseInt(e.getKey());
                KNOWN.put(app, p);
                return p;
            }
        }
        return -1;
    }

    private static void list() {
        String[] all = new File(dir).list();
        Map<String, String> is = new HashMap<String, String>();
        if (all != null) {
            for (String p : all) {
                if (p.charAt(0) >= '1' && p.charAt(0) <= '9') {
                    String n = names.get(p);
                    String r = n == null || young(n) ? name(p) : n;
                    // the system's own have no name, ever
                    is.put(p, n != null && n.length() == 0 && r.length() == 0 ? "-" : r);
                }
            }
        }
        names = is;
    }

    private static boolean young(String n) {
        return n.length() == 0 || n.startsWith("zygote") || n.startsWith("<") || n.startsWith("app_process") || n.startsWith("/system/bin/app_process") || n.equals("sh");
    }

    private static String name(String pid) {
        return KmFast.first(new File(dir + "/" + pid + "/cmdline"));
    }
}

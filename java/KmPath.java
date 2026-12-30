package com.gen5w.launcher.svc;

import android.os.SystemClock;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.util.ArrayList;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * The way ahead as the stock navigation itself tells it to the car (ADASIS, two kilometres): every junction on its path, how far, and how the path
 * turns there. The car's own log carries it; each junction is told once, and all of them again when the path changes. Only reads.
 */
final class KmPath {
    private static final Ahead AHEAD = new Ahead();
    private static Thread thread;
    private static volatile long wantedAt;
    private static volatile Process process;

    private KmPath() {
    }

    /** Keeps listening for a while after the last call, so that a short look at another screen loses nothing. */
    static synchronized void want() {
        wantedAt = SystemClock.elapsedRealtime();
        if (thread == null) {
            thread = new Thread("km-path") {
                @Override
                public void run() {
                    follow();
                }
            };
            thread.setDaemon(true);
            thread.start();
        }
    }

    private static synchronized boolean over() {
        if (SystemClock.elapsedRealtime() - wantedAt > 900000L) {
            thread = null;
            return true;
        }
        return false;
    }

    private static void follow() {
        while (!over()) {
            try {
                AHEAD.clear();
                // what the log still holds comes first, so the path is there at once
                process = Runtime.getRuntime().exec(new String[]{"logcat", "-v", "time", "-s", "ClusterService:D"});
                BufferedReader r = new BufferedReader(new InputStreamReader(process.getInputStream(), "UTF-8"), 8192);
                for (String l; (l = r.readLine()) != null && !over(); ) {
                    AHEAD.line(l, SystemClock.elapsedRealtime());
                }
            } catch (Throwable e) {
                System.err.println("[path] " + e);
            } finally {
                Process p = process;
                process = null;
                if (p != null) {
                    p.destroy();
                }
            }
            synchronized (KmPath.class) {
                if (thread != Thread.currentThread()) {
                    return;
                }
            }
            SystemClock.sleep(3000L);
        }
    }

    static String told() {
        return AHEAD.told(SystemClock.elapsedRealtime());
    }

    /** The list itself, without Android. */
    static final class Ahead {
        static final int FAR = 2000;
        /** Now and then the navigation is silent for five seconds (seen on real drives), and the way is still the same. */
        private static final long QUIET = 9000;
        private static final Pattern POS = Pattern.compile("updateSTD_POS_P_Info\\(\\) offset: (\\d+)");
        private static final Pattern STUB = Pattern.compile("updateSTD_STUB_E_Info\\(\\) offset: (\\d+) .*?calculatedRoute: (\\d+) turnAngle: (\\d+)");
        private final List<int[]> stubs = new ArrayList<int[]>();
        private double gone;
        private long posAt;
        private long stubAt;
        /** Whether the last junction that was told lies on the way that the navigation guides on. */
        private boolean guides;

        synchronized void clear() {
            stubs.clear();
            guides = false;
            gone = 0;
            posAt = stubAt = 0;
        }

        synchronized void line(String l, long now) {
            if (!l.contains("updateSTD_")) {
                return;
            }
            Matcher m = POS.matcher(l);
            if (m.find()) {
                int d = Integer.parseInt(m.group(1));
                if (d <= 90) {
                    gone += d;
                }
                posAt = now;
                while (!stubs.isEmpty() && stubs.get(0)[0] < gone - 60) {
                    stubs.remove(0);
                }
                return;
            }
            m = STUB.matcher(l);
            if (m.find()) {
                int a = Integer.parseInt(m.group(3));
                int d = Integer.parseInt(m.group(1));
                if (a > 253 || d > 2100) {
                    return;
                }
                int at = (int) gone + d;
                // told again from here on: the path has changed
                while (!stubs.isEmpty() && stubs.get(stubs.size() - 1)[0] > at - 12) {
                    stubs.remove(stubs.size() - 1);
                }
                int turn = Math.round(a * 360f / 254f);
                stubs.add(new int[]{at, turn > 180 ? turn - 360 : turn, m.group(2).equals("1") ? 1 : 0});
                stubAt = now;
                guides = m.group(2).equals("1");
            }
        }

        /** "P|metres that are known|metres:angle,...|1" with the angle clockwise from straight on; null when nothing is told. The last is 1 when the
         * navigation itself says that this is the way it guides on (always so on the drive of 12-27, never without guidance); the list ends where
         * that ends. */
        synchronized String told(long now) {
            if (posAt == 0 || now - posAt > QUIET) {
                return null;
            }
            StringBuilder s = new StringBuilder();
            int last = 0;
            int n = 0;
            int route = -1;
            int end = -1;
            for (int[] b : stubs) {
                int d = b[0] - (int) gone;
                if (d < -15 || n++ > 90) {
                    continue;
                }
                if (route < 0) {
                    route = b[2];
                } else if (route == 1 && b[2] == 0) {
                    end = d;
                    break;
                }
                s.append(s.length() == 0 ? "" : ",").append(d).append(':').append(b[1]);
                last = d;
            }
            if (s.length() == 0) {
                // a road without any junction for two kilometres (80 seconds of the drive of 12-28): each is told that far ahead, so it just goes on;
                // the one junction in the list lies behind what is known
                return guides ? "P|" + FAR + "|" + (FAR + 500) + ":0|1" : null;
            }
            // while the list is still being told again, its end is not known
            return "P|" + (end >= 0 ? end : now - stubAt > 2500 ? FAR : last) + "|" + s + "|" + route;
        }
    }
}

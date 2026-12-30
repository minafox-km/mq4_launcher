package com.gen5w.launcher.svc;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Who is calling, as the car's CarPlay app writes it to the log once the phone was asked: the number always, the name only when there are two calls
 * (with one it goes out as a broadcast, see the app's KmName). Read only during a call; it also tells the small window when CarPlay's own screen is up.
 */
final class KmCaller {
    private static final long LONGEST = 1800000;
    private static final long NOTED = 20000;
    private static volatile Process process;

    private KmCaller() {
    }

    interface Told {
        /** at: when the car wrote it down (wall clock); 0 with a name that is sure. */
        void name(String s, long at);
    }

    /** "12-01 09:00:00.123 ..." of this year. */
    static long time(String l) {
        try {
            return new SimpleDateFormat("yyyy-MM-dd HH:mm:ss.SSS", Locale.US)
                    .parse(new SimpleDateFormat("yyyy", Locale.US).format(new Date()) + "-" + l.substring(0, 18)).getTime();
        } catch (java.text.ParseException e) {
            return System.currentTimeMillis();
        }
    }

    static synchronized void follow(final Told to) {
        stop();
        final String from = new SimpleDateFormat("MM-dd HH:mm:ss.SSS", Locale.US).format(new Date(System.currentTimeMillis() - 400));
        final String since = new SimpleDateFormat("MM-dd HH:mm:ss.SSS", Locale.US).format(new Date(System.currentTimeMillis() - 1500));
        final Process p;
        try {
            p = new ProcessBuilder("logcat", "-v", "time", "-s", "CarPlay_:D", "KmName:V", "Iap2Service:V", "iAP2:V").redirectErrorStream(true).start();
        } catch (Throwable e) {
            System.err.println("[caller] " + e);
            return;
        }
        process = p;
        Thread t = new Thread("km-caller") {
            @Override
            public void run() {
                Find f = new Find(from);
                Steps steps = new Steps(since);
                boolean noted = false;
                long begun = android.os.SystemClock.elapsedRealtime();
                try {
                    BufferedReader r = new BufferedReader(new InputStreamReader(p.getInputStream(), "UTF-8"), 8192);
                    for (String l; process == p && (l = r.readLine()) != null; ) {
                        if (!noted) {
                            steps.line(l);
                            if (android.os.SystemClock.elapsedRealtime() - begun > NOTED) {
                                noted = true;
                                steps.write(f.end());
                            }
                        }
                        if (l.contains("HANDLER_MESSAGE_PHONE_DISPLAY")) {
                            KmPhone.quiet(700L);
                        }
                        if (screen(l, since)) {
                            KmCall.line(l);
                        }
                        String s = f.sure ? null : f.line(l);
                        if (s != null) {
                            to.name(s, f.sure ? 0 : time(l));
                        }
                    }
                } catch (Throwable e) {
                    // stopped
                }
                System.out.println("[caller] " + f.end());
                if (!noted) {
                    steps.write(f.end());
                }
                p.destroy();
            }
        };
        t.setDaemon(true);
        t.start();
        Thread end = new Thread("km-caller-end") {
            @Override
            public void run() {
                android.os.SystemClock.sleep(LONGEST);
                p.destroy();
            }
        };
        end.setDaemon(true);
        end.start();
    }

    /** These two are too quiet for the log reader that always runs. */
    static boolean screen(String l, String since) {
        return (l.contains("setDisplay surfaceHolder") || l.contains("start DipoActivity")) && l.length() > 18 && l.substring(0, 18).compareTo(since) >= 0;
    }

    static void stop() {
        Process p = process;
        process = null;
        if (p != null) {
            p.destroy();
        }
    }

    /** What the car and the phone said to each other about a call, for finding out where the name is lost. Without names and numbers. */
    static final class Steps {
        private static final String NOTE = "/data/local/tmp/km-call.txt";
        private static final Pattern ABOUT = Pattern.compile("(?i)KmName|call|phone|telephon|screen|borrow|DipoActivity|setDisplay|onModeChanged|FRS|onActivity|TransportType|IdentificationAcc");
        private final String from;
        private final StringBuilder all = new StringBuilder();
        private int lines;

        Steps(String from) {
            this.from = from;
        }

        void line(String l) {
            if (lines >= 500 || l.length() < 19 || l.charAt(2) != '-' || l.substring(0, 18).compareTo(from) < 0 || !ABOUT.matcher(l).find()) {
                return;
            }
            lines++;
            all.append(hide(l)).append('\n');
        }

        /** Whatever could be a name or a number becomes its length. */
        static String hide(String l) {
            String head = l.substring(0, 18);
            String s = l.substring(18);
            Matcher m = Pattern.compile("(?i)^(.*(?:name|number|uuid|callid|address|serial))([^:=]*[:=]+\\s*)(.*)$").matcher(s);
            if (m.find() && !s.contains("KmName")) {
                String v = m.group(3).trim();
                s = s.substring(0, m.start(3)) + (v.isEmpty() || v.equals("null") ? "(" + v + ")" : "(" + v.length() + " letters)");
            }
            s = s.replaceAll("[^\\x20-\\x7e]", "?").replaceAll("[+0-9][0-9 \\-]{5,}[0-9]", "#");
            return head + (s.length() > 220 ? s.substring(0, 220) : s);
        }

        void write(String end) {
            try {
                java.io.File f = new java.io.File(NOTE);
                java.io.FileOutputStream o = new java.io.FileOutputStream(f, f.length() < 150000);
                try {
                    o.write(("== call " + from + ": " + end + ", " + lines + " lines\n" + all).getBytes("UTF-8"));
                } finally {
                    o.close();
                }
            } catch (Throwable e) {
                System.err.println("[caller] note: " + e);
            }
        }
    }

    /** The reading alone. */
    static final class Find {
        private static final Pattern NAME = Pattern.compile("callerList\\.getName\\(activeUUid\\)\\s*:\\s?(.*)$");
        private static final Pattern NUMBER = Pattern.compile("analyze PhoneNumber : (.*)$");
        private final String from;
        String best;
        boolean sure;

        Find(String from) {
            this.from = from;
        }

        String end() {
            return sure ? "name found" : best != null ? "number only" : "nothing";
        }

        /** A better answer than before, or null. */
        String line(String l) {
            if (l.length() < 19 || l.charAt(2) != '-' || l.substring(0, 18).compareTo(from) < 0) {
                return null;
            }
            Matcher m = NAME.matcher(l);
            boolean name = m.find();
            if (!name) {
                m = NUMBER.matcher(l);
                if (best != null || !m.find()) {
                    return null;
                }
            }
            String s = clean(m.group(1));
            if (s.isEmpty() || s.equals(best)) {
                return null;
            }
            sure = name && !s.matches("[+0-9 ()\\-]+");
            best = s;
            return s;
        }

        static String clean(String s) {
            StringBuilder b = new StringBuilder();
            for (int i = 0; i < s.length() && b.length() < 60; i++) {
                char c = s.charAt(i);
                int t = Character.getType(c);
                b.append(t == Character.CONTROL || t == Character.FORMAT || c == '|' ? ' ' : c);
            }
            String o = b.toString().trim();
            return o.equals("null") ? "" : o;
        }
    }
}

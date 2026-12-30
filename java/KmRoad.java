package com.gen5w.launcher.svc;

import android.net.LocalServerSocket;
import android.net.LocalSocket;
import android.net.LocalSocketAddress;
import android.os.IBinder;
import android.os.ParcelFileDescriptor;
import android.os.SystemClock;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileWriter;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArrayList;

/**
 * What the car itself knows, for the launchers' own screens, only while one of them listens:
 * "G|..." the turn the stock navigation sends to the cluster, "T|fl/fr/rl/rr" the tyre pressures (psi) of the vehicle network, "-" for one not known.
 * "A|n" AUTO HOLD: 0 off, 1 on, 2 holding the car, -1 not known. Only reads.
 * A listener says first who it is ("R|home"): music is asked for with "M|kind|number" at the home launcher alone, which answers "K|number|ok" (KmAsk); "N|number" takes the question back.
 */
final class KmRoad {
    static final String SOCKET = "gen5w_launcher_live";
    private static final String NOTE = "/data/local/tmp/km-guide.txt";
    private static final int FULL = 200000;
    private static final List<KmOut> CLIENTS = new CopyOnWriteArrayList<KmOut>();
    /** Those of them that are the home launcher. */
    private static final List<KmOut> HOMES = new CopyOnWriteArrayList<KmOut>();
    private static final KmAsk ASK = new KmAsk(new KmAsk.Home() {
        @Override
        public boolean send(String line) {
            return home(line);
        }

        @Override
        public void leave(boolean back, String s) {
            KmFast.prop(back ? "sys.km.back" : "sys.km.may", s);
        }

        @Override
        public boolean call() {
            return KmCall.calling();
        }
    }, (int) (SystemClock.elapsedRealtime() / 1000 % 1000000) * 100);
    /** What the home launcher shows, as it last said, for the log. */
    static volatile String page = "";
    static volatile boolean guides;
    /**
     * Held while a value is taken over and told, and while a newcomer is told what is known: so nobody hears an old one after a new one. Nothing that
     * can wait is done under it: telling only puts a line in front of each listener's own writer (KmOut).
     */
    private static final Object TELL = new Object();
    /** How many have come so far. Their number at one time does not tell: one goes and another comes within a moment (GitHub issue 1). */
    private static volatile int came;
    private static Thread watcher;
    private static volatile boolean asking;
    private static volatile String dump;
    private static String noted = "";

    private KmRoad() {
    }

    static void start() {
        KmScene.start();
        Thread t = new Thread("km-road-server") {
            @Override
            public void run() {
                LocalServerSocket server;
                try {
                    server = new LocalServerSocket(SOCKET);
                } catch (Throwable e) {
                    System.err.println("[road] socket: " + e);
                    return;
                }
                while (true) {
                    try {
                        LocalSocket s = server.accept();
                        if (CLIENTS.size() >= 6) {
                            CLIENTS.remove(0).end();
                        }
                        KmOut o = new KmOut(s, "km-road-out");
                        greet(o);
                        hear(s, o);
                        watch();
                    } catch (Throwable e) {
                        SystemClock.sleep(500L);
                    }
                }
            }
        };
        t.setDaemon(true);
        t.start();
    }

    /** What is only told when it changes, at once and to this one alone. */
    private static void greet(KmOut o) {
        synchronized (TELL) {
            CLIENTS.add(o);
            came++;
            o.say("A|" + Hold.now + "\n" + (Hold.drive > 0 ? "D|" + Hold.drive + "\n" : ""));
        }
    }

    /** What a listener says; and its end is known at once. */
    private static void hear(final LocalSocket s, final KmOut o) {
        Thread t = new Thread("km-road-ear") {
            @Override
            public void run() {
                try {
                    BufferedReader r = new BufferedReader(new InputStreamReader(s.getInputStream(), "UTF-8"), 256);
                    for (String l; (l = r.readLine()) != null; ) {
                        if (l.equals("R|home")) {
                            HOMES.add(o);
                        } else if (l.startsWith("K|")) {
                            ASK.answer(l.substring(2), SystemClock.elapsedRealtime());
                        } else if (l.startsWith("B|")) {
                            ASK.closed(l.substring(2));
                        } else if (l.startsWith("P|")) {
                            page = l.substring(2);
                        }
                    }
                } catch (Throwable e) {
                    // it is gone
                }
                HOMES.remove(o);
                CLIENTS.remove(o);
                o.close();
            }
        };
        t.setDaemon(true);
        t.start();
    }

    private static boolean home(String line) {
        boolean one = false;
        for (KmOut o : HOMES) {
            if (o.say(line)) {
                one = true;
            } else {
                HOMES.remove(o);
            }
        }
        return one;
    }

    static boolean homeThere() {
        return !HOMES.isEmpty();
    }

    private static synchronized void watch() {
        if (watcher == null) {
            watcher = new Thread("km-road") {
                @Override
                public void run() {
                    loop();
                }
            };
            watcher.setDaemon(true);
            watcher.start();
            Hold.follow();
        }
    }

    private static synchronized boolean over() {
        if (CLIENTS.isEmpty()) {
            watcher = null;
            return true;
        }
        return false;
    }

    private static void loop() {
        long guideAt = 0;
        long tyreAt = 0;
        long sentAt = 0;
        int known = -1;
        String sent = "";
        String tyres = null;
        boolean active = false;
        while (!over()) {
            try {
                long now = SystemClock.elapsedRealtime();
                int c = came;
                boolean fresh = c != known;
                known = c;
                if (fresh || now - tyreAt >= (tyres == null ? 10000 : 30000)) {
                    tyreAt = now;
                    String t = Tyres.read(1500);
                    tyres = t == null ? tyres : t;
                    if (tyres != null) {
                        send("T|" + tyres + "\n");
                    }
                }
                if (fresh || now - guideAt >= (active ? 900 : 4000)) {
                    guideAt = now;
                    String text = cluster();
                    if (text != null) {
                        String line = Guide.of(text);
                        active = !line.equals(Guide.NONE);
                        guides = active;
                        if (active) {
                            note(text);
                            KmPath.want();
                            String path = KmPath.told();
                            if (path != null) {
                                send(path + "\n");
                                check(line, path);
                            }
                        }
                        if (fresh || !line.equals(sent) || now - sentAt > 3000) {
                            send(line + "\n");
                            sent = line;
                            sentAt = now;
                        }
                    }
                }
            } catch (Throwable e) {
                System.err.println("[road] " + e);
                SystemClock.sleep(3000L);
            }
            SystemClock.sleep(300L);
        }
    }

    private static String checked = "";

    /** Leaves a line in the note for each turn: does the path to the car turn where the guidance says? Without places. */
    private static void check(String line, String path) {
        try {
            String[] g = line.split("\\|", -1);
            int to = Integer.parseInt(g[1]);
            int far = Integer.parseInt(g[2]);
            if (far < 100 || far > 600 || to < 15 || to > 345) {
                return;
            }
            String best = "";
            int least = 999;
            for (String b : path.substring(path.lastIndexOf('|') + 1).split(",")) {
                int i = b.indexOf(':');
                int d = Math.abs(Integer.parseInt(b.substring(0, i)) - far);
                if (Math.abs(Integer.parseInt(b.substring(i + 1))) >= 15 && d < least) {
                    least = d;
                    best = b;
                }
            }
            String key = to + ":" + far / 300;
            if (!key.equals(checked) && new File(NOTE).length() < FULL) {
                checked = key;
                FileWriter w = new FileWriter(NOTE, true);
                try {
                    w.write(System.currentTimeMillis() / 1000 + " path: turn " + to + " in " + far + " m, nearest bend " + best + ", of " + path + "\n");
                } finally {
                    w.close();
                }
            }
        } catch (Throwable e) {
            checked = "";
        }
    }

    static final int CARPLAY = 1;
    static final int BLUETOOTH = 2;

    /**
     * Asks the home launcher for the music of before (render.KmAgain): one of KmAsk's words. To be asked again while it says WAIT, about once a second;
     * not wanted any more from that time on.
     */
    static int music(int kind, long until) {
        return ASK.ask(kind, SystemClock.elapsedRealtime(), until, kind == BLUETOOTH ? SHORT : 2500);
    }

    /** For the screen of the Bluetooth player, looked after several times a second (KmBta). */
    private static final long SHORT = 900;

    static boolean musicStill(int kind, long until) {
        return ASK.renew(kind, SystemClock.elapsedRealtime(), until, SHORT);
    }

    static boolean musicBack(boolean well) {
        return ASK.renewBack(well, SystemClock.elapsedRealtime(), SHORT);
    }

    /** A call has come. */
    static void hush() {
        ASK.hush();
    }

    static void noMusic(int kind) {
        ASK.drop(kind);
    }

    static String said() {
        return ASK.said();
    }

    private static void send(String s) {
        for (KmOut o : CLIENTS) {
            if (!o.say(s)) {
                CLIENTS.remove(o);
            }
        }
    }

    /** The state that the car's cluster service prints about itself (what dumpsys shows), or null. */
    private static String cluster() throws Exception {
        long t = System.nanoTime();
        try {
            return ask((IBinder) Class.forName("android.os.ServiceManager").getMethod("getService", String.class).invoke(null, "com.hkmc.micom.cluster"));
        } finally {
            KmTally.add("cluster", t);
        }
    }

    static String ask(final IBinder b) throws Exception {
        if (asking || b == null) {
            return null;
        }
        asking = true;
        dump = null;
        Thread t = new Thread("km-road-ask") {
            @Override
            public void run() {
                try {
                    ParcelFileDescriptor[] p = ParcelFileDescriptor.createPipe();
                    try {
                        b.dumpAsync(p[1].getFileDescriptor(), new String[0]);
                    } finally {
                        p[1].close();
                    }
                    BufferedReader r = new BufferedReader(new InputStreamReader(new ParcelFileDescriptor.AutoCloseInputStream(p[0]), "UTF-8"), 8192);
                    try {
                        dump = pick(r);
                    } finally {
                        r.close();
                    }
                } catch (Throwable e) {
                    System.err.println("[road] ask: " + e);
                } finally {
                    asking = false;
                }
            }
        };
        t.setDaemon(true);
        t.start();
        t.join(1500L);
        return dump;
    }

    /** The navigation's part, up to the speed limits; the rest is read and thrown away. */
    static String pick(BufferedReader r) throws java.io.IOException {
        StringBuilder s = new StringBuilder(4096);
        boolean on = false;
        for (String l; (l = r.readLine()) != null; ) {
            on = on ? !l.startsWith("  SLIF") : l.startsWith("Navigation Cluster");
            if (on && s.length() < 16384) {
                s.append(l).append('\n');
            }
        }
        return s.toString();
    }

    /** Keeps the first few hundred different states, without the names of roads and places, to check the arrows against. */
    private static void note(String text) {
        try {
            StringBuilder s = new StringBuilder();
            boolean on = false;
            for (String l : text.split("\n")) {
                if (l.startsWith("  TBT SubInfo")) {
                    on = true;
                }
                if (on && l.trim().length() > 0 && !l.contains("Compass")) {
                    int i = l.indexOf('=');
                    boolean name = l.contains("Name") || l.contains("List") || l.contains("LineInfo") || l.contains("HighWay");
                    s.append(name && l.length() > i + 16 ? l.substring(0, i + 16) + ".." + l.length() : l.trim()).append(" ; ");
                }
            }
            String key = s.toString().replaceAll("[0-9.]+", "#");
            File f = new File(NOTE);
            if (!key.equals(noted) && f.length() < FULL) {
                noted = key;
                FileWriter w = new FileWriter(f, true);
                try {
                    w.write(System.currentTimeMillis() / 1000 + " " + Guide.of(text).replaceAll("\\|[^|]*$", "|") + " <- " + s + "\n");
                } finally {
                    w.close();
                }
            }
        } catch (Throwable e) {
            noted = "";
        }
    }

    /** The four tyre pressures in item 0x0b4 of the vehicle network. */
    static final class Tyres {
        private Tyres() {
        }

        static String read(final int ms) {
            final LocalSocket s = new LocalSocket();
            Thread stop = new Thread("km-road-stop") {
                @Override
                public void run() {
                    SystemClock.sleep(ms);
                    try {
                        s.shutdownInput();
                    } catch (Throwable e) {
                    }
                }
            };
            stop.setDaemon(true);
            try {
                s.connect(new LocalSocketAddress("hscan_mux", LocalSocketAddress.Namespace.ABSTRACT));
                stop.start();
                InputStream in = s.getInputStream();
                byte[] b = new byte[16384];
                int used = 0;
                long until = SystemClock.elapsedRealtime() + ms;
                for (int n; SystemClock.elapsedRealtime() < until && (n = in.read(b, used, b.length - used)) > 0; ) {
                    used += n;
                    int at = 0;
                    while (used - at >= 8) {
                        int len = (b[at] & 255) != 255 ? 0 : ((b[at + 6] & 255) << 8 | b[at + 7] & 255) + 8;
                        if (len < 10 || len > 4104) {
                            at++;
                            continue;
                        }
                        if (used - at < len) {
                            break;
                        }
                        int sum = 0;
                        for (int i = at; i < at + len; i++) {
                            sum ^= b[i];
                        }
                        if ((sum & 255) != 0) {
                            at++;
                            continue;
                        }
                        String t = find(b, at + 8, at + len - 1);
                        if (t != null) {
                            return t.length() == 0 ? null : t;
                        }
                        at += len;
                    }
                    used -= at;
                    System.arraycopy(b, at, b, 0, used);
                    if (used == b.length) {
                        used = 0;
                    }
                }
            } catch (Throwable e) {
                System.err.println("[road] vehicle: " + e);
            } finally {
                HomeSwitcher.closeSocketQuietly(s);
            }
            return null;
        }

        /** null: the item is not in this frame; "": it is, but the car does not know any pressure yet. One that it does not know alone is "-". */
        static String find(byte[] b, int from, int to) {
            if (to - from < 14 || (b[from] & 255) != 0xc7) {
                return null;
            }
            for (int i = from + 3; i + 11 <= to; i += 11) {
                if (b[i + 2] != 8) {
                    return null;
                }
                if (b[i] == 0 && (b[i + 1] & 255) == 0xb4) {
                    StringBuilder s = new StringBuilder();
                    boolean any = false;
                    for (int k = 0; k < 4; k++) {
                        int v = b[i + 7 + k] & 255;
                        boolean is = v >= 5 && v <= 80;
                        any |= is;
                        s.append(k > 0 ? "/" : "").append(is ? "" + v : "-");
                    }
                    return any ? s.toString() : "";
                }
            }
            return null;
        }
    }

    /**
     * AUTO HOLD in item 0x054 of the vehicle network, its fourth byte: 04 off, 30 on, 20 holding (found on 12-27 by pressing the button; the values of
     * two drives agree). Follows the car's stream while a launcher listens.
     */
    static final class Hold {
        static volatile int now = -1;
        /** The drive mode, for DriveModeTail: 2 ECO, 3 SPORT, 5 SMART, -1 not heard yet. */
        static volatile int drive = -1;
        private static Thread ear;
        private static int noted = -1;
        private static final Gaps GAPS = new Gaps();
        /** km/h: nothing holds a car that drives. */
        private static final int FAST = 5;
        private static long speedAt;
        private static boolean driven;

        private Hold() {
        }

        static int of(int v) {
            return v == 0x30 ? 1 : v == 0x20 ? 2 : 0;
        }

        static synchronized void follow() {
            if (ear != null) {
                return;
            }
            ear = new Thread("km-road-hold") {
                @Override
                public void run() {
                    while (more()) {
                        try {
                            listen();
                        } catch (Throwable e) {
                            System.err.println("[road] hold: " + e);
                        }
                        told(-1);
                        GAPS.silence();
                        SystemClock.sleep(3000L);
                    }
                }
            };
            ear.setDaemon(true);
            ear.start();
        }

        private static synchronized boolean more() {
            if (CLIENTS.isEmpty()) {
                ear = null;
                return false;
            }
            return true;
        }

        static boolean drives(float speed) {
            return speed > FAST && speed < 400;
        }

        /** How the item came since the start, for the log. */
        static String gaps() {
            return GAPS.tell();
        }

        private static void told(int n) {
            synchronized (TELL) {
                if (n != now) {
                    now = n;
                    send("A|" + n + "\n");
                }
            }
        }

        private static void listen() throws Exception {
            LocalSocket s = new LocalSocket();
            try {
                s.connect(new LocalSocketAddress("hscan_mux", LocalSocketAddress.Namespace.ABSTRACT));
                s.setSoTimeout(5000);
                InputStream in = s.getInputStream();
                byte[] b = new byte[32768];
                int used = 0;
                for (int n; !CLIENTS.isEmpty() && (n = in.read(b, used, b.length - used)) > 0; ) {
                    used += n;
                    int at = 0;
                    while (used - at >= 8) {
                        int len = (b[at] & 255) != 255 ? 0 : ((b[at + 6] & 255) << 8 | b[at + 7] & 255) + 8;
                        if (len < 10 || len > 4104) {
                            at++;
                            continue;
                        }
                        if (used - at < len) {
                            break;
                        }
                        int v = find(b, at + 8, at + len - 1);
                        int m = mode(b, at + 8, at + len - 1);
                        if (v >= 0 || m >= 0) {
                            int sum = 0;
                            for (int i = at; i < at + len; i++) {
                                sum ^= b[i];
                            }
                            if ((sum & 255) != 0) {
                                at++;
                                continue;
                            }
                            if (m == 2 || m == 3 || m == 5) {
                                synchronized (TELL) {
                                    if (m != drive) {
                                        drive = m;
                                        send("D|" + m + "\n");
                                    }
                                }
                            }
                            if (v >= 0) {
                                if (v != noted && v != 0x04 && v != 0x20 && v != 0x30) {
                                    noted = v;
                                    System.out.println("[road] hold value " + Integer.toHexString(v));
                                }
                                int is = of(v);
                                GAPS.heard(is, SystemClock.elapsedRealtime());
                                driven = driven && is == 2;
                                told(driven ? -1 : is);
                            }
                        }
                        at += len;
                    }
                    used -= at;
                    System.arraycopy(b, at, b, 0, used);
                    if (used == b.length) {
                        used = 0;
                    }
                    // it cannot hold a car that drives: then the item is an old one, and not shown until it says something else
                    if (now == 2 && SystemClock.elapsedRealtime() - speedAt >= 1000) {
                        speedAt = SystemClock.elapsedRealtime();
                        if (drives(KmSpeed.now())) {
                            System.out.println("[road] hold: said while driving, not shown");
                            driven = true;
                            told(-1);
                        }
                    }
                    // some hundred messages a second come: taken together, a few times a second
                    SystemClock.sleep(120L);
                }
            } finally {
                HomeSwitcher.closeSocketQuietly(s);
            }
        }

        /**
         * The drive mode in item 0x032, low half of its sixth byte: 2 ECO, 3 SPORT, 5 SMART, as the car's other list has it (found on 12-28 by turning the
         * knob ECO, SPORT, SMART and back twice: 42 43 45 43 42 43 45 43 42). -1 when the item is not in this message.
         */
        static int mode(byte[] b, int from, int to) {
            if (to - from < 14 || (b[from] & 255) != 0xc7) {
                return -1;
            }
            int m = -1;
            for (int i = from + 3; i + 11 <= to && b[i + 2] == 8; i += 11) {
                if (b[i] == 0 && b[i + 1] == 0x32) {
                    m = b[i + 8] & 15;
                }
            }
            return m;
        }

        /**
         * The time between two of the item, by what it says (0 off, 1 on, 2 holding), also when it says the same: how long an old one may be shown can only be
         * told from this. The drive log has changes alone. In steps of a tenth of a second (the messages are taken together every 0.12 s).
         */
        static final class Gaps {
            private static final int STEPS = 1200;
            private final int[][] many = new int[3][STEPS + 1];
            private final long[] sum = new long[3];
            private final int[] count = new int[3];
            private final long[] most = new long[3];
            private long at;
            private int was;

            synchronized void heard(int is, long now) {
                if (at > 0) {
                    long g = now - at;
                    many[was][(int) Math.min(STEPS, g / 100)]++;
                    sum[was] += g;
                    count[was]++;
                    most[was] = Math.max(most[was], g);
                }
                at = now;
                was = is;
            }

            /** The whole line was silent or closed: no gap of this item. */
            synchronized void silence() {
                at = 0;
            }

            /** For each: times, middle, 99.9 of 100 within, the longest, in ms. */
            synchronized String tell() {
                StringBuilder s = new StringBuilder();
                for (int k = 0; k < 3; k++) {
                    if (count[k] == 0) {
                        continue;
                    }
                    long far = (count[k] * 999L + 999) / 1000;
                    int i = 0;
                    for (long n = many[k][0]; n < far && i < STEPS; n += many[k][i]) {
                        i++;
                    }
                    s.append(s.length() == 0 ? "" : ", ").append(k == 0 ? "off " : k == 1 ? "on " : "holding ").append(count[k]).append("x, ").append(sum[k] / count[k])
                            .append(" ms, 99.9% ").append(i == STEPS ? "over " : "").append(Math.min((i + 1) * 100L, most[k])).append(", most ").append(most[k]);
                }
                return s.toString();
            }
        }

        /** The byte, or -1 when the item is not in this message. */
        static int find(byte[] b, int from, int to) {
            if (to - from < 14 || (b[from] & 255) != 0xc7) {
                return -1;
            }
            int v = -1;
            for (int i = from + 3; i + 11 <= to && b[i + 2] == 8; i += 11) {
                if (b[i] == 0 && b[i + 1] == 0x54) {
                    v = b[i + 6] & 255;
                }
            }
            return v;
        }
    }

    /** Reads the cluster's state: "G|angle|metres to the turn|metres left|name". */
    static final class Guide {
        static final String NONE = "G|";
        static final int LEFT_U = 1000;
        static final int RIGHT_U = 1001;
        static final int ROUND = 2000;
        static final int AGAIN = 4000;
        private static final String OF = "com.hkmc.micom.protocol.Navigation$";
        private static final Map<String, Map<String, Integer>> NAMES = new HashMap<String, Map<String, Integer>>();

        private Guide() {
        }

        static String of(String text) {
            Map<String, String> m = new HashMap<String, String>();
            String part = "";
            for (String l : text.split("\n")) {
                int i = l.indexOf('=');
                String t = l.trim();
                if (i < 0 && t.endsWith(":")) {
                    part = t.equals("TBT Info:") ? "turn." : t.equals("TBT SubInfo:") ? "trip." : "other.";
                } else if (i > 0) {
                    m.put((l.startsWith("    ") ? part : "") + l.substring(0, i).trim(), l.substring(i + 1).trim());
                }
            }
            int left = metres(m.get("trip.distance"), "DistanceUnit");
            if (left <= 0) {
                return NONE;
            }
            String kind = m.get("turn.Display Type");
            int type = number("DisplayType", kind);
            int turn = metres(m.get("turn.Distance"), "Scale");
            int angle = type == 8 || type == 0 ? -1 : angle(type, kind, degrees(m.get("turn.Direction")));
            return "G|" + angle + "|" + (type == 8 || type == 0 || turn > left + 2000 ? -1 : turn) + "|" + left + "|" + words(m.get("CrossName"));
        }

        /** The clockwise angle of the way out, or one of the marks above; -1 unknown. */
        static int angle(int type, String kind, int degrees) {
            switch (type) {
                case 10:
                    return AGAIN;
                case 13:
                case 25:
                    return degrees < 0 ? -1 : degrees;
                case 17:
                    return degrees > 0 ? degrees : 45;
                case 18:
                    return degrees > 0 ? degrees : 315;
                case 31:
                    return degrees > 0 && degrees < 180 ? RIGHT_U : LEFT_U;
                case 64:
                case 65:
                case 160:
                case 163:
                    return 0;
                case 66:
                case 161:
                case 164:
                case 173:
                    return 30;
                case 67:
                    return 90;
                case 68:
                    return 135;
                case 69:
                    return 225;
                case 70:
                    return 270;
                case 71:
                case 162:
                case 165:
                case 174:
                    return 330;
                case 72:
                    return LEFT_U;
                case 73:
                    return RIGHT_U;
            }
            if (type >= 96 && type <= 111) {
                return ROUND;
            }
            String s = kind == null ? "" : kind.toUpperCase(java.util.Locale.US).replaceAll("[ _-]", "");
            boolean l = s.contains("LEFT");
            boolean r = s.contains("RIGHT");
            if (s.contains("UTURN")) {
                return r ? RIGHT_U : LEFT_U;
            }
            if (s.contains("ROUND") || s.contains("ROTARY")) {
                return ROUND;
            }
            if (l != r) {
                int a = s.contains("SHARP") ? 135 : s.contains("SLIGHT") || s.contains("FORK") || s.contains("RAMP") || s.contains("EXIT") || s.contains("KEEP") ? 30 : 90;
                return r ? a : 360 - a;
            }
            if (s.contains("STRAIGHT") || s.contains("AHEAD")) {
                return 0;
            }
            return degrees > 0 ? degrees : -1;
        }

        private static int degrees(String s) {
            try {
                return s == null ? -1 : (Math.round(Float.parseFloat(s)) % 360 + 360) % 360;
            } catch (NumberFormatException e) {
                return -1;
            }
        }

        static int metres(String s, String names) {
            if (s == null) {
                return -1;
            }
            int i = s.indexOf(' ');
            float v;
            try {
                v = Float.parseFloat(i < 0 ? s : s.substring(0, i));
            } catch (NumberFormatException e) {
                return -1;
            }
            if (!(v > 0) || v > 100000) {
                return v == 0 ? 0 : -1;
            }
            String unit = i < 0 ? "" : s.substring(i + 1).trim();
            int u = number(names, unit);
            String t = unit.toLowerCase(java.util.Locale.US);
            float by;
            if (u >= 0 && u <= 4) {
                by = new float[]{1, 1000, 1609, 0.3048f, 0.9144f}[u];
            } else if (u > 4) {
                return -1;
            } else if (t.contains("mile")) {
                by = 1609;
            } else if (t.contains("km") || t.contains("kilo")) {
                by = 1000;
            } else if (t.contains("m")) {
                by = 1;
            } else {
                by = v == (int) v && v >= 30 ? 1 : 1000;
            }
            return Math.round(v * by);
        }

        /** The car prints names; its own class tells which number each stands for. -1: not known, or shared by several. */
        static int number(String list, String name) {
            if (name == null) {
                return -1;
            }
            Map<String, Integer> m;
            synchronized (NAMES) {
                m = NAMES.get(list);
                if (m == null) {
                    m = table(list);
                    NAMES.put(list, m);
                }
            }
            Integer n = m.get(name);
            if (n != null) {
                return n;
            }
            java.util.regex.Matcher x = java.util.regex.Pattern.compile("(?:0x([0-9a-fA-F]{1,2})|(?<![0-9.])([0-9]{1,3}))\\)?$").matcher(name);
            return !x.find() ? -1 : x.group(1) != null ? Integer.parseInt(x.group(1), 16) : Integer.parseInt(x.group(2)) & 255;
        }

        private static Map<String, Integer> table(String list) {
            Map<String, Integer> m = new HashMap<String, Integer>();
            try {
                java.lang.reflect.Method say = find(OF + list).getMethod("toString", Byte.TYPE);
                for (int i = 0; i < 256; i++) {
                    String s = String.valueOf(say.invoke(null, (byte) i));
                    m.put(s, m.containsKey(s) ? -1 : i);
                }
                System.out.println("[road] " + list + ": " + m.size() + " names");
            } catch (Throwable e) {
                System.err.println("[road] " + list + ": " + e);
            }
            return m;
        }

        private static Class<?> find(String name) throws Exception {
            try {
                return Class.forName(name);
            } catch (ClassNotFoundException e) {
                String[] jars = new File("/system/framework").list();
                for (String j : jars == null ? new String[0] : jars) {
                    if (j.endsWith(".jar") && (j.contains("hkmc") || j.contains("micom") || j.contains("automotive") || j.contains("daudio"))) {
                        try {
                            return new dalvik.system.PathClassLoader("/system/framework/" + j, KmRoad.class.getClassLoader()).loadClass(name);
                        } catch (Throwable other) {
                        }
                    }
                }
                throw e;
            }
        }

        /** The name of the crossing: printed as hexadecimal UTF-16, with a byte or two before it on some lines. */
        static String words(String hex) {
            if (hex == null) {
                return "";
            }
            String h = hex.replaceAll("0x|[^0-9a-fA-F]", "");
            byte[] b = new byte[h.length() / 2];
            for (int i = 0; i < b.length; i++) {
                b[i] = (byte) Integer.parseInt(h.substring(2 * i, 2 * i + 2), 16);
            }
            for (int from = 0; from < 3; from++) {
                for (int big = 0; big < 2; big++) {
                    StringBuilder s = new StringBuilder();
                    int hangul = 0;
                    boolean good = true;
                    for (int i = from; i + 1 < b.length && good; i += 2) {
                        int c = big == 1 ? (b[i] & 255) << 8 | b[i + 1] & 255 : (b[i + 1] & 255) << 8 | b[i] & 255;
                        if (c == 0) {
                            break;
                        }
                        boolean k = c >= 0xac00 && c <= 0xd7a3;
                        hangul += k ? 1 : 0;
                        good = k || c >= 32 && c < 127;
                        s.append((char) c);
                    }
                    if (good && hangul >= 2 && s.length() <= 40) {
                        return s.toString().replace('|', ' ').trim();
                    }
                }
            }
            return "";
        }
    }
}

package com.gen5w.launcher.svc;

import android.net.LocalServerSocket;
import android.net.LocalSocket;
import android.os.SystemClock;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileReader;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.IntBuffer;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

/**
 * For the map with names of buildings and shops (render.KmNames): the navigation draws its split screen map only while a mark of its own says that the
 * split screen is open ("b.i.hL" in the program of 260902, "util.NaviConfig.hU" in that of 261103, read by u.bj and u.be), and the car says "closed" to it again at every press of HOME. While a card of
 * ours shows that map, the mark is held on here, in the memory of the running navigation: one value of one byte, 0 to 1. No file of the car changes, and
 * nothing is left of it after a restart.
 * Nothing is written before all of this fits: the class has the name, the field has the name and the kind, its neighbour belongs to the same class, and
 * the value is 0 or 1. Else the card takes the plain map.
 * The mark alone gives an empty picture with the scale in its corner: the map in it is only drawn after the map engine has heard "split screen open" too
 * (message 5001 with 1, as u.ai.onChangeOnOff sends it at the real split screen; 0 at every HOME). The card can send messages to the engine by the
 * service it has the map from (IInterfaceService, 4), but only with the numbers in a table there. So for the moment of sending, one number that nobody
 * uses then is 5001 in that table (Gate), and right after it is what it was.
 */
final class KmMark {
    static final String SOCKET = "km.names";
    private static final String APP = "com.mnsoft.navi";
    private static final String FILE = "HKMC_Navi_ExSL";
    /** The same mark has another name in every version of the car: 260902 (V039) | 261103 (V040). One program has only one of these classes. */
    static final String CLASS = "Lcom/mnsoft/navi/b/i;|Lcom/mnsoft/navi/util/NaviConfig;";
    static final String FIELD = "hL|hU";
    /** The table of ar.a(int, boolean, int, int, int, String, String, String, String): the same in 260902 and 261103. */
    private static final int[] TABLE = {1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 26, 27, 28, 29, 30, 44, 300, 301, 303, 304, 310, 311, 312, 317, 319, 321,
            324, 325, 326, 597, 900, 901, 902, 903, 904, 918, 22070020, 22070021, 22080000, 22080002, 23090001, 23090002};
    /** The place of 22070020, which goes the way of 22070021; 29 goes the way that is needed: the number and the first value to the engine's queue. */
    private static final int LENT = 45;
    private static final int LIKE = 22;
    private static final int SPLIT = 5001;
    private static volatile LocalSocket now;
    /** Whose card has the line, and whether that line is still served. */
    private static int owner;
    private static volatile Thread serves;
    /** So long the other launcher has for giving the picture back. */
    private static final int HAND_OVER = 3000;

    private KmMark() {
    }

    static void start() {
        Thread t = new Thread("km-names-server") {
            @Override
            public void run() {
                LocalServerSocket server;
                try {
                    server = new LocalServerSocket(SOCKET);
                } catch (Throwable e) {
                    note("socket: " + e);
                    return;
                }
                while (true) {
                    try {
                        LocalSocket s = server.accept();
                        int pid = s.getPeerCredentials().getPid();
                        if (!ours(pid)) {
                            HomeSwitcher.closeSocketQuietly(s);
                            continue;
                        }
                        if (pid != owner) {
                            free();
                        }
                        owner = pid;
                        LocalSocket old = now;
                        now = s;
                        HomeSwitcher.closeSocketQuietly(old);
                        hold(s);
                    } catch (Throwable e) {
                        SystemClock.sleep(500L);
                    }
                }
            }
        };
        t.setDaemon(true);
        t.start();
    }

    private static boolean ours(int pid) {
        String n = name(new File("/proc/" + pid));
        return "com.gen5w.launcher".equals(n) || "com.mq4.sidewidget".equals(n);
    }

    /** The navigation has one such picture, and who gives it back late takes it from the next one too: so the other launcher is asked for it and is done first. */
    static void free() {
        Thread t = serves;
        LocalSocket s = now;
        if (t == null || s == null || !t.isAlive()) {
            return;
        }
        try {
            s.getOutputStream().write("X\n".getBytes("UTF-8"));
            s.getOutputStream().flush();
            t.join(HAND_OVER);
        } catch (Throwable e) {
            note("other launcher: " + e);
        }
        note(t.isAlive() ? "the other launcher keeps the map" : "the other launcher is done");
    }

    private static Found found;
    private static String told = "";

    /** As long as the card has the line open. Says "1" when the navigation has the mark, "0 why" when it can not have it. */
    private static void hold(final LocalSocket s) {
        Thread t = new Thread("km-names") {
            @Override
            public void run() {
                int times = 0;
                int sent = 0;
                int failed = 0;
                String said = "";
                boolean off = false;
                // also when the mark is on already: the engine may have heard "closed" since
                boolean tell = true;
                // the way and the route of the small map (KmTurn): null as long as the engine is not there
                String map = null;
                Found mapOf = null;
                long mapAt = 0;
                try {
                    while (now == s) {
                        String say;
                        try {
                            Found f = found;
                            if (f == null || !f.alive()) {
                                long at = SystemClock.elapsedRealtime();
                                f = find(pid(), FILE, "dalvik", CLASS, FIELD);
                                found = f;
                                note("found in " + (SystemClock.elapsedRealtime() - at) + " ms:" + why);
                            }
                            if (f.gate == null) {
                                throw new IOException("no table");
                            }
                            if (f != mapOf) {
                                mapOf = f;
                                map = null;
                                mapAt = 0;
                                KmTurn.wake(f.pid);
                            }
                            if (map == null && SystemClock.elapsedRealtime() - mapAt >= 1000) {
                                mapAt = SystemClock.elapsedRealtime();
                                map = KmTurn.put(f.pid);
                            }
                            if (f.get() == 0) {
                                f.set(1);
                                tell = true;
                                times++;
                                if (times <= 5 || times % 100 == 0) {
                                    note("on, " + times);
                                }
                            }
                            if (tell) {
                                int a = send(f, s, "S");
                                if (a == -1) {
                                    break;
                                }
                                if (a == 's') {
                                    tell = false;
                                    failed = 0;
                                    sent++;
                                    if (sent <= 5 || sent % 100 == 0) {
                                        note("engine told, " + sent);
                                    }
                                } else if (++failed >= 3) {
                                    throw new IOException("engine not told (" + a + ")");
                                } else {
                                    continue;
                                }
                            }
                            say = map == null || map.length() == 0 ? "1" : "1 " + map;
                        } catch (Throwable e) {
                            found = null;
                            say = "0 " + e.getMessage();
                            String w = say + ":" + why;
                            if (!w.equals(told)) {
                                told = w;
                                note(w);
                            }
                        }
                        if (!say.equals(said)) {
                            note(say);
                            said = say;
                            s.getOutputStream().write((say + "\n").getBytes("UTF-8"));
                        }
                        int r = word(s, say.startsWith("1") ? 200 : 5000);
                        if (r == 'e' || r == 'r') {
                            // the card is done with the map: the engine hears "closed"; and "open" again when the split screen itself is there (r)
                            Found f = found;
                            if (now == s && f != null && f.alive() && f.gate != null) {
                                send(f, s, r == 'e' ? "E" : "R");
                            }
                            off = r == 'e';
                            break;
                        }
                        if (r >= -1) {
                            // the card is gone; it says 0 when nobody needs the mark any more
                            off = r == '0';
                            break;
                        }
                    }
                    Found f = found;
                    if (off && now == s && f != null && f.alive() && f.get() == 1) {
                        f.set(0);
                    }
                } catch (Throwable e) {
                    note("" + e);
                }
                HomeSwitcher.closeSocketQuietly(s);
            }
        };
        t.setDaemon(true);
        serves = t;
        t.start();
    }

    /** The table takes 5001 as long as the card needs for it. What the card said: s when it was sent, -1 when the card is gone, -2 nothing. */
    private static int send(Found f, LocalSocket s, String what) throws IOException {
        f.gate.open(f);
        try {
            s.getOutputStream().write((what + "\n").getBytes("UTF-8"));
            return word(s, 1500);
        } finally {
            f.gate.close(f);
        }
    }

    /** What the card says within this time: a character, -1 at the end of the line, -2 nothing. */
    private static int word(LocalSocket s, int wait) {
        long at = System.nanoTime();
        try {
            s.setSoTimeout(wait);
            return s.getInputStream().read();
        } catch (IOException e) {
            // also so when the other side is gone: then at once
            return (System.nanoTime() - at) / 1000000 < wait / 2 ? -1 : -2;
        }
    }

    static void note(String s) {
        System.err.println(String.format(Locale.US, "[names] %.1f s up: %s", SystemClock.elapsedRealtime() / 1000f, s));
    }

    static String name(File process) {
        try {
            BufferedReader r = new BufferedReader(new FileReader(new File(process, "cmdline")));
            try {
                String l = r.readLine();
                int i = l == null ? 0 : l.indexOf('\0');
                return l == null ? "" : i < 0 ? l : l.substring(0, i);
            } finally {
                r.close();
            }
        } catch (IOException e) {
            return "";
        }
    }

    private static int pid() throws IOException {
        int p = KmProc.of(APP);
        if (p > 0) {
            return p;
        }
        throw new IOException("navigation is not there");
    }

    /** One line of the table: its number and the way it goes. */
    static final class Gate {
        final long key;
        final long way;
        final int was;
        final int send;

        Gate(long key, long way, int was, int send) {
            this.key = key;
            this.way = way;
            this.was = was;
            this.send = send;
        }

        void open(Found f) throws IOException {
            put(f, key, TABLE[LENT], SPLIT);
            put(f, way, was, send);
        }

        void close(Found f) throws IOException {
            put(f, way, send, was);
            put(f, key, SPLIT, TABLE[LENT]);
        }

        /** Only over one of the two values that can stand there. */
        private static void put(Found f, long at, int from, int to) throws IOException {
            if (!f.alive()) {
                throw new IOException("navigation is not there");
            }
            RandomAccessFile m = new RandomAccessFile("/proc/" + f.pid + "/mem", "rw");
            try {
                int v = word(m, at);
                if (v == to) {
                    return;
                }
                if (v != from) {
                    throw new IOException("table " + v);
                }
                m.seek(at);
                m.write(new byte[]{(byte) to, (byte) (to >> 8), (byte) (to >> 16), (byte) (to >> 24)});
                if (word(m, at) != to) {
                    throw new IOException("table not taken");
                }
            } finally {
                m.close();
            }
        }

        /** In the program f that stands at from. Null when it is not there, there twice, or goes other ways than those known. */
        static Gate in(byte[] f, int n, long from) {
            ByteBuffer b = ByteBuffer.wrap(f).order(ByteOrder.LITTLE_ENDIAN);
            int at = -1;
            for (int i = 0; i + 4 + TABLE.length * 8 <= n; i += 4) {
                if (f[i] != 0 || f[i + 1] != 2 || (f[i + 2] & 255) != TABLE.length || f[i + 3] != 0) {
                    continue;
                }
                int k = 0;
                while (k < TABLE.length && (b.getInt(i + 4 + k * 4) == TABLE[k] || k == LENT && b.getInt(i + 4 + k * 4) == SPLIT)) {
                    k++;
                }
                if (k == TABLE.length) {
                    if (at >= 0) {
                        return null;
                    }
                    at = i;
                }
            }
            if (at < 0) {
                return null;
            }
            int ways = at + 4 + TABLE.length * 4;
            int was = b.getInt(ways + (LENT + 1) * 4);
            int send = b.getInt(ways + LIKE * 4);
            int is = b.getInt(ways + LENT * 4);
            if (is != was && is != send) {
                return null;
            }
            // the instruction that reads the table, and what stands where 29 goes: 0, 0, 0, then the call with the number and the first value
            for (int i = Math.max(0, at - 40000); i < at; i += 2) {
                if (f[i] == 0x2c && f[i + 1] == 7 && b.getInt(i + 2) * 2L == at - i) {
                    int h = i + send * 2;
                    boolean good = h > i && h + 12 <= n && b.getShort(h) == 0x0012 && b.getShort(h + 2) == 0x0112 && b.getShort(h + 4) == 0x0212
                            && b.getShort(h + 6) == 0x5271 && b.getShort(h + 10) == 0x1097;
                    return good ? new Gate(from + at + 4 + LENT * 4, from + ways + LENT * 4, was, send) : null;
                }
            }
            return null;
        }
    }

    private static Gate lately;

    static final class Found {
        Gate gate;
        final int pid;
        final long at;
        final byte[] before;
        private final String when;

        Found(int pid, long at, byte[] before) throws IOException {
            this.pid = pid;
            this.at = at;
            this.before = before;
            this.when = when(pid);
        }

        /** The same process still. */
        boolean alive() {
            try {
                return when(pid).equals(when);
            } catch (IOException e) {
                return false;
            }
        }

        private static String when(int pid) throws IOException {
            BufferedReader r = new BufferedReader(new FileReader("/proc/" + pid + "/stat"));
            try {
                String l = r.readLine();
                // field 22, counted after the name in brackets
                return l.substring(l.lastIndexOf(')') + 2).split(" ")[19];
            } finally {
                r.close();
            }
        }

        int get() throws IOException {
            RandomAccessFile m = new RandomAccessFile("/proc/" + pid + "/mem", "r");
            try {
                return look(m);
            } finally {
                m.close();
            }
        }

        private int look(RandomAccessFile m) throws IOException {
            byte[] b = new byte[20];
            m.seek(at - 16);
            m.readFully(b);
            for (int i = 0; i < 16; i++) {
                if (b[i] != before[i]) {
                    throw new IOException("moved");
                }
            }
            int v = ByteBuffer.wrap(b).order(ByteOrder.LITTLE_ENDIAN).getInt(16);
            if (v != 0 && v != 1) {
                throw new IOException("value " + v);
            }
            return v;
        }

        void set(int v) throws IOException {
            RandomAccessFile m = new RandomAccessFile("/proc/" + pid + "/mem", "rw");
            try {
                look(m);
                m.seek(at);
                m.write(new byte[]{(byte) v, 0, 0, 0});
                if (look(m) != v) {
                    throw new IOException("not taken");
                }
            } finally {
                m.close();
            }
        }
    }

    private static final class Part {
        long from;
        long to;
        String name;
        boolean writes;
    }

    /**
     * The value of a static boolean of a loaded class in Android 4.4 (Dalvik, oo/Object.h): the class object ends with its static fields, 24 bytes each: the
     * class, the name, the kind, the flags, then the value. Names are places in the mapped program file.
     */
    static Found find(int pid, String file, String heap, String cls, String field) throws IOException {
        List<Part> parts = new ArrayList<Part>();
        BufferedReader r = new BufferedReader(new FileReader("/proc/" + pid + "/maps"));
        try {
            for (String l; (l = r.readLine()) != null; ) {
                String[] s = l.split(" +", 6);
                int i = s[0].indexOf('-');
                Part p = new Part();
                if (i > 8) {
                    // not in a 32 bit program
                    continue;
                }
                p.from = Long.parseLong(s[0].substring(0, i), 16);
                p.to = Long.parseLong(s[0].substring(i + 1), 16);
                p.name = s.length > 5 ? s[5] : "";
                p.writes = s[1].startsWith("rw");
                if (s[1].startsWith("r")) {
                    parts.add(p);
                }
            }
        } finally {
            r.close();
        }
        RandomAccessFile m = new RandomAccessFile("/proc/" + pid + "/mem", "r");
        try {
            why.setLength(0);
            lately = null;
            why.append(' ').append(parts.size()).append(" parts;");
            long[] names = null;
            // by the name of the file; else any program that has all three words (a package may have put its own copy in the place of the car's)
            for (int round = 0; round < 2 && names == null; round++) {
                for (int i = 0; i < parts.size() && names == null; i++) {
                    Part p = parts.get(i);
                    if (round == 0 ? !p.name.contains(file) : p.writes || p.name.contains(file) || !starts(m, p.from)) {
                        continue;
                    }
                    long to = p.to;
                    for (int k = i + 1; k < parts.size() && parts.get(k).from == to && parts.get(k).name.equals(p.name); k++) {
                        to = parts.get(k).to;
                    }
                    if (round == 0) {
                        why.append(' ').append(p.name).append(':');
                    }
                    int before = why.length();
                    names = names(m, p.from, to, cls, field);
                    if (round == 1) {
                        why.setLength(before);
                        if (names != null) {
                            why.append(" in ").append(p.name).append(';');
                        }
                    }
                }
            }
            if (names == null) {
                throw new IOException("program not found");
            }
            byte[] b = new byte[1 << 18];
            IntBuffer w = ByteBuffer.wrap(b).order(ByteOrder.LITTLE_ENDIAN).asIntBuffer();
            int[] v = new int[b.length / 4];
            int want = (int) names[1];
            int lost = 0;
            int seen = 0;
            int near0 = 0;
            for (Part p : parts) {
                if (!p.writes || !p.name.contains(heap) || p.name.contains("bitmap") || p.name.contains("card") || p.name.contains("mark")
                        || p.name.contains("jit") || p.name.contains("Linear") || p.name.contains("aux")) {
                    continue;
                }
                // with some room so that a field is never cut in two
                for (long at = p.from; at < p.to; at += b.length - 64) {
                    int n = (int) Math.min(b.length, p.to - at);
                    lost += pages(m, at, b, n);
                    seen += n >> 10;
                    w.position(0);
                    w.get(v, 0, n / 4);
                    for (int i = 1; i < n / 4 - 7; i++) {
                        if (v[i] == want && v[i + 1] == (int) names[2] && (v[i + 2] & 8) != 0 && (v[i + 3] == 0 || v[i + 3] == 1)) {
                            // the field after it, or the one before it, is of the same class
                            boolean near = v[i + 5] == v[i - 1] || i >= 7 && v[i - 7] == v[i - 1];
                            near0++;
                            if (near && word(m, (v[i - 1] & 0xffffffffL) + 24) == (int) names[0]) {
                                byte[] before = new byte[16];
                                System.arraycopy(b, (i - 1) * 4, before, 0, 16);
                                Found out = new Found(pid, at + (i + 3) * 4L, before);
                                out.gate = lately;
                                if (lately == null) {
                                    why.append(" no table;");
                                } else {
                                    // in case this service fell while it was open
                                    lately.close(out);
                                }
                                return out;
                            }
                        }
                    }
                }
            }
            why.append(String.format(Locale.US, " %d KB of heap, %d pages lost, %d like it;", seen, lost, near0));
        } finally {
            m.close();
        }
        throw new IOException("mark not found");
    }

    /** What the last search met, for the log. */
    private static final StringBuilder why = new StringBuilder();
    private static String trouble = "";

    /** Reads n bytes from there; a page that can not be read stays empty instead of spoiling all the others. Says how many of those there were. */
    private static int pages(RandomAccessFile m, long from, byte[] b, int n) {
        int lost = 0;
        trouble = "";
        for (int at = 0; at < n; ) {
            int k = Math.min(1 << 16, n - at);
            try {
                m.seek(from + at);
                m.readFully(b, at, k);
            } catch (IOException e) {
                for (int i = at; i < at + k; i += 4096) {
                    int l = Math.min(4096, at + k - i);
                    try {
                        m.seek(from + i);
                        m.readFully(b, i, l);
                    } catch (IOException x) {
                        java.util.Arrays.fill(b, i, i + l, (byte) 0);
                        lost++;
                        trouble = " (" + x.getMessage() + ")";
                    }
                }
            }
            at += k;
        }
        return lost;
    }

    private static int word(RandomAccessFile m, long at) {
        try {
            byte[] b = new byte[4];
            m.seek(at);
            m.readFully(b);
            return ByteBuffer.wrap(b).order(ByteOrder.LITTLE_ENDIAN).getInt();
        } catch (IOException e) {
            return 0;
        }
    }

    private static boolean starts(RandomAccessFile m, long at) {
        return word(m, at) == ('d' | 'e' << 8 | 'y' << 16 | '\n' << 24);
    }

    /** Where the names of the class, the field and "Z" stand in the program mapped there. Null when it is no program. */
    private static long[] names(RandomAccessFile m, long from, long to, String cls, String field) throws IOException {
        int n = (int) Math.min(to - from, 16 << 20);
        if (n < 200) {
            return null;
        }
        byte[] f = new byte[n];
        int lost = pages(m, from, f, n);
        if (f[0] != 'd' || f[1] != 'e' || f[2] != 'y') {
            why.append(String.format(Locale.US, " no program (%02x%02x%02x%02x), %d KB, %d pages lost%s;", f[0], f[1], f[2], f[3], n >> 10, lost, trouble));
            return null;
        }
        ByteBuffer b = ByteBuffer.wrap(f).order(ByteOrder.LITTLE_ENDIAN);
        int dex = b.getInt(8);
        if (dex < 40 || dex > n - 112 || f[dex] != 'd' || f[dex + 1] != 'e' || f[dex + 2] != 'x') {
            return null;
        }
        int count = b.getInt(dex + 0x38);
        int ids = dex + b.getInt(dex + 0x3c);
        // the class and the field of every version, then the kind
        String[] c = cls.split("\\|");
        String[] g = field.split("\\|");
        String[] want = new String[c.length * 2 + 1];
        for (int i = 0; i < c.length; i++) {
            want[i * 2] = c[i];
            want[i * 2 + 1] = g[i];
        }
        int z = c.length * 2;
        want[z] = "Z";
        long[] out = new long[want.length];
        for (int i = 0; i < count && ids + i * 4 + 4 <= n; i++) {
            int at = dex + b.getInt(ids + i * 4);
            if (at <= dex || at >= n - 64) {
                continue;
            }
            // the length in front, seven bits a byte
            while ((f[at++] & 128) != 0) {
            }
            for (int k = 0; k < want.length; k++) {
                if (out[k] == 0 && is(f, at, want[k])) {
                    out[k] = from + at;
                }
            }
        }
        StringBuilder have = new StringBuilder();
        for (int i = 0; i < z; i += 2) {
            if (out[i] != 0 && out[i + 1] != 0 && out[z] != 0) {
                why.append(' ').append(want[i]).append(want[i + 1]).append(';');
                lately = Gate.in(f, n, from);
                return new long[]{out[i], out[i + 1], out[z]};
            }
            have.append(" class ").append(out[i] != 0).append(" field ").append(out[i + 1] != 0);
        }
        why.append(String.format(Locale.US, "%s kind %b of %d words, %d KB, %d pages lost%s;", have, out[z] != 0, count, n >> 10, lost, trouble));
        return null;
    }

    private static boolean is(byte[] f, int at, String s) {
        int n = s.length();
        if (at + n >= f.length || f[at + n] != 0) {
            return false;
        }
        for (int i = 0; i < n; i++) {
            if (f[at + i] != s.charAt(i)) {
                return false;
            }
        }
        return true;
    }
}

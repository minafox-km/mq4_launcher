package com.gen5w.launcher.svc;

import android.os.SystemClock;
import java.io.BufferedReader;
import java.io.FileReader;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;

/**
 * For the card's map with names (render.KmNames, svc.KmMark), in the map engine of the running navigation (libExSLNavi.so):
 *  - "turn": while it guides, the engine shows the small map as a tilted view or as the whole route with north on top, and not like the big map. The three
 *    places where CMapModeControl::updateSSViewMode takes the kind that it has kept (no guidance | guidance | guidance and media) take 0 instead, which is
 *    "HeadingUp": flat, the way of the car on top, as the big map is by itself. Only the small map goes through there.
 *  - "thin": red2::mdRoute::Update takes how thick the route is, as a share of what the style says (1). For a map that is less than 1000 wide it is 5/8.
 *    That needs room for a few more instructions: they stand where WebPPictureCrop is, which nothing in the engine uses (it cuts pictures to be saved as WebP).
 * All in the memory of the running process; no file changes and nothing is left after a restart. The places are found by their names in the library, and
 * nothing is written unless the instructions there are the ones that are known. When the navigation falls soon after it, twice, it is left alone.
 */
final class KmTurn {
    private static final String LIB = "libExSLNavi.so";
    private static final String MODE = "_ZN15CMapModeControl16updateSSViewModeEbbb";
    private static final String ROUTE =
            "_ZN4red27mdRoute6UpdateERKNS_15stTransformInfoERKNS_15rmBoundingBox2DIN3glm3vecILi2EdLNS5_9qualifierE0EEEEERKNS_18stRouteUpdateParamE";
    private static final String SCREEN = "_ZN4red211mdTransform12World2ScreenERN3glm3vecILi2EfLNS1_9qualifierE0EEERKNS2_ILi3EfLS3_0EEERKNS_15stTransformInfoE";
    private static final String ROOM = "WebPPictureCrop";
    /** mov.w r1, #0 */
    private static final int ZERO = 0x0100f04f;
    private static int last;
    private static long when;
    private static int falls;

    private KmTurn() {
    }

    /** For this navigation. Null: its engine is not there yet. "" both are on, else what is not and why. */
    static String put(int pid) {
        if (pid != last && last != 0 && SystemClock.elapsedRealtime() - when < 90000) {
            falls++;
            KmMark.note("map: navigation gone soon after, " + falls);
        }
        if (falls >= 2) {
            return "left alone";
        }
        try {
            RandomAccessFile m = new RandomAccessFile("/proc/" + pid + "/mem", "rw");
            try {
                Lib l = Lib.in(pid);
                if (l == null) {
                    return null;
                }
                String a;
                String b;
                try {
                    a = turn(l, m, pid);
                    b = thin(l, m, pid);
                } finally {
                    l.f.close();
                }
                if (pid != last) {
                    last = pid;
                    when = SystemClock.elapsedRealtime();
                }
                String s = (a == null ? "" : "turn: " + a) + (a != null && b != null ? ", " : "") + (b == null ? "" : "thin: " + b);
                KmMark.note("map: " + (s.length() == 0 ? "turned and thin" : s));
                return s;
            } finally {
                m.close();
            }
        } catch (Throwable e) {
            KmMark.note("map: " + e);
            return "" + e.getMessage();
        }
    }

    /** Null when it is so. */
    private static String turn(Lib l, RandomAccessFile m, int pid) throws IOException {
        long[] s = l.find(MODE);
        if (s == null) {
            return "no name";
        }
        int[] c = half(read(m, l.base + s[0], (int) s[1]));
        int[] at = new int[4];
        int n = 0;
        int zeros = 0;
        int reg = -1;
        int low = 1 << 12;
        int sum = 0;
        for (int i = 0; i + 1 < c.length; i++) {
            if (c[i] == 0xf04f && c[i + 1] == 0x0100) {
                zeros++;
            }
            // ldrh.w r1, [reg, #place]
            if ((c[i] & 0xfff0) == 0xf8b0 && c[i + 1] >> 12 == 1) {
                if (n == 3 || reg >= 0 && reg != (c[i] & 15)) {
                    return "other places";
                }
                reg = c[i] & 15;
                low = Math.min(low, c[i + 1] & 0xfff);
                sum += c[i + 1] & 0xfff;
                at[n++] = i;
            }
        }
        if (n == 0 && zeros == 3) {
            return null;
        }
        if (n != 3 || zeros != 0 || sum != low * 3 + 6) {
            return n + " places";
        }
        halt(pid, true);
        try {
            for (int i = 0; i < 3; i++) {
                long a = l.base + s[0] + at[i] * 2;
                write(m, a, c[at[i]] | c[at[i] + 1] << 16, ZERO);
            }
        } finally {
            halt(pid, false);
        }
        return null;
    }

    /** Null when it is so. */
    private static String thin(Lib l, RandomAccessFile m, int pid) throws IOException {
        long[] s = l.find(ROUTE);
        long[] w = l.find(SCREEN);
        long[] r = l.find(ROOM);
        if (s == null || w == null || r == null) {
            return "no name";
        }
        int[] c = half(read(m, l.base + s[0], 160));
        // where the first thing it is given (the view) is kept: mov reg, r1
        int view = -1;
        for (int i = 0; i < 24; i++) {
            if ((c[i] & 0xff78) == 0x4608) {
                view = view < 0 ? c[i] & 7 | c[i] >> 4 & 8 : 99;
            }
        }
        if (view < 4 || view > 11) {
            return "no view";
        }
        // where the screen begins in a view: add.w r2, r2, #place
        int[] v = half(read(m, l.base + w[0], (int) Math.min(w[1], 40)));
        int screen = -1;
        for (int i = 0; i + 1 < v.length; i++) {
            if ((v[i] & 0xfbff) == 0xf102 && (v[i + 1] & 0x8f00) == 0x0200) {
                screen = screen < 0 ? number(v[i] >> 10 & 1, v[i + 1] >> 12 & 7, v[i + 1] & 255) : 0;
            }
        }
        if (screen < 0x100 || screen > 0x400 || (screen & 3) != 0) {
            return "no screen";
        }
        // the share goes from what it is given to its own: ldr.w r3, [reg, #0x5c]; str.w r3, [r0, #0x10c]
        int at = -1;
        for (int i = 0; i + 3 < c.length; i++) {
            if (c[i + 2] == 0xf8c0 && c[i + 3] == 0x310c) {
                at = at < 0 ? i : 0;
            }
        }
        if (at <= 0) {
            return "no share";
        }
        long from = l.base + s[0] + at * 2;
        long room = l.base + (r[0] + 3 & ~3L);
        int go = call(from, room);
        if (go == 0) {
            return "too far";
        }
        int is = c[at] | c[at + 1] << 16;
        // while it is on, the first of the instructions there says which register it was
        int load = is == go ? word(m, room) : is;
        if ((load & 0xfffffff0) != 0x305cf8d0 || (load & 15) < 4) {
            return "other share";
        }
        int[] code = {load, 0x2000f8d0 | view | screen + 8 << 16,
                // cmp.w r2, #1000; it hi, bx hi lr
                0x7f7af5b2, 0x4770bf88,
                // s15 = share * 0.625
                0x3a90ee07, 0x7a04eeb6, 0x7a87ee67, 0x3a90ee17, 0xbf004770};
        if (r[1] < code.length * 4 + 4) {
            return "no room";
        }
        if (is == go) {
            for (int i = 0; i < code.length; i++) {
                if (word(m, room + i * 4) != code[i]) {
                    return "other room";
                }
            }
            return null;
        }
        byte[] was = read(m, room, code.length * 4);
        byte[] file = l.bytes(r[0] + 3 & ~3L, code.length * 4);
        for (int i = 0; i < code.length; i++) {
            int x = ByteBuffer.wrap(was).order(ByteOrder.LITTLE_ENDIAN).getInt(i * 4);
            if (x != ByteBuffer.wrap(file).order(ByteOrder.LITTLE_ENDIAN).getInt(i * 4) && x != code[i]) {
                return "room taken";
            }
        }
        // nobody comes by there before the way to it is made
        for (int i = 0; i < code.length; i++) {
            write(m, room + i * 4, ByteBuffer.wrap(was).order(ByteOrder.LITTLE_ENDIAN).getInt(i * 4), code[i]);
        }
        halt(pid, true);
        try {
            write(m, from, is, go);
        } finally {
            halt(pid, false);
        }
        return null;
    }

    /** bl from there to there; 0 when it is too far. */
    static int call(long from, long to) {
        long d = to - (from + 4);
        if (d < -(1 << 24) || d >= 1 << 24) {
            return 0;
        }
        int s = d < 0 ? 1 : 0;
        int i1 = (int) (d >> 23) & 1;
        int i2 = (int) (d >> 22) & 1;
        int hi = 0xf000 | s << 10 | (int) (d >> 12) & 0x3ff;
        int lo = 0xd000 | (i1 ^ 1 ^ s) << 13 | (i2 ^ 1 ^ s) << 11 | (int) (d >> 1) & 0x7ff;
        return hi | lo << 16;
    }

    /** The number in an instruction with 12 bits for it (i:imm3:imm8). */
    static int number(int i, int three, int eight) {
        int k = i << 3 | three;
        if (k < 4) {
            return k == 0 ? eight : -1;
        }
        return Integer.rotateRight(eight | 128, k << 1 | eight >> 7);
    }

    /** The navigation stands still for the moment in which an instruction changes that it could be at. */
    private static void halt(int pid, boolean on) {
        android.os.Process.sendSignal(pid, on ? 19 : 18);
        for (int i = 0; on && i < 40 && !stopped(pid); i++) {
            SystemClock.sleep(1L);
        }
    }

    /** In case this service fell in such a moment. */
    static void wake(int pid) {
        if (stopped(pid)) {
            android.os.Process.sendSignal(pid, 18);
        }
    }

    private static boolean stopped(int pid) {
        try {
            BufferedReader r = new BufferedReader(new FileReader("/proc/" + pid + "/stat"));
            try {
                String l = r.readLine();
                return l.charAt(l.lastIndexOf(')') + 2) == 'T';
            } finally {
                r.close();
            }
        } catch (IOException e) {
            return false;
        }
    }

    private static void write(RandomAccessFile m, long at, int from, int to) throws IOException {
        if (word(m, at) != from) {
            throw new IOException("other word");
        }
        m.seek(at);
        m.write(new byte[]{(byte) to, (byte) (to >> 8), (byte) (to >> 16), (byte) (to >> 24)});
        if (word(m, at) != to) {
            throw new IOException("word not taken");
        }
    }

    private static byte[] read(RandomAccessFile m, long at, int n) throws IOException {
        byte[] b = new byte[n];
        m.seek(at);
        m.readFully(b);
        return b;
    }

    private static int word(RandomAccessFile m, long at) throws IOException {
        return ByteBuffer.wrap(read(m, at, 4)).order(ByteOrder.LITTLE_ENDIAN).getInt();
    }

    private static int[] half(byte[] b) {
        int[] v = new int[b.length / 2];
        for (int i = 0; i < v.length; i++) {
            v[i] = b[i * 2] & 255 | (b[i * 2 + 1] & 255) << 8;
        }
        return v;
    }

    /** The library as a file, and where it stands in the process. */
    static final class Lib {
        final RandomAccessFile f;
        final long base;
        private long names;
        private long text;
        private long hash;
        private int buckets;
        private int chains;
        /** The part with the instructions: place in the process, place in the file, length. */
        private long at;
        private long in;
        private long size;

        private Lib(String path, long base) throws IOException {
            this.f = new RandomAccessFile(path, "r");
            this.base = base;
            try {
                open();
            } catch (IOException e) {
                f.close();
                throw e;
            }
        }

        static Lib in(int pid) throws IOException {
            BufferedReader r = new BufferedReader(new FileReader("/proc/" + pid + "/maps"));
            try {
                for (String l; (l = r.readLine()) != null; ) {
                    if (l.endsWith("/" + LIB)) {
                        String[] s = l.split(" +", 6);
                        if (s[1].startsWith("r-x") && Long.parseLong(s[2], 16) == 0) {
                            return new Lib(s[5], Long.parseLong(s[0].substring(0, s[0].indexOf('-')), 16));
                        }
                    }
                }
            } finally {
                r.close();
            }
            return null;
        }

        private ByteBuffer get(long from, int n) throws IOException {
            return ByteBuffer.wrap(read(f, from, n)).order(ByteOrder.LITTLE_ENDIAN);
        }

        private void open() throws IOException {
            ByteBuffer h = get(0, 52);
            if (h.getInt(0) != 0x464c457f || h.get(4) != 1 || h.getShort(18) != 40) {
                throw new IOException("not a library");
            }
            ByteBuffer p = get(h.getInt(28), h.getShort(44) * 32);
            for (int i = 0; i + 32 <= p.capacity(); i += 32) {
                if (p.getInt(i) == 1 && (p.getInt(i + 24) & 1) != 0) {
                    in = p.getInt(i + 4) & 0xffffffffL;
                    at = p.getInt(i + 8) & 0xffffffffL;
                    size = p.getInt(i + 16) & 0xffffffffL;
                }
            }
            // the names are in the same part as the instructions; what the loader goes by is in the part of kind 2
            for (int i = 0; i + 32 <= p.capacity(); i += 32) {
                if (p.getInt(i) == 2) {
                    ByteBuffer d = get(p.getInt(i + 4) & 0xffffffffL, p.getInt(i + 16));
                    for (int k = 0; k + 8 <= d.capacity() && d.getInt(k) != 0; k += 8) {
                        long v = (d.getInt(k + 4) & 0xffffffffL) - at + in;
                        if (d.getInt(k) == 4) {
                            hash = v;
                        } else if (d.getInt(k) == 5) {
                            text = v;
                        } else if (d.getInt(k) == 6) {
                            names = v;
                        }
                    }
                }
            }
            if (at != 0 || in != 0 || hash == 0 || text == 0 || names == 0) {
                throw new IOException("library without names");
            }
            ByteBuffer b = get(hash, 8);
            buckets = b.getInt(0);
            chains = b.getInt(4);
        }

        byte[] bytes(long from, int n) throws IOException {
            return read(f, from, n);
        }

        /** Where a function begins and how long it is. */
        long[] find(String name) throws IOException {
            long h = 0;
            for (int i = 0; i < name.length(); i++) {
                h = (h << 4) + name.charAt(i);
                long g = h & 0xf0000000L;
                h = (h ^ g >> 24) & ~g & 0xffffffffL;
            }
            int i = get(hash + 8 + h % buckets * 4, 4).getInt(0);
            for (int k = 0; i > 0 && i < chains && k < 10000; k++) {
                ByteBuffer s = get(names + i * 16L, 16);
                byte[] n = read(f, text + (s.getInt(0) & 0xffffffffL), name.length() + 1);
                if (n[name.length()] == 0 && new String(n, 0, name.length(), "US-ASCII").equals(name)) {
                    long v = s.getInt(4) & 0xffffffffL;
                    // a function in Thumb code that stands in this part
                    if ((s.get(12) & 15) != 2 || (v & 1) == 0 || s.getShort(14) == 0 || s.getInt(8) < 16 || v + s.getInt(8) > size) {
                        return null;
                    }
                    return new long[]{v & ~1L, s.getInt(8)};
                }
                i = get(hash + 8 + (buckets + (long) i) * 4, 4).getInt(0);
            }
            return null;
        }
    }
}

package com.gen5w.launcher.svc;

import android.os.SystemClock;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileReader;
import java.io.IOException;
import java.io.RandomAccessFile;

/**
 * Music over plain Bluetooth after a start of the car. The car's Bluetooth player asks for the name of the screen behind the front one when its turn comes
 * and falls when there is none (12-28, every three seconds, without sound): so it is when our home screen is all that was opened. With a phone that
 * brings CarPlay that is no harm, and it has to stay so: a player that lives takes the sound away from CarPlay ten seconds after it began (12-28).
 * So it is only helped when it is known that CarPlay does not come: the CarPlay app says so 40 seconds after the phone is there ("no CarPlay session"), or
 * the player has been falling for a minute and a half and nothing was heard of CarPlay.
 * The help: BTAudioApp.al() ("wide screen") is asked right before the place where it falls, for a rule about the search screen of the settings; there the
 * answer is taken as no (move-result v0 becomes const/4 v0, 0; one byte in the memory of the running player). When that does not fit or does not help, its
 * own screen is opened once and the home screen again, as the driver did by hand.
 * And the music: when it played over CarPlay before the car was switched off and the phone comes back over Bluetooth alone, the car stays without a source
 * and the phone paused (12-28). So the launcher is asked once to open the player for a moment (render.KmAgain), when nothing else plays.
 * From 2.9.68 (GitHub issue 1) there is one way only to open the player, that of the launcher, and it comes back only when the player is still in front;
 * looking for the place is quick for some seconds of each player and for a minute in all, then slow, then given up; what is late is not done any more.
 */
final class KmBta {
    private static final String APP = "com.daudio.av.app.btaudio.ui";
    private static final String NEXT = "com.android.settings.search.SearchActivity";
    private static final Rule RULE = new Rule();

    private KmBta() {
    }

    /** What the CarPlay app writes. */
    static void line(String s) {
        if (s.contains("nemIdle(): no CarPlay session")) {
            synchronized (RULE) {
                RULE.none(SystemClock.elapsedRealtime());
            }
        } else if (s.contains("onModeChanged() prev ")) {
            synchronized (RULE) {
                RULE.session();
            }
        }
    }

    static void start() {
        Thread t = new Thread("km-bta") {
            @Override
            public void run() {
                int pid = 0;
                int done = 0;
                int times = 0;
                while (true) {
                    try {
                        long now = SystemClock.elapsedRealtime();
                        int is;
                        synchronized (RULE) {
                            // it lives for three seconds: then at once
                            is = Math.max(0, KmProc.of(APP, RULE.none ? 100 : 1000));
                        }
                        if (pid == 0 || is != pid) {
                            int was = pid;
                            pid = is;
                            synchronized (RULE) {
                                RULE.process(now, was, pid);
                            }
                        }
                        int what;
                        synchronized (RULE) {
                            what = RULE.what(now, pid, done == pid);
                        }
                        if (what == Rule.HELP) {
                            String r = help(pid);
                            if (r != null) {
                                done = pid;
                                if (++times <= 8) {
                                    note(r.length() == 0 ? "helped " + pid : "not helped: " + r);
                                }
                                synchronized (RULE) {
                                    RULE.found();
                                }
                            }
                        } else if (what == Rule.PLAY) {
                            boolean open;
                            synchronized (RULE) {
                                open = RULE.opening;
                            }
                            String no = hinder();
                            int r = !open && !KmPlay.before() ? KmAsk.NO : no != null ? KmAsk.LATER : KmRoad.music(KmRoad.BLUETOOTH, until());
                            if (r == KmAsk.WAIT) {
                                tend();
                            } else if (no != null) {
                                KmRoad.noMusic(KmRoad.BLUETOOTH);
                            }
                            if (r == KmAsk.DONE || r == KmAsk.NO) {
                                note((open ? "its screen once" : "music asked for") + (r == KmAsk.DONE ? "" : !open && !KmPlay.before() ? ": no music before" : ": " + KmRoad.said()));
                                synchronized (RULE) {
                                    RULE.over(r == KmAsk.DONE);
                                }
                            } else {
                                String w = no != null ? no : r == KmAsk.LATER ? KmRoad.said() : r == KmAsk.NONE ? "the home screen is not in front" : waits;
                                if (!w.equals(waits)) {
                                    waits = w;
                                    note("waits: " + w);
                                }
                                boolean late;
                                synchronized (RULE) {
                                    late = !RULE.later(now);
                                }
                                if (late) {
                                    KmRoad.noMusic(KmRoad.BLUETOOTH);
                                    note("too late for it");
                                }
                            }
                        }
                        long rest;
                        boolean gave;
                        synchronized (RULE) {
                            rest = RULE.rest(now, pid, done == pid);
                            gave = done != pid && RULE.gaveUp(pid);
                        }
                        if (gave) {
                            // not helped, and known as that
                            note("given up: no program found in " + pid);
                            done = pid;
                        }
                        SystemClock.sleep(rest);
                    } catch (Throwable e) {
                        note("" + e);
                        SystemClock.sleep(5000L);
                    }
                }
            }
        };
        t.setDaemon(true);
        t.start();
    }

    private static long until() {
        synchronized (RULE) {
            return RULE.playUntil;
        }
    }

    private static Thread tends;

    /**
     * While the launcher is asked to open the player's screen, and until the home screen is back: four times a second whether that may still be. A screen is
     * not changed in a call, nor while reversing, nor when it is not known whether the car is (GitHub PR 4).
     */
    private static synchronized void tend() {
        if (tends != null) {
            return;
        }
        tends = new Thread("km-bta-may") {
            @Override
            public void run() {
                while (true) {
                    boolean asks;
                    boolean open;
                    synchronized (KmBta.class) {
                        String no = hinder();
                        if (no != null) {
                            KmRoad.noMusic(KmRoad.BLUETOOTH);
                        }
                        asks = no == null && KmRoad.musicStill(KmRoad.BLUETOOTH, until());
                        open = KmRoad.musicBack(no == null);
                        if (!asks && !open) {
                            tends = null;
                            return;
                        }
                    }
                    SystemClock.sleep(250L);
                }
            }
        };
        tends.setDaemon(true);
        tends.start();
    }

    private static String waits = "";
    private static GearLive.Getter reverse;

    /** Why the player may not be opened now, or null. What the car does not say counts as a reason. */
    private static synchronized String hinder() {
        if (KmFast.stands()) {
            return "CarPlay";
        }
        if (KmCall.calling()) {
            return "a call";
        }
        if (reverse == null) {
            reverse = new GearLive.Getter("com.hkmc.micom.pgs", "isReverseStatus");
        }
        Integer r = reverse.ask();
        return r == null ? "reverse not known" : r != 0 ? "reverse" : null;
    }

    /** The decisions alone. */
    static final class Rule {
        static final int NOTHING = 0;
        static final int HELP = 1;
        static final int PLAY = 3;
        /** After "no CarPlay" the car needs 11 seconds until its player may play (12-28). */
        private static final long SOON = 14000;
        private static final long LATE = 90000;
        private static final long FALLING = 90000;
        /** No CarPlay: said by its app, or nothing heard of it. */
        private boolean none;
        private boolean heard;
        private long fallsAt;
        private int falls;
        private long lastFall;
        private boolean opened;
        /** The player is to be opened because it falls, not for the music. */
        boolean opening;
        /** Quick looks: so long for one process, and in all while nothing is found. */
        private static final long QUICK = 4000;
        private static final long QUICK_ALL = 60000;
        private static final long LOOK = 20000;
        private static final int STEP = 150;
        private int looked;
        private long lookedFrom;
        private long nextLook;
        private int gave;
        private long spent;
        private int since;
        private long playAt;
        private long playUntil;
        private boolean asked;

        void none(long now) {
            none = true;
            since = 0;
            // only at the start of the car, once
            if (!asked && now < 240000) {
                playAt = now + SOON;
                playUntil = now + LATE;
            }
        }

        /** The home screen is not in front: a little later. False when that is too late. */
        boolean later(long now) {
            if (now + 1000 >= playUntil) {
                over(false);
                return false;
            }
            asked = opening && asked;
            playAt = now + 1000;
            return true;
        }

        /** The question is answered, or dropped. Its screen was there then: not once more. */
        void over(boolean done) {
            opened |= done;
            opening = false;
        }

        /** The place was there. */
        void found() {
            spent = 0;
        }

        private boolean quick(long now) {
            return spent < QUICK_ALL && now - lookedFrom < QUICK;
        }

        void session() {
            none = false;
            opening = false;
            playAt = 0;
            asked = true;
            heard = true;
        }

        void process(long now, int was, int is) {
            if (was == 0) {
                return;
            }
            // a fall now and then is not a row of them
            if (now - lastFall > 20000) {
                falls = 0;
                fallsAt = now;
            }
            lastFall = now;
            falls++;
            since++;
            if (!none && !heard && falls >= 3 && now - fallsAt > FALLING) {
                none(now);
            }
        }

        int what(long now, int pid, boolean done) {
            if (!none) {
                return NOTHING;
            }
            if (pid != 0 && !done && pid != gave) {
                if (pid != looked) {
                    looked = pid;
                    lookedFrom = nextLook = now;
                }
                if (now - lookedFrom >= LOOK) {
                    gave = pid;
                } else if (now >= nextLook && (quick(now) || playAt == 0 || now < playAt)) {
                    nextLook = now + (quick(now) ? STEP : 1000);
                    return HELP;
                }
            }
            if (playAt > 0 && now >= playUntil) {
                // nobody expects it any more
                playAt = 0;
                asked = true;
                opening = false;
            }
            if (playAt > 0 && now >= playAt) {
                playAt = 0;
                asked = true;
                return PLAY;
            }
            // it goes on falling all the same
            if (!opened && !opening && playAt == 0 && since >= 3 && falls >= 3 && now - lastFall < 10000) {
                opened = true;
                opening = true;
                playUntil = now + 30000;
                return PLAY;
            }
            return NOTHING;
        }

        boolean gaveUp(int pid) {
            return pid != 0 && gave == pid;
        }

        /** It lives for three seconds: often while it is to be helped, else seldom. */
        long rest(long now, int pid, boolean done) {
            if (none && !done && pid != gave && (pid != 0 ? quick(now) : spent < QUICK_ALL && now - lastFall < 15000)) {
                spent += STEP;
                return STEP;
            }
            return playAt > 0 || none && !done && pid != 0 && pid != gave || now - lastFall < 60000 ? 1000 : 3000;
        }
    }

    /** "" it is so, null its program is not there yet, else why not. */
    static String help(int pid) throws IOException {
        String no = null;
        for (long[] part : KmWifi.parts(pid, "BTAudio")) {
            RandomAccessFile m = new RandomAccessFile("/proc/" + pid + "/mem", "rw");
            try {
                byte[] b = KmWifi.read(m, part);
                int at = place(b, b.length);
                if (at == -1) {
                    // the package, not the program
                    continue;
                }
                if (at < 0) {
                    no = "another program (" + at + ")";
                    continue;
                }
                if (b[at] == 0x12) {
                    return "";
                }
                m.seek(part[0] + at);
                m.write(0x12);
                m.seek(part[0] + at);
                return m.read() == 0x12 ? "" : "not taken";
            } finally {
                m.close();
            }
        }
        return no;
    }

    /** Where the answer of al() is taken before the rule about the search screen. -1 no program, -2 not there, -3 more than once. */
    static int place(byte[] b, int n) {
        int d = -1;
        for (int i = 0; i + 112 < n && i <= 4096 && d < 0; i += 4) {
            if (b[i] == 'd' && b[i + 1] == 'e' && b[i + 2] == 'x' && b[i + 3] == '\n' && b[i + 4] == '0' && b[i + 5] == '3') {
                d = i;
            }
        }
        if (d < 0) {
            return -1;
        }
        int end = Math.min(n, d + four(b, d + 32));
        int count = four(b, d + 56);
        int table = d + four(b, d + 60);
        int want = -1;
        // the names stand in order
        for (int lo = 0, hi = count - 1; lo <= hi; ) {
            int k = lo + hi >>> 1;
            int o = table + 4 * k;
            if (o + 4 > end) {
                return -2;
            }
            int p = d + four(b, o);
            while (p >= 0 && p < end && b[p] < 0) {
                p++;
            }
            p++;
            int c = 0;
            for (int j = 0; c == 0; j++) {
                int x = p + j < end && p + j >= 0 ? b[p + j] & 255 : 0;
                int y = j < NEXT.length() ? NEXT.charAt(j) : 0;
                c = x - y;
                if (x == 0 && y == 0) {
                    break;
                }
            }
            if (c == 0) {
                want = k;
                break;
            }
            if (c < 0) {
                lo = k + 1;
            } else {
                hi = k - 1;
            }
        }
        if (want < 0 || want > 0xffff) {
            return -2;
        }
        int at = -2;
        // invoke-static {}, ?; move-result v0 (or ours); if-eqz v0, ?; const-string v0, the name
        for (int i = d + 112; i + 16 <= end; i += 2) {
            if (b[i] == 0x71 && b[i + 1] == 0 && b[i + 4] == 0 && b[i + 5] == 0 && (b[i + 6] == 0x0a || b[i + 6] == 0x12) && b[i + 7] == 0 && b[i + 8] == 0x38
                    && b[i + 9] == 0 && b[i + 12] == 0x1a && b[i + 13] == 0 && (b[i + 14] & 255 | (b[i + 15] & 255) << 8) == want) {
                if (at >= 0) {
                    return -3;
                }
                at = i + 6;
            }
        }
        return at;
    }

    private static int four(byte[] b, int o) {
        return o < 0 || o + 4 > b.length ? 0 : b[o] & 255 | (b[o + 1] & 255) << 8 | (b[o + 2] & 255) << 16 | (b[o + 3] & 255) << 24;
    }

    private static void note(String s) {
        System.err.println("[bta] " + SystemClock.elapsedRealtime() / 1000 + " s up: " + s);
    }
}

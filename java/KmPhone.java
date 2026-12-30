package com.gen5w.launcher.svc;

import android.content.Intent;
import android.net.LocalServerSocket;
import android.net.LocalSocket;
import android.os.IBinder;
import android.os.SystemClock;
import android.view.InputEvent;
import android.view.KeyEvent;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.lang.reflect.Method;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * An incoming CarPlay call as a small window over the screen that was there before. The moment it rings, the car keeps its screen the way it does
 * for the reversing camera (the CarPlay app borrows it from the phone and does not give it back), so the phone does not bring its call screen up.
 * When the phone was quicker, its screen has to be up whole first: only then keeping the screen makes the CarPlay app step back by itself. Sending
 * it away earlier makes that app and the phone pass the screen to and fro (the car's log of 12-26).
 * The buttons of the window send the steering wheel's own call and end keys.
 */
final class KmPhone {
    static final String SOCKET = "gen5w_launcher_call";
    private static final List<KmOut> CLIENTS = new CopyOnWriteArrayList<KmOut>();
    private static final Small SMALL = new Small();
    private static final GearLive.Getter REVERSE = new GearLive.Getter("com.hkmc.micom.pgs", "isReverseStatus");
    private static volatile boolean wanted;
    private static int phase;
    /** The screen is kept all the time, not only from the first ring on. */
    private static volatile boolean guarding;
    /** How long the CarPlay app may still have something to say when the call is over. */
    static final long AFTER = 5000;
    private static long quietTo;
    private static boolean hushing;
    private static Object input;
    private static Method inject;

    private KmPhone() {
    }

    static void start() {
        Thread t = new Thread("km-phone-server") {
            @Override
            public void run() {
                LocalServerSocket server;
                try {
                    server = new LocalServerSocket(SOCKET);
                } catch (Throwable e) {
                    System.err.println("[phone] socket: " + e);
                    return;
                }
                while (true) {
                    try {
                        final LocalSocket s = server.accept();
                        while (CLIENTS.size() >= 3) {
                            CLIENTS.remove(0).end();
                        }
                        final KmOut o = new KmOut(s, "km-phone-out");
                        CLIENTS.add(o);
                        Thread c = new Thread("km-phone-client") {
                            @Override
                            public void run() {
                                listen(s, o);
                            }
                        };
                        c.setDaemon(true);
                        c.start();
                    } catch (Throwable e) {
                        SystemClock.sleep(500L);
                    }
                }
            }
        };
        t.setDaemon(true);
        t.start();
    }

    private static void listen(LocalSocket s, KmOut o) {
        try {
            BufferedReader r = new BufferedReader(new InputStreamReader(s.getInputStream(), "UTF-8"), 256);
            for (String l; (l = r.readLine()) != null; ) {
                if (l.equals("on") || l.equals("guard") || l.equals("off")) {
                    guarding = l.equals("guard");
                    wanted = !l.equals("off");
                    note("small window: " + l);
                } else if (l.equals("take") || l.equals("drop")) {
                    if (SMALL.shown()) {
                        note(l);
                        key(l.equals("take") ? KeyEvent.KEYCODE_CALL : KeyEvent.KEYCODE_ENDCALL);
                    }
                } else if (l.equals("big")) {
                    // the app opens CarPlay itself, and that gives the phone its screen back
                    SMALL.large();
                }
            }
        } catch (Throwable e) {
            System.err.println("[phone] client: " + e);
        }
        CLIENTS.remove(o);
        if (CLIENTS.isEmpty()) {
            wanted = guarding = false;
        }
        o.close();
    }

    private static boolean on = true;

    /** 2 the phone has the car's sound, 1 it is there without it, 0 it is gone or the car is being switched off, -1 this line says nothing of it. */
    static int sound(String s) {
        int i = s.indexOf("cur mainAudio : ");
        if (i >= 0) {
            return !on ? -1 : s.startsWith("1", i + 16) ? 2 : 1;
        }
        // of the car's BluelightService, which writes little: 0 the car is on; 2, then 6, 7, 255 on the way to off; 5 was seen during a start
        i = s.indexOf("onPowerStatusChanged() accStatus = ");
        if (i >= 0) {
            String v = s.substring(i + 35).trim();
            if (v.equals("0")) {
                on = true;
            } else if (v.equals("2") || v.equals("6") || v.equals("7") || v.equals("255")) {
                on = false;
                return 0;
            }
            return -1;
        }
        return -1;
    }

    /** True when the call has to be looked at now. */
    static boolean line(String s) {
        if (s.contains("onModeChanged() prev ")) {
            GUARD.alive(SystemClock.elapsedRealtime());
            KmFast.session();
        }
        boolean look = SMALL.line(s);
        if (look && wanted && KmCall.clear && SMALL.early()) {
            // the phone takes the screen within half a second: before anything else
            hold();
        }
        return look;
    }

    /**
     * Keeps the car's screen before any call: with that there is no race with the phone at all. Only while CarPlay is connected and another screen is
     * in front; opening CarPlay by hand gives the phone its screen back (the CarPlay app does so itself), and so does any screen that comes up, for a
     * moment: hence again a little later. The CarPlay app does nothing when the screen is kept already.
     */
    static void guard(long now, KmCall.Top top) {
        if (GUARD.due(now, guarding && wanted && !SMALL.calling(), top) && !reversing()) {
            // told once for each screen: the log is short
            hold(GUARD.first());
        }
    }

    static final Guard GUARD = new Guard();

    static final class Guard {
        private static final long[] AFTER = {300, 900, 1800, 3500};
        /** Something else may have let go of it. */
        private static final long EVERY = 10000;
        /** The phone has said something about its session, so there is one. */
        private volatile long liveAt;
        private String at;
        private long since;
        private int done;
        private long last;
        private int sent;

        void alive(long now) {
            if (liveAt == 0) {
                liveAt = now;
            }
        }

        /** Whether the screen is kept now, as far as is known. */
        synchronized boolean on() {
            return at != null && sent > 0;
        }

        synchronized boolean due(long now, boolean wanted, KmCall.Top top) {
            if (!wanted && at != null && top != null && (top.id + top.name).equals(at)) {
                // a call: what was reached stays, the call's own rules go on from there
                return false;
            }
            // the first moments of a session are left alone
            if (liveAt == 0 || now - liveAt < 5000 || !wanted || top == null || top.pack.equals(KmCall.CARPLAY) || top.pack.equals(KmCall.HANDSFREE) || KmCall.Rule.camera(top)) {
                at = null;
                sent = 0;
                return false;
            }
            String key = top.id + top.name;
            if (!key.equals(at)) {
                at = key;
                since = now;
                done = 0;
                sent = 0;
            }
            boolean due = false;
            while (done < AFTER.length && now - since >= AFTER[done]) {
                done++;
                due = true;
            }
            if (due || done == AFTER.length && now - last >= EVERY) {
                last = now;
                sent++;
                return true;
            }
            return false;
        }

        synchronized boolean first() {
            return sent == 1;
        }

        /** What is known at the first ring. */
        synchronized String said(long now) {
            return on() ? "kept " + sent + " times, last " + (now - last) + " ms ago, this screen for " + (now - since) + " ms" : liveAt == 0 ? "not kept, no session seen" : "not kept";
        }

        /** Not all of the first ones are through: look again soon. */
        synchronized boolean hurry() {
            return at != null && done < AFTER.length;
        }
    }

    /** Whether the screen before may be brought back once more. */
    static boolean goesBack() {
        return wanted && SMALL.shown() && !SMALL.opened() && !reversing();
    }

    private static void note(String s) {
        System.out.println("[phone] " + new java.text.SimpleDateFormat("HH:mm:ss.SSS ", java.util.Locale.US).format(new java.util.Date()) + s);
    }

    static boolean hurry() {
        return SMALL.busy();
    }

    static boolean soon() {
        return GUARD.hurry();
    }

    private static boolean reversing() {
        Integer r = REVERSE.ask();
        return r != null && r == 1;
    }

    /**
     * Any of the car's own reasons to keep the screen would do; this one (a face being looked for by the driver's profile) touches nothing else, and
     * the CarPlay app drops it by itself as soon as another screen comes up. Only that app gets the word.
     */
    private static void hold() {
        hold(true);
    }

    private static void hold(boolean told) {
        long t = SystemClock.elapsedRealtime();
        boolean sent = MediaLogTail.sendBroadcast(new Intent("com.mobis.user_profile.intent.action.CHECK_RUN_FRS").setPackage(KmCall.CARPLAY)
                .addFlags(Intent.FLAG_RECEIVER_FOREGROUND));
        if (told || !sent) {
            note("screen kept: " + sent + ", " + (SystemClock.elapsedRealtime() - t) + " ms");
        }
    }

    /** After every look at the screen; before = what was in front when the call came, null when it was CarPlay itself. True when that has to come back now. */
    static boolean step(long now, KmCall.Top top, KmCall.Top before) {
        boolean car = top != null && top.pack.equals(KmCall.CARPLAY);
        String was = SMALL.told;
        boolean asked = SMALL.asking;
        boolean blocked = (before != null || asked) && (reversing() || top != null && KmCall.Rule.camera(top));
        SMALL.guarded = guarding && GUARD.on();
        int does = SMALL.step(now, car, before != null, wanted, blocked, top == null ? null : top.id + top.name);
        if (does == Small.HOLD) {
            hold();
        }
        if (SMALL.asking && !asked) {
            note("call, before it: " + (guarding ? GUARD.said(now) : "from the ring on only") + (SMALL.own ? ", own call" : ""));
            send("ask\n");
        }
        if (SMALL.phase != phase) {
            phase = SMALL.phase;
            note("step " + phase + (car ? ", CarPlay in front" : ""));
        }
        if (!was.equals(SMALL.told)) {
            quiet(3000L);
            send((SMALL.told.equals("talk") ? "talk|" + (now - SMALL.voiceAt) : SMALL.told) + "\n");
        }
        if (does == Small.FREE && !guarding) {
            note("screen given back");
            send("free\n");
        }
        if (SMALL.asking && !asked) {
            KmCaller.follow(new KmCaller.Told() {
                @Override
                public void name(String s, long at) {
                    if (SMALL.asking) {
                        send((at == 0 ? "name|" : "num|" + at + "|") + s + "\n");
                        quiet(1500L);
                    }
                }
            });
        } else if (asked && !SMALL.asking) {
            KmCaller.stop();
            // the note about the end of the call
            quiet(AFTER);
            send("over\n");
        }
        if (does == Small.BACK) {
            note("CarPlay did not step back, sent away");
        }
        return does == Small.BACK;
    }

    /**
     * The CarPlay app's own note about the call ("Apple CarPlay | name", a bar over the whole width) says what the small window says already. The app
     * puts it up anew at every change of the call, so it is taken away as soon as the log tells of it, and for a while around every change.
     */
    static void quiet(long ms) {
        synchronized (CLIENTS) {
            quietTo = Math.max(quietTo, SystemClock.elapsedRealtime() + ms);
            if (hushing) {
                return;
            }
            hushing = true;
        }
        Thread t = new Thread("km-phone-quiet") {
            @Override
            public void run() {
                try {
                    IBinder b = (IBinder) Class.forName("android.os.ServiceManager").getMethod("getService", String.class).invoke(null, "notification");
                    Object n = Class.forName("android.app.INotificationManager$Stub").getMethod("asInterface", IBinder.class).invoke(null, b);
                    java.lang.reflect.Method m = Class.forName("android.app.INotificationManager").getMethod("cancelNotificationWithTag", String.class, String.class,
                            Integer.TYPE, Integer.TYPE);
                    while (true) {
                        synchronized (CLIENTS) {
                            if (SystemClock.elapsedRealtime() >= quietTo) {
                                break;
                            }
                        }
                        // without the small window the car's note is all that there is
                        if (SMALL.covers(SystemClock.elapsedRealtime())) {
                            long t = System.nanoTime();
                            m.invoke(n, KmCall.CARPLAY, "carplayphone_osd", 0x3eb, 0);
                            KmTally.add("note away", t);
                        }
                        SystemClock.sleep(50L);
                    }
                } catch (Throwable e) {
                    System.err.println("[phone] quiet: " + e);
                }
                synchronized (CLIENTS) {
                    hushing = false;
                }
            }
        };
        t.setDaemon(true);
        t.start();
    }

    private static void send(String s) {
        for (KmOut o : CLIENTS) {
            if (!o.say(s)) {
                CLIENTS.remove(o);
            }
        }
    }

    private static void key(int code) throws Exception {
        if (input == null) {
            Class<?> k = Class.forName("android.hardware.input.InputManager");
            inject = k.getMethod("injectInputEvent", InputEvent.class, Integer.TYPE);
            input = k.getMethod("getInstance").invoke(null);
        }
        long t = SystemClock.uptimeMillis();
        inject.invoke(input, new KeyEvent(t, t, KeyEvent.ACTION_DOWN, code, 0, 0, -1, 0, 0, 0x101), 0);
        SystemClock.sleep(140L);
        inject.invoke(input, new KeyEvent(t, SystemClock.uptimeMillis(), KeyEvent.ACTION_UP, code, 0, 0, -1, 0, 0, 0x101), 0);
    }

    /** The decision alone, without Android. */
    static final class Small {
        private static final Pattern CALL = Pattern.compile("onModeChanged\\(\\) prev phoneCall : \\d cur phoneCall : (\\d)");
        private static final Pattern VOICE = Pattern.compile("onModeChanged\\(\\) prev pre_speech : \\d cur speech : (\\d)");
        private static final Pattern OWNER = Pattern.compile("onModeChanged\\(\\) prev screen : \\d cur screen : (\\d)");
        /** CarPlay that comes up this soon was not opened by the driver; later the CarPlay app has to say that it came by itself. */
        private static final long SOON = 4000;
        private static final long SAID = 3000;
        /** CarPlay is up whole: its picture is set and the phone has the screen, both for so long. */
        private static final long WHOLE = 300;
        /** Should the log not say so. */
        private static final long SURELY = 2500;
        /** The CarPlay app steps back within this time when the screen is kept. */
        private static final long STEPS = 1800;
        /** The CarPlay app lets go of the screen when another one comes up, a little after it is seen. */
        private static final long AGAIN = 600;
        private static final int TRIES = 3;
        static final int NOTHING = 0;
        /** Keep the screen from the phone. */
        static final int HOLD = 1;
        /** Bring the screen before back. */
        static final int BACK = 2;
        /** The call is over: the phone may have the screen again. */
        static final int FREE = 3;
        private static final int NONE = 0;
        private static final int NEW = 1;
        private static final int IN = 2;
        private static final int MOVING = 3;
        private static final int OUT = 4;
        private boolean calling;
        private boolean voice;
        private boolean spoke;
        private int phase = NONE;
        private long bornAt;
        private long at;
        private boolean over = true;
        private long voiceAt;
        /** The screen that was in front when the car's was last kept; null when the phone may have it. */
        private String kept;
        private boolean large;
        /** The screen was kept before the call: a call that the driver makes shows up small as well. */
        boolean guarded;
        private boolean own;
        /** When the small window was last up in this call. */
        private long coveredAt;
        private boolean early;
        private int tries;
        /** When the screen was kept while CarPlay was in front; 0: not yet. */
        private long askedAt;
        private long againAt;
        /** News from the log that the next step dates: the phone has the screen or not, the picture is set, CarPlay starts by itself. */
        private boolean phone;
        private boolean moved;
        private boolean set;
        private boolean self;
        private long phoneAt;
        private long setAt;
        private long selfAt;
        volatile boolean asking;
        String told = "end";

        /** True when it is worth looking at once. */
        synchronized boolean line(String s) {
            if (s.contains("cur screen : ")) {
                Matcher o = OWNER.matcher(s);
                if (o.find() && phone != o.group(1).equals("1")) {
                    phone = !phone;
                    moved = true;
                    return calling;
                }
                return false;
            }
            if (s.contains("setDisplay surfaceHolder")) {
                set = true;
                return calling;
            }
            if (s.contains("start DipoActivity")) {
                self = true;
                return calling;
            }
            Matcher m = CALL.matcher(s);
            if (m.find()) {
                boolean now = m.group(1).equals("1");
                boolean turned = now != calling;
                if (turned) {
                    spoke = false;
                }
                calling = now;
                return turned;
            }
            m = VOICE.matcher(s);
            if (m.find()) {
                boolean now = m.group(1).equals("1");
                boolean turned = now != voice || calling && !spoke;
                voice = now;
                spoke = true;
                return turned && calling;
            }
            return false;
        }

        synchronized boolean shown() {
            return !told.equals("end");
        }

        private String said() {
            return own ? "dial" : voice ? "talk" : "ring";
        }

        /** The small window is up, or was until the call ended just now. */
        synchronized boolean covers(long now) {
            return shown() || !calling && coveredAt != 0 && now - coveredAt < AFTER;
        }

        synchronized boolean busy() {
            return phase == NEW || phase == MOVING || phase == IN && (at != 0 || againAt != 0);
        }

        /** True once, at the very start of a call that comes in. */
        synchronized boolean early() {
            if (!calling || !spoke || voice || early || phase != NONE || !over) {
                return false;
            }
            early = true;
            return true;
        }

        synchronized boolean calling() {
            return calling;
        }

        synchronized boolean opened() {
            return large;
        }

        synchronized void large() {
            large = true;
        }

        private int leave() {
            phase = NONE;
            asking = false;
            told = "end";
            boolean free = kept != null || early || askedAt != 0;
            kept = null;
            early = false;
            againAt = askedAt = 0;
            return free ? FREE : NOTHING;
        }

        /** car: CarPlay is in front; before: another screen was when the call came; blocked: the reversing camera has the screen; top: what is in front. */
        synchronized int step(long now, boolean car, boolean before, boolean wanted, boolean blocked, String top) {
            if (moved) {
                phoneAt = now;
            }
            if (set) {
                setAt = now;
            }
            if (self) {
                selfAt = now;
            }
            moved = set = self = false;
            if (shown()) {
                coveredAt = now;
            }
            if (!calling || !voice) {
                voiceAt = 0;
            } else if (voiceAt == 0) {
                voiceAt = now;
            }
            if (!calling) {
                over = true;
                return leave();
            }
            if (over) {
                over = false;
                bornAt = now;
                at = askedAt = againAt = 0;
                tries = 0;
                coveredAt = 0;
                large = false;
                phase = before && wanted ? NEW : NONE;
            }
            if (phase == NONE || !wanted) {
                return leave();
            }
            if (phase == NEW) {
                // a call that the driver makes has a voice from the start
                own = spoke && voice;
                if (own && !guarded || !spoke && now - bornAt > 1500) {
                    return leave();
                }
                if (!spoke) {
                    return NOTHING;
                }
                phase = IN;
                asking = true;
                kept = top == null ? "" : top;
                told = blocked ? "end" : said();
                return HOLD;
            }
            if (car) {
                // whoever brought it up, the CarPlay app has given the phone the screen
                kept = null;
                early = false;
                againAt = 0;
            }
            if (phase == IN && car) {
                if (at == 0) {
                    at = now;
                    askedAt = 0;
                }
                boolean mine = at - bornAt <= SOON || selfAt != 0 && Math.abs(at - selfAt) < SAID;
                if (large || !mine && now - at >= 400) {
                    phase = OUT;
                } else if (blocked || !mine) {
                    // nothing is moved while the camera has the screen
                } else if (askedAt == 0) {
                    boolean whole = phone && now - phoneAt >= WHOLE && setAt >= at - 600 && now - setAt >= WHOLE;
                    if (whole || now - at >= SURELY) {
                        if (tries++ >= TRIES) {
                            phase = OUT;
                        } else {
                            askedAt = now;
                            told = said();
                            return HOLD;
                        }
                    }
                } else if (now - askedAt >= STEPS) {
                    askedAt = 0;
                    if (before) {
                        phase = MOVING;
                        at = now;
                        told = said();
                        return BACK;
                    }
                    phase = OUT;
                }
            } else if (phase == IN) {
                at = askedAt = 0;
            } else if (phase == MOVING) {
                if (!car) {
                    phase = IN;
                    at = 0;
                } else if (now - at > 2000) {
                    phase = OUT;
                }
            } else if (phase == OUT && !car) {
                phase = IN;
                at = 0;
                large = false;
            }
            // nothing may lie over the camera
            told = blocked || phase == OUT ? "end" : said();
            if (phase == IN && !car && top != null && !blocked && !top.equals(kept)) {
                // another screen came up, and with it the phone's right to this one: now, and once more when the CarPlay app has seen it too
                kept = top;
                againAt = now + AGAIN;
                return HOLD;
            }
            if (phase == IN && !car && !blocked && againAt != 0 && now >= againAt) {
                againAt = 0;
                return HOLD;
            }
            return NOTHING;
        }
    }
}

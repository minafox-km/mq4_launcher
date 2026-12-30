package com.gen5w.launcher.svc;

import android.content.ComponentName;
import android.os.IBinder;
import android.os.SystemClock;
import java.lang.reflect.Method;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** After a call, brings back the screen that was in front before it (the car itself shows whatever lies under the call screen). */
final class KmCall {
    static final String CARPLAY = "com.daudio.app.dipo";
    static final String HANDSFREE = "com.android.incallui";
    private static final Pattern CAR = Pattern.compile("onModeChanged\\(\\) prev phoneCall : (\\d) cur phoneCall : (\\d)");
    private static final Pattern BT = Pattern.compile("InCallPresenter - (?:Phone switching state: \\w+ -> |Notify \\S+ of state )(\\w+)");
    private static final Object LOCK = new Object();
    private static final Rule RULE = new Rule();
    private static Object am;
    private static Method getTasks;
    private static Method move;
    private static boolean news;
    /** Neither CarPlay nor the hands-free screen was in front at the last look. */
    static volatile boolean clear;
    private static Top home;
    private static long homeAt;
    private static Thread thread;

    private KmCall() {
    }

    static synchronized void start() {
        if (thread == null) {
            MediaLogTail.ensureStarted();
            KmPhone.start();
            thread = new Thread("km-call") {
                @Override
                public void run() {
                    while (true) {
                        try {
                            long wait = look();
                            synchronized (LOCK) {
                                if (!news) {
                                    LOCK.wait(wait);
                                }
                                news = false;
                            }
                        } catch (InterruptedException e) {
                            return;
                        } catch (Throwable t) {
                            System.err.println("[call] " + t);
                            am = null;
                            SystemClock.sleep(5000L);
                        }
                    }
                }
            };
            thread.setDaemon(true);
            thread.start();
        }
    }

    /** A log line from CarPlay or the hands-free screen; true when it was one of ours. */
    static boolean line(String s) {
        KmBta.line(s);
        if (s.startsWith("I/CarPlay_")) {
            // read for the line above alone (12-28); the rest here was made without these
            return true;
        }
        if (KmScene.line(s)) {
            return true;
        }
        if (s.contains("cur mainAudio : ") || s.contains("onPowerStatusChanged() accStatus = ")) {
            int n = KmPhone.sound(s);
            if (n >= 0) {
                KmPlay.sound(n);
            }
            if (n == 2) {
                KmFast.music();
            }
            return true;
        }
        if (s.contains("cur screen : ") || s.contains("setDisplay surfaceHolder") || s.contains("start DipoActivity")) {
            if (KmPhone.line(s)) {
                wake();
            }
            return true;
        }
        if (s.contains("cur speech : ")) {
            if (KmPhone.line(s)) {
                wake();
            }
            return true;
        }
        if (!s.contains("phoneCall : ") && !s.contains("InCallPresenter - ")) {
            return false;
        }
        KmPhone.line(s);
        if (RULE.line(s)) {
            if (RULE.calling()) {
                KmRoad.hush();
            }
            wake();
        }
        return true;
    }

    private static void wake() {
        synchronized (LOCK) {
            news = true;
            LOCK.notifyAll();
        }
    }

    static long look() throws Exception {
        KmPlay.step();
        Top back;
        Top small;
        long wait;
        synchronized (RULE) {
            long now = SystemClock.elapsedRealtime();
            Top top = top();
            clear = top != null && !top.pack.equals(CARPLAY) && !top.pack.equals(HANDSFREE);
            back = RULE.step(now, top);
            small = back == null && KmPhone.step(now, top, RULE.on ? RULE.before : null) ? RULE.before : null;
            KmPhone.guard(now, top);
            wait = KmPhone.hurry() ? 100L : KmPhone.soon() ? 200L : RULE.busy() ? 250L : 1000L;
        }
        if (back != null) {
            System.out.println("[call] over, back to " + back.pack);
            bring(back);
        } else if (small != null) {
            System.out.println("[call] small, back to " + small.pack);
            front(small);
            home = small.pack.equals(PreferredHomeHelper.CUSTOM_HOME.getPackageName()) ? small : null;
            homeAt = SystemClock.elapsedRealtime();
        } else if (home != null && SystemClock.elapsedRealtime() - homeAt > 500) {
            Top t = top();
            if (t != null && t.pack.equals(CARPLAY) && KmPhone.goesBack()) {
                new PreferredHomeHelper().bringHomeToFront(PreferredHomeHelper.CUSTOM_HOME);
            }
            home = null;
        }
        return wait;
    }

    private static void bring(Top t) throws Exception {
        front(t);
        SystemClock.sleep(500L);
        Top now = top();
        if ((now == null || !t.pack.equals(now.pack)) && PreferredHomeHelper.CUSTOM_HOME.getPackageName().equals(t.pack)) {
            new PreferredHomeHelper().bringHomeToFront(PreferredHomeHelper.CUSTOM_HOME);
        }
    }

    static void front(Top t) {
        try {
            Class<?>[] kinds = move.getParameterTypes();
            Object[] with = new Object[kinds.length];
            for (int i = 0; i < kinds.length; i++) {
                with[i] = kinds[i] == Integer.TYPE ? (Object) Integer.valueOf(i == 0 ? t.id : 0) : null;
            }
            move.invoke(am, with);
        } catch (Throwable e) {
            System.err.println("[call] move: " + e);
        }
    }

    /** A call, or one that rings, as the log and the last look say. */
    static boolean calling() {
        return RULE.calling();
    }

    /** What was in front at the last look. */
    static volatile String front = "";

    private static Top top() throws Exception {
        long t = System.nanoTime();
        try {
            Top is = look1();
            front = is == null ? "" : is.pack;
            return is;
        } finally {
            KmTally.add("getTasks", t);
        }
    }

    private static Top look1() throws Exception {
        if (am == null) {
            Object found = Class.forName("android.app.ActivityManagerNative").getMethod("getDefault").invoke(null);
            for (Method m : Class.forName("android.app.IActivityManager").getMethods()) {
                if ("getTasks".equals(m.getName())) {
                    getTasks = m;
                } else if ("moveTaskToFront".equals(m.getName())) {
                    move = m;
                }
            }
            if (found == null || getTasks == null || !((IBinder) found.getClass().getMethod("asBinder").invoke(found)).pingBinder()) {
                return null;
            }
            am = found;
        }
        Class<?>[] kinds = getTasks.getParameterTypes();
        Object[] with = new Object[kinds.length];
        for (int i = 0; i < kinds.length; i++) {
            with[i] = kinds[i] == Integer.TYPE ? (Object) Integer.valueOf(i == 0 ? 1 : 0) : kinds[i] == Boolean.TYPE ? (Object) Boolean.FALSE : null;
        }
        List<?> list = (List<?>) getTasks.invoke(am, with);
        if (list == null || list.isEmpty()) {
            return null;
        }
        Object task = list.get(0);
        ComponentName c = (ComponentName) task.getClass().getField("topActivity").get(task);
        return c == null ? null : new Top(task.getClass().getField("id").getInt(task), c.getPackageName(), c.getClassName());
    }

    static final class Top {
        final int id;
        final String name;
        final String pack;

        Top(int id, String pack, String name) {
            this.id = id;
            this.pack = pack;
            this.name = name;
        }
    }

    /** The decision alone, without Android. */
    static final class Rule {
        private static final long LEFT = 2500;
        private static final long LATE = 4000;
        private Top before;
        private boolean bt;
        private boolean car;
        private long endAt;
        private Top last;
        private long lastAt;
        private boolean on;
        private long seenAt;
        private boolean shown;

        synchronized boolean line(String s) {
            Matcher m = CAR.matcher(s);
            if (m.find()) {
                boolean now = m.group(2).equals("1");
                boolean turned = now != car;
                car = now;
                return turned;
            }
            m = BT.matcher(s);
            if (m.find()) {
                boolean now = !m.group(1).equals("NO_CALLS");
                boolean turned = now != bt;
                bt = now;
                return turned;
            }
            return false;
        }

        synchronized boolean calling() {
            return on || car || bt;
        }

        synchronized boolean busy() {
            return on;
        }

        private boolean call(Top t) {
            return t.pack.equals(HANDSFREE) || t.pack.equals(CARPLAY);
        }

        /** The task to bring back now, or null. */
        synchronized Top step(long now, Top top) {
            boolean calling = car || bt;
            if (top == null) {
                return null;
            }
            if (!on) {
                if (!calling) {
                    last = top;
                    lastAt = now;
                    return null;
                }
                on = true;
                shown = false;
                endAt = 0;
                before = !call(top) ? top : last != null && !call(last) && now - lastAt < 1600 ? last : null;
            }
            if (call(top)) {
                shown = true;
                seenAt = now;
            } else if (calling && before != null && top.id != before.id && (!shown || now - seenAt > LEFT)) {
                before = null;
            }
            if (calling) {
                endAt = 0;
                return null;
            }
            if (endAt == 0) {
                endAt = now;
            }
            if (call(top) && before != null && now - endAt < LATE) {
                return null;
            }
            Top back = before;
            on = false;
            before = null;
            last = top;
            lastAt = now;
            return back == null || !shown || call(top) || top.id == back.id || top.pack.equals(back.pack) || now - seenAt > LEFT + 500 || camera(top) ? null : back;
        }

        static boolean camera(Top t) {
            String s = (t.pack + " " + t.name).toLowerCase(java.util.Locale.US);
            return s.contains("camera") || s.contains("avm") || s.contains("rvm") || s.contains("svm") || s.contains("parking");
        }
    }
}

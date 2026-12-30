package com.gen5w.launcher.svc;

import android.bluetooth.BluetoothAdapter;
import android.content.ComponentName;
import android.content.Intent;
import android.os.Binder;
import android.os.Bundle;
import android.os.IBinder;
import android.os.Looper;
import android.os.SystemClock;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.lang.reflect.Method;
import java.util.Locale;

/**
 * Wireless CarPlay begins when the car's Bluetooth has reached the phone. In the car's logs of 12-13 and 12-18 that came late for two reasons: switching
 * Bluetooth on fails the first time in most starts (its parts do not come up within five seconds while everything starts at once), and it is tried again
 * only when the car's list of start messages has got that far, some 25 seconds later; the car's own connection manager waits for the same list.
 * So: when Bluetooth is off again after the first attempt, ask for it at once, and start that manager as soon as Bluetooth is on. Both are what the car
 * does itself a little later, and both do nothing the second time. Only after a start of the car, never when Bluetooth is switched off in its settings.
 * From 2.9.42 also the CarPlay app itself: it is the 66th of 79 on that list, so it stood ready only 70 to 90 seconds after the start, with the phone
 * waiting since second 48 (12-11, 12-18, 12-28). From there it needs some ten seconds to the picture. It is started as the car does it, once the car's settings
 * app, which it asks for the driver's profile, has been there for some seconds. When it goes down after that, it is left to the car from then on.
 */
final class KmFast {
    private static final String BT = "com.android.bluetooth";
    private static final String MANAGER = "com.broadcom.bt.service.btcmservice.HfDeviceBTCMService";
    private static final File OFF = new File("/data/data/com.gen5w.launcher/files/km_fast_off");
    private static final File ON = new File("/data/data/com.gen5w.launcher/files/km_fast_on");
    private static final String CARPLAY = "com.daudio.app.dipo";
    private static final String PROFILE = "com.android.vehiclesettings";
    private static final File FAILED2 = new File("/data/local/tmp/km-fast-carplay.failed");
    private static final File FAILED = new File("/data/local/tmp/km-fast2.failed");
    /** For the start scripts of the side launcher and the OBD app: Bluetooth is on; the phone is there. */
    static final String PROP_ON = "sys.km.bt_on";
    static final String PROP_PHONE = "sys.km.bt_phone";
    private static volatile boolean session;
    private static volatile boolean music;
    private static Object am;

    private KmFast() {
    }

    static void start() {
        final long up = SystemClock.elapsedRealtime();
        Thread t = new Thread("km-fast") {
            @Override
            public void run() {
                try {
                    if (up < 90000) {
                        watch();
                    }
                } catch (Throwable e) {
                    System.err.println("[bt] " + e);
                }
                prop(PROP_ON);
                prop(PROP_PHONE);
            }
        };
        t.setDaemon(true);
        t.start();
    }

    private static void watch() {
        boolean act = !OFF.exists() && failures() < 2;
        Rule r = new Rule(act);
        note("watching, " + (act ? "helps" : OFF.exists() ? "switched off" : "rests after two failures"));
        if (!act) {
            prop(PROP_ON);
            prop(PROP_PHONE);
        }
        Radio a = new Radio();
        boolean held = act;
        int last = -2;
        boolean allowed = false;
        long phoneAt = 0;
        long lookedAt = 0;
        boolean free = false;
        boolean soon = act && (!FAILED2.exists() || ON.lastModified() > FAILED2.lastModified());
        long knownAt = SystemClock.elapsedRealtime();
        while (true) {
            long now = SystemClock.elapsedRealtime();
            int state = a.state();
            if (state != last) {
                note("state " + state + a.how());
                last = state;
            }
            int d = r.step(now, state, state < 0 ? -1 : state != 10 || r.onAt > 0 ? 0 : age(now));
            if (d == Rule.ENABLE) {
                if (!allowed) {
                    int kept = kept();
                    allowed = kept > 0 || kept < 0 && r.began;
                    if (!allowed) {
                        note("not wanted by the car's settings: " + kept);
                        r.act = false;
                    }
                }
                if (allowed) {
                    try {
                        note("switch on again: " + a.enable());
                    } catch (Throwable e) {
                        note("switch on: " + why(e));
                    }
                }
            } else if (d == Rule.MANAGER) {
                note("manager: " + manager());
            }
            if (state >= 0) {
                knownAt = now;
            } else if (held && now - knownAt > 8000) {
                // nothing to wait for
                note("nobody tells the state");
                held = false;
                prop(PROP_ON);
                prop(PROP_PHONE);
            }
            if (held && (r.onAt > 0 || r.over(now))) {
                held = false;
                prop(PROP_ON);
            }
            if (r.onAt > 0 && phoneAt == 0) {
                if (session || a.phone()) {
                    phoneAt = now;
                    note(session ? "phone: CarPlay" : "phone connected");
                } else if (now - r.onAt > 25000) {
                    phoneAt = now;
                    r.nobody = true;
                }
            }
            // the OBD adapter waits until CarPlay stands: both over the same Bluetooth at once are slower (its start script waits until second 75 at most)
            if (!free && phoneAt > 0 && (session || r.nobody || now - phoneAt > 25000)) {
                free = true;
                prop(PROP_PHONE);
            }
            if (act && r.onAt > 0) {
                String w = KmWifi.step();
                if (w != null) {
                    note("car's Wi-Fi: " + w);
                }
            }
            if (soon && r.onAt > 0 && now - lookedAt >= 1000) {
                lookedAt = now;
                if (ready(now, age(PROFILE, now))) {
                    soon = false;
                    carplay();
                }
            }
            if (r.over(now) && (free || r.onAt == 0) && !(soon && r.onAt > 0)) {
                break;
            }
            SystemClock.sleep(r.onAt > 0 ? 500L : 250L);
        }
        if (r.asked > 0) {
            failed(r.onAt > 0 ? 0 : failures() + 1);
        }
    }

    /**
     * The car's Bluetooth switch. Its BluetoothAdapter never came in this service on 12-28 (no reason was written down), while the OBD reader has it:
     * that one has a main looper, so there is one here now, and without the adapter the Bluetooth manager itself is asked.
     */
    static final class Radio {
        private BluetoothAdapter adapter;
        private Object raw;
        private boolean looper;
        private String told = "";

        private void say(String s) {
            if (!s.equals(told)) {
                told = s;
                note(s);
            }
        }

        private Object manager() throws Exception {
            if (raw == null) {
                Object b = Class.forName("android.os.ServiceManager").getMethod("getService", String.class).invoke(null, "bluetooth_manager");
                if (b != null) {
                    raw = Class.forName("android.bluetooth.IBluetoothManager$Stub").getMethod("asInterface", IBinder.class).invoke(null, b);
                }
            }
            return raw;
        }

        /** 10 off, 11 being switched on, 12 on, -1 not known. */
        int state() {
            if (!looper) {
                looper = true;
                try {
                    Looper.prepareMainLooper();
                } catch (Throwable e) {
                    say("looper: " + e);
                    if (Looper.myLooper() == null) {
                        Looper.prepare();
                    }
                }
            }
            try {
                if (adapter == null) {
                    adapter = BluetoothAdapter.getDefaultAdapter();
                }
                if (adapter != null) {
                    int s = adapter.getState();
                    return s < 10 ? -1 : s;
                }
                say("no adapter");
            } catch (Throwable e) {
                adapter = null;
                say("adapter: " + why(e));
            }
            try {
                Object m = manager();
                return m == null ? -1 : (Boolean) find(Class.forName("android.bluetooth.IBluetoothManager"), "isEnabled", 0).invoke(m) ? 12 : 10;
            } catch (Throwable e) {
                say("manager: " + why(e));
                return -1;
            }
        }

        String how() {
            return adapter == null ? " (manager)" : "";
        }

        boolean enable() throws Exception {
            if (adapter != null) {
                return adapter.enable();
            }
            return (Boolean) find(Class.forName("android.bluetooth.IBluetoothManager"), "enable", 0).invoke(manager());
        }

        boolean phone() {
            try {
                return adapter != null && (Integer) BluetoothAdapter.class.getMethod("getConnectionState").invoke(adapter) == 2;
            } catch (Throwable e) {
                return false;
            }
        }
    }

    /** What really went wrong, and where. */
    static String why(Throwable e) {
        while (e.getCause() != null) {
            e = e.getCause();
        }
        StackTraceElement[] t = e.getStackTrace();
        return e + (t.length > 0 ? " at " + t[0] : "") + (t.length > 1 ? " < " + t[1] : "");
    }

    static boolean stands() {
        return session;
    }

    /** The CarPlay app has said something about its session: for the log, and the phone is there for sure. */
    static void session() {
        if (!session) {
            session = true;
            if (SystemClock.elapsedRealtime() < 300000) {
                note("CarPlay session");
            }
        }
    }

    /** The phone has the car's sound: music plays over CarPlay. Only for the log, the first time. */
    static void music() {
        if (!music) {
            music = true;
            if (SystemClock.elapsedRealtime() < 600000) {
                note("CarPlay music");
            }
        }
    }

    /** The decision alone, without Android. */
    static final class Rule {
        static final int ENABLE = 1;
        static final int MANAGER = 2;
        /** The car's first attempt begins two seconds after the start of its Bluetooth app and ends five seconds later. */
        private static final long FIRST = 7500;
        private static final long SETTLE = 1500;
        private static final long TOTAL = 60000;
        boolean act;
        /** It was being switched on, so the car wants it on. */
        boolean began;
        int asked;
        long onAt;
        private long begun = -1;
        private long offAt = -1;
        private boolean told;
        boolean nobody;

        Rule(boolean act) {
            this.act = act;
        }

        boolean over(long now) {
            return onAt > 0 || begun >= 0 && now - begun > TOTAL;
        }

        /** age: of the car's Bluetooth app, -1 when it is not there. */
        int step(long now, int state, long age) {
            if (begun < 0) {
                begun = now;
            }
            if (state == 11 || state == 12) {
                began = true;
            }
            if (state == 12) {
                if (onAt == 0) {
                    onAt = now;
                }
                if (act && !told) {
                    told = true;
                    return MANAGER;
                }
                return 0;
            }
            // without its app, or without a word from it, nothing is known
            if (state < 0 || state == 11 || state == 13 || age < 0) {
                offAt = -1;
                return 0;
            }
            if (offAt < 0) {
                offAt = !began && age >= FIRST + SETTLE ? now - SETTLE : now;
            }
            if (!act || onAt > 0 || asked >= 3 || now - offAt < SETTLE || !began && age < FIRST) {
                return 0;
            }
            asked++;
            // in the manager's words it is only off until it is on: time enough for one attempt
            offAt = now + 6500;
            return ENABLE;
        }
    }

    private static void note(String s) {
        System.err.println(String.format(Locale.US, "[bt] %.1f s up: %s", SystemClock.elapsedRealtime() / 1000f, s));
    }

    private static long age(long now) {
        return age(BT, now);
    }

    /** Milliseconds since an app of the car was started, -1 when it is not there. */
    private static long age(String app, long now) {
        int p = pid(app);
        return p < 0 ? -1 : Math.max(0, now - started(new File("/proc/" + p + "/stat")));
    }

    static int pid(String app) {
        return KmProc.of(app);
    }

    /** The start of a process in milliseconds after the start of the system: the 22nd field, in hundredths of a second. */
    static long started(File stat) {
        FileInputStream in = null;
        try {
            in = new FileInputStream(stat);
            byte[] b = new byte[512];
            int n = in.read(b);
            String s = new String(b, 0, n, "US-ASCII");
            return Long.parseLong(s.substring(s.lastIndexOf(')') + 2).split(" ")[19]) * 10;
        } catch (Throwable e) {
            return 0;
        } finally {
            close(in);
        }
    }

    /** The first line of a file, of 512 characters at most. */
    static String line(File f) {
        FileInputStream in = null;
        try {
            in = new FileInputStream(f);
            byte[] b = new byte[512];
            int n = in.read(b);
            String s = n <= 0 ? "" : new String(b, 0, n, "US-ASCII");
            int i = s.indexOf('\n');
            return i < 0 ? s : s.substring(0, i);
        } catch (Throwable e) {
            return "";
        } finally {
            close(in);
        }
    }

    /** The first word of a file. */
    static String first(File f) {
        FileInputStream in = null;
        try {
            in = new FileInputStream(f);
            byte[] b = new byte[64];
            int n = in.read(b);
            int k = 0;
            while (k < n && b[k] > ' ') {
                k++;
            }
            return new String(b, 0, k, "US-ASCII");
        } catch (Throwable e) {
            return "";
        } finally {
            close(in);
        }
    }

    private static void close(FileInputStream in) {
        try {
            if (in != null) {
                in.close();
            }
        } catch (Throwable e) {
            // nothing to do
        }
    }

    private static Object am() throws Exception {
        if (am == null) {
            am = Class.forName("android.app.ActivityManagerNative").getMethod("getDefault").invoke(null);
        }
        return am;
    }

    static Method find(Class<?> c, String name, int count) throws Exception {
        for (Method m : c.getMethods()) {
            if (m.getName().equals(name) && m.getParameterTypes().length == count) {
                m.setAccessible(true);
                return m;
            }
        }
        throw new NoSuchMethodException(name);
    }

    /** The car's own setting: 1 on, 0 off, -1 not told. */
    static int kept() {
        IBinder token = new Binder();
        try {
            Class<?> c = Class.forName("android.app.IActivityManager");
            Object held = find(c, "getContentProviderExternal", 3).invoke(am(), "settings", 0, token);
            try {
                Object p = held.getClass().getField("provider").get(held);
                Bundle b = (Bundle) find(Class.forName("android.content.IContentProvider"), "call", 4).invoke(p, null, "GET_global", "bluetooth_on", null);
                String v = b == null ? null : b.getString("value");
                return v == null ? -1 : v.equals("0") ? 0 : 1;
            } finally {
                find(c, "removeContentProviderExternal", 2).invoke(am(), "settings", token);
            }
        } catch (Throwable e) {
            System.err.println("[bt] setting: " + e);
            return -1;
        }
    }

    /** Whether the CarPlay app can come: the settings app is there for four seconds, or nothing is known of it at the time it would be. */
    static boolean ready(long now, long profile) {
        return profile >= 4000 || now >= 55000;
    }

    private static void carplay() {
        final int was = pid(CARPLAY);
        try {
            Intent i = new Intent().setComponent(new ComponentName(CARPLAY, CARPLAY + ".service.DipoService"));
            note("CarPlay app: " + find(Class.forName("android.app.IActivityManager"), "startService", 4).invoke(am(), null, i, null, 0));
        } catch (Throwable e) {
            note("CarPlay app: " + why(e));
            return;
        }
        Thread t = new Thread("km-fast-look") {
            @Override
            public void run() {
                SystemClock.sleep(45000L);
                int is = pid(CARPLAY);
                if (was > 0 && is != was) {
                    note("CarPlay app went down, left to the car from now on");
                    try {
                        new FileOutputStream(FAILED2).close();
                    } catch (Throwable e) {
                        note("" + e);
                    }
                }
            }
        };
        t.setDaemon(true);
        t.start();
    }

    /** As the car's own starter does: not while an update of the head unit is waiting. */
    private static String manager() {
        if (new File("/storage/upgrade/update.cfg").exists()) {
            return "no, an update is waiting";
        }
        try {
            Intent i = new Intent().setComponent(new ComponentName(BT, MANAGER));
            return String.valueOf(find(Class.forName("android.app.IActivityManager"), "startService", 4).invoke(am(), null, i, null, 0));
        } catch (Throwable e) {
            return e.toString();
        }
    }

    private static void prop(String name) {
        prop(name, "1");
    }

    static void prop(String name, String value) {
        try {
            Class.forName("android.os.SystemProperties").getMethod("set", String.class, String.class).invoke(null, name, value);
        } catch (Throwable e) {
            System.err.println("[bt] " + name + ": " + e);
        }
    }

    /** Switched off in the settings of the launcher. */
    static boolean off() {
        return OFF.exists();
    }

    private static int failures() {
        if (ON.lastModified() > FAILED.lastModified()) {
            return 0;
        }
        String s = first(FAILED);
        return s.length() == 1 && s.charAt(0) > '0' && s.charAt(0) <= '9' ? s.charAt(0) - '0' : 0;
    }

    private static void failed(int n) {
        if (n == 0) {
            FAILED.delete();
            return;
        }
        note("did not come on, " + n + " in a row");
        try {
            FileOutputStream o = new FileOutputStream(FAILED);
            o.write('0' + Math.min(n, 9));
            o.close();
        } catch (Throwable e) {
            System.err.println("[bt] " + e);
        }
    }
}

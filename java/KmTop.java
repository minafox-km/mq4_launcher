package @PKG@;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.net.LocalSocket;
import android.net.LocalSocketAddress;
import android.os.SystemClock;
import android.util.Log;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;

/**
 * Whether the small album strip may lie over the stock navigation: only when it is switched on, and only over the map itself.
 * The home service tells the navigation's screen; its keyboard also says when it comes and goes.
 */
final class KmTop {
    static final String KEY = "navi_strip";
    static final String SHOW = "com.mobis.intent.action.navi_keyboard_show";
    static final String HIDE = "com.mobis.intent.action.navi_keyboard_hide";
    private static final String SOCKET = "gen5w_launcher_scene";
    private static final String[] BUSY = {"Search", "Select", "Result", "Preview", "Edit", "List", "Detail", "Poi", "Point", "Menu", "Setting", "Keyboard"};
    private static Thread reader;
    private static volatile long asked;
    private static volatile long since;
    private static volatile String scene;
    private static volatile boolean typing;
    private static volatile long typed;

    private KmTop() {
    }

    static boolean on(Context c) {
        return prefs(c).getInt(KEY, 1) != 0;
    }

    static void set(Context c, boolean on) {
        prefs(c).edit().putInt(KEY, on ? 1 : 0).apply();
    }

    private static SharedPreferences prefs(Context c) {
        return c.getSharedPreferences("km_center_ring", 0);
    }

    /** Asked again and again while the navigation is in front: true when the strip must not be there. */
    static boolean hidden(Context c) {
        if (MusicSource.rear(c) || !on(c)) {
            return true;
        }
        want(c.getApplicationContext());
        return !free(SystemClock.elapsedRealtime());
    }

    /** The map alone, by its name. */
    static boolean map(String name) {
        if (!name.startsWith("Map")) {
            return false;
        }
        for (String s : BUSY) {
            if (name.contains(s)) {
                return false;
            }
        }
        return true;
    }

    static boolean free(long now) {
        String s = scene;
        if (typing && now - typed < 180000) {
            return false;
        }
        if (s != null && s.length() > 0) {
            return map(s);
        }
        // not told: give the service a moment, and keep off the results that follow the keyboard
        return s != null || now - since > 1500 ? typed == 0 || now - typed > 20000 : false;
    }

    static void typing(boolean on, long now) {
        typing = on;
        typed = now;
        if (on) {
            NaviStrip.take();
        }
    }

    static void line(String l) {
        if (!l.startsWith("N|")) {
            return;
        }
        String s = l.substring(2).trim();
        if (s.equals(scene)) {
            return;
        }
        scene = s;
        boolean show = s.length() == 0 || map(s);
        if (s.length() > 0 && show) {
            typing = false;
        }
        Log.i("KmStrip", "navigation shows " + s + (show ? "" : ": strip away"));
        if (!show) {
            NaviStrip.take();
        }
    }

    private static synchronized void want(final Context c) {
        asked = SystemClock.elapsedRealtime();
        if (reader == null) {
            since = asked;
            scene = null;
            typing = false;
            typed = 0;
            reader = new Thread("km-top") {
                @Override
                public void run() {
                    follow(c);
                }
            };
            reader.setDaemon(true);
            reader.start();
        }
    }

    private static synchronized boolean over() {
        if (SystemClock.elapsedRealtime() - asked > 4000) {
            reader = null;
            return true;
        }
        return false;
    }

    private static void follow(Context c) {
        BroadcastReceiver keys = new BroadcastReceiver() {
            @Override
            public void onReceive(Context context, Intent i) {
                typing(SHOW.equals(i.getAction()), SystemClock.elapsedRealtime());
            }
        };
        try {
            IntentFilter f = new IntentFilter(SHOW);
            f.addAction(HIDE);
            c.registerReceiver(keys, f);
        } catch (Throwable e) {
            Log.w("KmStrip", "keys: " + e);
            keys = null;
        }
        while (!over()) {
            LocalSocket s = new LocalSocket();
            try {
                s.connect(new LocalSocketAddress(SOCKET));
                // a read that waits for ever would keep this thread when the navigation is left
                s.setSoTimeout(1000);
                BufferedReader r = new BufferedReader(new InputStreamReader(s.getInputStream(), "UTF-8"), 256);
                while (!over()) {
                    long at = SystemClock.elapsedRealtime();
                    try {
                        String l = r.readLine();
                        if (l == null) {
                            break;
                        }
                        line(l);
                    } catch (IOException e) {
                        if (SystemClock.elapsedRealtime() - at < 900) {
                            throw e;
                        }
                    }
                }
            } catch (Throwable e) {
                Log.d("KmStrip", "" + e);
            }
            try {
                s.close();
            } catch (Throwable e) {
            }
            scene = null;
            if (!over()) {
                SystemClock.sleep(1000L);
            }
        }
        if (keys != null) {
            try {
                c.unregisterReceiver(keys);
            } catch (Throwable e) {
            }
        }
    }
}

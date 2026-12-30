package @PKG@;

import android.content.Context;
import android.content.SharedPreferences;
import android.net.LocalSocket;
import android.net.LocalSocketAddress;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.os.SystemClock;
import android.util.Log;
import java.io.BufferedReader;
import java.io.File;
import java.io.InputStreamReader;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;

/**
 * The navigation's map with names of buildings and shops on the card: the one that it draws for the car's split screen (50 m, all names on). It draws
 * that only while it takes the split screen for open, a mark of its own that every press of HOME takes away; svc.KmMark holds it on as long as the card
 * has a line open to it. The map in that picture is drawn when the engine has heard "split screen open" (5001) too: svc.KmMark says when it can be sent
 * ("S"), the card sends it by the navigation's own service. The navigation has one such picture: the home and the side launcher take it one after the other
 * (svc.KmMark, "X"). The side launcher follows the home launcher's choice (KmPaint.heard). Here: the switch, which way the card asks for the map, and what the navigation has to know before.
 */
final class KmNames {
    static final String KEY = "map_names";
    private static final String PAGE = "map_names_page";
    private static final String TAG = "KmMap";
    /** The split screen's page with the map. */
    private static final int MAP = 3;
    /** The side launcher, whose card is higher than wide. */
    private static final boolean SIDE = KmNames.class.getName().startsWith("com.mq4.sidewidget");
    /** What the navigation draws for the split screen: 630 high under a status bar, 720 without one. The higher one has the shape of the side card. */
    static final int WIDE = 640;
    static final int HIGH = SIDE ? 720 : 630;
    /** So often in this run the card may find that no picture comes. */
    private static final int TRIES = 3;
    private static final int SHAPE = 1500;
    private static volatile int misses;
    private static volatile long rests;
    private static volatile String why;
    /** What of the small map could not be made like the big one (svc.KmTurn); null: nothing. */
    private static volatile String plain;
    private static MapCard owner;
    private static LocalSocket line;
    /** Counts down when the line of this card says how it is, and when it is over. */
    private static CountDownLatch over;

    private KmNames() {
    }

    private static SharedPreferences prefs(Context c) {
        return c.getSharedPreferences(SIDE ? "km_side" : "km_center_ring", 0);
    }

    /** A new choice: tried again. */
    static void fresh() {
        misses = 0;
        rests = 0;
    }

    static boolean on(Context c) {
        return prefs(c).getInt(KEY, 0) != 0;
    }

    static String words(Context c) {
        return on(c) && misses >= TRIES ? "건물·상호 이름 (지도가 안 나옴)" : on(c) && plain != null ? "건물·상호 이름 (방향·선 굵기는 순정)" : "순정 지도에 건물·상호 이름";
    }

    static void tap(final Context c) {
        final boolean on = !on(c);
        prefs(c).edit().putInt(KEY, on ? 1 : 0).remove("map_bad").apply();
        fresh();
        if (!on) {
            new Thread("km-names") {
                @Override
                public void run() {
                    back(c);
                }
            }.start();
        }
        MapCard.anew(null);
    }

    /** For the card: 1 the split way, 0 the home way. */
    static int way(Context c) {
        // what 2.9.41 needed at the start of the car
        File f = new File(c.getFilesDir(), "km_split_on");
        if (f.exists()) {
            f.delete();
        }
        return on(c) && misses < TRIES && SystemClock.elapsedRealtime() >= rests ? 1 : 0;
    }

    /** The card goes on from this way: it gave no picture. */
    static void failed(int way) {
        if (way == 1) {
            misses++;
            Log.w(TAG, "names: no picture, " + misses + (why == null ? "" : ", " + why));
        }
    }

    /** Before the surface is made. */
    static void size(int way) {
        KmPaint.real(way == 1 ? WIDE : 0, HIGH);
    }

    /** Before the navigation gets the surface; not on the main thread. */
    static void before(MapCard card) {
        if (SIDE && open()) {
            // the car's own split screen stands under this card and takes the picture when it opens: after it
            SystemClock.sleep(600L);
        }
        String size = shape(card, SIDE);
        String page = page(card.getContext());
        long at = SystemClock.elapsedRealtime();
        boolean good = take(card);
        Log.i(TAG, "names: size " + size + ", page " + page + ", mark " + (good ? "on" : why) + " in " + (SystemClock.elapsedRealtime() - at) + " ms");
        if (good && SIDE) {
            CountDownLatch end;
            synchronized (KmNames.class) {
                end = over;
            }
            keepShape(card, end);
        }
        if (!good) {
            // the plain map at once, this one again with a later card
            misses++;
            if (SIDE) {
                shape(card, false);
            }
            plainly(card, 20000);
        }
    }

    /** With or without a status bar: the size that the navigation draws the split screen's map in, from its next picture on. */
    private static String shape(MapCard card, boolean high) {
        return MapCard.ask(card, 20, new Object[]{100, high ? 0 : 1});
    }

    /** The split screen under the side card says its own size again whenever the status bar comes or goes. */
    private static void keepShape(final MapCard card, final CountDownLatch end) {
        Thread t = new Thread("km-names-shape") {
            @Override
            public void run() {
                try {
                    while (!end.await(SHAPE, TimeUnit.MILLISECONDS)) {
                        synchronized (KmNames.class) {
                            if (owner != card) {
                                return;
                            }
                        }
                        shape(card, true);
                    }
                } catch (Throwable e) {
                    Log.d(TAG, "names: shape: " + e);
                }
            }
        };
        t.setDaemon(true);
        t.start();
    }

    /** This card goes on with the plain map, and those of the next time too. */
    private static void plainly(final MapCard card, long time) {
        rests = SystemClock.elapsedRealtime() + time;
        new Handler(Looper.getMainLooper()).post(new Runnable() {
            @Override
            public void run() {
                MapCard.anew(card);
            }
        });
    }

    /** The line to svc.KmMark: the mark is held as long as it is open. */
    private static boolean take(MapCard card) {
        LocalSocket s = new LocalSocket();
        try {
            s.connect(new LocalSocketAddress("km.names"));
            CountDownLatch first = new CountDownLatch(1);
            CountDownLatch end = new CountDownLatch(1);
            synchronized (KmNames.class) {
                close(line);
                line = s;
                owner = card;
                over = end;
            }
            why = "no answer";
            listen(s, card, first, end);
            first.await(6, TimeUnit.SECONDS);
        } catch (Throwable e) {
            why = String.valueOf(e);
            synchronized (KmNames.class) {
                if (line != s) {
                    close(s);
                }
            }
        }
        return why == null;
    }

    /** What the service says, as long as the line is open: "S" send "open" now, "E" send "closed", "R" both, "1" it is on, "0 why" it is not, "X" the other launcher wants it. */
    static void listen(final LocalSocket s, final MapCard card, final CountDownLatch first, final CountDownLatch end) {
        Thread t = new Thread("km-names-line") {
            @Override
            public void run() {
                try {
                    BufferedReader r = new BufferedReader(new InputStreamReader(s.getInputStream(), "UTF-8"), 64);
                    for (String l; (l = r.readLine()) != null; ) {
                        if (l.equals("S") || l.equals("E") || l.equals("R")) {
                            String a = l.equals("S") ? tell(card, 1) : tell(card, 0);
                            if (l.equals("R")) {
                                a = a + ", " + tell(card, 1);
                            }
                            // its yes; 0 while the navigation is not up yet
                            boolean good = a.endsWith("1");
                            Log.i(TAG, "names: engine " + l + " " + a);
                            s.getOutputStream().write(good ? 's' : 'x');
                            s.getOutputStream().flush();
                            if (!l.equals("S")) {
                                break;
                            }
                        } else if (l.equals("X")) {
                            // the card gives its picture back (after) and has the plain map
                            Log.i(TAG, "names: to the other launcher");
                            plainly(card, 1500);
                        } else {
                            why = l.startsWith("1") ? null : l;
                            plain = l.startsWith("1 ") ? l.substring(2) : null;
                            if (plain != null) {
                                Log.w(TAG, "names: " + plain);
                            }
                            first.countDown();
                        }
                    }
                } catch (Throwable e) {
                    Log.d(TAG, "names: line: " + e);
                }
                first.countDown();
                end.countDown();
            }
        };
        t.setDaemon(true);
        t.start();
    }

    /** "Split screen open" (1) or "closed" (0) for the map engine, by the service that the card has the map from: sendMessageNavi. */
    private static String tell(MapCard card, int open) {
        return String.valueOf(MapCard.ask(card, 4, new Object[]{5001, 0, open, 0, 0, "", "", "", ""}));
    }

    /** The navigation has the surface of this card back; not on the main thread. */
    static void after(MapCard card) {
        LocalSocket s;
        CountDownLatch end;
        synchronized (KmNames.class) {
            if (owner != card || line == null) {
                return;
            }
            s = line;
            end = over;
            line = null;
            owner = null;
        }
        if (SIDE) {
            // the split screen's own map is under a status bar
            shape(card, false);
        }
        try {
            // the engine hears "closed" and the mark goes off, unless the split screen itself needs them
            boolean open = open();
            if (open) {
                // it may be closing just now: "open" must not come after the car's own "closed"
                SystemClock.sleep(400L);
                open = open();
            }
            s.getOutputStream().write(open ? 'r' : 'e');
            s.getOutputStream().flush();
            end.await(2, TimeUnit.SECONDS);
            SystemClock.sleep(50L);
        } catch (Throwable e) {
            Log.d(TAG, "names: " + e);
        }
        close(s);
    }

    private static void close(LocalSocket s) {
        try {
            if (s != null) {
                s.close();
            }
        } catch (Throwable e) {
            // nothing to do
        }
    }

    /** The driver has the split screen open. */
    private static boolean open() {
        try {
            Object s = service();
            return s != null && (Boolean) method("isSplitScreenOn", boolean.class).invoke(s, false);
        } catch (Throwable e) {
            return false;
        }
    }

    private static Object service() throws Exception {
        IBinder b = (IBinder) Class.forName("android.os.ServiceManager").getMethod("getService", String.class)
                .invoke(null, "com.mobis.splitscreen.right.SplitScreenHome");
        return b == null ? null : Class.forName("com.hkmc.split.manager.ISplitScreenInterfaces$Stub").getMethod("asInterface", IBinder.class).invoke(null, b);
    }

    private static Method method(String name, Class<?>... of) throws Exception {
        return Class.forName("com.hkmc.split.manager.ISplitScreenInterfaces").getMethod(name, of);
    }

    /** The closed split screen stands at its map, as it does by itself when the map was looked at last. */
    private static String page(Context c) {
        try {
            Object s = service();
            if (s == null) {
                return "no service";
            }
            int was = (Integer) method("getCurrentView").invoke(s);
            if (was == MAP) {
                return "map";
            }
            if (!SIDE && !prefs(c).contains(PAGE)) {
                prefs(c).edit().putInt(PAGE, was).apply();
            }
            return was + " to map: " + method("setCurrentView", int.class, boolean.class).invoke(s, MAP, true);
        } catch (InvocationTargetException e) {
            return String.valueOf(e.getCause());
        } catch (Throwable e) {
            return String.valueOf(e);
        }
    }

    private static void back(Context c) {
        int was = prefs(c).getInt(PAGE, -1);
        if (was < 0) {
            return;
        }
        prefs(c).edit().remove(PAGE).apply();
        try {
            Object s = service();
            if (s != null && (Integer) method("getCurrentView").invoke(s) == MAP) {
                method("setCurrentView", int.class, boolean.class).invoke(s, was, true);
            }
        } catch (Throwable e) {
            Log.w(TAG, "names: back: " + e);
        }
    }
}

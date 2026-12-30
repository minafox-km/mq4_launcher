package @PKG@;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Canvas;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.view.View;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.List;

/**
 * While the stock navigation guides, the map card shows the navigation's own map: only that one knows the whole way wherever the car stands.
 * Without guidance the chosen 2D map comes back. Who wants the way on the 2D map gets it there from the moment the navigation tells the way
 * ahead until guidance is over, and the navigation's map before that (standing beside the road). Main thread, except told().
 */
final class KmStock {
    static final String KEY = "map_guide";
    /** Guidance is over when nothing was told for so long: a new search of the way does not turn the map. */
    private static final long KEEP = 8000L;
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final List<WeakReference<View>> CARDS = new ArrayList<WeakReference<View>>();
    private static boolean guided;
    private static final Pick PICK = new Pick();
    private static boolean flat;
    private static long lastAt;
    /** Seconds of guidance on the 2D map, and those with the whole way on it: for the check USB. */
    private static int all;
    private static int good;
    private static volatile int choice = -1;
    private static final Runnable TICK = new Runnable() {
        @Override
        public void run() {
            tick();
        }
    };

    private KmStock() {
    }

    private static SharedPreferences prefs(Context c) {
        return c.getSharedPreferences(c.getPackageName().endsWith("sidewidget") ? "km_side" : "km_center_ring", 0);
    }

    private static int number(Context c, String key, int usual) {
        try {
            return prefs(c).getInt(key, usual);
        } catch (ClassCastException e) {
            return usual;
        }
    }

    /**
     * Which map may show the guidance when the 2D map is wanted for it. Without Android. The map changes once at most when the car gets under way:
     * a map that comes and goes is worse than a way that is missing for a moment (the drive of 12-27).
     */
    static final class Pick {
        /** So long the list has to be there before the 2D map takes over. */
        static final long STEADY = 3000;
        /** When the 2D map has never carried the way for so long, it does not work here, and the navigation's map stays. */
        static final long NEVER = 60000;
        private boolean two;
        private boolean good;
        private boolean over;
        private long listAt;
        private long twoAt;

        /** Guidance begins or ends: the 2D map stays when the way ahead is told already. */
        boolean begin(long now, boolean list) {
            two = list;
            good = over = false;
            listAt = 0;
            twoAt = now;
            return two;
        }

        /** True: the 2D map. painted: it carries the whole way now; list: the navigation tells the way that it guides on. */
        boolean step(long now, boolean list, boolean painted) {
            if (two) {
                good |= painted;
                if (!good && now - twoAt >= NEVER) {
                    two = false;
                    over = true;
                }
                return two;
            }
            if (!list || over) {
                listAt = 0;
            } else if (listAt == 0) {
                listAt = now;
            } else if (now - listAt >= STEADY) {
                two = true;
                twoAt = now;
            }
            return two;
        }
    }

    /** Whether the navigation's own map comes up while it guides (usual), or the 2D map stays. */
    static boolean auto(Context c) {
        return (choice >= 0 ? choice : number(c, KEY, 1)) != 0;
    }

    /** Whether the 2D map is to be shown now. */
    static boolean two(Context c) {
        return number(c, "map_kind", 0) == 1 && !(guided && (auto(c) || !flat));
    }

    static void set(Context c, boolean auto) {
        choice = auto ? 1 : 0;
        prefs(c).edit().putInt(KEY, choice).apply();
        turn();
    }

    /** The home launcher's choice as the side launcher hears it (any thread). */
    static void told(boolean auto) {
        choice = auto ? 1 : 0;
    }

    /** A map card began or ended to show its map. */
    static void card(View v, boolean on) {
        boolean none = CARDS.isEmpty();
        for (int i = CARDS.size() - 1; i >= 0; i--) {
            View o = CARDS.get(i).get();
            if (o == null || o == v) {
                CARDS.remove(i);
            }
        }
        on = on && number(v.getContext(), "map_kind", 0) == 1;
        KmGuide.want(v, on);
        MAIN.removeCallbacks(TICK);
        if (on) {
            CARDS.add(new WeakReference<View>(v));
            if (none) {
                // what was known is old: the service tells anew first
                lastAt = SystemClock.elapsedRealtime();
            }
        }
        if (!CARDS.isEmpty()) {
            MAIN.postDelayed(TICK, 400L);
        }
    }

    private static void tick() {
        MAIN.removeCallbacks(TICK);
        if (CARDS.isEmpty()) {
            return;
        }
        MAIN.postDelayed(TICK, 1000L);
        long now = SystemClock.elapsedRealtime();
        boolean on = KmGuide.on(now);
        if (on) {
            lastAt = now;
        }
        boolean was = guided && !flat;
        KmGuide.Ahead ahead = KmGuide.ahead(0, now);
        boolean list = ahead != null && ahead.route;
        if (on != guided && (on || now - lastAt > KEEP)) {
            guided = on;
            flat = PICK.begin(now, on && list);
            turn();
            return;
        }
        if (guided && !CARDS.isEmpty()) {
            View v = CARDS.get(0).get();
            if (v == null || auto(v.getContext())) {
                return;
            }
            boolean whole = KmRoute.whole(now);
            flat = PICK.step(now, list, whole);
            if (flat) {
                all++;
                good += whole ? 1 : 0;
                if (all % 120 == 0) {
                    share(v.getContext());
                }
            }
            if (was == flat) {
                turn();
            }
        }
    }

    /** For the check USB: which map and why, without any place. */
    private static void write(Context c, String s) {
        try {
            java.io.File f = new java.io.File(c.getFilesDir(), "km-map.txt");
            java.io.FileOutputStream o = new java.io.FileOutputStream(f, f.length() < 60000);
            try {
                o.write((new java.text.SimpleDateFormat("MM-dd HH:mm:ss ", java.util.Locale.US).format(new java.util.Date()) + s + "\n").getBytes("UTF-8"));
            } finally {
                o.close();
            }
        } catch (Throwable e) {
            android.util.Log.w("KmStock", "note: " + e);
        }
    }

    private static void share(Context c) {
        if (all > 0) {
            write(c, "2D map for " + all + " s, whole way " + good + " s, now " + KmRoute.told + "/" + KmRoute.why);
        }
        all = good = 0;
    }

    private static void turn() {
        View n = CARDS.isEmpty() ? null : CARDS.get(0).get();
        if (n != null) {
            Context c = n.getContext();
            share(c);
            write(c, (guided ? "guided" : "over") + ", choice " + (auto(c) ? "stock" : "2D") + ", shown " + (two(c) ? "2D" : "stock")
                    + ", way told " + (KmGuide.ahead(0, SystemClock.elapsedRealtime()) != null) + ", painted " + KmRoute.told + "/" + KmRoute.why);
        }
        for (WeakReference<View> w : new ArrayList<WeakReference<View>>(CARDS)) {
            View v = w.get();
            if (v != null) {
                MapCard.guided(v);
            }
        }
    }

    /** The turn in one line, over the navigation's map that came by itself. */
    static void draw(Canvas c, View v) {
        if (guided && number(v.getContext(), "map_kind", 0) == 1 && !two(v.getContext())) {
            KmGuide.draw(c, v);
        }
    }
}

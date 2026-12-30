package @PKG@;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Handler;
import android.os.Looper;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.List;

/** How near the 2D map looks: 0 as it was up to 2.9.17, 1 a little nearer (usual), 2 nearer still. */
final class KmZoom {
    static final String KEY = "map_zoom";
    /** Points on the screen for a metre: slow, middling and fast driving. */
    private static final float[][] SCALES = {{0.95f, 0.5f, 0.25f}, {1.25f, 0.66f, 0.33f}, {1.6f, 0.85f, 0.42f}};
    private static final List<WeakReference<FlatMap>> MAPS = new ArrayList<WeakReference<FlatMap>>();
    private static volatile int step = -1;
    private static volatile Context app;

    private KmZoom() {
    }

    static float[] scales() {
        return SCALES[step < 0 ? 1 : step];
    }

    static float wider() {
        return step == 0 ? 1 : step == 2 ? 1.3f : 1.15f;
    }

    private static SharedPreferences prefs(Context c) {
        return c.getSharedPreferences(c.getPackageName().endsWith("sidewidget") ? "km_side" : "km_center_ring", 0);
    }

    static int step(Context c) {
        if (step < 0) {
            int n = 1;
            try {
                n = prefs(c).getInt(KEY, 1);
            } catch (ClassCastException e) {
                // not ours: the usual
            }
            step = n < 0 || n > 2 ? 1 : n;
        }
        return step;
    }

    /** A new map on the screen (main thread). */
    static void add(FlatMap f) {
        Context c = f.getContext();
        boolean told = app == null && step >= 0;
        app = c.getApplicationContext() == null ? c : c.getApplicationContext();
        int n = step(c);
        if (told) {
            prefs(c).edit().putInt(KEY, n).apply();
        }
        for (int i = MAPS.size() - 1; i >= 0; i--) {
            if (MAPS.get(i).get() == null) {
                MAPS.remove(i);
            }
        }
        MAPS.add(new WeakReference<FlatMap>(f));
    }

    /** Whether a drawn sheet still has the wanted nearness. */
    static boolean fits(FlatMap.Sheet s) {
        double now = s.scale / MapPack.metre(s.y);
        return Math.abs(now / scales()[s.level] - 1) < 0.01;
    }

    /** Main thread. */
    static void set(Context c, int n) {
        if (n < 0 || n > 2 || n == step(c)) {
            return;
        }
        step = n;
        prefs(c).edit().putInt(KEY, n).apply();
        for (WeakReference<FlatMap> w : MAPS) {
            FlatMap f = w.get();
            if (f != null) {
                FlatMap.access$400(f);
            }
        }
    }

    /** The home launcher's choice as the side launcher hears it (any thread). */
    static void told(int all) {
        if (all >= 0) {
            KmStock.told(all / 10 % 2 == 0);
            KmPaint.told(all);
        }
        final int n = all % 10;
        if (n < 0 || n > 2 || n == step) {
            return;
        }
        if (app == null) {
            step = n;
            return;
        }
        new Handler(Looper.getMainLooper()).post(new Runnable() {
            @Override
            public void run() {
                set(app, n);
            }
        });
    }
}

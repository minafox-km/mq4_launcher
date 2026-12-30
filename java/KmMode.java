package @PKG@;

import android.app.Activity;
import android.content.Context;
import android.graphics.Bitmap;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import java.lang.ref.WeakReference;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/**
 * The colour after the drive mode of the car (ECO, SPORT, SMART), when that is wanted, and a change of colour without a new activity. In the car on 12-28
 * a change took four to seven seconds: the mode came with the slow list of all values, and then everything was made anew, the map given back to the
 * navigation and asked for again. Now the home service says the mode at once (KmRoad.Hold, "D|n"), only the screen's parts are made anew, and the map
 * that is running moves into them as it is.
 */
public final class KmMode {
    private static final String KEY = "colour_mode";
    private static final String TAG = "KmMode";
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static WeakReference<Activity> host = new WeakReference<Activity>(null);
    /** Only keeps the line to the home service open. */
    private static View ear;
    /** The cards are being moved: MapCard does nothing meanwhile. */
    static boolean busy;

    private KmMode() {
    }

    static boolean on(Context c) {
        return c.getSharedPreferences("km_center_ring", 0).getInt(KEY, 0) != 0;
    }

    static void set(Context c, boolean on) {
        c.getSharedPreferences("km_center_ring", 0).edit().putInt(KEY, on ? 1 : 0).apply();
        Activity a = host.get();
        if (on && a != null) {
            apply(a, null);
        }
    }

    /** Which of the colours white, emerald, blue, red, purple belongs to the mode, -1 none. */
    public static int index(Context c, String mode) {
        if (mode == null || !on(c)) {
            return -1;
        }
        return mode.equals("ECO") ? 1 : mode.equals("SMART") ? 2 : mode.equals("SPORT") ? 3 : -1;
    }

    /** The launcher is in front. */
    public static void host(Activity a) {
        host = new WeakReference<Activity>(a);
        if (ear == null) {
            ear = new View(a.getApplicationContext());
            KmGuide.onPlay = new KmAgain(a);
            KmGuide.onDrive = new Runnable() {
                @Override
                public void run() {
                    MAIN.post(new Runnable() {
                        @Override
                        public void run() {
                            Activity a = host.get();
                            if (a != null) {
                                apply(a, null);
                            }
                        }
                    });
                }
            };
        }
        KmGuide.want(ear, true);
    }

    /** Another screen is in front: nothing is read meanwhile, and the home service rests too. */
    public static void away() {
        if (ear != null) {
            KmGuide.want(ear, false);
        }
    }

    /** The mode that the home service tells goes before the one of the list of values, which is some seconds old. Main thread. */
    public static void apply(Activity a, String listed) {
        int n = KmGuide.drive;
        int i = index(a, n == 2 ? "ECO" : n == 3 ? "SPORT" : n == 5 ? "SMART" : listed);
        if (i < 0 || a.isFinishing()) {
            return;
        }
        try {
            Object pack = field(a, "currentPack").get(a);
            if (pack == null || pack.getClass().getField("paletteIndex").getInt(pack) == i) {
                return;
            }
            Class.forName("com.gen5w.launcher.model.ThemePalettes").getMethod("select", String.class, int.class)
                    .invoke(null, pack.getClass().getField("id").get(pack), i);
        } catch (Throwable e) {
            Log.w(TAG, "colour: " + e);
            return;
        }
        anew(a);
    }

    /** Everything on the screen in the colours that are chosen now. Main thread. */
    public static void anew(Activity a) {
        long at = SystemClock.elapsedRealtime();
        try {
            int wide = field(a, "lastLayoutW").getInt(a);
            int high = field(a, "lastLayoutH").getInt(a);
            ViewGroup layer = (ViewGroup) field(a, "packLayer").get(a);
            if (wide <= 0 || high <= 0 || layer == null) {
                // the first screen is about to be made: in these colours
                method(a, "loadPackFromPrefs").invoke(a);
                method(a, "applyBackgroundSpec").invoke(a);
                return;
            }
            Kept k = Kept.of(layer);
            busy = true;
            try {
                // the pictures and icons of the screen before are the same ones: not read and decoded again
                Field f = field(a, "assets");
                Object pictures = f.get(a);
                method(a, "loadPackFromPrefs").invoke(a);
                if (pictures != null) {
                    f.set(a, pictures);
                    small(pictures);
                }
                method(a, "applyBackgroundSpec").invoke(a);
                method(a, "rebuildPackView", int.class, int.class).invoke(a, wide, high);
            } finally {
                if (k != null) {
                    k.back(layer);
                }
                busy = false;
                MapCard.pageTurned();
            }
            Log.i(TAG, "colour in " + (SystemClock.elapsedRealtime() - at) + " ms" + (k == null ? "" : ", the map goes on"));
        } catch (Throwable e) {
            Log.w(TAG, "anew: " + e + " " + e.getCause());
            try {
                method(a, "requestWindowModeRecreate").invoke(a);
            } catch (Throwable x) {
                Log.w(TAG, "recreate: " + x);
            }
        }
    }

    /** The background of the colours before is not kept: it has five megabytes. */
    private static void small(Object pictures) throws Exception {
        Field f = pictures.getClass().getDeclaredField("bitmapCache");
        f.setAccessible(true);
        for (Iterator<?> i = ((Map<?, ?>) f.get(pictures)).values().iterator(); i.hasNext(); ) {
            Object b = i.next();
            if (b instanceof Bitmap && ((Bitmap) b).getWidth() * ((Bitmap) b).getHeight() > 500000) {
                i.remove();
            }
        }
    }

    private static Field field(Activity a, String name) throws Exception {
        Field f = Class.forName("com.gen5w.launcher.MainActivity").getDeclaredField(name);
        f.setAccessible(true);
        return f;
    }

    private static Method method(Activity a, String name, Class<?>... of) throws Exception {
        Method m = Class.forName("com.gen5w.launcher.MainActivity").getDeclaredMethod(name, of);
        m.setAccessible(true);
        return m;
    }

    private static Method group(String name, Class<?>... of) throws Exception {
        Method m = ViewGroup.class.getDeclaredMethod(name, of);
        m.setAccessible(true);
        return m;
    }

    /** The card with the running map, out of the old screen and into the same place of the new one, as a list does it with its rows: it never leaves the window. */
    private static final class Kept {
        private MapCard card;
        private int place;
        private int all;

        private static void find(View v, List<MapCard> to) {
            if (v instanceof MapCard) {
                to.add((MapCard) v);
            } else if (v instanceof ViewGroup) {
                ViewGroup g = (ViewGroup) v;
                for (int i = 0; i < g.getChildCount(); i++) {
                    find(g.getChildAt(i), to);
                }
            }
        }

        static Kept of(ViewGroup layer) {
            try {
                List<MapCard> l = new ArrayList<MapCard>();
                find(layer, l);
                for (int i = 0; i < l.size(); i++) {
                    if (MapCard.shows(l.get(i)) && l.get(i).getParent() instanceof ViewGroup) {
                        Kept k = new Kept();
                        k.card = l.get(i);
                        k.place = i;
                        k.all = l.size();
                        group("detachViewFromParent", View.class).invoke(k.card.getParent(), k.card);
                        return k;
                    }
                }
            } catch (Throwable e) {
                Log.w(TAG, "keep: " + e);
            }
            return null;
        }

        void back(ViewGroup layer) throws Exception {
            List<MapCard> l = new ArrayList<MapCard>();
            find(layer, l);
            if (l.size() == all && l.get(place).getParent() instanceof ViewGroup) {
                MapCard fresh = l.get(place);
                ViewGroup p = (ViewGroup) fresh.getParent();
                ViewGroup.LayoutParams at = fresh.getLayoutParams();
                group("attachViewToParent", View.class, int.class, ViewGroup.LayoutParams.class).invoke(p, card, p.indexOfChild(fresh), at);
                p.removeView(fresh);
                card.requestLayout();
                card.invalidate();
            } else {
                group("removeDetachedView", View.class, boolean.class).invoke(layer, card, false);
            }
        }
    }
}

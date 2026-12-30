package @PKG@;

import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import java.lang.reflect.Method;

/**
 * Which of the car's players the music card believes. The phone also tells the Bluetooth player that music is playing while the sound comes by CarPlay
 * (or Android Auto), and the card then said "Bluetooth" until CarPlay told something again. The car itself knows: its media mode. While that is CarPlay
 * a word of the Bluetooth player is kept and not shown, and CarPlay's is taken even before it has said that it plays. When the mode cannot be read all
 * is as before. Main thread.
 */
public final class KmFrom {
    private static final String BT = "com.hkmc.audio.btaudio.widgetupdate";
    private static final int CARPLAY = 115;
    private static final int AUTO = 116;
    /** The car changes over a moment after the first word of the Bluetooth player: looked at again then. */
    private static final long[] AGAIN = {1500, 4000, 10000};
    private static Object manager;
    private static Method current;
    private static int mode = -1;
    private static long at = -1;
    private static Bundle kept;
    private static int turn;

    private KmFrom() {
    }

    /** False: this word is not for the card now. */
    public static boolean mine(Intent i) {
        if (i == null || !BT.equals(i.getAction())) {
            return true;
        }
        Bundle b = i.getExtras();
        if (b == null) {
            return true;
        }
        Bundle all = kept == null ? new Bundle() : new Bundle(kept);
        all.putAll(b);
        int m = mode();
        if (m == CARPLAY || m == AUTO) {
            kept = all;
            look(0, ++turn);
            return false;
        }
        if (kept != null) {
            kept = null;
            turn++;
            i.putExtras(all);
        }
        return true;
    }

    /** The sound of the car comes from this one. */
    public static boolean sure(String source) {
        return "carplay".equals(source) ? mode() == CARPLAY : "aa".equals(source) && mode() == AUTO;
    }

    private static void look(final int step, final int of) {
        new Handler(Looper.getMainLooper()).postDelayed(new Runnable() {
            @Override
            public void run() {
                if (of != turn || kept == null) {
                    return;
                }
                int m = mode();
                if (m == CARPLAY || m == AUTO) {
                    if (step + 1 < AGAIN.length) {
                        look(step + 1, of);
                    }
                    return;
                }
                Intent i = new Intent(BT);
                i.putExtras(kept);
                kept = null;
                for (String c : new String[]{"com.gen5w.launcher.ipc.MediaInfoStore", "com.mq4.sidewidget.MediaFeed"}) {
                    try {
                        Method h = Class.forName(c).getDeclaredMethod("handle", Intent.class);
                        h.setAccessible(true);
                        h.invoke(null, i);
                        return;
                    } catch (Throwable e) {
                        // the other one of the two launchers
                    }
                }
            }
        }, AGAIN[step] - (step == 0 ? 0 : AGAIN[step - 1]));
    }

    /** The media mode of the car, at most 0.3 s old; -1 when it is not to be had. */
    private static int mode() {
        long now = SystemClock.elapsedRealtime();
        if (at >= 0 && now - at < 300) {
            return mode;
        }
        at = now;
        mode = -1;
        try {
            if (manager == null) {
                Context c = (Context) Class.forName("android.app.ActivityThread").getMethod("currentApplication").invoke(null);
                manager = Class.forName("com.hkmc.mode.ModeManager").getConstructor(Context.class).newInstance(c);
                current = manager.getClass().getMethod("getCurrentMode");
            }
            mode = (Integer) current.invoke(manager);
        } catch (Throwable e) {
            manager = null;
        }
        return mode;
    }
}

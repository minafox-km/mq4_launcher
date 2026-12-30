package @PKG@;

import android.app.ActivityManager;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.SystemClock;
import android.util.Log;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.List;

/**
 * The home service asks for the music of before to go on (svc.KmPlay): the command goes to the CarPlay app, unless something else is playing.
 * With a phone that is there over Bluetooth alone, the car's Bluetooth player is opened for a moment instead: that is what makes it take the sound and tell
 * the phone to play, as when the driver presses the media button.
 * Every question has a number and gets an answer: "ok" when it is done, "no ..." when it is not to be done, "later ..." when it cannot be done now. The same
 * number a second time only gets the answer once more.
 * Right before it is done, the leave for this number is looked up (svc.KmAsk): without it nothing happens, however the question came here. The command to
 * CarPlay is the play/pause key, so it never goes out twice: not when it is unclear whether it has arrived either.
 */
final class KmAgain implements KmGuide.Music {
    private static final String BLUETOOTH = "com.daudio.av.app.btaudio.ui";
    private static final String FIX = "com.gen5w.launcher.ipc.CarPlayFix";
    private static final long SHOWN = 3000;
    private static final long GIVE_UP = 20000;
    private final Context context;
    /** One for all: another activity is another object, and the numbers go on. Only used on the thread below. */
    private static int last;
    private static String said = "";
    /** The player is in front because of us. */
    private static boolean shown;
    /** The question that was taken back last. */
    private static volatile int taken = -1;
    private static Handler worker;

    KmAgain(Context c) {
        context = c.getApplicationContext() == null ? c : c.getApplicationContext();
    }

    /** Not the main thread, which may be held up, and not the one that listens. */
    private static synchronized Handler worker() {
        if (worker == null) {
            HandlerThread t = new HandlerThread("km-again");
            t.start();
            worker = new Handler(t.getLooper());
        }
        return worker;
    }

    @Override
    public void taken(int number) {
        taken = number;
    }

    @Override
    public void play(final int kind, final int number) {
        worker().post(new Runnable() {
            @Override
            public void run() {
                if (number == taken) {
                    return;
                }
                if (number != last || said.startsWith("later")) {
                    last = number;
                    said = kind == 2 ? bluetooth(number) : carplay(number);
                    Log.i("KmAgain", (kind == 2 ? "Bluetooth" : "CarPlay") + " plays on: " + said);
                }
                KmGuide.say("K|" + number + "|" + said);
            }
        });
    }

    /** Whether it may be done now: this number, and the time is not over. Not known is no. */
    private static boolean may(String what, int number) {
        try {
            String s = (String) Class.forName("android.os.SystemProperties").getMethod("get", String.class).invoke(null, what);
            int i = s.indexOf('|');
            return i > 0 && Integer.parseInt(s.substring(0, i)) == number && SystemClock.elapsedRealtime() < Long.parseLong(s.substring(i + 1));
        } catch (Throwable e) {
            return false;
        }
    }

    private static String source() throws Exception {
        Object o = Class.forName("com.gen5w.launcher.ipc.MediaInfoStore").getMethod("currentSource").invoke(null);
        return o == null ? "" : o.toString().trim();
    }

    private static Field field(String name) throws Exception {
        Field f = Class.forName(FIX).getDeclaredField(name);
        f.setAccessible(true);
        return f;
    }

    private static String carplay(int number) {
        Object app;
        Method key;
        try {
            String s = source();
            if (s.length() > 0 && !s.equals("carplay")) {
                return "no, " + s;
            }
            app = field("remote").get(null);
            if (app == null) {
                new Handler(Looper.getMainLooper()).post(new Runnable() {
                    @Override
                    public void run() {
                        try {
                            Method m = Class.forName(FIX).getDeclaredMethod("ensureBound");
                            m.setAccessible(true);
                            m.invoke(null);
                        } catch (Throwable e) {
                            Log.w("KmAgain", "bind: " + e);
                        }
                    }
                });
                return "later: the CarPlay app is not there yet";
            }
            key = app.getClass().getMethod("sendCommand", Integer.TYPE, Integer.TYPE);
        } catch (Throwable e) {
            return "later: " + e;
        }
        if (!may("sys.km.may", number)) {
            return "later: not now";
        }
        try {
            key.invoke(app, 3, 0);
        } catch (Throwable e) {
            return "no, not clear: " + (e.getCause() == null ? e : e.getCause());
        }
        try {
            field("carplayPlaying").set(null, true);
        } catch (Throwable e) {
            Log.w("KmAgain", "" + e);
        }
        return "ok";
    }

    private String bluetooth(int number) {
        try {
            String s = source();
            boolean plays = (Boolean) Class.forName("com.gen5w.launcher.ipc.MediaInfoStore").getMethod("isPlayingNow").invoke(null);
            // the radio does not say that it plays
            if (plays || s.contains("radio") || s.contains("dab") || s.contains("usb")) {
                return "no, " + s + (plays ? " plays" : "");
            }
            if (shown) {
                return "later: open already";
            }
            if (!context.getPackageName().equals(top())) {
                return "later: another screen";
            }
            Intent i = new Intent().setComponent(new ComponentName(BLUETOOTH, BLUETOOTH + ".MusicActivityNew")).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            if (!may("sys.km.may", number)) {
                return "later: not now";
            }
            // said before: the player covers this screen, which then lets go of the socket, maybe before the answer is out (GitHub PR 4)
            KmGuide.say("K|" + number + "|ok");
            context.startActivity(i);
        } catch (Throwable e) {
            return "later: " + e;
        }
        shown = true;
        home(number, SystemClock.elapsedRealtime() + GIVE_UP, SHOWN);
        return "ok";
    }

    private String top() {
        ActivityManager m = (ActivityManager) context.getSystemService(Context.ACTIVITY_SERVICE);
        List<ActivityManager.RunningTaskInfo> l = m.getRunningTasks(1);
        return l == null || l.isEmpty() || l.get(0).topActivity == null ? "" : l.get(0).topActivity.getPackageName();
    }

    /**
     * Back after a moment, unless the driver, a call or CarPlay has put something else in front. Not while a call is there or the car reverses: when that is
     * over, and after some time not at all.
     */
    private void home(final int number, final long until, long wait) {
        worker().postDelayed(new Runnable() {
            @Override
            public void run() {
                try {
                    if (BLUETOOTH.equals(top())) {
                        Intent i = new Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_HOME).setPackage(context.getPackageName())
                                .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                        if (may("sys.km.back", number)) {
                            context.startActivity(i);
                        } else if (SystemClock.elapsedRealtime() < until) {
                            home(number, until, 300);
                            return;
                        }
                    }
                } catch (Throwable e) {
                    Log.w("KmAgain", "home: " + e);
                }
                shown = false;
                KmGuide.say("B|" + number);
            }
        }, wait);
    }
}

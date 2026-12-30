package km.mq4.side;

import android.app.Service;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.res.Configuration;
import android.graphics.PixelFormat;
import android.graphics.Rect;
import android.net.LocalSocket;
import android.net.LocalSocketAddress;
import android.os.Handler;
import android.os.IBinder;
import android.os.SystemClock;
import android.util.Log;
import android.view.Gravity;
import android.view.WindowManager;
import java.io.BufferedReader;
import java.io.InputStreamReader;

/**
 * Lays the panel over the right part of the split screen. When to do that the package's service says (svc.Main): "show left top right bottom" while the
 * stock pane is there, "clear" without it, "stop" with the camera or in reverse. Without a word for three seconds the panel is taken away: it must never
 * stand before the camera because something else has ended.
 */
public final class Panel extends Service {
    static final String TRY = "km.mq4.side.TRY";
    static final String CHANGED = "km.mq4.side.CHANGED";
    private static final String TAG = "KmSide";
    /** Above the stock pane. That is above the camera as well: see "stop". */
    private static final int LAYER = 2010;
    static final Rect PLACE = new Rect(1280, 0, 1920, 720);

    private final Handler main = new Handler();
    private WindowManager windows;
    private Board board;
    private boolean up;
    private Rect place = PLACE;
    private volatile String said = "stop";
    private long tryUntil;
    private long quietUntil;
    private volatile boolean ended;
    static volatile String state = "";

    private final BroadcastReceiver camera = new BroadcastReceiver() {
        @Override
        public void onReceive(Context c, Intent i) {
            // quicker than the list of windows, which follows
            quietUntil = SystemClock.elapsedRealtime() + 1500;
            tryUntil = 0;
            apply();
            main.postDelayed(apply, 1600);
        }
    };

    private final Runnable apply = new Runnable() {
        @Override
        public void run() {
            apply();
        }
    };

    static boolean on(Context c) {
        return c.getSharedPreferences("km_side", 0).getBoolean("panel", true);
    }

    @Override
    public void onCreate() {
        super.onCreate();
        windows = (WindowManager) getSystemService(WINDOW_SERVICE);
        Theme.update(this);
        registerReceiver(camera, new IntentFilter("com.hkmc.intent.action.AVM_ON"));
        Thread t = new Thread("km-side-watch") {
            @Override
            public void run() {
                while (!ended) {
                    watch();
                    say("stop");
                    SystemClock.sleep(1000);
                }
            }
        };
        t.setDaemon(true);
        t.start();
    }

    @Override
    public int onStartCommand(Intent i, int flags, int id) {
        if (i != null && TRY.equals(i.getAction())) {
            tryUntil = SystemClock.elapsedRealtime() + 8000;
            main.postDelayed(apply, 8100);
        }
        apply();
        return START_STICKY;
    }

    @Override
    public void onDestroy() {
        ended = true;
        unregisterReceiver(camera);
        main.removeCallbacksAndMessages(null);
        away();
        super.onDestroy();
    }

    @Override
    public IBinder onBind(Intent i) {
        return null;
    }

    /** Also called by the panel itself when the car goes from day to night (KmPanel): everything is drawn anew. */
    @Override
    public void onConfigurationChanged(Configuration c) {
        super.onConfigurationChanged(c);
        if (Theme.update(this)) {
            away();
            board = null;
            apply();
        }
    }

    private void watch() {
        LocalSocket s = new LocalSocket();
        try {
            s.connect(new LocalSocketAddress(HomeCar.SIDE, LocalSocketAddress.Namespace.ABSTRACT));
            s.setSoTimeout(3000);
            s.getOutputStream().write("WATCH\n".getBytes("US-ASCII"));
            BufferedReader r = new BufferedReader(new InputStreamReader(s.getInputStream(), "US-ASCII"), 256);
            for (String l; !ended && (l = r.readLine()) != null; ) {
                say(l);
            }
        } catch (Throwable e) {
            // nobody there, or silent for too long
        } finally {
            try {
                s.close();
            } catch (Throwable e) {
                // nothing to do
            }
        }
    }

    private void say(String l) {
        if (!l.equals(said)) {
            said = l;
            main.post(apply);
        }
    }

    /** The place in "show left top right bottom"; null when there is none that makes sense. */
    static Rect place(String l) {
        String[] p = l.split(" ");
        if (p.length != 5 || !p[0].equals("show")) {
            return null;
        }
        try {
            Rect r = new Rect(Integer.parseInt(p[1]), Integer.parseInt(p[2]), Integer.parseInt(p[3]), Integer.parseInt(p[4]));
            return r.width() < 200 || r.height() < 200 ? null : r;
        } catch (NumberFormatException e) {
            return null;
        }
    }

    private void apply() {
        long now = SystemClock.elapsedRealtime();
        String l = said;
        Rect r = place(l);
        boolean trial = now < tryUntil && !l.equals("stop");
        state = l;
        if (ended || now < quietUntil || !(trial || on(this) && r != null)) {
            away();
            return;
        }
        r = r == null ? PLACE : r;
        if (up && r.equals(place)) {
            return;
        }
        away();
        if (board == null) {
            board = new Board(this);
        }
        WindowManager.LayoutParams p = new WindowManager.LayoutParams(r.width(), r.height(), r.left, r.top, LAYER,
            WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE | WindowManager.LayoutParams.FLAG_NOT_TOUCH_MODAL | WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN
                | WindowManager.LayoutParams.FLAG_LAYOUT_NO_LIMITS | WindowManager.LayoutParams.FLAG_HARDWARE_ACCELERATED, PixelFormat.TRANSLUCENT);
        p.gravity = Gravity.TOP | Gravity.LEFT;
        p.setTitle("KmSidePanel");
        try {
            windows.addView(board, p);
            up = true;
            place = r;
        } catch (Throwable e) {
            Log.w(TAG, "not shown: " + e);
            board = null;
        }
    }

    private void away() {
        if (up) {
            up = false;
            try {
                windows.removeViewImmediate(board);
            } catch (Throwable e) {
                Log.w(TAG, "not removed: " + e);
                board = null;
            }
        }
    }
}

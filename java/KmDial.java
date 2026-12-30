package com.gen5w.launcher.render;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.net.LocalSocket;
import android.net.LocalSocketAddress;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.util.DisplayMetrics;
import android.util.Log;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.WindowManager;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.util.Locale;

/** The small window of an incoming CarPlay call. The home launcher's service knows the call and presses the car's call keys (svc.KmPhone). */
final class KmDial {
    static final String KEY = "call_small";
    static final float WIDE = 520f;
    static final float TALL = 124f;
    private static final String SOCKET = "gen5w_launcher_call";
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static Thread reader;
    private static Context app;
    private static volatile LocalSocket socket;
    private static Card card;
    private static String name = "";
    private static long ringAt;
    /** The phone's answer about this very call came at this time (wall clock); 0: not yet. What was told before may be about the last one. */
    private static long answerAt;
    private static String heard = "";
    private static long heardAt;

    private KmDial() {
    }

    /** 1: the car's screen is kept before any call (usual), 2: only from the first ring on, 0: no small window. */
    static int mode(Context c) {
        return prefs(c).getInt(KEY, 1);
    }

    static boolean on(Context c) {
        return mode(c) != 0;
    }

    /** For the settings page. */
    static boolean is(Context c, int mode) {
        return mode(c) == mode;
    }

    private static String word(int mode) {
        return mode == 0 ? "off" : mode == 2 ? "on" : "guard";
    }

    private static SharedPreferences prefs(Context c) {
        return c.getSharedPreferences("km_center_ring", 0);
    }

    static void set(Context c, int mode) {
        int was = mode(c);
        prefs(c).edit().putInt(KEY, mode).apply();
        say(word(mode));
        if (mode == 0) {
            show("end");
        }
        if (was == 1 && mode != 1 && app != null) {
            // the phone gets its right to the screen back
            KmHush.pass(app);
        }
    }

    /** From the strip's service, which lives as long as the launcher; costs nothing while no call comes. */
    static synchronized void start(Context c) {
        if (reader != null || c == null) {
            return;
        }
        app = c.getApplicationContext() == null ? c : c.getApplicationContext();
        reader = new Thread("km-dial") {
            @Override
            public void run() {
                follow();
            }
        };
        reader.setDaemon(true);
        reader.start();
    }

    private static void follow() {
        while (true) {
            LocalSocket s = new LocalSocket();
            try {
                s.connect(new LocalSocketAddress(SOCKET));
                socket = s;
                s.getOutputStream().write((word(mode(app)) + "\n").getBytes());
                BufferedReader r = new BufferedReader(new InputStreamReader(s.getInputStream(), "UTF-8"), 256);
                for (String l; (l = r.readLine()) != null; ) {
                    tell(l);
                }
            } catch (Throwable e) {
                Log.d("KmDial", "" + e);
            }
            socket = null;
            try {
                s.close();
            } catch (Throwable e) {
                // gone already
            }
            tell("over");
            SystemClock.sleep(8000L);
        }
    }

    private static void tell(final String state) {
        MAIN.post(new Runnable() {
            @Override
            public void run() {
                show(state);
            }
        });
    }

    private static void say(final String what) {
        final LocalSocket s = socket;
        if (s == null) {
            return;
        }
        Thread t = new Thread("km-dial-say") {
            @Override
            public void run() {
                try {
                    s.getOutputStream().write((what + "\n").getBytes());
                } catch (Throwable e) {
                    Log.w("KmDial", what + ": " + e);
                }
            }
        };
        t.setDaemon(true);
        t.start();
    }

    /** Main thread. */
    static void show(String state) {
        if (app != null && on(app)) {
            if (state.equals("ask")) {
                name = heard = "";
                answerAt = heardAt = 0;
                ringAt = SystemClock.elapsedRealtime();
                KmName.ask(app);
                return;
            }
            if (state.startsWith("name|")) {
                answerAt = 0;
                call(state.substring(5));
                return;
            }
            if (state.startsWith("num|")) {
                int i = state.indexOf('|', 4);
                try {
                    answerAt = Long.parseLong(state.substring(4, i));
                } catch (RuntimeException e) {
                    answerAt = System.currentTimeMillis();
                }
                if (heard.length() > 0 && heardAt >= answerAt) {
                    call(heard);
                } else if (name.length() == 0) {
                    call(state.substring(i + 1));
                }
                return;
            }
        }
        if (state.equals("free")) {
            if (app != null) {
                KmHush.pass(app);
            }
            return;
        }
        if (state.equals("over") && app != null) {
            KmName.stop(app);
        }
        boolean ring = state.equals("ring");
        boolean dial = state.equals("dial");
        long talked = 0;
        if (state.startsWith("talk")) {
            try {
                talked = Long.parseLong(state.substring(5));
            } catch (RuntimeException e) {
                talked = 0;
            }
            state = "talk";
        }
        if (!ring && !dial && !state.equals("talk") || app == null || !on(app)) {
            away();
            return;
        }
        if (card == null && !add()) {
            return;
        }
        card.own = dial;
        card.state(ring, talked);
    }

    private static void call(String s) {
        name = s;
        if (card != null) {
            card.invalidate();
        }
    }

    /** The car tells its screens who is calling. Main thread. */
    static void called(String s, long at) {
        if (s.length() == 0) {
            return;
        }
        heard = s;
        heardAt = at;
        if (answerAt != 0 && at >= answerAt) {
            call(s);
        }
    }

    private static boolean add() {
        WindowManager w = (WindowManager) app.getSystemService(Context.WINDOW_SERVICE);
        DisplayMetrics m = new DisplayMetrics();
        w.getDefaultDisplay().getRealMetrics(m);
        float k = m.widthPixels / 1920f;
        for (int type : new int[]{WindowManager.LayoutParams.TYPE_SYSTEM_ALERT, WindowManager.LayoutParams.TYPE_TOAST}) {
            WindowManager.LayoutParams p = new WindowManager.LayoutParams(Math.round(WIDE * k), Math.round(TALL * k), type,
                    WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE | WindowManager.LayoutParams.FLAG_NOT_TOUCH_MODAL | WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN, -3);
            p.gravity = Gravity.TOP | Gravity.CENTER_HORIZONTAL;
            p.y = Math.round(16 * k);
            p.setTitle("KmDial");
            Card c = new Card(app);
            try {
                w.addView(c, p);
                card = c;
                return true;
            } catch (Throwable e) {
                Log.w("KmDial", "window " + type + ": " + e);
            }
        }
        return false;
    }

    private static void away() {
        Card c = card;
        card = null;
        if (c != null) {
            try {
                ((WindowManager) app.getSystemService(Context.WINDOW_SERVICE)).removeViewImmediate(c);
            } catch (Throwable e) {
                Log.w("KmDial", "away: " + e);
            }
        }
    }

    static final class Card extends View {
        private static final int DROP = 2;
        private static final int TAKE = 3;
        private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF r = new RectF();
        private final Path phone = new Path();
        private final Typeface bold = Typeface.create("sans-serif", Typeface.BOLD);
        private final Typeface plain = Typeface.create("sans-serif", Typeface.NORMAL);
        private boolean ring = true;
        /** Made by the driver: the car is not told when the other side answers. */
        private boolean own;
        private long since;
        private int held;
        private int sent;
        private long sentAt;

        Card(Context c) {
            super(c);
            // a handset lying on its back, 48 wide around 0,0
            phone.moveTo(-24, 4);
            phone.cubicTo(-24, -12, 24, -12, 24, 4);
            phone.lineTo(24, 9);
            phone.cubicTo(24, 12, 22, 13, 19, 13);
            phone.lineTo(12, 11);
            phone.cubicTo(9, 10, 9, 8, 9, 5);
            phone.lineTo(9, 1);
            phone.cubicTo(3, -1, -3, -1, -9, 1);
            phone.lineTo(-9, 5);
            phone.cubicTo(-9, 8, -9, 10, -12, 11);
            phone.lineTo(-19, 13);
            phone.cubicTo(-22, 13, -24, 12, -24, 9);
            phone.close();
        }

        void state(boolean ringing, long talked) {
            if (!ringing && (ring || since == 0)) {
                since = SystemClock.elapsedRealtime() - talked;
            }
            if (ringing != ring) {
                sent = 0;
            }
            ring = ringing;
            invalidate();
        }

        /** Where a button lies, false when it is not there now. */
        private boolean place(int id) {
            float x = id == DROP && ring ? 358 : 460;
            float half = 43;
            r.set(x - half, TALL / 2 - half, x + half, TALL / 2 + half);
            return id == DROP || ring;
        }

        private int hit(float x, float y) {
            float k = getWidth() / WIDE;
            for (int id = TAKE; id >= DROP; id--) {
                if (place(id) && x / k >= r.left - 7 && x / k <= r.right + 7 && y / k >= 8 && y / k <= TALL - 8) {
                    return id;
                }
            }
            return 0;
        }

        @Override
        public boolean onTouchEvent(MotionEvent e) {
            int a = e.getActionMasked();
            int at = hit(e.getX(), e.getY());
            if (a == MotionEvent.ACTION_DOWN) {
                held = at;
            } else if (a == MotionEvent.ACTION_CANCEL || a == MotionEvent.ACTION_MOVE && at != held) {
                held = 0;
            } else if (a == MotionEvent.ACTION_UP) {
                int did = held;
                held = 0;
                if (did != 0 && did == at && (sent == 0 || SystemClock.elapsedRealtime() - sentAt > 4000)) {
                    sent = did;
                    sentAt = SystemClock.elapsedRealtime();
                    say(did == TAKE ? "take" : "drop");
                }
            }
            invalidate();
            return true;
        }

        /** As large as the room allows; leaves the size in p. */
        private String fit(String s, float room) {
            p.setTypeface(bold);
            float size = 42;
            p.setTextSize(size);
            while (size > 28 && p.measureText(s) > room) {
                size -= 2;
                p.setTextSize(size);
            }
            if (p.measureText(s) <= room) {
                return s;
            }
            int n = s.length();
            while (n > 1 && p.measureText(s.substring(0, n).trim() + "…") > room) {
                n--;
            }
            return s.substring(0, n).trim() + "…";
        }

        private void write(Canvas c, String s, float x, float y, float size, int colour, boolean thick, boolean middle) {
            p.setStyle(Paint.Style.FILL);
            p.setTypeface(thick ? bold : plain);
            p.setTextSize(size);
            p.setColor(colour);
            p.setTextAlign(middle ? Paint.Align.CENTER : Paint.Align.LEFT);
            c.drawText(s, x, y, p);
        }

        /** A round button: a lifted handset, or a handset put down. */
        private void button(Canvas c, int id, int colour, int ink) {
            if (!place(id)) {
                return;
            }
            p.setStyle(Paint.Style.FILL);
            p.setColor(colour);
            p.setAlpha(held == id ? 170 : 255);
            c.drawCircle(r.centerX(), r.centerY(), r.width() / 2, p);
            p.setColor(ink);
            c.save();
            c.translate(r.centerX(), r.centerY());
            if (id == TAKE) {
                c.rotate(-135);
            }
            c.scale(1.16f, 1.16f);
            c.drawPath(phone, p);
            c.restore();
        }

        @Override
        protected void onDraw(Canvas c) {
            long now = SystemClock.elapsedRealtime();
            boolean day = DayTheme.isDay();
            float k = getWidth() / WIDE;
            c.save();
            c.scale(k, k);
            r.set(2, 2, WIDE - 2, TALL - 2);
            p.setStyle(Paint.Style.FILL);
            p.setColor(day ? 0xfaffffff : 0xfa161c26);
            c.drawRoundRect(r, 30, 30, p);
            p.setStyle(Paint.Style.STROKE);
            p.setStrokeWidth(2);
            p.setColor(day ? 0xffcfd6de : 0xff3a4656);
            c.drawRoundRect(r, 30, 30, p);
            int ink = day ? 0xff161c24 : 0xfff4f7fb;
            int soft = day ? 0xff55606c : 0xffb3bfcc;
            boolean waits = sent != 0 && now - sentAt < 4000;
            long t = Math.max(0, now - since) / 1000;
            String clock = String.format(Locale.US, "%d:%02d", t / 60, t % 60);
            String does = waits ? sent == TAKE ? "받는 중" : "끊는 중" : ring ? "전화가 왔어요" : own ? "거는 전화" : "통화 중";
            float room = (ring ? 315 : 417) - 30 - 12;
            if (name.length() > 0) {
                write(c, fit(name, room), 30, 64, p.getTextSize(), ink, true, false);
                write(c, ring || waits || own ? does : does + "  " + clock, 30, 98, 23, soft, false, false);
            } else {
                write(c, does, 30, 62, 35, ink, true, false);
                write(c, !ring ? own ? "" : clock : now - ringAt < 5000 ? "누구인지 확인하는 중" : "이름을 확인하지 못했어요", 30, 97, ring ? 22 : 25, soft, false, false);
            }
            button(c, DROP, 0xffd93a31, 0xffffffff);
            button(c, TAKE, 0xff1b8a4b, 0xffffffff);
            c.restore();
            if (!ring || waits || name.length() == 0 && now - ringAt < 5000) {
                postInvalidateDelayed(waits || ring ? 500 : 1000 - (now - since) % 1000);
            }
        }
    }
}

package @PKG@;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.net.LocalSocket;
import android.net.LocalSocketAddress;
import android.os.Bundle;
import android.os.SystemClock;
import android.util.Log;
import android.view.View;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;

/** The stock navigation's guidance on the 2D map, and the tyre pressures of the vehicle network. Both come from the home launcher's service. */
final class KmGuide {
    private static final String SOCKET = "gen5w_launcher_live";
    private static final List<WeakReference<View>> VIEWS = new ArrayList<WeakReference<View>>();
    private static final Path ARROW = new Path();
    private static final RectF BOX = new RectF();
    private static final Paint P = new Paint(Paint.ANTI_ALIAS_FLAG);
    static final float TALL = 54f;
    private static final float EDGE = 7f;
    private static volatile LocalSocket socket;
    private static Thread reader;
    private static volatile long guideAt;
    private static volatile long toldAt;
    private static volatile int angle = -1;
    private static volatile int turn = -1;
    private static volatile int left = -1;
    private static volatile String name = "";
    private static volatile Ahead ahead;
    private static volatile int time;
    private static volatile long timeAt;
    private static volatile String tyres;
    private static volatile long tyresAt;
    private static volatile int hold = -1;

    private KmGuide() {
    }

    /** The junctions on the navigation's own path: metres from the car and the angle of the path there, clockwise from straight on. */
    static final class Ahead {
        float[] at;
        int[] turn;
        float until;
        /** The navigation says that it guides on this path. */
        boolean route;
        long told;

        /** As it is now, after some metres more. */
        Ahead after(float metres) {
            Ahead a = new Ahead();
            a.turn = turn;
            a.told = told;
            a.route = route;
            a.until = until - metres;
            a.at = new float[at.length];
            for (int i = 0; i < at.length; i++) {
                a.at[i] = at[i] - metres;
            }
            return a;
        }

        static Ahead of(String l, long now) {
            String[] s = l.split("\\|", -1);
            if (s.length < 3 || s[2].length() == 0) {
                return null;
            }
            try {
                String[] b = s[2].split(",");
                Ahead a = new Ahead();
                a.until = Integer.parseInt(s[1]);
                a.route = s.length > 3 && s[3].equals("1");
                a.told = now;
                a.at = new float[b.length];
                a.turn = new int[b.length];
                for (int i = 0; i < b.length; i++) {
                    int k = b[i].indexOf(':');
                    a.at[i] = Integer.parseInt(b[i].substring(0, k));
                    a.turn[i] = Integer.parseInt(b[i].substring(k + 1));
                }
                return a;
            } catch (RuntimeException e) {
                return null;
            }
        }
    }

    /** The path ahead now, or null when it is not told. */
    static Ahead ahead(float speed, long now) {
        Ahead a = ahead;
        return a == null || now - a.told > 6000 ? null : a.after(speed / 3.6f * Math.min(2.5f, (now - a.told) / 1000f));
    }

    /** A screen that shows these values came up or went away. */
    static synchronized void want(View v, boolean on) {
        for (Iterator<WeakReference<View>> i = VIEWS.iterator(); i.hasNext(); ) {
            View old = i.next().get();
            if (old == null || old == v) {
                i.remove();
            }
        }
        if (on) {
            VIEWS.add(new WeakReference<View>(v));
            if (reader == null) {
                reader = new Thread("km-guide") {
                    @Override
                    public void run() {
                        follow(this);
                    }
                };
                reader.setDaemon(true);
                reader.start();
            }
        } else if (VIEWS.isEmpty()) {
            reader = null;
            close(socket);
        }
    }

    /** The drive mode as the home service hears it: 2 ECO, 3 SPORT, 5 SMART, -1 not known. */
    static volatile int drive = -1;
    /** Told on the reading thread when the line above came. */
    static volatile Runnable onDrive;
    /** The music of before is to go on (svc.KmPlay): of CarPlay 1, of Bluetooth 2. The home launcher alone has it. */
    interface Music {
        void play(int kind, int number);

        /** That one is not wanted any more. */
        void taken(int number);
    }

    static volatile Music onPlay;
    /** What the home launcher shows, for the log of the home service. */
    private static volatile String page = "";
    private static final boolean HOME = KmGuide.class.getName().startsWith("com.gen5w.");

    /** To the home service. Lost when it is not there. */
    static void say(String l) {
        LocalSocket s = socket;
        try {
            if (s != null) {
                synchronized (KmGuide.class) {
                    s.getOutputStream().write((l + "\n").getBytes("UTF-8"));
                }
            }
        } catch (Throwable e) {
            Log.d("KmGuide", "say: " + e);
        }
    }

    static void page(String p) {
        if (!p.equals(page)) {
            page = p;
            say("P|" + p);
        }
    }

    /** AUTO HOLD: 0 off, 1 on, 2 holding the car, -1 not known. */
    static int hold() {
        return hold;
    }

    private static void close(LocalSocket s) {
        try {
            if (s != null) {
                s.shutdownInput();
                s.close();
            }
        } catch (Throwable e) {
        }
    }

    private static void follow(Thread me) {
        while (reader == me) {
            LocalSocket s = new LocalSocket();
            try {
                s.connect(new LocalSocketAddress(SOCKET));
                synchronized (KmGuide.class) {
                    // nobody closes one that is not known here
                    if (reader != me) {
                        break;
                    }
                    socket = s;
                }
                if (HOME) {
                    say("R|home");
                    say("P|" + page);
                }
                BufferedReader r = new BufferedReader(new InputStreamReader(s.getInputStream(), "UTF-8"), 512);
                for (String l; (l = r.readLine()) != null && heard(me, l); ) {
                    // on
                }
            } catch (Throwable e) {
                Log.d("KmGuide", "" + e);
            } finally {
                close(s);
                synchronized (KmGuide.class) {
                    // another reader has begun meanwhile: what is known now is what it was told
                    if (socket == s) {
                        socket = null;
                    }
                    if (reader == me || reader == null) {
                        drive = -1;
                        if (hold != -1) {
                            hold = -1;
                            redraw();
                        }
                    }
                }
            }
            if (reader == me) {
                SystemClock.sleep(5000L);
            }
        }
    }

    private static synchronized void redraw() {
        for (WeakReference<View> w : VIEWS) {
            View v = w.get();
            if (v != null) {
                v.postInvalidate();
            }
        }
    }

    /**
     * One line, from the connection of this reader: false when another reader has begun meanwhile. Whether it still counts is asked under the same lock
     * under which it is taken over and another reader begins. Asked before the reading alone, a last line of the old connection that was held up came
     * after what the new one had been told, and stood there until the value changed again: AUTO HOLD green while it was off (GitHub PR 3).
     */
    private static boolean heard(Thread me, String l) {
        boolean draws;
        synchronized (KmGuide.class) {
            if (reader != me) {
                return false;
            }
            draws = line(l, SystemClock.elapsedRealtime());
        }
        tell(l);
        if (draws) {
            redraw();
        }
        return true;
    }

    /** Those who want to know of it at once; not under the lock. */
    private static void tell(String l) {
        if (l.startsWith("D|")) {
            Runnable r = onDrive;
            if (r != null) {
                r.run();
            }
        } else if (l.startsWith("M|") || l.startsWith("N|")) {
            Music r = onPlay;
            try {
                String[] s = l.split("\\|");
                if (r != null && l.startsWith("M|")) {
                    r.play(Integer.parseInt(s[1]), Integer.parseInt(s[2]));
                } else if (r != null) {
                    r.taken(Integer.parseInt(s[1]));
                }
            } catch (RuntimeException e) {
                Log.w("KmGuide", l + ": " + e);
            }
        }
    }

    /** True when something on the screen changes. */
    static boolean line(String l, long now) {
        if (l.startsWith("T|")) {
            String t = l.substring(2);
            boolean other = !t.equals(tyres);
            tyres = t;
            tyresAt = now;
            return other;
        }
        if (l.startsWith("A|")) {
            int was = hold;
            try {
                hold = Integer.parseInt(l.substring(2).trim());
            } catch (NumberFormatException e) {
                hold = -1;
            }
            return was != hold;
        }
        if (l.startsWith("D|")) {
            try {
                drive = Integer.parseInt(l.substring(2).trim());
            } catch (NumberFormatException e) {
                drive = -1;
            }
            return false;
        }
        if (l.startsWith("P|")) {
            ahead = Ahead.of(l, now);
            return false;
        }
        if (!l.startsWith("G|")) {
            return false;
        }
        String[] s = l.split("\\|", -1);
        String before = angle + "," + turn + "," + left + "," + name;
        boolean was = on(now);
        if (s.length < 5) {
            left = -1;
        } else {
            try {
                angle = Integer.parseInt(s[1]);
                turn = Integer.parseInt(s[2]);
                left = Integer.parseInt(s[3]);
                name = s[4];
            } catch (NumberFormatException e) {
                left = -1;
            }
        }
        if (!before.equals(angle + "," + turn + "," + left + "," + name)) {
            toldAt = now;
        }
        guideAt = now;
        return was != on(now) || !before.equals(angle + "," + turn + "," + left + "," + name);
    }

    static boolean on(long now) {
        return left > 0 && now - guideAt < 9000;
    }

    static int angle() {
        return angle;
    }

    static String told() {
        return turn + "/" + left;
    }

    /** Metres to the turn now: what was told, less what was driven since. */
    static int metres(float speed, long now) {
        return turn < 0 ? -1 : Math.max(0, turn - Math.round(speed / 3.6f * Math.min(2f, (now - toldAt) / 1000f)));
    }

    /** The remaining time comes with the position that the navigation sends. */
    static void trip(Bundle b) {
        try {
            Object t = b.get("com.hkmc.telematics.gis.extra.DestRemainTime");
            time = t == null ? 0 : (int) Double.parseDouble(String.valueOf(t).trim());
            timeAt = SystemClock.elapsedRealtime();
        } catch (Throwable e) {
            time = 0;
        }
    }

    /** Minutes left: the unit is not written down anywhere, so only the one that makes a believable speed counts. */
    static int minutes(int metres, int time) {
        if (metres < 1000 || time <= 0) {
            return -1;
        }
        for (float per : new float[]{1f, 1 / 60f}) {
            float m = time * per;
            float speed = metres * 0.06f / m;
            if (speed >= 6 && speed <= 125) {
                return Math.max(1, Math.round(m));
            }
        }
        return -1;
    }

    /** "35/34/35/34", or what was known before. */
    static String tyres(String known) {
        String t = tyres;
        return t != null && SystemClock.elapsedRealtime() - tyresAt < 600000 ? t : known;
    }

    /** Each wheel for itself: what the OBD adapter does not know comes from the vehicle network (psi, or kPa in "known"), and one not known there stays open. */
    static double[] fill(double[] of, String known) {
        String t = tyres(known);
        String[] w = t == null ? new String[0] : t.split("/");
        for (int i = 0; w.length == 4 && i < 4; i++) {
            if (of[i] == of[i]) {
                continue;
            }
            try {
                double v = Double.parseDouble(w[i].trim());
                of[i] = v >= 5 && v <= 80 ? v : v >= 100 && v <= 483 ? v / 6.895 : Double.NaN;
            } catch (NumberFormatException e) {
                of[i] = Double.NaN;
            }
        }
        return of;
    }

    static String far(int m) {
        if (m < 0) {
            return "";
        }
        if (m < 1000) {
            return (m >= 100 ? m / 10 * 10 : m) + " m";
        }
        return m < 100000 ? String.format(Locale.US, "%.1f km", m / 1000f) : m / 1000 + " km";
    }

    /** Keeps the names on the map out from under the card. */
    static void room(List<RectF> taken, View v) {
        if (on(SystemClock.elapsedRealtime())) {
            taken.add(new RectF(0, low(v.getHeight()) - 14, v.getWidth(), v.getHeight()));
        }
    }

    /** The map's own line of small print moves up over the card while there is one. */
    static float low(float y) {
        return on(SystemClock.elapsedRealtime()) ? y - TALL - EDGE : y;
    }

    /** All that is left to the destination, in metres; -1 when not told. */
    static int rest() {
        return left;
    }

    /** One line at the lower edge: the arrow, how far, what, and what is left. */
    static void draw(Canvas c, View v) {
        long now = SystemClock.elapsedRealtime();
        if (!on(now)) {
            return;
        }
        int to = angle;
        int next = turn;
        float tall = TALL;
        float right = Math.min(v.getWidth() - 12, 12 + 560);
        float y = v.getHeight() - EDGE - tall;
        BOX.set(12, y, right, y + tall);
        P.setStyle(Paint.Style.FILL);
        P.setColor(DayTheme.isDay() ? 0xf2145fd0 : 0xf2103f8c);
        c.drawRoundRect(BOX, 16, 16, P);
        c.save();
        c.translate(46, y + tall / 2);
        c.scale(0.58f, 0.58f);
        arrow(c, 0, 0, to);
        c.restore();
        P.setTextAlign(Paint.Align.LEFT);
        int min = now - timeAt < 5000 ? minutes(left, time) : -1;
        String end = far(left) + (min < 0 || v.getWidth() < 480 ? "" : " · " + (min >= 60 ? min / 60 + "시간 " + min % 60 + "분" : min + "분"));
        P.setTypeface(Typeface.DEFAULT);
        P.setTextSize(21);
        float w = P.measureText(end);
        text(c, end, right - 16 - w, y + 35, 21, 0xffcfe0ff, w + 2, false);
        String big = to == 4000 ? "경로 다시 찾는 중" : next >= 0 ? far(next) : "길안내 중";
        float x = 80;
        float room = right - 32 - w - x;
        text(c, big, x, y + 37, 29, 0xffffffff, room, true);
        P.setTypeface(Typeface.DEFAULT_BOLD);
        P.setTextSize(29);
        float after = x + P.measureText(big) + 12;
        String what = to == 4000 ? "" : name.length() > 0 ? name : words(to);
        if (what.length() > 0 && x + room - after > 60) {
            text(c, what, after, y + 36, 22, 0xffffffff, x + room - after, true);
        }
    }

    static String words(int a) {
        return a == 1000 || a == 1001 ? "유턴" : a >= 2000 && a < 3000 ? "회전교차로" : a < 0 || a > 359 ? "" : a < 15 || a > 345 ? "직진"
                : a <= 50 ? "오른쪽 방향" : a <= 180 ? "우회전" : a >= 310 ? "왼쪽 방향" : "좌회전";
    }

    private static void text(Canvas c, String s, float x, float y, float size, int colour, float room, boolean bold) {
        P.setTypeface(bold ? Typeface.DEFAULT_BOLD : Typeface.DEFAULT);
        P.setTextSize(size);
        P.setColor(colour);
        float w = P.measureText(s);
        if (w > room) {
            if (w * 0.72f > room) {
                s = s.substring(0, Math.max(1, P.breakText(s, true, room / 0.72f - size, null))) + "…";
            }
            P.setTextSize(size * Math.max(0.72f, room / w));
        }
        c.drawText(s, x, y, P);
    }

    /** The road comes from below; the arrow leaves at the angle, clockwise from straight on. */
    private static void arrow(Canvas c, float x, float y, int a) {
        c.save();
        c.translate(x, y);
        P.setColor(0xffffffff);
        P.setStrokeWidth(9);
        P.setStrokeCap(Paint.Cap.ROUND);
        P.setStrokeJoin(Paint.Join.ROUND);
        ARROW.rewind();
        float hx;
        float hy;
        float turned;
        if (a == 1000 || a == 1001) {
            float k = a == 1000 ? -1 : 1;
            P.setStyle(Paint.Style.STROKE);
            BOX.set(-17, -28, 17, 6);
            ARROW.moveTo(-17 * k, 30);
            ARROW.lineTo(-17 * k, -11);
            ARROW.arcTo(BOX, k > 0 ? 180 : 0, k > 0 ? 180 : -180, false);
            ARROW.lineTo(17 * k, 6);
            c.drawPath(ARROW, P);
            hx = 17 * k;
            hy = 10;
            turned = 180;
        } else if (a >= 2000 && a < 3000) {
            P.setStyle(Paint.Style.STROKE);
            c.drawCircle(0, -4, 17, P);
            c.drawLine(0, 13, 0, 32, P);
            hx = 0;
            hy = -24;
            turned = 0;
        } else if (a < 0 || a == 4000) {
            P.setStyle(Paint.Style.STROKE);
            for (int i = 0; i < 4; i++) {
                c.drawPoint(0, 30 - 15 * i, P);
            }
            hx = 0;
            hy = -20;
            turned = 0;
        } else {
            double r = Math.toRadians(a);
            float sin = (float) Math.sin(r);
            float cos = (float) Math.cos(r);
            boolean back = a > 100 && a < 260;
            float bend = a < 15 || a > 345 ? 0 : back ? -20 : 4;
            float long1 = back ? 34 : 23;
            P.setStyle(Paint.Style.STROKE);
            float shift = -sin * (back ? 18 : 9);
            ARROW.moveTo(shift, 32);
            ARROW.lineTo(shift, bend);
            hx = shift + sin * long1;
            hy = bend - cos * long1;
            ARROW.lineTo(hx, hy);
            c.drawPath(ARROW, P);
            turned = a;
        }
        P.setStyle(Paint.Style.FILL);
        c.translate(hx, hy);
        c.rotate(turned);
        ARROW.rewind();
        ARROW.moveTo(0, -18);
        ARROW.lineTo(17, 5);
        ARROW.lineTo(-17, 5);
        ARROW.close();
        c.drawPath(ARROW, P);
        c.restore();
    }
}

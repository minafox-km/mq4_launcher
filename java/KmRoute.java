package @PKG@;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.os.SystemClock;
import android.util.Log;

/**
 * Paints the way on the 2D map. The navigation tells the car every junction of its path for two kilometres and how the path turns there; laid over the
 * roads of this map that is the whole way up to the edge. Without that list only the way to the next turn is painted.
 */
final class KmRoute {
    private static final float REACH = 950f;
    /** The most that is looked at, for the far view at high speed. */
    private static final float FAR = 2200f;
    private static final float ROOM = 40f;
    /** Beyond this the road before the turn has too many ways to be sure. */
    private static final int SURE = 700;
    private static final Path LINE = new Path();
    private static final float[] CUT = new float[4];
    private static final Path HEAD = new Path();
    private static final Paint P = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static KmWay way;
    private static MapPack from;
    private static volatile boolean busy;
    private static volatile Shown found;
    private static volatile long foundAt;
    private static volatile int foundTo;
    /** The path and the guidance have agreed at the last turn that both told. */
    private static boolean agreed;
    /** So long the last whole way stays while the car keeps to it, should a look find none. */
    private static final long HOLD = 20000;
    private static long wholeAt;
    private static int sign = -1;
    static int why;
    static boolean told;
    private static double turnX = Double.NaN;
    private static double turnY;
    private static int turnTo;
    private static int turnLeft;
    private static long doneFix;
    private static String doneFor = "";

    /** What is painted, in the map's units. */
    static final class Shown {
        double[] p;
        int turn;
        int tip;
        boolean stop;
        boolean back;
    }

    private KmRoute() {
    }

    /** Whether the whole way to the edge is painted now, from the navigation's own list. */
    static boolean whole(long now) {
        return found != null && told && now - foundAt < 6000;
    }

    static void draw(Canvas c, final FlatMap f) {
        long now = SystemClock.elapsedRealtime();
        FlatMap.Sheet sheet = f.sheet;
        final MapPack pack = f.pack;
        if (!KmGuide.on(now) || sheet == null || pack == null || !f.fixed) {
            found = null;
            agreed = agreed && KmGuide.on(now);
            return;
        }
        final int to = KmGuide.angle();
        final int metres = KmGuide.metres(f.speed, now);
        String what = to + "," + KmGuide.told();
        if (!busy && (f.fixAt != doneFix || !what.equals(doneFor))) {
            busy = true;
            doneFix = f.fixAt;
            doneFor = what;
            final double x = f.toX;
            final double y = f.toY;
            final float h = f.toH;
            final float near = (float) (sheet.scale / MapPack.metre(y));
            final float leg = 50 / near;
            // from the car to the farthest corner, and what is driven until the next look
            final float edge = (float) Math.hypot(f.getWidth() / 2f, f.getHeight() * 0.64f) / near + 60;
            final int rest = KmGuide.rest();
            final KmGuide.Ahead ahead = KmGuide.ahead(f.speed, now);
            FlatMap.worker.post(new Runnable() {
                @Override
                public void run() {
                    try {
                        look(pack, x, y, h, metres, to, leg, edge, rest, ahead);
                    } catch (Throwable e) {
                        Log.w("KmRoute", "look: ", e);
                        way = null;
                        found = null;
                    }
                    busy = false;
                    f.postInvalidate();
                }
            });
        }
        Shown p = found;
        if (p == null || p.p.length < 4 || now - foundAt > 6000 || !told && foundTo != to) {
            return;
        }
        float part = f.fixAt == 0 ? 1 : Math.max(0, Math.min(1, (SystemClock.uptimeMillis() - f.fixAt) / 1000f));
        paint(c, p, f.fromX + (f.toX - f.fromX) * part, f.fromY + (f.toY - f.fromY) * part,
                f.fromH + FlatMap.turn(f.fromH, f.toH) * part, sheet.scale, f.getWidth(), f.getHeight(), f.level, DayTheme.isDay());
    }

    private static void look(MapPack pack, double x, double y, float heading, int metres, int to, float leg, float edge, int rest, KmGuide.Ahead ahead) throws Exception {
        double metre = MapPack.metre(y);
        float reach = Math.min(FAR, Math.max(REACH, (float) Math.ceil((edge + 330) / 100) * 100));
        if (way == null || from != pack || way.radius != reach || Math.hypot(x - way.midX, y - way.midY) * metre > 300) {
            KmWay w = new KmWay(x, y, metre, reach);
            // in the far view the map does not show the smallest roads either
            int most = reach > 1200 ? 5 : 6;
            int r = (int) (reach / metre);
            for (int i = (int) (x - r) >> 16; i <= (int) (x + r) >> 16; i++) {
                for (int j = (int) (y - r) >> 16; j <= (int) (y + r) >> 16; j++) {
                    MapPack.Tile t = pack.tile(i, j, 6, false);
                    if (t != null) {
                        for (MapPack.Shape s : t.roads) {
                            if (s.kind <= most) {
                                w.add(s.rings[0], s.kind, s.name);
                            }
                        }
                    }
                }
            }
            w.join();
            way = w;
            from = pack;
        }
        way.leg = leg;
        way.edge = 0;
        way.rest = rest > 0 ? rest : Float.MAX_VALUE;
        way.stopAt = Float.MAX_VALUE;
        float cx = (float) ((x - way.midX) * metre);
        float cy = (float) ((y - way.midY) * metre);
        boolean old = turnX == turnX && turnTo == to && metres >= 0 && metres <= turnLeft + 60;
        boolean turns = metres >= 0 && (to >= 15 && to <= 345 || to >= 1000 && to < 4000);
        KmWay.Line l = null;
        boolean route = ahead != null && ahead.route;
        if (route) {
            // the guidance rounds its metres and has only a few directions: it says which junction it speaks of, not whether the path is right
            Float calm = fits(ahead, metres, to);
            way.edge = edge;
            l = way.follow(cx, cy, heading, ahead.at, ahead.turn, ahead.until, calm == null ? 0 : calm, sign);
            if (l == null && calm != null && calm != 0) {
                l = way.follow(cx, cy, heading, ahead.at, ahead.turn, ahead.until, 0, sign);
            }
            way.edge = 0;
        }
        long now = SystemClock.elapsedRealtime();
        why = ahead == null ? 1 : !route ? 2 : l == null ? 3 : 0;
        if (l != null) {
            wholeAt = now;
        } else if (route && told && found != null && now - wholeAt < HOLD && keeps(found.p, x, y, metre, Math.min(edge, 150))) {
            why = 4;
            foundAt = now;
            return;
        }
        told = l != null;
        if (l != null) {
            turnX = Double.NaN;
        } else if (turns && metres <= SURE) {
            l = way.find(cx, cy, heading, metres, to, REACH, old ? (float) ((turnX - way.midX) * metre) : Float.NaN, old ? (float) ((turnY - way.midY) * metre) : 0);
        }
        if (told) {
            // the whole way is there
        } else if (l != null && l.turn >= 0) {
            turnX = way.midX + l.xy[2 * l.turn] / metre;
            turnY = way.midY + l.xy[2 * l.turn + 1] / metre;
            turnTo = to;
            turnLeft = metres;
        } else {
            turnX = Double.NaN;
            way.stopAt = turns ? metres : Float.MAX_VALUE;
            l = null;
            for (float view = Math.min(turns ? metres : 300, edge); l == null && view > 15; view = view > 40 ? view / 3 : 0) {
                l = way.find(cx, cy, heading, -1, -1, view, Float.NaN, 0);
            }
        }
        if (l == null) {
            found = null;
            return;
        }
        Shown n = new Shown();
        double[] p = new double[l.xy.length];
        for (int i = 0; i + 1 < p.length; i += 2) {
            p[i] = way.midX + l.xy[i] / metre;
            p[i + 1] = way.midY + l.xy[i + 1] / metre;
        }
        n.p = p;
        n.turn = l.turn;
        n.tip = l.tip > 0 ? l.tip : l.sure;
        n.stop = l.stop;
        n.back = to == 1000 || to == 1001;
        foundTo = to;
        foundAt = SystemClock.elapsedRealtime();
        found = n;
    }

    /** Whether the car is still on this line, with some of it ahead. */
    static boolean keeps(double[] p, double x, double y, double metre, float ahead) {
        double least = 1e9;
        double left = 0;
        double all = 0;
        for (int i = p.length - 4; i >= 0; i -= 2) {
            double ex = (p[i + 2] - p[i]) * metre;
            double ey = (p[i + 3] - p[i + 1]) * metre;
            double qx = (x - p[i]) * metre;
            double qy = (y - p[i + 1]) * metre;
            double l = ex * ex + ey * ey;
            double t = l == 0 ? 0 : Math.max(0, Math.min(1, (qx * ex + qy * ey) / l));
            double d = Math.hypot(qx - t * ex, qy - t * ey);
            double s = Math.sqrt(l);
            if (d < least) {
                least = d;
                left = all + (1 - t) * s;
            }
            all += s;
        }
        return least <= 22 && left >= ahead;
    }

    /** Whether the path turns where the guidance says: how much farther it lies than told, or null when the two do not agree. */
    static Float fits(KmGuide.Ahead a, int metres, int to) {
        boolean bend = to >= 15 && to <= 345;
        sign = -1;
        if (metres < 0 || metres > a.until - 30 || !bend && (to < 1000 || to >= 3000)) {
            return agreed ? 0f : null;
        }
        float best = 0;
        double least = 99;
        sign = -1;
        for (int i = 0; i < a.at.length; i++) {
            float off = metres - a.at[i];
            float room = 25 + 0.07f * metres;
            float wrong = bend ? Math.abs(((to - a.turn[i]) % 360 + 540) % 360 - 180) : to < 2000 ? 180 - Math.abs(a.turn[i]) : 0;
            if (Math.abs(off) <= room && wrong <= 50) {
                double c = off * off / (room * room) + wrong * wrong / 1600;
                if (c < least) {
                    least = c;
                    best = off;
                    sign = i;
                }
            }
        }
        agreed = least < 99;
        return agreed ? (Float) best : null;
    }

    /** Keeps the part from a to b that is seen (with some room around) in CUT; false: none. Paths far larger than the screen would not be drawn at all. */
    private static boolean seen(float ax, float ay, float bx, float by, float w, float h) {
        float from = 0;
        float to = 1;
        float dx = bx - ax;
        float dy = by - ay;
        for (int i = 0; i < 4; i++) {
            float d = i == 0 ? -dx : i == 1 ? dx : i == 2 ? -dy : dy;
            float q = i == 0 ? ax + ROOM : i == 1 ? w + ROOM - ax : i == 2 ? ay + ROOM : h + ROOM - ay;
            if (d == 0) {
                if (q < 0) {
                    return false;
                }
            } else if (d < 0) {
                from = Math.max(from, q / d);
            } else {
                to = Math.min(to, q / d);
            }
        }
        CUT[0] = ax + from * dx;
        CUT[1] = ay + from * dy;
        CUT[2] = ax + to * dx;
        CUT[3] = ay + to * dy;
        return from <= to;
    }

    /** Puts the points from (fx, fy) over first up to last into the path. */
    private static void trace(Path path, float[] s, float fx, float fy, int first, int last, float w, float h) {
        path.rewind();
        float ax = fx;
        float ay = fy;
        float ex = Float.NaN;
        float ey = Float.NaN;
        for (int i = first; i <= last; i++) {
            float bx = s[2 * i];
            float by = s[2 * i + 1];
            if (seen(ax, ay, bx, by, w, h)) {
                if (CUT[0] != ex || CUT[1] != ey) {
                    path.moveTo(CUT[0], CUT[1]);
                }
                path.lineTo(CUT[2], CUT[3]);
                ex = CUT[2];
                ey = CUT[3];
            }
            ax = bx;
            ay = by;
        }
    }

    /** The points (map units) as the map lies now: the car at x, y of the screen, its heading up. */
    static void paint(Canvas c, Shown n, double carX, double carY, float heading, double scale, float w, float h, int level, boolean day) {
        double[] p = n.p;
        float x = w / 2;
        float y = h * 0.64f;
        double r = Math.toRadians(-heading);
        float cos = (float) Math.cos(r);
        float sin = (float) Math.sin(r);
        int first = -1;
        float fx = 0;
        float fy = 0;
        double least = 45 * 45;
        float gone = 0;
        float[] s = new float[p.length];
        for (int i = 0; i + 1 < p.length; i += 2) {
            float dx = (float) ((p[i] - carX) * scale);
            float dy = (float) ((p[i + 1] - carY) * scale);
            s[i] = x + dx * cos - dy * sin;
            s[i + 1] = y + dx * sin + dy * cos;
            if (i > 0 && gone < 260) {
                float ex = s[i] - s[i - 2];
                float ey = s[i + 1] - s[i - 1];
                float l = ex * ex + ey * ey;
                float t = l == 0 ? 0 : Math.max(0, Math.min(1, ((x - s[i - 2]) * ex + (y - s[i - 1]) * ey) / l));
                float qx = s[i - 2] + t * ex;
                float qy = s[i - 1] + t * ey;
                double d = (qx - x) * (qx - x) + (qy - y) * (qy - y);
                // a line that comes back beside itself: the part before the turn counts
                if (d < least && (first < 0 || !n.back || i / 2 <= n.turn)) {
                    least = d;
                    first = i / 2;
                    fx = qx;
                    fy = qy;
                }
                gone += Math.sqrt(l);
            }
        }
        if (first < 0) {
            return;
        }
        int last = s.length / 2 - 1;
        trace(LINE, s, fx, fy, first, last, w, h);
        float wide = (level == 0 ? 13 : level == 1 ? 10 : 8) * KmZoom.wider();
        int edge = day ? 0xffffffff : 0xff081426;
        P.setStrokeCap(Paint.Cap.ROUND);
        P.setStrokeJoin(Paint.Join.ROUND);
        P.setStyle(Paint.Style.STROKE);
        P.setStrokeWidth(wide + 6);
        P.setColor(edge);
        c.drawPath(LINE, P);
        P.setStrokeWidth(wide);
        P.setColor(day ? 0xff1a66ff : 0xff3f8cff);
        c.drawPath(LINE, P);
        int tip = Math.min(n.tip, last);
        if (n.turn >= first && n.turn < tip) {
            arrow(c, s, fx, fy, first, n.turn, tip, wide);
        }
        if (n.stop) {
            P.setStyle(Paint.Style.FILL);
            P.setColor(edge);
            c.drawCircle(s[2 * last], s[2 * last + 1], wide * 0.95f + 3, P);
            P.setColor(day ? 0xff1a66ff : 0xff3f8cff);
            c.drawCircle(s[2 * last], s[2 * last + 1], wide * 0.95f, P);
            P.setColor(0xffffffff);
            c.drawCircle(s[2 * last], s[2 * last + 1], wide * 0.5f, P);
        }
    }

    /** A white arrow on the line, from a little before the turn to the end of what was told. */
    private static void arrow(Canvas c, float[] s, float fx, float fy, int first, int turn, int end, float wide) {
        float back = 34;
        LINE.rewind();
        int i = turn;
        float ax = s[2 * turn];
        float ay = s[2 * turn + 1];
        while (back > 0) {
            float bx = i <= first ? fx : s[2 * i - 2];
            float by = i <= first ? fy : s[2 * i - 1];
            float l = (float) Math.hypot(bx - ax, by - ay);
            if (l > back) {
                ax += (bx - ax) * back / l;
                ay += (by - ay) * back / l;
                break;
            }
            ax = bx;
            ay = by;
            if (i <= first) {
                break;
            }
            back -= l;
            i--;
        }
        LINE.moveTo(ax, ay);
        for (int k = Math.max(i, first); k <= end; k++) {
            LINE.lineTo(s[2 * k], s[2 * k + 1]);
        }
        float ex = s[2 * end];
        float ey = s[2 * end + 1];
        ax = fx;
        ay = fy;
        for (int k = first; k < end; k++) {
            if (Math.hypot(ex - s[2 * k], ey - s[2 * k + 1]) > 9) {
                ax = s[2 * k];
                ay = s[2 * k + 1];
            }
        }
        float dx = ex - ax;
        float dy = ey - ay;
        float l = Math.max(1, (float) Math.hypot(dx, dy));
        dx /= l;
        dy /= l;
        float w = wide * 0.85f;
        HEAD.rewind();
        HEAD.moveTo(ex + dx * w * 1.6f, ey + dy * w * 1.6f);
        HEAD.lineTo(ex - dy * w - dx * w * 0.2f, ey + dx * w - dy * w * 0.2f);
        HEAD.lineTo(ex + dy * w - dx * w * 0.2f, ey - dx * w - dy * w * 0.2f);
        HEAD.close();
        P.setStyle(Paint.Style.STROKE);
        P.setStrokeWidth(wide * 0.42f);
        P.setColor(0xffffffff);
        c.drawPath(LINE, P);
        P.setStyle(Paint.Style.FILL);
        c.drawPath(HEAD, P);
    }
}

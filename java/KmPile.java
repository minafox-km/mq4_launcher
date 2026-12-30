package @PKG@;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.os.SystemClock;
import java.util.Random;

/**
 * What the weather leaves on the first page (numbers of 1920 x 720): snow that grows on the album card and on the car,
 * rain that breaks on the glass, the hood and the card. The snow is one picture for the card and one for the car, painted anew
 * only when it has grown a little; the rain is small pictures only. Everything runs on the main thread.
 */
final class KmPile {
    static final int SNOW = 5;
    static final int SLEET = 6;
    private static final float GROW = 80f;
    private static final float LIFE = .3f;
    private static final float STEP = .02f;
    /** Highest snow of an edge, then its points; the first one is the card. */
    private static final float[][] EDGES = {
        {19, 88, 354, 97, 352, 721, 352, 730, 354},
        {15, 1340, 116, 1352, 103, 1362, 95, 1382, 98, 1500, 95, 1664, 97, 1680, 93, 1692, 101, 1703, 114},
        {9, 1211, 209, 1220, 197, 1240, 193, 1257, 192, 1262, 203},
        {9, 1788, 203, 1793, 193, 1815, 195, 1835, 199, 1842, 209},
        {13, 1276, 230, 1300, 226, 1420, 222, 1520, 221, 1640, 222, 1745, 226, 1768, 230},
        {6, 1228, 289, 1260, 288, 1330, 294, 1455, 309, 1585, 309, 1710, 294, 1790, 287, 1814, 287},
        {10, 1427, 425, 1617, 425},
        {9, 1213, 510, 1240, 513, 1305, 519, 1740, 519, 1800, 511, 1828, 508}};
    /** Where rain bounces on the car: roof, mirrors, trim, plate, bumper. */
    private static final int[] BOUNCE = {1, 2, 3, 5, 6, 7};
    private static final RectF CARD = new RectF(70, 322, 750, 364);
    private static final RectF CAR = new RectF(1196, 68, 1856, 532);
    private static final Random RND = new Random();
    private static final Paint P = new Paint(Paint.FILTER_BITMAP_FLAG);
    private static final RectF R = new RectF();
    private static final float[][] PTS = new float[EDGES.length][];

    /** x, y, size, kind (0 glass, 1 hood, 2 edge, 3 card), age, number of splashes, then vx, vy, size of each. */
    private static final float[][] HOPS = new float[44][15];
    /** x, y, size, on the glass, age, life, speed, start x, start y. */
    private static final float[][] BEADS = new float[24][9];
    /** x, size, speed, way fallen, growth. */
    private static final float[][] HANG = new float[15][5];
    private static int hops;
    private static int beads;
    private static boolean hanging;
    private static float deep;
    private static float baked = -1;
    private static boolean raining;
    private static float clock;
    private static long last;
    private static Bitmap card;
    private static Bitmap car;
    private static boolean carNext;
    private static Boolean light;
    private static Bitmap[] ring;
    private static Bitmap[] dot;
    private static Bitmap streak;
    private static Bitmap bead;
    private static Bitmap drip;

    private KmPile() {
    }

    static float deep() {
        return deep;
    }

    static int drops() {
        return hops + beads;
    }

    static void clear() {
        deep = 0;
        baked = -1;
        hops = beads = 0;
        hanging = raining = false;
        last = 0;
        card = car = null;
    }

    /** One step of the weather scene: its kind, the share of drops this car can draw in time, and whether it is only the preview. */
    static void step(float dt, int kind, float able, boolean preview) {
        long now = SystemClock.uptimeMillis();
        float gone = last == 0 || now - last < 1500 ? 0 : (now - last) / 1000f;
        last = now;
        boolean snow = kind == SNOW || kind == SLEET;
        float top = kind == SLEET ? .4f : 1f;
        if (snow && deep <= top) {
            deep = Math.min(top, deep + (dt * (preview ? 14f : 1f) + gone) / GROW);
        } else {
            deep = Math.max(snow ? top : 0, deep - (dt + gone) / 7f);
        }
        raining = kind == 4 || kind == 7 || kind == SLEET;
        if (!raining) {
            hops = beads = 0;
            hanging = false;
            return;
        }
        clock += dt;
        rain(dt, (kind == SLEET ? .4f : kind == 7 ? 1.4f : 1f) * able);
    }

    private static float any(float a, float b) {
        return a + RND.nextFloat() * (b - a);
    }

    private static float mix(float a, float b, float u) {
        return a + (b - a) * u;
    }

    private static void rain(float dt, float k) {
        fall(0, 17 * k * dt);
        fall(1, 15 * k * dt);
        fall(2, 8 * k * dt);
        fall(3, 11 * k * dt);
        int n = 0;
        for (int i = 0; i < hops; i++) {
            float[] o = HOPS[i];
            boolean before = o[4] < 0;
            o[4] += dt;
            if (before && o[4] >= 0 && RND.nextFloat() < (o[3] == 0 ? .34f : o[3] == 1 ? .16f : 0)) {
                stay(o);
            }
            if (o[4] < LIFE) {
                HOPS[i] = HOPS[n];
                HOPS[n++] = o;
            }
        }
        hops = n;
        n = 0;
        for (int i = 0; i < beads; i++) {
            float[] o = BEADS[i];
            o[4] += dt;
            boolean keep = o[4] < o[5];
            if (o[3] == 1) {
                if (o[6] == 0 && o[4] > .5f && o[2] > 1.6f && RND.nextFloat() < dt * .3f) {
                    o[6] = any(26, 60);
                    o[7] = o[0];
                    o[8] = o[1];
                }
                if (o[6] > 0) {
                    o[1] += o[6] * dt * (.55f + .45f * (float) Math.sin(o[4] * 5 + o[0]));
                    o[0] += (o[0] - 1522) / 250 * o[6] * .22f * dt;
                    keep &= o[1] <= 223;
                }
            } else {
                o[1] += dt * 1.2f;
            }
            if (keep) {
                BEADS[i] = BEADS[n];
                BEADS[n++] = o;
            }
        }
        beads = n;
        for (int i = 0; i < HANG.length; i++) {
            float[] o = HANG[i];
            if (!hanging) {
                o[0] = 110 + i * 42 + any(-12, 12);
                o[1] = any(.6f, 4);
                o[2] = o[3] = 0;
                o[4] = any(.5f, 1.5f);
            } else if (o[2] > 0) {
                o[2] += 1500 * dt;
                o[3] += o[2] * dt;
                if (o[3] > 70) {
                    o[2] = o[3] = 0;
                    o[1] = .4f;
                    o[0] = Math.max(102, Math.min(716, o[0] + any(-16, 16)));
                    o[4] = any(.5f, 1.5f);
                }
            } else {
                o[1] += o[4] * k * dt;
                if (o[1] > 4.6f) {
                    o[2] = 30;
                }
            }
        }
        hanging = true;
    }

    /** New drops on their way to one kind of place, so many on average. */
    private static void fall(int kind, float many) {
        for (; many > 0; many--) {
            if (RND.nextFloat() >= many || hops >= HOPS.length) {
                continue;
            }
            float[] o = HOPS[hops++];
            float v = RND.nextFloat();
            float u = any(.02f, .98f);
            if (kind == 0) {
                o[1] = mix(119, 220, v);
                o[0] = mix(mix(1346, 1290, v), mix(1700, 1758, v), u);
            } else if (kind == 1) {
                o[0] = mix(mix(1290, 1256, v), mix(1760, 1790, v), u);
                float q = (o[0] - 1522) / 262;
                o[1] = mix(230 + q * q * 4, 284 - q * q * 18, v);
            } else {
                float[] p = points(kind == 3 ? 0 : BOUNCE[RND.nextInt(BOUNCE.length)]);
                int i = RND.nextInt(p.length / 2) * 2;
                o[0] = p[i];
                o[1] = p[i + 1];
            }
            float z = kind == 3 ? any(.8f, 1.2f) : any(.5f, .95f);
            o[2] = z;
            o[3] = kind;
            o[4] = -.1f;
            o[5] = kind == 0 ? 0 : RND.nextFloat() < .4f ? 2 : 3;
            for (int i = 6; i < 15; i += 3) {
                o[i] = any(-62, 62) * z;
                o[i + 1] = any(-150, -70) * z;
                o[i + 2] = any(1, 2) * z;
            }
        }
    }

    private static void stay(float[] hop) {
        if (beads >= BEADS.length) {
            return;
        }
        float[] o = BEADS[beads++];
        o[0] = o[7] = hop[0];
        o[1] = o[8] = hop[1];
        o[2] = any(.8f, hop[3] == 0 ? 2.1f : 1.5f) * hop[2] + .35f;
        o[3] = hop[3] == 0 ? 1 : 0;
        o[4] = o[6] = 0;
        o[5] = any(1.6f, 3.6f);
    }

    /** An edge as points three apart: x, y, x, y ... */
    private static float[] points(int e) {
        if (PTS[e] == null) {
            float[] q = EDGES[e];
            int n = 1;
            for (int i = 3; i < q.length; i += 2) {
                n += Math.max(1, Math.round((q[i] - q[i - 2]) / 3));
            }
            float[] p = new float[n * 2];
            p[0] = q[1];
            p[1] = q[2];
            int at = 2;
            for (int i = 3; i < q.length; i += 2) {
                int m = Math.max(1, Math.round((q[i] - q[i - 2]) / 3));
                for (int j = 1; j <= m; j++) {
                    p[at++] = mix(q[i - 2], q[i], (float) j / m);
                    p[at++] = mix(q[i - 1], q[i + 1], (float) j / m);
                }
            }
            PTS[e] = p;
        }
        return PTS[e];
    }

    private static float wave(float x, float q) {
        return .5f + .22f * (float) Math.sin(x / 19 + q) + .17f * (float) Math.sin(x / 43 + q * 2.3f) + .11f * (float) Math.sin(x / 7.3f + q * 1.7f);
    }

    private static int argb(float a, int rgb) {
        return Math.max(0, Math.min(255, Math.round(255 * a))) << 24 | rgb;
    }

    private static Bitmap blank(RectF r) {
        return Bitmap.createBitmap((int) r.width(), (int) r.height(), Bitmap.Config.ARGB_8888);
    }

    /** The snow as deep as it is now; the card and the car take turns, so that no frame waits for both. */
    private static void bake(boolean day) {
        float f = 1 - (float) Math.pow(1 - deep, 1.6f);
        boolean all = card == null || car == null || baked < 0;
        if (all || !carNext) {
            Bitmap b = blank(CARD);
            Canvas c = new Canvas(b);
            c.translate(-CARD.left, -CARD.top);
            edge(c, 0, f, day);
            card = b;
        }
        if (all || carNext) {
            Bitmap b = blank(CAR);
            Canvas c = new Canvas(b);
            c.translate(-CAR.left, -CAR.top);
            hood(c, Math.min(1, f * 1.15f), day);
            for (int i = 1; i < EDGES.length; i++) {
                edge(c, i, f, day);
            }
            car = b;
        }
        if (all || carNext) {
            baked = deep;
        }
        carNext = !all && !carNext;
    }

    private static void hood(Canvas c, float e, boolean day) {
        int w = day ? 0xffffff : 0xdee9f9;
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        for (int k = 0; k < 3; k++) {
            float z = 1 - k * .2f;
            float a = (k == 2 ? .42f : .34f) * e;
            Path t = new Path();
            t.moveTo(1268, 232);
            for (int x = 1268; x <= 1776; x += 4) {
                float u = (x - 1522) / 254f;
                t.lineTo(x, 222 + u * u * 8);
            }
            for (int x = 1776; x >= 1268; x -= 4) {
                float u = Math.abs((x - 1522) / 254f);
                float s = .5f + .3f * (float) Math.sin(x / 61f + 1.2f) + .2f * (float) Math.sin(x / 27f + 4);
                t.lineTo(x, 224 + u * u * 8 + (20 + 26 * s) * e * z * (float) Math.sqrt(Math.max(0, 1 - u * u * u)));
            }
            t.close();
            p.setShader(new LinearGradient(0, 222, 0, 226 + 46 * Math.max(.05f, e * z), new int[]{argb(a * 1.6f, w), argb(a, w), w}, new float[]{0, .55f, 1}, Shader.TileMode.CLAMP));
            c.drawPath(t, p);
        }
    }

    private static void edge(Canvas c, int e, float f, boolean day) {
        float[] q = points(e);
        int n = q.length / 2;
        float[] h = new float[n];
        float y0 = 9999;
        float y1 = 0;
        for (int i = 0; i < n; i++) {
            int a = Math.max(0, i - 1) * 2;
            int b = Math.min(n - 1, i + 1) * 2;
            float dx = q[b] - q[a];
            float slope = Math.abs((q[b + 1] - q[a + 1]) / (dx == 0 ? 1 : dx));
            h[i] = EDGES[e][0] * f * (.45f + .75f * wave(q[i * 2], e * 1.9f)) * Math.min(1, (float) Math.sqrt(Math.min(i, n - 1 - i) * 3 / 16f)) / (1 + slope * 1.1f);
            y0 = Math.min(y0, q[i * 2 + 1]);
            y1 = Math.max(y1, q[i * 2 + 1]);
        }
        Path t = new Path();
        Path line = new Path();
        t.moveTo(q[0], q[1] - h[0]);
        line.moveTo(q[0], q[1] - h[0] + .8f);
        for (int i = 1; i < n; i++) {
            t.lineTo(q[i * 2], q[i * 2 + 1] - h[i]);
            line.lineTo(q[i * 2], q[i * 2 + 1] - h[i] + .8f);
        }
        for (int i = n - 1; i >= 0; i--) {
            t.lineTo(q[i * 2], q[i * 2 + 1] + Math.min(3.4f, h[i] * .42f) * (.4f + wave(q[i * 2] * 2.3f, e)));
        }
        t.close();
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        p.setColor(-1);
        p.setShadowLayer(2.5f, 0, 2, day ? 0x664a668f : 0x80000000);
        p.setShader(new LinearGradient(0, y0 - EDGES[e][0], 0, y1 + 3,
            day ? new int[]{0xffffffff, 0xfff3f8ff, 0xffb9cbe2} : new int[]{0xfff6faff, 0xffdbe6f6, 0xff93a9c9}, new float[]{0, .6f, 1}, Shader.TileMode.CLAMP));
        c.drawPath(t, p);
        Paint l = new Paint(Paint.ANTI_ALIAS_FLAG);
        l.setStyle(Paint.Style.STROKE);
        l.setStrokeWidth(1.4f);
        l.setColor(argb(Math.min(1, f * 2), 0xffffff));
        c.drawPath(line, l);
    }

    /** The small pictures the rain is made of: for the card, and for the dark car. */
    private static void pictures(boolean day) {
        int[] ink = {day ? 0x3e5c8a : 0xd6e6ff, day ? 0xebf4ff : 0xcddefa};
        ring = new Bitmap[2];
        dot = new Bitmap[2];
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        for (int i = 0; i < 2; i++) {
            p.setColor(0xff000000 | ink[i]);
            p.setStyle(Paint.Style.STROKE);
            p.setStrokeWidth(3.4f);
            ring[i] = Bitmap.createBitmap(48, 48, Bitmap.Config.ARGB_8888);
            new Canvas(ring[i]).drawCircle(24, 24, 21, p);
            p.setStyle(Paint.Style.FILL);
            dot[i] = Bitmap.createBitmap(16, 16, Bitmap.Config.ARGB_8888);
            new Canvas(dot[i]).drawCircle(8, 8, 7, p);
        }
        streak = Bitmap.createBitmap(24, 128, Bitmap.Config.ARGB_8888);
        p.setStyle(Paint.Style.STROKE);
        p.setStrokeWidth(3);
        p.setShader(new LinearGradient(0, 0, 0, 128, new int[]{ink[0], 0xbf000000 | ink[0], 0xff000000 | ink[0]}, new float[]{0, .7f, 1}, Shader.TileMode.CLAMP));
        new Canvas(streak).drawLine(18.6f, 2, 2.5f, 126, p);
        p.setShader(null);
        p.setStyle(Paint.Style.FILL);
        bead = Bitmap.createBitmap(20, 20, Bitmap.Config.ARGB_8888);
        Canvas c = new Canvas(bead);
        p.setColor(0x42000000 | ink[1]);
        c.drawCircle(10, 10, 9, p);
        p.setColor(0x80ffffff);
        c.drawCircle(7.3f, 6.9f, 3, p);
        // a drop that hangs: ten wide to each side of x = 10, its edge at y = 5
        drip = Bitmap.createBitmap(20, 24, Bitmap.Config.ARGB_8888);
        c = new Canvas(drip);
        Path t = new Path();
        t.moveTo(.5f, 5);
        t.cubicTo(.5f, 17, 4, 22.5f, 10, 22.5f);
        t.cubicTo(16, 22.5f, 19.5f, 17, 19.5f, 5);
        t.quadTo(10, 0, .5f, 5);
        t.close();
        p.setColor(day ? 0xb06f95c8 : 0xa6cfe2ff);
        c.drawPath(t, p);
        p.setColor(0xe0ffffff);
        c.drawCircle(7, 12.4f, 2.6f, p);
    }

    private static void put(Canvas c, Bitmap b, float x, float y, float w, float h, float a) {
        int k = Math.round(255 * a);
        if (k > 0) {
            P.setAlpha(Math.min(255, k));
            R.set(x, y, x + w, y + h);
            c.drawBitmap(b, (Rect) null, R, P);
        }
    }

    /** Over the car, below the flakes and drops that fall in front. */
    static void draw(Canvas c, boolean day) {
        if (light == null || light != day) {
            light = day;
            baked = -1;
            streak = null;
        }
        if (deep > 0) {
            if (baked < 0 || carNext || Math.abs(deep - baked) >= STEP) {
                bake(day);
            }
            put(c, card, CARD.left, CARD.top, CARD.width(), CARD.height(), 1);
            put(c, car, CAR.left, CAR.top, CAR.width(), CAR.height(), 1);
        } else if (card != null) {
            card = car = null;
            baked = -1;
            carNext = false;
        }
        if (!raining) {
            return;
        }
        if (streak == null) {
            pictures(day);
        }
        for (int i = 0; i < hops; i++) {
            float[] o = HOPS[i];
            float z = o[2];
            int k = o[3] == 3 ? 0 : 1;
            if (o[4] < 0) {
                float d = -o[4] * 1050;
                float l = 34 + 26 * z;
                put(c, streak, o[0] + .13f * d - 2.5f * l / 128, o[1] - d - l, 24 * l / 128, l, .55f * z + .15f);
                continue;
            }
            float u = o[4] / LIFE;
            float a = 1 - u;
            float r = (1.5f + (o[3] == 0 ? 7 : 11) * (float) Math.sqrt(u)) * z;
            float t = r * (o[3] == 0 ? .8f : .3f);
            put(c, ring[k], o[0] - r, o[1] - t, 2 * r, 2 * t, a * (o[3] == 0 ? .38f : .6f));
            for (int j = 0; j < o[5]; j++) {
                float q = o[8 + j * 3];
                put(c, dot[k], o[0] + o[6 + j * 3] * o[4] - q, o[1] + o[7 + j * 3] * o[4] + 330 * o[4] * o[4] - q, 2 * q, 2 * q, a * .9f);
            }
        }
        for (int i = 0; i < beads; i++) {
            float[] o = BEADS[i];
            float a = Math.min(1, (o[5] - o[4]) / 1.5f);
            float r = o[2];
            if (o[6] > 0) {
                float way = Math.min(26, o[1] - o[8]);
                put(c, dot[1], o[0] - r * .45f, o[1] - way, r * .9f, way, a * .13f);
            }
            float w = o[3] == 1 ? r : r * 1.5f;
            float h = o[3] == 1 ? r * 1.2f : r * .7f;
            put(c, bead, o[0] - w, o[1] - h, 2 * w, 2 * h, a);
        }
        // the wet edge of the card, and the drops that hang below it
        put(c, dot[0], 92, 350.6f + .5f * (float) Math.sin(clock * 2), 634, 1.8f, .5f);
        for (float[] o : HANG) {
            float r = o[1];
            boolean falls = o[2] > 0;
            float h = r * (falls ? 4.2f : 2.4f);
            put(c, drip, o[0] - r, 613 + o[3] - (falls ? 0 : r * .5f), 2 * r, h, falls ? Math.max(0, 1 - o[3] / 70) : 1);
        }
    }
}

package com.gen5w.launcher.render;

import android.app.Activity;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.RadialGradient;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.util.Log;
import android.view.View;
import android.widget.Toast;
import java.io.InputStream;
import java.lang.reflect.Array;
import java.lang.reflect.Method;
import java.util.Calendar;
import java.util.Random;

final class SkyScene extends View {
    private static final int CARH = 540;
    private static final int CARW = 660;
    private static final int CARX = 1192;
    private static final int CARY = 84;
    private static final int DROPS = 260;
    private static final long EACH = 6000;
    private static final long EVERY = 40;
    private static final long CALM = 200;
    /** The car is full for four minutes after its start (12-29): until then a scene that hardly moves stands still, and the others are slower and thinner. */
    static long quiet = 240000;
    private static final long EACH_TELL = 30000;
    private static final int FLAKES = 300;
    private static final String KEY = "front_sky";
    static final int OFF = 2;
    static final int ON = 0;
    private static final int RINGS = 40;
    private static final float SLANT = 0.13f;
    static final int STANDING = 1;
    private static final int STARS = 90;
    private static final String TAG = "KmSky";
    private static long showAt;
    private float amount;
    private long asked;
    private boolean attached;
    private int pictures;
    private long toldAt;
    private long toldCpu;
    private float bolt;
    private Bitmap car;
    private boolean clean;
    private float clock;
    private final float[][] clouds;
    private final boolean day;
    private Bitmap drop;
    private final float[][] drops;
    private Bitmap flake;
    private final float[][] flakes;
    private Bitmap glow;
    private boolean going;
    private Bitmap grey;
    private Bitmap ground;
    private int kind;
    private long last;
    private float late;
    private boolean moving;
    private int nClouds;
    private int nDrops;
    private int nFlakes;
    private int nStars;
    private int named;
    private float next;
    private final Paint p;
    private Bitmap puff;
    private final RectF r;
    private int real;
    private Bitmap ring;
    private int ringAt;
    private final float[][] rings;
    private final Random rnd;
    private boolean seen;
    private long slowAt;
    private long goodAt;
    private int chosen;
    private Object host;
    private Method mover;
    private Bitmap star;
    private final float[][] stars;
    private final Runnable tick;
    private Bitmap veil;
    private static final int CLOUDS = 8;
    private static final int[] SHOW = {5, 4, 6, 7, CLOUDS, 3, 1};
    private static final String[] SHOWN = {"눈", "비", "진눈깨비", "천둥 번개", "안개", "흐림", "맑음"};
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static float able = 1.0f;
    private static long again = 15000;

    static int mode(Context context) {
        return prefs(context).getInt(KEY, 0);
    }

    static void mode(Context context, int i) {
        prefs(context).edit().putInt(KEY, i).apply();
    }

    private static SharedPreferences prefs(Context context) {
        return context.getSharedPreferences("km_center_ring", 0);
    }

    static void show() {
        showAt = SystemClock.uptimeMillis();
    }

    SkyScene(Context context, boolean z) {
        super(context);
        this.rnd = new Random();
        this.p = new Paint(2);
        this.r = new RectF();
        this.clean = true;
        this.named = -1;
        this.amount = 1.0f;
        this.bolt = -9.0f;
        this.flakes = (float[][]) Array.newInstance((Class<?>) Float.TYPE, FLAKES, CLOUDS);
        this.drops = (float[][]) Array.newInstance((Class<?>) Float.TYPE, DROPS, CLOUDS);
        this.rings = (float[][]) Array.newInstance((Class<?>) Float.TYPE, RINGS, 4);
        this.stars = (float[][]) Array.newInstance((Class<?>) Float.TYPE, STARS, 5);
        this.clouds = (float[][]) Array.newInstance((Class<?>) Float.TYPE, CLOUDS, 6);
        this.tick = new Runnable() {
            @Override
            public void run() {
                SkyScene.this.going = SkyScene.this.wanted();
                if (SkyScene.this.going) {
                    long uptimeMillis = SystemClock.uptimeMillis();
                    long j = SkyScene.EVERY;
                    if (SkyScene.this.step(uptimeMillis)) {
                        SkyScene.this.invalidate();
                        SkyScene.this.pictures++;
                        boolean early = SkyScene.this.early();
                        if (SkyScene.this.calm()) {
                            j = early ? 2000 : CALM;
                        } else if (early) {
                            j = 100;
                        }
                    } else {
                        j = 400;
                    }
                    SkyScene.this.tell(uptimeMillis);
                    SkyScene.MAIN.postDelayed(this, Math.max(5L, j - (SystemClock.uptimeMillis() - uptimeMillis)));
                }
            }
        };
        this.day = z;
    }

    void picture(Bitmap bitmap) {
        // cut out only once
        Bitmap have = KmCar.have(bitmap);
        if (have != null) {
            this.car = have;
            return;
        }
        InputStream inputStream = null;
        if (bitmap != null) {
            try {
                try {
                    inputStream = getContext().getAssets().open("km/front_car.png");
                    Bitmap decodeStream = BitmapFactory.decodeStream(inputStream);
                    Bitmap createBitmap = Bitmap.createBitmap(CARW, CARH, Bitmap.Config.ARGB_8888);
                    Canvas canvas = new Canvas(createBitmap);
                    Paint paint = new Paint(2);
                    this.r.set(0.0f, 0.0f, 660.0f, 540.0f);
                    canvas.drawBitmap(decodeStream, (Rect) null, this.r, paint);
                    paint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.SRC_IN));
                    float width = 1920.0f / bitmap.getWidth();
                    this.r.set(-1192.0f, -84.0f, (bitmap.getWidth() * width) - 1192.0f, (width * bitmap.getHeight()) - 84.0f);
                    canvas.drawBitmap(bitmap, (Rect) null, this.r, paint);
                    decodeStream.recycle();
                    this.car = createBitmap;
                    KmCar.keep(bitmap, createBitmap);
                    if (inputStream != null) {
                        try {
                            inputStream.close();
                        } catch (Throwable th) {
                        }
                    }
                } catch (Throwable th2) {
                    Log.w(TAG, "car: " + th2);
                    if (inputStream != null) {
                        try {
                            inputStream.close();
                        } catch (Throwable th3) {
                        }
                    }
                }
            } catch (Throwable th4) {
                if (inputStream != null) {
                    try {
                        inputStream.close();
                    } catch (Throwable th5) {
                    }
                }
                throw th4;
            }
        }
    }

    void kind(int i) {
        this.real = i;
        wake();
    }

    void seen(boolean z) {
        this.seen = z;
        if (!z) {
            showAt = 0L;
        }
        wake();
    }

    @Override
    protected void onWindowVisibilityChanged(int i) {
        super.onWindowVisibilityChanged(i);
        wake();
    }

    @Override
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        this.attached = true;
        wake();
    }

    @Override
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        this.attached = false;
        this.going = false;
        MAIN.removeCallbacks(this.tick);
    }

    public boolean wanted() {
        return this.seen && this.attached && getWindowVisibility() == 0;
    }

    private void wake() {
        if (!this.going && wanted()) {
            this.going = true;
            this.last = 0L;
            this.toldAt = 0L;
            MAIN.removeCallbacks(this.tick);
            MAIN.postDelayed(this.tick, EVERY);
        }
    }

    private boolean moves() {
        try {
            if (this.mover == null) {
                Context context = getContext();
                while (!(context instanceof Activity) && (context instanceof ContextWrapper)) {
                    context = ((ContextWrapper) context).getBaseContext();
                }
                Method m = context.getClass().getDeclaredMethod("isMoving", new Class[0]);
                m.setAccessible(true);
                this.host = context;
                this.mover = m;
            }
            return ((Boolean) this.mover.invoke(this.host, new Object[0])).booleanValue();
        } catch (Throwable th) {
            return false;
        }
    }

    private boolean early() {
        return showAt == 0 && SystemClock.elapsedRealtime() < quiet;
    }

    /** What this page costs, for the drive log: its pictures and the time of the thread that draws all of the launcher. */
    private void tell(long now) {
        if (this.toldAt != 0 && now - this.toldAt < EACH_TELL) {
            return;
        }
        long cpu = SystemClock.currentThreadTimeMillis();
        if (this.toldAt != 0) {
            Log.i("KmMap", "front page, scene " + this.kind + ": " + this.pictures + " pictures in " + (now - this.toldAt) / 1000 + " s, main thread "
                    + (cpu - this.toldCpu) + " ms");
        }
        this.toldAt = now;
        this.toldCpu = cpu;
        this.pictures = 0;
    }

    /** Clouds, fog and a clear sky hardly move: five pictures a second are enough. */
    private boolean calm() {
        return this.nFlakes == 0 && this.nDrops == 0 && this.kind != 7;
    }

    boolean step(long j) {
        if ((getParent() instanceof View ? (View) getParent() : this).getTranslationX() != 0.0f || Setup.wanted) {
            this.last = 0L;
            return false;
        }
        if (j - this.asked > 1000) {
            this.asked = j;
            this.moving = moves();
            this.chosen = mode(getContext());
        }
        int i = this.real;
        int mode = this.chosen;
        boolean z = showAt > 0;
        if (z) {
            int i2 = (int) ((j - showAt) / EACH);
            if (i2 >= SHOW.length) {
                showAt = 0L;
                this.named = -1;
                z = false;
            } else {
                i = SHOW[i2];
                if (i2 != this.named) {
                    Toast.makeText(getContext(), "날씨 장면: " + SHOWN[i2], 0).show();
                }
                this.named = i2;
            }
        }
        if (!z && (mode == 2 || (mode == 1 && this.moving))) {
            i = 0;
        }
        if (i != this.kind) {
            this.kind = i;
            begin();
            this.last = 0L;
        }
        if (i == 0) {
            if (this.clean) {
                return false;
            }
            this.clean = true;
            KmPile.clear();
            return true;
        }
        this.clean = false;
        float f = this.last == 0 ? 0.016f : (j - this.last) / 1000.0f;
        if (this.last != 0 && !calm() && !early()) {
            pace(j, f);
        }
        this.last = j;
        float min = Math.min(0.08f, f);
        this.clock += min;
        this.amount = (((((!this.moving || z) ? 1.0f : this.kind == 5 ? 0.5f : 0.4f) * able * (early() ? 0.5f : 1.0f)) - this.amount) * Math.min(1.0f, 1.5f * min)) + this.amount;
        move(min);
        KmPile.step(min, this.kind, early() ? able * 0.5f : able, showAt > 0);
        return true;
    }

    private void pace(long j, float f) {
        this.late += (f - this.late) * 0.08f;
        if (this.late < 0.075f) {
            this.slowAt = 0L;
            if (able >= 1.0f || this.late > 0.055f) {
                this.goodAt = 0L;
            } else if (this.goodAt == 0) {
                this.goodAt = j;
            } else if (j - this.goodAt > again) {
                able = Math.min(1.0f, able / 0.7f);
                this.goodAt = 0L;
                Log.i(TAG, "fast again: " + Math.round(able * 100.0f) + " %");
            }
            return;
        }
        this.goodAt = 0L;
        if (this.slowAt == 0) {
            this.slowAt = j;
            return;
        }
        if (j - this.slowAt > 2000 && able > 0.34f) {
            able = Math.max(0.33f, able * 0.7f);
            again = Math.min(600000L, again * 2);
            this.slowAt = 0L;
            this.late = 0.04f;
            Log.i(TAG, "slow here: " + Math.round(able * 100.0f) + " %, more again after " + (again / 1000) + " s");
        }
    }

    private float any(float f, float f2) {
        return (this.rnd.nextFloat() * (f2 - f)) + f;
    }

    private void newFlake(float[] fArr, float f) {
        float nextFloat = this.rnd.nextFloat();
        fArr[0] = any(-60.0f, 1980.0f);
        fArr[1] = f;
        fArr[2] = 5.0f + (nextFloat * nextFloat * 21.0f);
        fArr[3] = 34.0f + (92.0f * nextFloat);
        fArr[4] = any(0.0f, 6.3f);
        fArr[5] = any(0.5f, 1.2f);
        fArr[6] = 0.35f + (0.6f * nextFloat);
        fArr[7] = nextFloat;
    }

    private void newDrop(float[] fArr, float f) {
        float nextFloat = this.rnd.nextFloat();
        fArr[0] = any(-20.0f, 2080.0f);
        fArr[1] = f;
        fArr[2] = 46.0f + (86.0f * nextFloat);
        fArr[3] = 640.0f + (590.0f * nextFloat);
        fArr[4] = 600.0f + (112.0f * nextFloat);
        fArr[6] = 0.3f + (0.5f * nextFloat);
        fArr[7] = nextFloat;
    }

    private void begin() {
        int i;
        int i2;
        int i3;
        float any;
        float any2;
        int i4 = this.kind;
        boolean z = i4 == 4 || i4 == 7;
        boolean z2 = z || i4 == 5 || i4 == 6 || i4 == 3;
        if (i4 == 5) {
            i = FLAKES;
        } else {
            i = i4 == 6 ? 120 : 0;
        }
        this.nFlakes = i;
        if (i4 == 7) {
            i2 = DROPS;
        } else {
            i2 = i4 == 4 ? 190 : i4 == 6 ? 80 : 0;
        }
        this.nDrops = i2;
        for (int i5 = 0; i5 < this.nFlakes; i5++) {
            newFlake(this.flakes[i5], any(-60.0f, 720.0f));
        }
        for (int i6 = 0; i6 < this.nDrops; i6++) {
            newDrop(this.drops[i6], any(-60.0f, 720.0f));
        }
        for (float[] fArr : this.rings) {
            fArr[2] = 9.0f;
        }
        if (z2) {
            i3 = 7;
        } else {
            i3 = i4 == CLOUDS ? CLOUDS : i4 == 2 ? 4 : 0;
        }
        this.nClouds = i3;
        for (int i7 = 0; i7 < this.nClouds; i7++) {
            float[] fArr2 = this.clouds[i7];
            boolean z3 = i4 == CLOUDS;
            fArr2[0] = z3 ? (i7 * 300.0f) - 300.0f : (((i4 == 2 ? 560.0f : 340.0f) * i7) - 260.0f) + any(-50.0f, 50.0f);
            if (z3) {
                any = i7 % 2 == 1 ? any(420.0f, 520.0f) : any(250.0f, 370.0f);
            } else {
                any = any(-120.0f, -50.0f);
            }
            fArr2[1] = any;
            fArr2[2] = z3 ? any(1.5f, 2.2f) : any(1.05f, 1.6f);
            if (z3) {
                any2 = (i7 % 2 == 1 ? 1.0f : -1.0f) * any(9.0f, 20.0f);
            } else {
                any2 = any(5.0f, 11.0f);
            }
            fArr2[3] = any2;
            fArr2[4] = z3 ? any(0.45f, 0.75f) : any(0.5f, 0.85f);
        }
        int i8 = Calendar.getInstance().get(11);
        this.nStars = ((i4 == 1 || i4 == 2) && !this.day && (i8 < 6 || i8 >= 19 || showAt > 0)) ? STARS : 0;
        for (int i9 = 0; i9 < this.nStars; i9++) {
            float[] fArr3 = this.stars[i9];
            float nextFloat = this.rnd.nextFloat();
            fArr3[0] = any(0.0f, 1900.0f);
            fArr3[1] = nextFloat * ((float) Math.sqrt(nextFloat)) * 330.0f;
            fArr3[2] = any(3.0f, 7.0f);
            fArr3[3] = any(0.0f, 6.3f);
            fArr3[4] = any(0.6f, 1.6f);
        }
        this.bolt = -9.0f;
        this.next = 2.0f;
        pictures(z);
    }

    private void move(float f) {
        for (int i = 0; i < this.nFlakes; i++) {
            float[] fArr = this.flakes[i];
            fArr[1] = fArr[1] + (fArr[3] * f);
            fArr[0] = fArr[0] + ((14.0f + (((float) Math.sin((this.clock * fArr[5]) + fArr[4])) * (12.0f + (fArr[7] * 22.0f)))) * f);
            if (fArr[1] > 740.0f) {
                newFlake(fArr, -30.0f);
            }
            if (fArr[0] > 1990.0f) {
                fArr[0] = -40.0f;
            }
        }
        int round = Math.round(this.nDrops * this.amount);
        for (int i2 = 0; i2 < this.nDrops; i2++) {
            float[] fArr2 = this.drops[i2];
            fArr2[1] = fArr2[1] + (fArr2[3] * f);
            fArr2[0] = fArr2[0] - ((fArr2[3] * SLANT) * f);
            if (fArr2[1] > fArr2[4]) {
                if (i2 < round && fArr2[7] > 0.35f) {
                    float[][] fArr3 = this.rings;
                    int i3 = (this.ringAt + 1) % RINGS;
                    this.ringAt = i3;
                    float[] fArr4 = fArr3[i3];
                    fArr4[0] = fArr2[0];
                    fArr4[1] = fArr2[4];
                    fArr4[2] = 0.0f;
                    fArr4[3] = fArr2[7];
                }
                newDrop(fArr2, any(-220.0f, -120.0f));
            }
        }
        for (float[] fArr5 : this.rings) {
            if (fArr5[2] < 1.0f) {
                fArr5[2] = fArr5[2] + f;
            }
        }
        for (int i4 = 0; i4 < this.nClouds; i4++) {
            float[] fArr6 = this.clouds[i4];
            float f2 = 520.0f * fArr6[2];
            fArr6[0] = fArr6[0] + (fArr6[3] * f);
            if (fArr6[0] > 1980.0f) {
                fArr6[0] = -f2;
            } else if (fArr6[0] < (-f2) - 60.0f) {
                fArr6[0] = 1960.0f;
            }
        }
        if (this.kind == 7) {
            float f3 = this.next - f;
            this.next = f3;
            if (f3 < 0.0f) {
                this.next = any(9.0f, 17.0f);
                this.bolt = this.clock;
            }
        }
    }

    private static Bitmap round(int i, float[] fArr, int... iArr) {
        Bitmap createBitmap = Bitmap.createBitmap(i, i, Bitmap.Config.ARGB_8888);
        Paint paint = new Paint(1);
        paint.setShader(new RadialGradient(i / 2.0f, i / 2.0f, i / 2.0f, iArr, fArr, Shader.TileMode.CLAMP));
        new Canvas(createBitmap).drawRect(0.0f, 0.0f, i, i, paint);
        return createBitmap;
    }

    private static Bitmap cloud(int i) {
        Bitmap createBitmap = Bitmap.createBitmap(DROPS, 110, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(createBitmap);
        Paint paint = new Paint(1);
        for (float[] fArr : new float[][]{new float[]{75.0f, 65.0f, 55.0f}, new float[]{130.0f, 48.0f, 60.0f}, new float[]{185.0f, 64.0f, 54.0f}, new float[]{107.0f, 70.0f, 45.0f}, new float[]{155.0f, 72.0f, 46.0f}}) {
            paint.setShader(new RadialGradient(fArr[0], fArr[1], fArr[2], Integer.MIN_VALUE | i, i, Shader.TileMode.CLAMP));
            canvas.drawRect(0.0f, 0.0f, 260.0f, 110.0f, paint);
        }
        return createBitmap;
    }

    private static Bitmap down(int i, float[] fArr, int... iArr) {
        Bitmap createBitmap = Bitmap.createBitmap(4, i, Bitmap.Config.ARGB_8888);
        Paint paint = new Paint();
        paint.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, i, iArr, fArr, Shader.TileMode.CLAMP));
        new Canvas(createBitmap).drawRect(0.0f, 0.0f, 4.0f, i, paint);
        return createBitmap;
    }

    private void pictures(boolean z) {
        int i;
        float f;
        int i2 = this.kind;
        if (this.nFlakes > 0 && this.flake == null) {
            this.flake = this.day ? round(64, new float[]{0.0f, 0.44f, 0.6f, 0.72f, 1.0f}, -1, -1, -855638017, 1435412164, 9348804) : round(64, new float[]{0.0f, 0.32f, 0.62f, 1.0f}, -1, -285935105, 1725950719, 14674687);
        }
        if (this.nDrops > 0 && this.drop == null) {
            int i3 = this.day ? 4350092 : 12901631;
            this.drop = Bitmap.createBitmap(24, 128, Bitmap.Config.ARGB_8888);
            Paint paint = new Paint(1);
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeWidth(3.0f);
            paint.setStrokeCap(Paint.Cap.ROUND);
            paint.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, 128.0f, new int[]{i3, (-1090519040) | i3, i3 | (-16777216)}, new float[]{0.0f, 0.8f, 1.0f}, Shader.TileMode.CLAMP));
            new Canvas(this.drop).drawLine(18.619999f, 2.0f, 2.5f, 126.0f, paint);
            this.ring = Bitmap.createBitmap(96, 32, Bitmap.Config.ARGB_8888);
            paint.setShader(null);
            paint.setStrokeWidth(2.4f);
            paint.setColor(this.day ? -11901296 : -3875585);
            this.r.set(2.0f, 2.0f, 94.0f, 30.0f);
            new Canvas(this.ring).drawOval(this.r, paint);
        }
        if (this.nClouds > 0) {
            if (this.day && (z || i2 == 3)) {
                if (this.grey == null) {
                    this.grey = cloud(8031398);
                }
            } else if (this.puff == null) {
                this.puff = cloud(this.day ? 16777215 : 9874125);
            }
        }
        if (this.nStars > 0 && this.star == null) {
            this.star = round(16, new float[]{0.0f, 0.35f, 1.0f}, -854273, -924389377, 15134719);
        }
        this.glow = null;
        if (i2 == 7) {
            this.glow = round(128, new float[]{0.0f, 1.0f}, -1774337, 15002879);
        } else if ((i2 == 1 || i2 == 2) && this.nStars == 0) {
            this.glow = round(128, new float[]{0.0f, 0.25f, 1.0f}, -1073750378, 1644160688, 16772296);
        }
        this.veil = null;
        this.ground = null;
        if (i2 != 1 && i2 != 2) {
            if (i2 == 5 || i2 == 6) {
                i = 7769260;
            } else {
                i = i2 == CLOUDS ? 9872050 : i2 == 3 ? 8425640 : 4873336;
            }
            if (!this.day) {
                f = i2 == CLOUDS ? 0.12f : 0.07f;
            } else if (i2 == 3) {
                f = 0.2f;
            } else {
                f = i2 == CLOUDS ? 0.18f : 0.27f;
            }
            this.veil = down(120, new float[]{0.0f, 0.5f, 1.0f}, of(i, 1.5f * f), of(i, f), of(i, f * 0.5f));
        }
        if (i2 == 5) {
            float[] fArr = {0.0f, 1.0f};
            int[] iArr = new int[2];
            iArr[0] = this.day ? 16777215 : 14674687;
            iArr[1] = this.day ? -855638017 : 786426623;
            this.ground = down(RINGS, fArr, iArr);
        }
    }

    private static int of(int i, float f) {
        return (Math.round(255.0f * f) << 24) | i;
    }

    private void put(Canvas canvas, Bitmap bitmap, float f, float f2, float f3, float f4, float f5) {
        int round = Math.round(255.0f * f5);
        if (bitmap != null && round > 0) {
            this.p.setAlpha(Math.min(255, round));
            this.r.set(f, f2, f + f3, f2 + f4);
            canvas.drawBitmap(bitmap, (Rect) null, this.r, this.p);
        }
    }

    @Override
    protected void onDraw(Canvas canvas) {
        float f;
        if (this.kind != 0 && !this.clean && getWidth() > 0) {
            canvas.save();
            canvas.scale(getWidth() / 1920.0f, getHeight() / 720.0f);
            put(canvas, this.veil, 0.0f, 0.0f, 1920.0f, 720.0f, 1.0f);
            if (this.glow != null && this.kind != 7) {
                float sin = 620.0f + (12.0f * ((float) Math.sin(this.clock / 2.6f)));
                put(canvas, this.glow, 1130.0f - sin, (-40.0f) - sin, 2.0f * sin, 2.0f * sin, this.day ? 1.0f : 0.3f);
            }
            int i = 0;
            while (true) {
                int i2 = i;
                if (i2 >= this.nStars) {
                    break;
                }
                float[] fArr = this.stars[i2];
                put(canvas, this.star, fArr[0] - (fArr[2] / 2.0f), fArr[1] - (fArr[2] / 2.0f), fArr[2], fArr[2], (0.5f + (0.25f * (1.0f + ((float) Math.sin((this.clock * fArr[4]) + fArr[3]))))) * (1.0f - (fArr[1] / 420.0f)));
                i = i2 + 1;
            }
            boolean z = this.kind == CLOUDS;
            boolean z2 = this.kind == 4 || this.kind == 7;
            Bitmap bitmap = (this.day && (z2 || this.kind == 3)) ? this.grey : this.puff;
            int i3 = 0;
            while (true) {
                int i4 = i3;
                if (i4 >= this.nClouds) {
                    break;
                }
                float[] fArr2 = this.clouds[i4];
                float f2 = fArr2[0];
                float f3 = fArr2[1];
                float f4 = fArr2[2] * 520.0f;
                float f5 = fArr2[2] * 220.0f;
                float f6 = fArr2[4];
                if (this.day) {
                    f = z2 ? 0.62f : 0.8f;
                } else {
                    f = z ? 0.36f : 0.3f;
                }
                put(canvas, bitmap, f2, f3, f4, f5, f6 * f);
                i3 = i4 + 1;
            }
            float f7 = this.clock - this.bolt;
            if (this.kind == 7 && f7 < 1.1f) {
                put(canvas, this.glow, 200.0f, -880.0f, 1640.0f, 1640.0f, ((float) Math.sin((f7 * 3.141592653589793d) / 1.100000023841858d)) * (this.day ? 0.4f : 0.2f));
            }
            put(canvas, this.ground, 0.0f, 640.0f, 1920.0f, 80.0f, 1.0f);
            for (float[] fArr3 : this.rings) {
                if (fArr3[2] < 0.5f) {
                    float f8 = 3.0f + (fArr3[2] * (28.0f + (fArr3[3] * 26.0f)));
                    float f9 = 1.0f + (fArr3[2] * (7.0f + (fArr3[3] * 7.0f)));
                    put(canvas, this.ring, fArr3[0] - f8, fArr3[1] - f9, 2.0f * f8, f9 * 2.0f, (1.0f - (fArr3[2] / 0.5f)) * 0.42f);
                }
            }
            falling(canvas, false);
            put(canvas, this.car, 1192.0f, 84.0f, 660.0f, 540.0f, 1.0f);
            if (z) {
                int i5 = 1;
                while (true) {
                    int i6 = i5;
                    if (i6 >= this.nClouds) {
                        break;
                    }
                    float[] fArr4 = this.clouds[i6];
                    put(canvas, this.puff, 240.0f + fArr4[0], 70.0f + fArr4[1], fArr4[2] * 520.0f, fArr4[2] * 190.0f, fArr4[4] * (this.day ? 0.5f : 0.2f));
                    i5 = i6 + 2;
                }
            }
            KmPile.draw(canvas, this.day);
            falling(canvas, true);
            canvas.restore();
        }
    }

    private void falling(Canvas canvas, boolean z) {
        int round = Math.round(this.nFlakes * this.amount);
        for (int i = 0; i < round; i++) {
            float[] fArr = this.flakes[i];
            if ((fArr[7] > 0.72f) == z) {
                put(canvas, this.flake, fArr[0] - (fArr[2] / 2.0f), fArr[1] - (fArr[2] / 2.0f), fArr[2], fArr[2], (this.day ? 1.0f : z ? 0.8f : 0.9f) * fArr[6] * Math.max(0.0f, Math.min(1.0f, (735.0f - fArr[1]) / 60.0f)));
            }
        }
        int round2 = Math.round(this.nDrops * this.amount);
        for (int i2 = 0; i2 < round2; i2++) {
            float[] fArr2 = this.drops[i2];
            if ((fArr2[7] > 0.7f) == z) {
                float f = fArr2[2] / 128.0f;
                put(canvas, this.drop, fArr2[0] - (2.5f * f), fArr2[1] - fArr2[2], 24.0f * f, fArr2[2], fArr2[6] * (this.day ? 0.6f : 0.85f));
            }
        }
    }
}

package @PKG@;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.SurfaceTexture;
import android.opengl.EGL14;
import android.opengl.EGLConfig;
import android.opengl.EGLContext;
import android.opengl.EGLDisplay;
import android.opengl.EGLSurface;
import android.opengl.GLES11Ext;
import android.opengl.GLES20;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.SystemClock;
import android.util.Log;
import android.view.Surface;
import android.view.View;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.FloatBuffer;
import java.util.IdentityHashMap;
import java.util.Map;

/**
 * The navigation's own map in the card with its way in blue and a little thinner. The navigation draws into a surface of ours, and every picture is
 * passed on by the graphics chip with only the pixels of the way changed. The navigation, its files and its own full screen stay as they are. When
 * anything goes wrong, the navigation draws straight into the card again as before.
 */
final class KmPaint implements SurfaceTexture.OnFrameAvailableListener {
    static final String KEY = "map_blue";
    private static final String TOLD = "map_told";
    private static final String TAG = "KmMap";
    /** So long the first picture may take before the straight way is used again (the card itself gives up after six seconds). */
    private static final long FIRST = 5000;
    private static final float THINNER = 5f;
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final Map<Surface, KmPaint> OPEN = new IdentityHashMap<Surface, KmPaint>();
    private static Handler gl;
    private static volatile boolean broken;
    /** How often in a row the navigation drew nothing at all into our surface. */
    private static int silent;
    private static int late;
    private static volatile int told = -1;
    /** The size that the navigation draws in by itself (the split screen's), or 0 when it takes that of the surface. */
    private static int realWide;
    private static int realHigh;
    private static final int SIDE = 5;
    private static final int TOP = 12;

    static final String POINTS = "attribute vec4 p; uniform mat4 m; uniform vec4 r; varying vec2 t; void main(){ gl_Position = p; t = (m * vec4((p.xy * 0.5 + 0.5) * r.xy + r.zw, 0.0, 1.0)).xy; }";
    /** The way is red to purple with white arrows on it: much more red than green and more blue than green. Red of a traffic jam has no more blue. */
    static final String PIXELS = "#extension GL_OES_EGL_image_external : require\n"
            + "#ifdef GL_FRAGMENT_PRECISION_HIGH\nprecision highp float;\n#else\nprecision mediump float;\n#endif\n"
            + "uniform samplerExternalOES s;\n" + BODY();

    private static String BODY() {
        return "uniform vec2 d; varying vec2 t;\n"
                + "float way(vec3 c){ return clamp((c.r - c.g - 0.20) / 0.14, 0.0, 1.0) * clamp((c.r - 0.36) / 0.12, 0.0, 1.0) * clamp((c.b - c.g - 0.02) / 0.07, 0.0, 1.0); }\n"
                // the arrows on it, with the pale pink of their edges
                + "float pale(vec3 c){ return clamp((c.r - 0.62) / 0.12, 0.0, 1.0) * clamp((c.r - c.g - 0.03) / 0.05, 0.0, 1.0) * clamp((c.b - c.g + 0.02) / 0.04, 0.0, 1.0); }\n"
                + "float white(vec3 c){ return clamp((min(c.r, min(c.g, c.b)) - 0.66) / 0.12, 0.0, 1.0); }\n"
                + "float part(vec3 c){ return max(way(c), max(pale(c), white(c))); }\n"
                + "void main(){\n"
                + " vec3 c = texture2D(s, t).rgb; float w = way(c); float a = max(pale(c), white(c));\n"
                // where the way fades into the map beside it
                + " float f = clamp((c.r - c.g - 0.04) / 0.06, 0.0, 1.0) * clamp((c.b - c.g + 0.02) / 0.04, 0.0, 1.0);\n"
                + " if (w + a + f < 0.02) { gl_FragColor = vec4(c, 1.0); return; }\n"
                + " float deep = max(w, a); float near = 0.0; vec3 sum = vec3(0.0); float n = 0.0;\n"
                + " for (int i = 0; i < 12; i++) {\n"
                + "  float r = float(i) * 0.5236; vec2 o = vec2(cos(r), sin(r)) * d;\n"
                + "  vec3 q = texture2D(s, t + o).rgb; deep = min(deep, part(q)); near = max(near, way(q));\n"
                + "  vec3 e = texture2D(s, t + o * 2.2).rgb; near = max(near, way(e)); float z = 1.0 - max(part(e), way(e)); z *= z; sum += e * z; n += z;\n"
                + " }\n"
                // white that is not on the way (a name, the car) stays
                + " if (w < 0.02 && near < 0.5) { gl_FragColor = vec4(c, 1.0); return; }\n"
                + " vec3 road = n > 0.5 ? sum / n : vec3(0.36, 0.38, 0.42);\n"
                + " vec3 blue = mix(vec3(0.17, 0.45, 0.95), vec3(0.30, 0.62, 1.0), clamp((c.r - 0.5) * 2.0, 0.0, 1.0));\n"
                + " vec3 body = mix(blue, vec3(1.0), clamp((c.g - 0.38) / 0.40, 0.0, 1.0));\n"
                + " gl_FragColor = vec4(mix(c, mix(road, body, deep), max(w, max(a, f) * near)), 1.0);\n"
                + "}\n";
    }

    private final View card;
    private final Surface out;
    private final int wide;
    private final int high;
    private final int inWide;
    private final int inHigh;
    private SurfaceTexture from;
    private Surface in;
    private EGLDisplay display = EGL14.EGL_NO_DISPLAY;
    private EGLContext context = EGL14.EGL_NO_CONTEXT;
    private EGLSurface window = EGL14.EGL_NO_SURFACE;
    private int program;
    private int picture;
    private final float[] matrix = new float[16];
    private FloatBuffer square;
    private boolean over;
    private volatile int frames;
    private volatile int came;
    private long spent;
    private int lost;

    private KmPaint(View card, SurfaceTexture texture, int wide, int high) {
        this.card = card;
        this.out = new Surface(texture);
        this.wide = wide;
        this.high = high;
        this.inWide = realWide > 0 ? realWide : wide;
        this.inHigh = realWide > 0 ? realHigh : high;
    }

    private static SharedPreferences prefs(Context c) {
        return c.getSharedPreferences(c.getPackageName().endsWith("sidewidget") ? "km_side" : "km_center_ring", 0);
    }

    static boolean on(Context c) {
        return prefs(c).getInt(KEY, 1) != 0;
    }

    /** The home launcher's choice for the side launcher, in the number that also says the nearness: 20 when the colour is off, 40 for the map with names. */
    static int say(Context c) {
        return (on(c) ? 0 : 1) + (KmNames.on(c) ? 2 : 0);
    }

    /** The side launcher hears it (any thread). */
    static void told(int all) {
        if (all >= 0) {
            told = all / 20 & 3;
        }
    }

    /** Main thread, after told(): whether the card has to take the map anew. Only a new choice counts. */
    static boolean heard(Context c) {
        int n = told;
        SharedPreferences p = prefs(c);
        int was = p.getInt(TOLD, 0);
        if (n < 0 || n == was) {
            return false;
        }
        SharedPreferences.Editor e = p.edit().putInt(TOLD, n).putInt(KEY, (n & 1) == 0 ? 1 : 0);
        if ((n & 2) != (was & 2)) {
            e.putInt(KmNames.KEY, n >> 1).remove("map_bad");
            KmNames.fresh();
        }
        e.apply();
        broken = false;
        silent = 0;
        return true;
    }

    /** From the settings page. */
    static void tap(Context c, int what) {
        SharedPreferences p = prefs(c);
        broken = false;
        silent = 0;
        p.edit().putInt(KEY, on(c) ? 0 : 1).apply();
        // the card takes the map anew
        MapCard.anew(null);
    }

    /** Before open(): the navigation draws in this size whatever it gets. Main thread. */
    static void real(int wide, int high) {
        realWide = wide;
        realHigh = high;
    }

    /** The surface that the navigation gets for this card. Main thread. */
    static Surface open(View card, final SurfaceTexture texture, int wide, int high) {
        if (broken || wide <= 0 || high <= 0 || !on(card.getContext())) {
            return straight(texture);
        }
        final KmPaint p = new KmPaint(card, texture, wide, high);
        final boolean[] done = new boolean[2];
        boolean answered = false;
        try {
            if (gl == null) {
                HandlerThread t = new HandlerThread("km-paint");
                t.start();
                gl = new Handler(t.getLooper());
            }
            gl.post(new Runnable() {
                @Override
                public void run() {
                    boolean good = false;
                    try {
                        good = p.start();
                    } catch (Throwable e) {
                        Log.w(TAG, "paint: start: " + e);
                    }
                    synchronized (done) {
                        if (done[1]) {
                            // nobody waits any more
                            good = false;
                        }
                        done[0] = good;
                        if (!good) {
                            p.stop();
                        }
                        done[1] = true;
                        done.notifyAll();
                    }
                }
            });
            synchronized (done) {
                long end = SystemClock.elapsedRealtime() + 1500;
                while (!done[1]) {
                    long left = end - SystemClock.elapsedRealtime();
                    if (left <= 0) {
                        break;
                    }
                    done.wait(left);
                }
                answered = done[1];
                done[1] = true;
            }
        } catch (Throwable e) {
            Log.w(TAG, "paint: open: " + e);
        }
        if (!done[0]) {
            // under load right after a start of the car it may only have been late (12-28)
            broken = answered || ++late >= 3;
            Log.w(TAG, "paint: not there in time, " + late + ", the map comes straight");
            return straight(texture);
        }
        synchronized (OPEN) {
            OPEN.put(p.in, p);
        }
        MAIN.postDelayed(new Runnable() {
            @Override
            public void run() {
                if (p.over || broken && p.frames == 0) {
                    return;
                }
                if (p.frames > 0) {
                    silent = 0;
                } else if (p.came > 0 || ++silent >= (p.inWide != p.wide ? 5 : 2)) {
                    // the split way gives no picture in this car, painted or not (12-28)
                    fail(p.card, "no picture came through");
                }
            }
        }, FIRST);
        return p.in;
    }

    private static Surface straight(SurfaceTexture texture) {
        if (realWide > 0) {
            texture.setDefaultBufferSize(realWide, realHigh);
        }
        return new Surface(texture);
    }

    /** Never again in this run, and the card takes the map straight. */
    private static void fail(final View card, String why) {
        if (broken) {
            return;
        }
        broken = true;
        Log.w(TAG, "paint: " + why + ", off");
        MAIN.post(new Runnable() {
            @Override
            public void run() {
                MapCard.anew(card);
            }
        });
    }

    /** The navigation has given the surface back. */
    static void close(Surface s) {
        final KmPaint p;
        synchronized (OPEN) {
            p = OPEN.remove(s);
        }
        if (p == null) {
            s.release();
            return;
        }
        gl.post(new Runnable() {
            @Override
            public void run() {
                p.stop();
            }
        });
    }

    private boolean start() {
        display = EGL14.eglGetDisplay(EGL14.EGL_DEFAULT_DISPLAY);
        int[] v = new int[2];
        if (display == EGL14.EGL_NO_DISPLAY || !EGL14.eglInitialize(display, v, 0, v, 1)) {
            return false;
        }
        EGLConfig[] c = new EGLConfig[1];
        int[] n = new int[1];
        int[] want = {EGL14.EGL_RENDERABLE_TYPE, EGL14.EGL_OPENGL_ES2_BIT, EGL14.EGL_SURFACE_TYPE, EGL14.EGL_WINDOW_BIT, EGL14.EGL_RED_SIZE, 8, EGL14.EGL_GREEN_SIZE, 8,
                EGL14.EGL_BLUE_SIZE, 8, EGL14.EGL_ALPHA_SIZE, 8, EGL14.EGL_NONE};
        if (!EGL14.eglChooseConfig(display, want, 0, c, 0, 1, n, 0) || n[0] < 1) {
            return false;
        }
        context = EGL14.eglCreateContext(display, c[0], EGL14.EGL_NO_CONTEXT, new int[]{EGL14.EGL_CONTEXT_CLIENT_VERSION, 2, EGL14.EGL_NONE}, 0);
        window = EGL14.eglCreateWindowSurface(display, c[0], out, new int[]{EGL14.EGL_NONE}, 0);
        if (context == null || context == EGL14.EGL_NO_CONTEXT || window == null || window == EGL14.EGL_NO_SURFACE
                || !EGL14.eglMakeCurrent(display, window, window, context)) {
            return false;
        }
        program = GLES20.glCreateProgram();
        if (!shader(GLES20.GL_VERTEX_SHADER, POINTS) || !shader(GLES20.GL_FRAGMENT_SHADER, PIXELS)) {
            return false;
        }
        GLES20.glLinkProgram(program);
        int[] ok = new int[1];
        GLES20.glGetProgramiv(program, GLES20.GL_LINK_STATUS, ok, 0);
        if (ok[0] == 0) {
            Log.w(TAG, "paint: link: " + GLES20.glGetProgramInfoLog(program));
            return false;
        }
        int[] id = new int[1];
        GLES20.glGenTextures(1, id, 0);
        picture = id[0];
        GLES20.glBindTexture(GLES11Ext.GL_TEXTURE_EXTERNAL_OES, picture);
        GLES20.glTexParameteri(GLES11Ext.GL_TEXTURE_EXTERNAL_OES, GLES20.GL_TEXTURE_MIN_FILTER, GLES20.GL_LINEAR);
        GLES20.glTexParameteri(GLES11Ext.GL_TEXTURE_EXTERNAL_OES, GLES20.GL_TEXTURE_MAG_FILTER, GLES20.GL_LINEAR);
        GLES20.glTexParameteri(GLES11Ext.GL_TEXTURE_EXTERNAL_OES, GLES20.GL_TEXTURE_WRAP_S, GLES20.GL_CLAMP_TO_EDGE);
        GLES20.glTexParameteri(GLES11Ext.GL_TEXTURE_EXTERNAL_OES, GLES20.GL_TEXTURE_WRAP_T, GLES20.GL_CLAMP_TO_EDGE);
        square = ByteBuffer.allocateDirect(32).order(ByteOrder.nativeOrder()).asFloatBuffer();
        square.put(new float[]{-1, -1, 1, -1, -1, 1, 1, 1}).position(0);
        from = new SurfaceTexture(picture);
        from.setDefaultBufferSize(inWide, inHigh);
        from.setOnFrameAvailableListener(this);
        in = new Surface(from);
        return GLES20.glGetError() == GLES20.GL_NO_ERROR;
    }

    private boolean shader(int kind, String text) {
        int s = GLES20.glCreateShader(kind);
        GLES20.glShaderSource(s, text);
        GLES20.glCompileShader(s);
        int[] ok = new int[1];
        GLES20.glGetShaderiv(s, GLES20.GL_COMPILE_STATUS, ok, 0);
        if (ok[0] == 0) {
            Log.w(TAG, "paint: shader: " + GLES20.glGetShaderInfoLog(s));
            return false;
        }
        GLES20.glAttachShader(program, s);
        GLES20.glDeleteShader(s);
        return true;
    }

    /** Comes on any thread. */
    @Override
    public void onFrameAvailable(SurfaceTexture t) {
        came++;
        gl.post(new Runnable() {
            @Override
            public void run() {
                try {
                    draw();
                } catch (Throwable e) {
                    fail(card, "draw: " + e);
                }
            }
        });
    }

    /**
     * Where the picture goes on the card: x, y from below, wide, high. The split screen's picture has another shape than the card. It was cut at its edges,
     * and the turn at its top and the words at its bottom with it (12-29). Now all of it is there, a little narrower or lower, and a little inside the
     * card for the round corners and the frame; the rim (left, right, below, above) takes the colours of the picture's edge.
     */
    static int[][] parts(int wide, int high, boolean split) {
        if (!split) {
            return new int[][]{{0, 0, wide, high}};
        }
        int w = wide - 2 * SIDE;
        int h = high - TOP - SIDE;
        return new int[][]{{SIDE, SIDE, w, h}, {0, SIDE, SIDE, h}, {wide - SIDE, SIDE, SIDE, h}, {0, 0, wide, SIDE}, {0, high - TOP, wide, TOP}};
    }

    /** Which part of the picture is drawn there: its size and its place, 0 to 1 from the lower left. The rim takes the middle of the outmost points. */
    static float[] of(int part, int wide, int high) {
        float x = 0.5f / wide;
        float y = 0.5f / high;
        switch (part) {
            case 1:
                return new float[]{0, 1, x, 0};
            case 2:
                return new float[]{0, 1, 1 - x, 0};
            case 3:
                return new float[]{1, 0, 0, y};
            case 4:
                return new float[]{1, 0, 0, 1 - y};
            default:
                return new float[]{1, 1, 0, 0};
        }
    }

    private void draw() {
        if (over) {
            return;
        }
        if (!EGL14.eglMakeCurrent(display, window, window, context)) {
            if (++lost > 20) {
                fail(card, "no context");
            }
            return;
        }
        long t = SystemClock.elapsedRealtime();
        from.updateTexImage();
        from.getTransformMatrix(matrix);
        int[][] parts = parts(wide, high, inWide != wide || inHigh != high);
        int w = parts[0][2];
        int h = parts[0][3];
        GLES20.glUseProgram(program);
        GLES20.glActiveTexture(GLES20.GL_TEXTURE0);
        GLES20.glBindTexture(GLES11Ext.GL_TEXTURE_EXTERNAL_OES, picture);
        GLES20.glUniform1i(GLES20.glGetUniformLocation(program, "s"), 0);
        GLES20.glUniformMatrix4fv(GLES20.glGetUniformLocation(program, "m"), 1, false, matrix, 0);
        GLES20.glUniform2f(GLES20.glGetUniformLocation(program, "d"), THINNER / w, THINNER / h);
        int p = GLES20.glGetAttribLocation(program, "p");
        GLES20.glEnableVertexAttribArray(p);
        GLES20.glVertexAttribPointer(p, 2, GLES20.GL_FLOAT, false, 0, square);
        int which = GLES20.glGetUniformLocation(program, "r");
        for (int i = 0; i < parts.length; i++) {
            float[] of = of(i, inWide, inHigh);
            GLES20.glViewport(parts[i][0], parts[i][1], parts[i][2], parts[i][3]);
            GLES20.glUniform4f(which, of[0], of[1], of[2], of[3]);
            GLES20.glDrawArrays(GLES20.GL_TRIANGLE_STRIP, 0, 4);
        }
        if (!EGL14.eglSwapBuffers(display, window)) {
            // the card is going away
            if (++lost > 20) {
                fail(card, "no window");
            }
            return;
        }
        lost = 0;
        spent += SystemClock.elapsedRealtime() - t;
        frames++;
        if (frames == 1 || frames == 200) {
            Log.w(TAG, "paint: picture " + frames + ", " + spent / frames + " ms each");
        }
    }

    /** On the thread of the graphics. */
    private void stop() {
        if (over) {
            return;
        }
        over = true;
        try {
            if (in != null) {
                in.release();
            }
            if (from != null) {
                from.setOnFrameAvailableListener(null);
                from.release();
            }
            if (display != EGL14.EGL_NO_DISPLAY) {
                EGL14.eglMakeCurrent(display, EGL14.EGL_NO_SURFACE, EGL14.EGL_NO_SURFACE, EGL14.EGL_NO_CONTEXT);
                if (window != null && window != EGL14.EGL_NO_SURFACE) {
                    EGL14.eglDestroySurface(display, window);
                }
                if (context != null && context != EGL14.EGL_NO_CONTEXT) {
                    EGL14.eglDestroyContext(display, context);
                }
                EGL14.eglReleaseThread();
            }
        } catch (Throwable e) {
            Log.w(TAG, "paint: stop: " + e);
        }
        out.release();
    }
}

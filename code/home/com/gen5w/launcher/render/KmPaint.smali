.class final Lcom/gen5w/launcher/render/KmPaint;
.super Ljava/lang/Object;
.source "KmPaint.java"

# interfaces
.implements Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;


# static fields
.field private static final FIRST:J = 0x1388L

.field static final KEY:Ljava/lang/String; = "map_blue"

.field private static final MAIN:Landroid/os/Handler;

.field private static final OPEN:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Landroid/view/Surface;",
            "Lcom/gen5w/launcher/render/KmPaint;",
            ">;"
        }
    .end annotation
.end field

.field static final PIXELS:Ljava/lang/String;

.field static final POINTS:Ljava/lang/String; = "attribute vec4 p; uniform mat4 m; uniform vec4 r; varying vec2 t; void main(){ gl_Position = p; t = (m * vec4((p.xy * 0.5 + 0.5) * r.xy + r.zw, 0.0, 1.0)).xy; }"

.field private static final SIDE:I = 0x5

.field private static final TAG:Ljava/lang/String; = "KmMap"

.field private static final THINNER:F = 5.0f

.field private static final TOLD:Ljava/lang/String; = "map_told"

.field private static final TOP:I = 0xc

.field private static volatile broken:Z

.field private static gl:Landroid/os/Handler;

.field private static late:I

.field private static realHigh:I

.field private static realWide:I

.field private static silent:I

.field private static volatile told:I


# instance fields
.field private volatile came:I

.field private final card:Landroid/view/View;

.field private context:Landroid/opengl/EGLContext;

.field private display:Landroid/opengl/EGLDisplay;

.field private volatile frames:I

.field private from:Landroid/graphics/SurfaceTexture;

.field private final high:I

.field private in:Landroid/view/Surface;

.field private final inHigh:I

.field private final inWide:I

.field private lost:I

.field private final matrix:[F

.field private final out:Landroid/view/Surface;

.field private over:Z

.field private picture:I

.field private program:I

.field private spent:J

.field private square:Ljava/nio/FloatBuffer;

.field private final wide:I

.field private window:Landroid/opengl/EGLSurface;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    .line 38
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/gen5w/launcher/render/KmPaint;->MAIN:Landroid/os/Handler;

    .line 39
    new-instance v0, Ljava/util/IdentityHashMap;

    invoke-direct {v0}, Ljava/util/IdentityHashMap;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/render/KmPaint;->OPEN:Ljava/util/Map;

    .line 45
    const/4 v0, -0x1

    sput v0, Lcom/gen5w/launcher/render/KmPaint;->told:I

    .line 54
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "#extension GL_OES_EGL_image_external : require\n#ifdef GL_FRAGMENT_PRECISION_HIGH\nprecision highp float;\n#else\nprecision mediump float;\n#endif\nuniform samplerExternalOES s;\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 56
    invoke-static {}, Lcom/gen5w/launcher/render/KmPaint;->BODY()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/render/KmPaint;->PIXELS:Ljava/lang/String;

    .line 54
    return-void
.end method

.method private constructor <init>(Landroid/view/View;Landroid/graphics/SurfaceTexture;II)V
    .registers 6

    .prologue
    .line 106
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 93
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    iput-object v0, p0, Lcom/gen5w/launcher/render/KmPaint;->display:Landroid/opengl/EGLDisplay;

    .line 94
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    iput-object v0, p0, Lcom/gen5w/launcher/render/KmPaint;->context:Landroid/opengl/EGLContext;

    .line 95
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    iput-object v0, p0, Lcom/gen5w/launcher/render/KmPaint;->window:Landroid/opengl/EGLSurface;

    .line 98
    const/16 v0, 0x10

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/gen5w/launcher/render/KmPaint;->matrix:[F

    .line 107
    iput-object p1, p0, Lcom/gen5w/launcher/render/KmPaint;->card:Landroid/view/View;

    .line 108
    new-instance v0, Landroid/view/Surface;

    invoke-direct {v0, p2}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/KmPaint;->out:Landroid/view/Surface;

    .line 109
    iput p3, p0, Lcom/gen5w/launcher/render/KmPaint;->wide:I

    .line 110
    iput p4, p0, Lcom/gen5w/launcher/render/KmPaint;->high:I

    .line 111
    sget v0, Lcom/gen5w/launcher/render/KmPaint;->realWide:I

    if-lez v0, :cond_28

    sget p3, Lcom/gen5w/launcher/render/KmPaint;->realWide:I

    :cond_28
    iput p3, p0, Lcom/gen5w/launcher/render/KmPaint;->inWide:I

    .line 112
    sget v0, Lcom/gen5w/launcher/render/KmPaint;->realWide:I

    if-lez v0, :cond_30

    sget p4, Lcom/gen5w/launcher/render/KmPaint;->realHigh:I

    :cond_30
    iput p4, p0, Lcom/gen5w/launcher/render/KmPaint;->inHigh:I

    .line 113
    return-void
.end method

.method private static BODY()Ljava/lang/String;
    .registers 1

    .prologue
    .line 59
    const-string v0, "uniform vec2 d; varying vec2 t;\nfloat way(vec3 c){ return clamp((c.r - c.g - 0.20) / 0.14, 0.0, 1.0) * clamp((c.r - 0.36) / 0.12, 0.0, 1.0) * clamp((c.b - c.g - 0.02) / 0.07, 0.0, 1.0); }\nfloat pale(vec3 c){ return clamp((c.r - 0.62) / 0.12, 0.0, 1.0) * clamp((c.r - c.g - 0.03) / 0.05, 0.0, 1.0) * clamp((c.b - c.g + 0.02) / 0.04, 0.0, 1.0); }\nfloat white(vec3 c){ return clamp((min(c.r, min(c.g, c.b)) - 0.66) / 0.12, 0.0, 1.0); }\nfloat part(vec3 c){ return max(way(c), max(pale(c), white(c))); }\nvoid main(){\n vec3 c = texture2D(s, t).rgb; float w = way(c); float a = max(pale(c), white(c));\n float f = clamp((c.r - c.g - 0.04) / 0.06, 0.0, 1.0) * clamp((c.b - c.g + 0.02) / 0.04, 0.0, 1.0);\n if (w + a + f < 0.02) { gl_FragColor = vec4(c, 1.0); return; }\n float deep = max(w, a); float near = 0.0; vec3 sum = vec3(0.0); float n = 0.0;\n for (int i = 0; i < 12; i++) {\n  float r = float(i) * 0.5236; vec2 o = vec2(cos(r), sin(r)) * d;\n  vec3 q = texture2D(s, t + o).rgb; deep = min(deep, part(q)); near = max(near, way(q));\n  vec3 e = texture2D(s, t + o * 2.2).rgb; near = max(near, way(e)); float z = 1.0 - max(part(e), way(e)); z *= z; sum += e * z; n += z;\n }\n if (w < 0.02 && near < 0.5) { gl_FragColor = vec4(c, 1.0); return; }\n vec3 road = n > 0.5 ? sum / n : vec3(0.36, 0.38, 0.42);\n vec3 blue = mix(vec3(0.17, 0.45, 0.95), vec3(0.30, 0.62, 1.0), clamp((c.r - 0.5) * 2.0, 0.0, 1.0));\n vec3 body = mix(blue, vec3(1.0), clamp((c.g - 0.38) / 0.40, 0.0, 1.0));\n gl_FragColor = vec4(mix(c, mix(road, body, deep), max(w, max(a, f) * near)), 1.0);\n}\n"

    return-object v0
.end method

.method static synthetic access$000(Lcom/gen5w/launcher/render/KmPaint;)Z
    .registers 2

    .prologue
    .line 31
    invoke-direct {p0}, Lcom/gen5w/launcher/render/KmPaint;->start()Z

    move-result v0

    return v0
.end method

.method static synthetic access$100(Lcom/gen5w/launcher/render/KmPaint;)V
    .registers 1

    .prologue
    .line 31
    invoke-direct {p0}, Lcom/gen5w/launcher/render/KmPaint;->stop()V

    return-void
.end method

.method static synthetic access$1000(Landroid/view/View;Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 31
    invoke-static {p0, p1}, Lcom/gen5w/launcher/render/KmPaint;->fail(Landroid/view/View;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1100(Lcom/gen5w/launcher/render/KmPaint;)V
    .registers 1

    .prologue
    .line 31
    invoke-direct {p0}, Lcom/gen5w/launcher/render/KmPaint;->draw()V

    return-void
.end method

.method static synthetic access$200(Lcom/gen5w/launcher/render/KmPaint;)Z
    .registers 2

    .prologue
    .line 31
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/KmPaint;->over:Z

    return v0
.end method

.method static synthetic access$300()Z
    .registers 1

    .prologue
    .line 31
    sget-boolean v0, Lcom/gen5w/launcher/render/KmPaint;->broken:Z

    return v0
.end method

.method static synthetic access$400(Lcom/gen5w/launcher/render/KmPaint;)I
    .registers 2

    .prologue
    .line 31
    iget v0, p0, Lcom/gen5w/launcher/render/KmPaint;->frames:I

    return v0
.end method

.method static synthetic access$502(I)I
    .registers 1

    .prologue
    .line 31
    sput p0, Lcom/gen5w/launcher/render/KmPaint;->silent:I

    return p0
.end method

.method static synthetic access$504()I
    .registers 1

    .prologue
    .line 31
    sget v0, Lcom/gen5w/launcher/render/KmPaint;->silent:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/gen5w/launcher/render/KmPaint;->silent:I

    return v0
.end method

.method static synthetic access$600(Lcom/gen5w/launcher/render/KmPaint;)I
    .registers 2

    .prologue
    .line 31
    iget v0, p0, Lcom/gen5w/launcher/render/KmPaint;->came:I

    return v0
.end method

.method static synthetic access$700(Lcom/gen5w/launcher/render/KmPaint;)I
    .registers 2

    .prologue
    .line 31
    iget v0, p0, Lcom/gen5w/launcher/render/KmPaint;->inWide:I

    return v0
.end method

.method static synthetic access$800(Lcom/gen5w/launcher/render/KmPaint;)I
    .registers 2

    .prologue
    .line 31
    iget v0, p0, Lcom/gen5w/launcher/render/KmPaint;->wide:I

    return v0
.end method

.method static synthetic access$900(Lcom/gen5w/launcher/render/KmPaint;)Landroid/view/View;
    .registers 2

    .prologue
    .line 31
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPaint;->card:Landroid/view/View;

    return-object v0
.end method

.method static close(Landroid/view/Surface;)V
    .registers 4

    .prologue
    .line 273
    sget-object v1, Lcom/gen5w/launcher/render/KmPaint;->OPEN:Ljava/util/Map;

    monitor-enter v1

    .line 274
    :try_start_3
    sget-object v0, Lcom/gen5w/launcher/render/KmPaint;->OPEN:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gen5w/launcher/render/KmPaint;

    .line 275
    monitor-exit v1
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_12

    .line 276
    if-nez v0, :cond_15

    .line 277
    invoke-virtual {p0}, Landroid/view/Surface;->release()V

    .line 286
    :goto_11
    return-void

    .line 275
    :catchall_12
    move-exception v0

    :try_start_13
    monitor-exit v1
    :try_end_14
    .catchall {:try_start_13 .. :try_end_14} :catchall_12

    throw v0

    .line 280
    :cond_15
    sget-object v1, Lcom/gen5w/launcher/render/KmPaint;->gl:Landroid/os/Handler;

    new-instance v2, Lcom/gen5w/launcher/render/KmPaint$4;

    invoke-direct {v2, v0}, Lcom/gen5w/launcher/render/KmPaint$4;-><init>(Lcom/gen5w/launcher/render/KmPaint;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_11
.end method

.method private draw()V
    .registers 15

    .prologue
    const/high16 v10, 0x40a00000    # 5.0f

    const/4 v13, 0x3

    const/4 v1, 0x2

    const/4 v6, 0x1

    const/4 v3, 0x0

    .line 399
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/KmPaint;->over:Z

    if-eqz v0, :cond_b

    .line 443
    :cond_a
    :goto_a
    return-void

    .line 402
    :cond_b
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPaint;->display:Landroid/opengl/EGLDisplay;

    iget-object v2, p0, Lcom/gen5w/launcher/render/KmPaint;->window:Landroid/opengl/EGLSurface;

    iget-object v4, p0, Lcom/gen5w/launcher/render/KmPaint;->window:Landroid/opengl/EGLSurface;

    iget-object v5, p0, Lcom/gen5w/launcher/render/KmPaint;->context:Landroid/opengl/EGLContext;

    invoke-static {v0, v2, v4, v5}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    move-result v0

    if-nez v0, :cond_2b

    .line 403
    iget v0, p0, Lcom/gen5w/launcher/render/KmPaint;->lost:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/gen5w/launcher/render/KmPaint;->lost:I

    const/16 v1, 0x14

    if-le v0, v1, :cond_a

    .line 404
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPaint;->card:Landroid/view/View;

    const-string v1, "no context"

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/KmPaint;->fail(Landroid/view/View;Ljava/lang/String;)V

    goto :goto_a

    .line 408
    :cond_2b
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    .line 409
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPaint;->from:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->updateTexImage()V

    .line 410
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPaint;->from:Landroid/graphics/SurfaceTexture;

    iget-object v2, p0, Lcom/gen5w/launcher/render/KmPaint;->matrix:[F

    invoke-virtual {v0, v2}, Landroid/graphics/SurfaceTexture;->getTransformMatrix([F)V

    .line 411
    iget v2, p0, Lcom/gen5w/launcher/render/KmPaint;->wide:I

    iget v4, p0, Lcom/gen5w/launcher/render/KmPaint;->high:I

    iget v0, p0, Lcom/gen5w/launcher/render/KmPaint;->inWide:I

    iget v5, p0, Lcom/gen5w/launcher/render/KmPaint;->wide:I

    if-ne v0, v5, :cond_4b

    iget v0, p0, Lcom/gen5w/launcher/render/KmPaint;->inHigh:I

    iget v5, p0, Lcom/gen5w/launcher/render/KmPaint;->high:I

    if-eq v0, v5, :cond_e1

    :cond_4b
    move v0, v6

    :goto_4c
    invoke-static {v2, v4, v0}, Lcom/gen5w/launcher/render/KmPaint;->parts(IIZ)[[I

    move-result-object v7

    .line 412
    aget-object v0, v7, v3

    aget v0, v0, v1

    .line 413
    aget-object v2, v7, v3

    aget v2, v2, v13

    .line 414
    iget v4, p0, Lcom/gen5w/launcher/render/KmPaint;->program:I

    invoke-static {v4}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 415
    const v4, 0x84c0

    invoke-static {v4}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 416
    const v4, 0x8d65

    iget v5, p0, Lcom/gen5w/launcher/render/KmPaint;->picture:I

    invoke-static {v4, v5}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 417
    iget v4, p0, Lcom/gen5w/launcher/render/KmPaint;->program:I

    const-string v5, "s"

    invoke-static {v4, v5}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v4

    invoke-static {v4, v3}, Landroid/opengl/GLES20;->glUniform1i(II)V

    .line 418
    iget v4, p0, Lcom/gen5w/launcher/render/KmPaint;->program:I

    const-string v5, "m"

    invoke-static {v4, v5}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v4

    iget-object v5, p0, Lcom/gen5w/launcher/render/KmPaint;->matrix:[F

    invoke-static {v4, v6, v3, v5, v3}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    .line 419
    iget v4, p0, Lcom/gen5w/launcher/render/KmPaint;->program:I

    const-string v5, "d"

    invoke-static {v4, v5}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v4

    int-to-float v0, v0

    div-float v0, v10, v0

    int-to-float v2, v2

    div-float v2, v10, v2

    invoke-static {v4, v0, v2}, Landroid/opengl/GLES20;->glUniform2f(IFF)V

    .line 420
    iget v0, p0, Lcom/gen5w/launcher/render/KmPaint;->program:I

    const-string v2, "p"

    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    .line 421
    invoke-static {v0}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 422
    const/16 v2, 0x1406

    iget-object v5, p0, Lcom/gen5w/launcher/render/KmPaint;->square:Ljava/nio/FloatBuffer;

    move v4, v3

    invoke-static/range {v0 .. v5}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 423
    iget v0, p0, Lcom/gen5w/launcher/render/KmPaint;->program:I

    const-string v2, "r"

    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v2

    move v0, v3

    .line 424
    :goto_b0
    array-length v4, v7

    if-ge v0, v4, :cond_e4

    .line 425
    iget v4, p0, Lcom/gen5w/launcher/render/KmPaint;->inWide:I

    iget v5, p0, Lcom/gen5w/launcher/render/KmPaint;->inHigh:I

    invoke-static {v0, v4, v5}, Lcom/gen5w/launcher/render/KmPaint;->of(III)[F

    move-result-object v4

    .line 426
    aget-object v5, v7, v0

    aget v5, v5, v3

    aget-object v10, v7, v0

    aget v10, v10, v6

    aget-object v11, v7, v0

    aget v11, v11, v1

    aget-object v12, v7, v0

    aget v12, v12, v13

    invoke-static {v5, v10, v11, v12}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 427
    aget v5, v4, v3

    aget v10, v4, v6

    aget v11, v4, v1

    aget v4, v4, v13

    invoke-static {v2, v5, v10, v11, v4}, Landroid/opengl/GLES20;->glUniform4f(IFFFF)V

    .line 428
    const/4 v4, 0x5

    const/4 v5, 0x4

    invoke-static {v4, v3, v5}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    .line 424
    add-int/lit8 v0, v0, 0x1

    goto :goto_b0

    :cond_e1
    move v0, v3

    .line 411
    goto/16 :goto_4c

    .line 430
    :cond_e4
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPaint;->display:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/gen5w/launcher/render/KmPaint;->window:Landroid/opengl/EGLSurface;

    invoke-static {v0, v1}, Landroid/opengl/EGL14;->eglSwapBuffers(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    move-result v0

    if-nez v0, :cond_101

    .line 432
    iget v0, p0, Lcom/gen5w/launcher/render/KmPaint;->lost:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/gen5w/launcher/render/KmPaint;->lost:I

    const/16 v1, 0x14

    if-le v0, v1, :cond_a

    .line 433
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPaint;->card:Landroid/view/View;

    const-string v1, "no window"

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/KmPaint;->fail(Landroid/view/View;Ljava/lang/String;)V

    goto/16 :goto_a

    .line 437
    :cond_101
    iput v3, p0, Lcom/gen5w/launcher/render/KmPaint;->lost:I

    .line 438
    iget-wide v0, p0, Lcom/gen5w/launcher/render/KmPaint;->spent:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long/2addr v2, v8

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/gen5w/launcher/render/KmPaint;->spent:J

    .line 439
    iget v0, p0, Lcom/gen5w/launcher/render/KmPaint;->frames:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/gen5w/launcher/render/KmPaint;->frames:I

    .line 440
    iget v0, p0, Lcom/gen5w/launcher/render/KmPaint;->frames:I

    if-eq v0, v6, :cond_11d

    iget v0, p0, Lcom/gen5w/launcher/render/KmPaint;->frames:I

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_a

    .line 441
    :cond_11d
    const-string v0, "KmMap"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "paint: picture "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/gen5w/launcher/render/KmPaint;->frames:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lcom/gen5w/launcher/render/KmPaint;->spent:J

    iget v4, p0, Lcom/gen5w/launcher/render/KmPaint;->frames:I

    int-to-long v4, v4

    div-long/2addr v2, v4

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " ms each"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_a
.end method

.method private static fail(Landroid/view/View;Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 257
    sget-boolean v0, Lcom/gen5w/launcher/render/KmPaint;->broken:Z

    if-eqz v0, :cond_5

    .line 268
    :goto_4
    return-void

    .line 260
    :cond_5
    const/4 v0, 0x1

    sput-boolean v0, Lcom/gen5w/launcher/render/KmPaint;->broken:Z

    .line 261
    const-string v0, "KmMap"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "paint: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", off"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 262
    sget-object v0, Lcom/gen5w/launcher/render/KmPaint;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/gen5w/launcher/render/KmPaint$3;

    invoke-direct {v1, p0}, Lcom/gen5w/launcher/render/KmPaint$3;-><init>(Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_4
.end method

.method static heard(Landroid/content/Context;)Z
    .registers 8

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 137
    sget v3, Lcom/gen5w/launcher/render/KmPaint;->told:I

    .line 138
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmPaint;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 139
    const-string v4, "map_told"

    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    .line 140
    if-ltz v3, :cond_12

    if-ne v3, v4, :cond_14

    :cond_12
    move v1, v2

    .line 151
    :goto_13
    return v1

    .line 143
    :cond_14
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v5, "map_told"

    invoke-interface {v0, v5, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    const-string v6, "map_blue"

    and-int/lit8 v0, v3, 0x1

    if-nez v0, :cond_47

    move v0, v1

    :goto_25
    invoke-interface {v5, v6, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 144
    and-int/lit8 v5, v3, 0x2

    and-int/lit8 v4, v4, 0x2

    if-eq v5, v4, :cond_3f

    .line 145
    const-string v4, "map_names"

    shr-int/lit8 v3, v3, 0x1

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "map_bad"

    invoke-interface {v3, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 146
    invoke-static {}, Lcom/gen5w/launcher/render/KmNames;->fresh()V

    .line 148
    :cond_3f
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 149
    sput-boolean v2, Lcom/gen5w/launcher/render/KmPaint;->broken:Z

    .line 150
    sput v2, Lcom/gen5w/launcher/render/KmPaint;->silent:I

    goto :goto_13

    :cond_47
    move v0, v2

    .line 143
    goto :goto_25
.end method

.method static of(III)[F
    .registers 11

    .prologue
    const/4 v7, 0x1

    const/4 v6, 0x0

    const/4 v5, 0x4

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    .line 382
    const/high16 v0, 0x3f000000    # 0.5f

    int-to-float v1, p1

    div-float v1, v0, v1

    .line 383
    const/high16 v0, 0x3f000000    # 0.5f

    int-to-float v2, p2

    div-float v2, v0, v2

    .line 384
    packed-switch p0, :pswitch_data_52

    .line 394
    new-array v0, v5, [F

    fill-array-data v0, :array_5e

    :goto_18
    return-object v0

    .line 386
    :pswitch_19
    new-array v0, v5, [F

    aput v3, v0, v6

    aput v4, v0, v7

    const/4 v2, 0x2

    aput v1, v0, v2

    const/4 v1, 0x3

    aput v3, v0, v1

    goto :goto_18

    .line 388
    :pswitch_26
    new-array v0, v5, [F

    aput v3, v0, v6

    aput v4, v0, v7

    const/4 v2, 0x2

    sub-float v1, v4, v1

    aput v1, v0, v2

    const/4 v1, 0x3

    aput v3, v0, v1

    goto :goto_18

    .line 390
    :pswitch_35
    new-array v0, v5, [F

    aput v4, v0, v6

    aput v3, v0, v7

    const/4 v1, 0x2

    aput v3, v0, v1

    const/4 v1, 0x3

    aput v2, v0, v1

    goto :goto_18

    .line 392
    :pswitch_42
    new-array v0, v5, [F

    aput v4, v0, v6

    aput v3, v0, v7

    const/4 v1, 0x2

    aput v3, v0, v1

    const/4 v1, 0x3

    sub-float v2, v4, v2

    aput v2, v0, v1

    goto :goto_18

    .line 384
    nop

    :pswitch_data_52
    .packed-switch 0x1
        :pswitch_19
        :pswitch_26
        :pswitch_35
        :pswitch_42
    .end packed-switch

    .line 394
    :array_5e
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
        0x0
    .end array-data
.end method

.method static on(Landroid/content/Context;)Z
    .registers 4

    .prologue
    const/4 v0, 0x1

    .line 120
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmPaint;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "map_blue"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-eqz v1, :cond_e

    :goto_d
    return v0

    :cond_e
    const/4 v0, 0x0

    goto :goto_d
.end method

.method static open(Landroid/view/View;Landroid/graphics/SurfaceTexture;II)Landroid/view/Surface;
    .registers 14

    .prologue
    .line 172
    sget-boolean v0, Lcom/gen5w/launcher/render/KmPaint;->broken:Z

    if-nez v0, :cond_12

    if-lez p2, :cond_12

    if-lez p3, :cond_12

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmPaint;->on(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_17

    .line 173
    :cond_12
    invoke-static {p1}, Lcom/gen5w/launcher/render/KmPaint;->straight(Landroid/graphics/SurfaceTexture;)Landroid/view/Surface;

    move-result-object v0

    .line 245
    :goto_16
    return-object v0

    .line 175
    :cond_17
    new-instance v3, Lcom/gen5w/launcher/render/KmPaint;

    invoke-direct {v3, p0, p1, p2, p3}, Lcom/gen5w/launcher/render/KmPaint;-><init>(Landroid/view/View;Landroid/graphics/SurfaceTexture;II)V

    .line 176
    const/4 v0, 0x2

    new-array v4, v0, [Z

    .line 177
    const/4 v2, 0x0

    .line 179
    :try_start_20
    sget-object v0, Lcom/gen5w/launcher/render/KmPaint;->gl:Landroid/os/Handler;

    if-nez v0, :cond_39

    .line 180
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "km-paint"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 181
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 182
    new-instance v1, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v1, Lcom/gen5w/launcher/render/KmPaint;->gl:Landroid/os/Handler;

    .line 184
    :cond_39
    sget-object v0, Lcom/gen5w/launcher/render/KmPaint;->gl:Landroid/os/Handler;

    new-instance v1, Lcom/gen5w/launcher/render/KmPaint$1;

    invoke-direct {v1, v3, v4}, Lcom/gen5w/launcher/render/KmPaint$1;-><init>(Lcom/gen5w/launcher/render/KmPaint;[Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 207
    monitor-enter v4
    :try_end_44
    .catch Ljava/lang/Throwable; {:try_start_20 .. :try_end_44} :catch_a5

    .line 208
    :try_start_44
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const-wide/16 v6, 0x5dc

    add-long/2addr v0, v6

    .line 209
    :goto_4b
    const/4 v5, 0x1

    aget-boolean v5, v4, v5

    if-nez v5, :cond_5c

    .line 210
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    sub-long v6, v0, v6

    .line 211
    const-wide/16 v8, 0x0

    cmp-long v5, v6, v8

    if-gtz v5, :cond_9d

    .line 216
    :cond_5c
    const/4 v0, 0x1

    aget-boolean v0, v4, v0
    :try_end_5f
    .catchall {:try_start_44 .. :try_end_5f} :catchall_a1

    .line 217
    const/4 v1, 0x1

    const/4 v2, 0x1

    :try_start_61
    aput-boolean v2, v4, v1

    .line 218
    monitor-exit v4
    :try_end_64
    .catchall {:try_start_61 .. :try_end_64} :catchall_e0

    .line 222
    :goto_64
    const/4 v1, 0x0

    aget-boolean v1, v4, v1

    if-nez v1, :cond_c2

    .line 224
    if-nez v0, :cond_74

    sget v0, Lcom/gen5w/launcher/render/KmPaint;->late:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/gen5w/launcher/render/KmPaint;->late:I

    const/4 v1, 0x3

    if-lt v0, v1, :cond_c0

    :cond_74
    const/4 v0, 0x1

    :goto_75
    sput-boolean v0, Lcom/gen5w/launcher/render/KmPaint;->broken:Z

    .line 225
    const-string v0, "KmMap"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "paint: not there in time, "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/gen5w/launcher/render/KmPaint;->late:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", the map comes straight"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 226
    invoke-static {p1}, Lcom/gen5w/launcher/render/KmPaint;->straight(Landroid/graphics/SurfaceTexture;)Landroid/view/Surface;

    move-result-object v0

    goto/16 :goto_16

    .line 214
    :cond_9d
    :try_start_9d
    invoke-virtual {v4, v6, v7}, Ljava/lang/Object;->wait(J)V

    goto :goto_4b

    .line 218
    :catchall_a1
    move-exception v0

    move-object v1, v0

    :goto_a3
    monitor-exit v4
    :try_end_a4
    .catchall {:try_start_9d .. :try_end_a4} :catchall_a1

    :try_start_a4
    throw v1
    :try_end_a5
    .catch Ljava/lang/Throwable; {:try_start_a4 .. :try_end_a5} :catch_a5

    .line 219
    :catch_a5
    move-exception v1

    move v0, v2

    .line 220
    const-string v2, "KmMap"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "paint: open: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_64

    .line 224
    :cond_c0
    const/4 v0, 0x0

    goto :goto_75

    .line 228
    :cond_c2
    sget-object v1, Lcom/gen5w/launcher/render/KmPaint;->OPEN:Ljava/util/Map;

    monitor-enter v1

    .line 229
    :try_start_c5
    sget-object v0, Lcom/gen5w/launcher/render/KmPaint;->OPEN:Ljava/util/Map;

    iget-object v2, v3, Lcom/gen5w/launcher/render/KmPaint;->in:Landroid/view/Surface;

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 230
    monitor-exit v1
    :try_end_cd
    .catchall {:try_start_c5 .. :try_end_cd} :catchall_dd

    .line 231
    sget-object v0, Lcom/gen5w/launcher/render/KmPaint;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/gen5w/launcher/render/KmPaint$2;

    invoke-direct {v1, v3}, Lcom/gen5w/launcher/render/KmPaint$2;-><init>(Lcom/gen5w/launcher/render/KmPaint;)V

    const-wide/16 v4, 0x1388

    invoke-virtual {v0, v1, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 245
    iget-object v0, v3, Lcom/gen5w/launcher/render/KmPaint;->in:Landroid/view/Surface;

    goto/16 :goto_16

    .line 230
    :catchall_dd
    move-exception v0

    :try_start_de
    monitor-exit v1
    :try_end_df
    .catchall {:try_start_de .. :try_end_df} :catchall_dd

    throw v0

    .line 218
    :catchall_e0
    move-exception v1

    move v2, v0

    goto :goto_a3
.end method

.method static parts(IIZ)[[I
    .registers 12

    .prologue
    const/4 v8, 0x3

    const/4 v7, 0x2

    const/4 v6, 0x5

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 372
    if-nez p2, :cond_17

    .line 373
    new-array v0, v5, [[I

    const/4 v1, 0x4

    new-array v1, v1, [I

    aput v4, v1, v4

    aput v4, v1, v5

    aput p0, v1, v7

    aput p1, v1, v8

    aput-object v1, v0, v4

    .line 377
    :goto_16
    return-object v0

    .line 375
    :cond_17
    add-int/lit8 v1, p0, -0xa

    .line 376
    add-int/lit8 v0, p1, -0xc

    add-int/lit8 v2, v0, -0x5

    .line 377
    new-array v0, v6, [[I

    const/4 v3, 0x4

    new-array v3, v3, [I

    aput v6, v3, v4

    aput v6, v3, v5

    aput v1, v3, v7

    aput v2, v3, v8

    aput-object v3, v0, v4

    const/4 v1, 0x4

    new-array v1, v1, [I

    aput v4, v1, v4

    aput v6, v1, v5

    aput v6, v1, v7

    aput v2, v1, v8

    aput-object v1, v0, v5

    const/4 v1, 0x4

    new-array v1, v1, [I

    add-int/lit8 v3, p0, -0x5

    aput v3, v1, v4

    aput v6, v1, v5

    aput v6, v1, v7

    aput v2, v1, v8

    aput-object v1, v0, v7

    const/4 v1, 0x4

    new-array v1, v1, [I

    aput v4, v1, v4

    aput v4, v1, v5

    aput p0, v1, v7

    aput v6, v1, v8

    aput-object v1, v0, v8

    const/4 v1, 0x4

    const/4 v2, 0x4

    new-array v2, v2, [I

    aput v4, v2, v4

    add-int/lit8 v3, p1, -0xc

    aput v3, v2, v5

    aput p0, v2, v7

    const/16 v3, 0xc

    aput v3, v2, v8

    aput-object v2, v0, v1

    goto :goto_16
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .prologue
    .line 116
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "sidewidget"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    const-string v0, "km_side"

    :goto_e
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0

    :cond_14
    const-string v0, "km_center_ring"

    goto :goto_e
.end method

.method static real(II)V
    .registers 2

    .prologue
    .line 166
    sput p0, Lcom/gen5w/launcher/render/KmPaint;->realWide:I

    .line 167
    sput p1, Lcom/gen5w/launcher/render/KmPaint;->realHigh:I

    .line 168
    return-void
.end method

.method static say(Landroid/content/Context;)I
    .registers 4

    .prologue
    const/4 v1, 0x0

    .line 125
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmPaint;->on(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_11

    move v0, v1

    :goto_8
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmNames;->on(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_f

    const/4 v1, 0x2

    :cond_f
    add-int/2addr v0, v1

    return v0

    :cond_11
    const/4 v0, 0x1

    goto :goto_8
.end method

.method private shader(ILjava/lang/String;)Z
    .registers 8

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 336
    invoke-static {p1}, Landroid/opengl/GLES20;->glCreateShader(I)I

    move-result v2

    .line 337
    invoke-static {v2, p2}, Landroid/opengl/GLES20;->glShaderSource(ILjava/lang/String;)V

    .line 338
    invoke-static {v2}, Landroid/opengl/GLES20;->glCompileShader(I)V

    .line 339
    new-array v3, v1, [I

    .line 340
    const v4, 0x8b81

    invoke-static {v2, v4, v3, v0}, Landroid/opengl/GLES20;->glGetShaderiv(II[II)V

    .line 341
    aget v3, v3, v0

    if-nez v3, :cond_35

    .line 342
    const-string v1, "KmMap"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "paint: shader: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v2}, Landroid/opengl/GLES20;->glGetShaderInfoLog(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 347
    :goto_34
    return v0

    .line 345
    :cond_35
    iget v0, p0, Lcom/gen5w/launcher/render/KmPaint;->program:I

    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 346
    invoke-static {v2}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    move v0, v1

    .line 347
    goto :goto_34
.end method

.method private start()Z
    .registers 12

    .prologue
    const v10, 0x812f

    const/16 v9, 0x2601

    const v8, 0x8d65

    const/4 v5, 0x1

    const/4 v2, 0x0

    .line 289
    invoke-static {v2}, Landroid/opengl/EGL14;->eglGetDisplay(I)Landroid/opengl/EGLDisplay;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/render/KmPaint;->display:Landroid/opengl/EGLDisplay;

    .line 290
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 291
    iget-object v1, p0, Lcom/gen5w/launcher/render/KmPaint;->display:Landroid/opengl/EGLDisplay;

    sget-object v3, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    if-eq v1, v3, :cond_21

    iget-object v1, p0, Lcom/gen5w/launcher/render/KmPaint;->display:Landroid/opengl/EGLDisplay;

    invoke-static {v1, v0, v2, v0, v5}, Landroid/opengl/EGL14;->eglInitialize(Landroid/opengl/EGLDisplay;[II[II)Z

    move-result v0

    if-nez v0, :cond_22

    .line 332
    :cond_21
    :goto_21
    return v2

    .line 294
    :cond_22
    new-array v3, v5, [Landroid/opengl/EGLConfig;

    .line 295
    new-array v6, v5, [I

    .line 296
    const/16 v0, 0xd

    new-array v1, v0, [I

    fill-array-data v1, :array_142

    .line 298
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPaint;->display:Landroid/opengl/EGLDisplay;

    move v4, v2

    move v7, v2

    invoke-static/range {v0 .. v7}, Landroid/opengl/EGL14;->eglChooseConfig(Landroid/opengl/EGLDisplay;[II[Landroid/opengl/EGLConfig;II[II)Z

    move-result v0

    if-eqz v0, :cond_21

    aget v0, v6, v2

    if-lt v0, v5, :cond_21

    .line 301
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPaint;->display:Landroid/opengl/EGLDisplay;

    aget-object v1, v3, v2

    sget-object v4, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    const/4 v6, 0x3

    new-array v6, v6, [I

    fill-array-data v6, :array_160

    invoke-static {v0, v1, v4, v6, v2}, Landroid/opengl/EGL14;->eglCreateContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Landroid/opengl/EGLContext;[II)Landroid/opengl/EGLContext;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/render/KmPaint;->context:Landroid/opengl/EGLContext;

    .line 302
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPaint;->display:Landroid/opengl/EGLDisplay;

    aget-object v1, v3, v2

    iget-object v3, p0, Lcom/gen5w/launcher/render/KmPaint;->out:Landroid/view/Surface;

    new-array v4, v5, [I

    const/16 v6, 0x3038

    aput v6, v4, v2

    invoke-static {v0, v1, v3, v4, v2}, Landroid/opengl/EGL14;->eglCreateWindowSurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Ljava/lang/Object;[II)Landroid/opengl/EGLSurface;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/render/KmPaint;->window:Landroid/opengl/EGLSurface;

    .line 303
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPaint;->context:Landroid/opengl/EGLContext;

    if-eqz v0, :cond_21

    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPaint;->context:Landroid/opengl/EGLContext;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    if-eq v0, v1, :cond_21

    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPaint;->window:Landroid/opengl/EGLSurface;

    if-eqz v0, :cond_21

    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPaint;->window:Landroid/opengl/EGLSurface;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    if-eq v0, v1, :cond_21

    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPaint;->display:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/gen5w/launcher/render/KmPaint;->window:Landroid/opengl/EGLSurface;

    iget-object v3, p0, Lcom/gen5w/launcher/render/KmPaint;->window:Landroid/opengl/EGLSurface;

    iget-object v4, p0, Lcom/gen5w/launcher/render/KmPaint;->context:Landroid/opengl/EGLContext;

    .line 304
    invoke-static {v0, v1, v3, v4}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 307
    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/render/KmPaint;->program:I

    .line 308
    const v0, 0x8b31

    const-string v1, "attribute vec4 p; uniform mat4 m; uniform vec4 r; varying vec2 t; void main(){ gl_Position = p; t = (m * vec4((p.xy * 0.5 + 0.5) * r.xy + r.zw, 0.0, 1.0)).xy; }"

    invoke-direct {p0, v0, v1}, Lcom/gen5w/launcher/render/KmPaint;->shader(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_21

    const v0, 0x8b30

    sget-object v1, Lcom/gen5w/launcher/render/KmPaint;->PIXELS:Ljava/lang/String;

    invoke-direct {p0, v0, v1}, Lcom/gen5w/launcher/render/KmPaint;->shader(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 311
    iget v0, p0, Lcom/gen5w/launcher/render/KmPaint;->program:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    .line 312
    new-array v0, v5, [I

    .line 313
    iget v1, p0, Lcom/gen5w/launcher/render/KmPaint;->program:I

    const v3, 0x8b82

    invoke-static {v1, v3, v0, v2}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    .line 314
    aget v0, v0, v2

    if-nez v0, :cond_d0

    .line 315
    const-string v0, "KmMap"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "paint: link: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p0, Lcom/gen5w/launcher/render/KmPaint;->program:I

    invoke-static {v3}, Landroid/opengl/GLES20;->glGetProgramInfoLog(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_21

    .line 318
    :cond_d0
    new-array v0, v5, [I

    .line 319
    invoke-static {v5, v0, v2}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    .line 320
    aget v0, v0, v2

    iput v0, p0, Lcom/gen5w/launcher/render/KmPaint;->picture:I

    .line 321
    iget v0, p0, Lcom/gen5w/launcher/render/KmPaint;->picture:I

    invoke-static {v8, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 322
    const/16 v0, 0x2801

    invoke-static {v8, v0, v9}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 323
    const/16 v0, 0x2800

    invoke-static {v8, v0, v9}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 324
    const/16 v0, 0x2802

    invoke-static {v8, v0, v10}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 325
    const/16 v0, 0x2803

    invoke-static {v8, v0, v10}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 326
    const/16 v0, 0x20

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/render/KmPaint;->square:Ljava/nio/FloatBuffer;

    .line 327
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPaint;->square:Ljava/nio/FloatBuffer;

    const/16 v1, 0x8

    new-array v1, v1, [F

    fill-array-data v1, :array_16a

    invoke-virtual {v0, v1}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 328
    new-instance v0, Landroid/graphics/SurfaceTexture;

    iget v1, p0, Lcom/gen5w/launcher/render/KmPaint;->picture:I

    invoke-direct {v0, v1}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/KmPaint;->from:Landroid/graphics/SurfaceTexture;

    .line 329
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPaint;->from:Landroid/graphics/SurfaceTexture;

    iget v1, p0, Lcom/gen5w/launcher/render/KmPaint;->inWide:I

    iget v3, p0, Lcom/gen5w/launcher/render/KmPaint;->inHigh:I

    invoke-virtual {v0, v1, v3}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    .line 330
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPaint;->from:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0, p0}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;)V

    .line 331
    new-instance v0, Landroid/view/Surface;

    iget-object v1, p0, Lcom/gen5w/launcher/render/KmPaint;->from:Landroid/graphics/SurfaceTexture;

    invoke-direct {v0, v1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/KmPaint;->in:Landroid/view/Surface;

    .line 332
    invoke-static {}, Landroid/opengl/GLES20;->glGetError()I

    move-result v0

    if-nez v0, :cond_13f

    :goto_13c
    move v2, v5

    goto/16 :goto_21

    :cond_13f
    move v5, v2

    goto :goto_13c

    .line 296
    nop

    :array_142
    .array-data 4
        0x3040
        0x4
        0x3033
        0x4
        0x3024
        0x8
        0x3023
        0x8
        0x3022
        0x8
        0x3021
        0x8
        0x3038
    .end array-data

    .line 301
    :array_160
    .array-data 4
        0x3098
        0x2
        0x3038
    .end array-data

    .line 327
    :array_16a
    .array-data 4
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private stop()V
    .registers 5

    .prologue
    .line 447
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/KmPaint;->over:Z

    if-eqz v0, :cond_5

    .line 473
    :goto_4
    return-void

    .line 450
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gen5w/launcher/render/KmPaint;->over:Z

    .line 452
    :try_start_8
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPaint;->in:Landroid/view/Surface;

    if-eqz v0, :cond_11

    .line 453
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPaint;->in:Landroid/view/Surface;

    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    .line 455
    :cond_11
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPaint;->from:Landroid/graphics/SurfaceTexture;

    if-eqz v0, :cond_20

    .line 456
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPaint;->from:Landroid/graphics/SurfaceTexture;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;)V

    .line 457
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPaint;->from:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->release()V

    .line 459
    :cond_20
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPaint;->display:Landroid/opengl/EGLDisplay;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    if-eq v0, v1, :cond_56

    .line 460
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPaint;->display:Landroid/opengl/EGLDisplay;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v2, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v3, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    invoke-static {v0, v1, v2, v3}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    .line 461
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPaint;->window:Landroid/opengl/EGLSurface;

    if-eqz v0, :cond_42

    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPaint;->window:Landroid/opengl/EGLSurface;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    if-eq v0, v1, :cond_42

    .line 462
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPaint;->display:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/gen5w/launcher/render/KmPaint;->window:Landroid/opengl/EGLSurface;

    invoke-static {v0, v1}, Landroid/opengl/EGL14;->eglDestroySurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    .line 464
    :cond_42
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPaint;->context:Landroid/opengl/EGLContext;

    if-eqz v0, :cond_53

    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPaint;->context:Landroid/opengl/EGLContext;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    if-eq v0, v1, :cond_53

    .line 465
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPaint;->display:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/gen5w/launcher/render/KmPaint;->context:Landroid/opengl/EGLContext;

    invoke-static {v0, v1}, Landroid/opengl/EGL14;->eglDestroyContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLContext;)Z

    .line 467
    :cond_53
    invoke-static {}, Landroid/opengl/EGL14;->eglReleaseThread()Z
    :try_end_56
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_56} :catch_5c

    .line 472
    :cond_56
    :goto_56
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPaint;->out:Landroid/view/Surface;

    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    goto :goto_4

    .line 469
    :catch_5c
    move-exception v0

    .line 470
    const-string v1, "KmMap"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "paint: stop: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_56
.end method

.method private static straight(Landroid/graphics/SurfaceTexture;)Landroid/view/Surface;
    .registers 3

    .prologue
    .line 249
    sget v0, Lcom/gen5w/launcher/render/KmPaint;->realWide:I

    if-lez v0, :cond_b

    .line 250
    sget v0, Lcom/gen5w/launcher/render/KmPaint;->realWide:I

    sget v1, Lcom/gen5w/launcher/render/KmPaint;->realHigh:I

    invoke-virtual {p0, v0, v1}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    .line 252
    :cond_b
    new-instance v0, Landroid/view/Surface;

    invoke-direct {v0, p0}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    return-object v0
.end method

.method static tap(Landroid/content/Context;I)V
    .registers 6

    .prologue
    const/4 v0, 0x0

    .line 156
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmPaint;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 157
    sput-boolean v0, Lcom/gen5w/launcher/render/KmPaint;->broken:Z

    .line 158
    sput v0, Lcom/gen5w/launcher/render/KmPaint;->silent:I

    .line 159
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "map_blue"

    invoke-static {p0}, Lcom/gen5w/launcher/render/KmPaint;->on(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_21

    :goto_15
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 161
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/gen5w/launcher/render/MapCard;->anew(Landroid/view/View;)V

    .line 162
    return-void

    .line 159
    :cond_21
    const/4 v0, 0x1

    goto :goto_15
.end method

.method static told(I)V
    .registers 2

    .prologue
    .line 130
    if-ltz p0, :cond_8

    .line 131
    div-int/lit8 v0, p0, 0x14

    and-int/lit8 v0, v0, 0x3

    sput v0, Lcom/gen5w/launcher/render/KmPaint;->told:I

    .line 133
    :cond_8
    return-void
.end method


# virtual methods
.method public onFrameAvailable(Landroid/graphics/SurfaceTexture;)V
    .registers 4

    .prologue
    .line 353
    iget v0, p0, Lcom/gen5w/launcher/render/KmPaint;->came:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/gen5w/launcher/render/KmPaint;->came:I

    .line 354
    sget-object v0, Lcom/gen5w/launcher/render/KmPaint;->gl:Landroid/os/Handler;

    new-instance v1, Lcom/gen5w/launcher/render/KmPaint$5;

    invoke-direct {v1, p0}, Lcom/gen5w/launcher/render/KmPaint$5;-><init>(Lcom/gen5w/launcher/render/KmPaint;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 364
    return-void
.end method

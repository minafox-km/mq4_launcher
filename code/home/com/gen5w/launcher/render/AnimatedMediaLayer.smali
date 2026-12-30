.class public final Lcom/gen5w/launcher/render/AnimatedMediaLayer;
.super Landroid/widget/FrameLayout;
.source "AnimatedMediaLayer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;
    }
.end annotation


# instance fields
.field private assets:Lcom/gen5w/launcher/render/AssetResolver;

.field private final bitmapLock:Ljava/lang/Object;

.field private final boundsRect:Landroid/graphics/RectF;

.field private cachedBmpShader:Landroid/graphics/BitmapShader;

.field private cornerRadiusPx:F

.field private decodeThread:Ljava/lang/Thread;

.field private dimAlpha:I

.field private final dimPaint:Landroid/graphics/Paint;

.field private final drawPaint:Landroid/graphics/Paint;

.field private final dstRect:Landroid/graphics/Rect;

.field private externalPaused:Z

.field private frameFps:I

.field private final frameRefs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private volatile frontBitmap:Landroid/graphics/Bitmap;

.field private gatePaused:Z

.field private gifMovie:Landroid/graphics/Movie;

.field private gifSoftBitmap:Landroid/graphics/Bitmap;

.field private gifSoftCanvas:Landroid/graphics/Canvas;

.field private gifStartMs:J

.field private kind:Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

.field private mediaPlayer:Landroid/media/MediaPlayer;

.field private posterFallback:Landroid/graphics/Bitmap;

.field private preferRgb565:Z

.field private final shaderMatrix:Landroid/graphics/Matrix;

.field private final shaderPaint:Landroid/graphics/Paint;

.field private shaderSourceBmp:Landroid/graphics/Bitmap;

.field private textureView:Landroid/view/TextureView;

.field private videoHeight:I

.field private videoPrepared:Z

.field private videoRef:Ljava/lang/String;

.field private videoSurface:Landroid/view/Surface;

.field private videoWidth:I

.field private volatile workerRunning:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 5

    .line 92
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 50
    sget-object p1, Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;->NONE:Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

    iput-object p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->kind:Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

    const/4 p1, 0x0

    .line 52
    iput p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->dimAlpha:I

    const/4 v0, 0x0

    .line 53
    iput v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->cornerRadiusPx:F

    .line 54
    iput-boolean p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->externalPaused:Z

    .line 56
    iput-boolean p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->gatePaused:Z

    .line 59
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->frameRefs:Ljava/util/List;

    const/16 v0, 0x10

    .line 60
    iput v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->frameFps:I

    const/4 v0, 0x1

    .line 61
    iput-boolean v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->preferRgb565:Z

    .line 62
    iput-boolean p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->workerRunning:Z

    .line 65
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->bitmapLock:Ljava/lang/Object;

    .line 66
    new-instance v1, Landroid/graphics/Paint;

    const/4 v2, 0x3

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->drawPaint:Landroid/graphics/Paint;

    .line 67
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->shaderPaint:Landroid/graphics/Paint;

    .line 68
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->dimPaint:Landroid/graphics/Paint;

    .line 69
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->dstRect:Landroid/graphics/Rect;

    .line 70
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->boundsRect:Landroid/graphics/RectF;

    .line 71
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->shaderMatrix:Landroid/graphics/Matrix;

    const-wide/16 v0, 0x0

    .line 77
    iput-wide v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->gifStartMs:J

    const-string v0, ""

    .line 82
    iput-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->videoRef:Ljava/lang/String;

    .line 87
    iput-boolean p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->videoPrepared:Z

    .line 88
    iput p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->videoWidth:I

    .line 89
    iput p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->videoHeight:I

    .line 93
    invoke-virtual {p0, p1}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->setWillNotDraw(Z)V

    return-void
.end method

.method static synthetic access$002(Lcom/gen5w/launcher/render/AnimatedMediaLayer;Landroid/view/Surface;)Landroid/view/Surface;
    .registers 2

    .line 42
    iput-object p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->videoSurface:Landroid/view/Surface;

    return-object p1
.end method

.method static synthetic access$100(Lcom/gen5w/launcher/render/AnimatedMediaLayer;)V
    .registers 1

    .line 42
    invoke-direct {p0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->startMediaPlayer()V

    return-void
.end method

.method static synthetic access$1002(Lcom/gen5w/launcher/render/AnimatedMediaLayer;Z)Z
    .registers 2

    .line 42
    iput-boolean p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->videoPrepared:Z

    return p1
.end method

.method static synthetic access$1102(Lcom/gen5w/launcher/render/AnimatedMediaLayer;I)I
    .registers 2

    .line 42
    iput p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->videoWidth:I

    return p1
.end method

.method static synthetic access$1202(Lcom/gen5w/launcher/render/AnimatedMediaLayer;I)I
    .registers 2

    .line 42
    iput p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->videoHeight:I

    return p1
.end method

.method static synthetic access$1300(Lcom/gen5w/launcher/render/AnimatedMediaLayer;)Landroid/view/TextureView;
    .registers 1

    .line 42
    iget-object p0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->textureView:Landroid/view/TextureView;

    return-object p0
.end method

.method static synthetic access$200(Lcom/gen5w/launcher/render/AnimatedMediaLayer;II)V
    .registers 3

    .line 42
    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->applyVideoCropTransform(II)V

    return-void
.end method

.method static synthetic access$300(Lcom/gen5w/launcher/render/AnimatedMediaLayer;)V
    .registers 1

    .line 42
    invoke-direct {p0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->releaseMediaPlayer()V

    return-void
.end method

.method static synthetic access$400(Lcom/gen5w/launcher/render/AnimatedMediaLayer;)I
    .registers 1

    .line 42
    iget p0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->frameFps:I

    return p0
.end method

.method static synthetic access$500(Lcom/gen5w/launcher/render/AnimatedMediaLayer;)Z
    .registers 1

    .line 42
    iget-boolean p0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->workerRunning:Z

    return p0
.end method

.method static synthetic access$600(Lcom/gen5w/launcher/render/AnimatedMediaLayer;)Ljava/util/List;
    .registers 1

    .line 42
    iget-object p0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->frameRefs:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$700(Lcom/gen5w/launcher/render/AnimatedMediaLayer;)Ljava/lang/Object;
    .registers 1

    .line 42
    iget-object p0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->bitmapLock:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$800(Lcom/gen5w/launcher/render/AnimatedMediaLayer;)Landroid/graphics/Bitmap;
    .registers 1

    .line 42
    iget-object p0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->frontBitmap:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic access$802(Lcom/gen5w/launcher/render/AnimatedMediaLayer;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .registers 2

    .line 42
    iput-object p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->frontBitmap:Landroid/graphics/Bitmap;

    return-object p1
.end method

.method static synthetic access$900(Lcom/gen5w/launcher/render/AnimatedMediaLayer;Ljava/lang/String;Landroid/graphics/Bitmap;[B)Landroid/graphics/Bitmap;
    .registers 4

    .line 42
    invoke-direct {p0, p1, p2, p3}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->decodeFrame(Ljava/lang/String;Landroid/graphics/Bitmap;[B)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method private applyVideoCropTransform(II)V
    .registers 7

    .line 464
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->textureView:Landroid/view/TextureView;

    if-eqz v0, :cond_41

    if-lez p1, :cond_41

    if-lez p2, :cond_41

    iget v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->videoWidth:I

    if-lez v0, :cond_41

    iget v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->videoHeight:I

    if-gtz v0, :cond_11

    goto :goto_41

    :cond_11
    int-to-float p1, p1

    .line 467
    iget v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->videoWidth:I

    int-to-float v0, v0

    div-float v0, p1, v0

    int-to-float p2, p2

    .line 468
    iget v1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->videoHeight:I

    int-to-float v1, v1

    div-float v1, p2, v1

    .line 469
    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 470
    iget v1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->videoWidth:I

    int-to-float v1, v1

    mul-float v1, v1, v0

    div-float/2addr v1, p1

    .line 471
    iget v2, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->videoHeight:I

    int-to-float v2, v2

    mul-float v2, v2, v0

    div-float/2addr v2, p2

    .line 472
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float p1, p1, v3

    mul-float p2, p2, v3

    .line 473
    invoke-virtual {v0, v1, v2, p1, p2}, Landroid/graphics/Matrix;->setScale(FFFF)V

    .line 474
    iget-object p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->textureView:Landroid/view/TextureView;

    invoke-virtual {p1, v0}, Landroid/view/TextureView;->setTransform(Landroid/graphics/Matrix;)V

    return-void

    :cond_41
    :goto_41
    return-void
.end method

.method private decodeFrame(Ljava/lang/String;Landroid/graphics/Bitmap;[B)Landroid/graphics/Bitmap;
    .registers 7

    .line 359
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->assets:Lcom/gen5w/launcher/render/AssetResolver;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    .line 363
    :cond_6
    :try_start_6
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->assets:Lcom/gen5w/launcher/render/AssetResolver;

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/render/AssetResolver;->readAssetBytes(Ljava/lang/String;)[B

    move-result-object p1

    if-eqz p1, :cond_42

    .line 364
    array-length v0, p1

    if-nez v0, :cond_12

    goto :goto_42

    .line 367
    :cond_12
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v2, 0x1

    .line 368
    iput-boolean v2, v0, Landroid/graphics/BitmapFactory$Options;->inMutable:Z

    .line 369
    iput v2, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 370
    iput-object p3, v0, Landroid/graphics/BitmapFactory$Options;->inTempStorage:[B

    .line 371
    iget-boolean p3, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->preferRgb565:Z

    if-eqz p3, :cond_25

    sget-object p3, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    goto :goto_27

    :cond_25
    sget-object p3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    :goto_27
    iput-object p3, v0, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    const/4 p3, 0x0

    if-eqz p2, :cond_3c

    .line 372
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_3c

    .line 373
    iput-object p2, v0, Landroid/graphics/BitmapFactory$Options;->inBitmap:Landroid/graphics/Bitmap;
    :try_end_34
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_34} :catch_43

    .line 375
    :try_start_34
    array-length p2, p1

    invoke-static {p1, p3, p2, v0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p2
    :try_end_39
    .catch Ljava/lang/IllegalArgumentException; {:try_start_34 .. :try_end_39} :catch_3a
    .catch Ljava/lang/Throwable; {:try_start_34 .. :try_end_39} :catch_43

    return-object p2

    .line 377
    :catch_3a
    :try_start_3a
    iput-object v1, v0, Landroid/graphics/BitmapFactory$Options;->inBitmap:Landroid/graphics/Bitmap;

    .line 380
    :cond_3c
    array-length p2, p1

    invoke-static {p1, p3, p2, v0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_41
    .catch Ljava/lang/Throwable; {:try_start_3a .. :try_end_41} :catch_43

    return-object p1

    :cond_42
    :goto_42
    return-object v1

    :catch_43
    return-object v1
.end method

.method private drawCenterCrop(Landroid/graphics/Canvas;IILandroid/graphics/Bitmap;Z)V
    .registers 13

    int-to-float p2, p2

    .line 529
    invoke-virtual {p4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float v0, p2, v0

    int-to-float p3, p3

    invoke-virtual {p4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float v1, p3, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 530
    invoke-virtual {p4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float v1, v1, v0

    .line 531
    invoke-virtual {p4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, v0

    sub-float v3, p2, v1

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float v3, v3, v4

    sub-float v5, p3, v2

    mul-float v5, v5, v4

    .line 534
    iget v6, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->cornerRadiusPx:F

    cmpl-float v4, v6, v4

    const/4 v6, 0x0

    if-lez v4, :cond_79

    if-nez p5, :cond_3d

    .line 535
    iget-object p5, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->shaderSourceBmp:Landroid/graphics/Bitmap;

    if-ne p5, p4, :cond_3d

    iget-object p5, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->cachedBmpShader:Landroid/graphics/BitmapShader;

    if-nez p5, :cond_4a

    .line 536
    :cond_3d
    iput-object p4, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->shaderSourceBmp:Landroid/graphics/Bitmap;

    .line 537
    new-instance p5, Landroid/graphics/BitmapShader;

    sget-object v1, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v2, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {p5, p4, v1, v2}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    iput-object p5, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->cachedBmpShader:Landroid/graphics/BitmapShader;

    .line 539
    :cond_4a
    iget-object p4, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->shaderMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p4, v0, v0}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 540
    iget-object p4, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->shaderMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p4, v3, v5}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 541
    iget-object p4, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->cachedBmpShader:Landroid/graphics/BitmapShader;

    iget-object p5, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->shaderMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p4, p5}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 542
    iget-object p4, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->shaderPaint:Landroid/graphics/Paint;

    iget-object p5, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->cachedBmpShader:Landroid/graphics/BitmapShader;

    invoke-virtual {p4, p5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 543
    iget-object p4, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->boundsRect:Landroid/graphics/RectF;

    const/4 p5, 0x0

    invoke-virtual {p4, p5, p5, p2, p3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 544
    iget-object p2, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->boundsRect:Landroid/graphics/RectF;

    iget p3, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->cornerRadiusPx:F

    iget p4, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->cornerRadiusPx:F

    iget-object p5, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->shaderPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 545
    iget-object p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->shaderPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_97

    .line 547
    :cond_79
    iget-object p2, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->dstRect:Landroid/graphics/Rect;

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result p3

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result p5

    add-float/2addr v3, v1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v0

    add-float/2addr v5, v2

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {p2, p3, p5, v0, v1}, Landroid/graphics/Rect;->set(IIII)V

    .line 548
    iget-object p2, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->dstRect:Landroid/graphics/Rect;

    iget-object p3, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->drawPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p4, v6, p2, p3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    :goto_97
    return-void
.end method

.method public static isGifAsset(Ljava/lang/String;)Z
    .registers 2

    if-eqz p0, :cond_16

    .line 248
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v0, ".gif"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_16

    const/4 p0, 0x1

    goto :goto_17

    :cond_16
    const/4 p0, 0x0

    :goto_17
    return p0
.end method

.method public static isVideoAsset(Ljava/lang/String;)Z
    .registers 3

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 253
    :cond_4
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v1, ".mp4"

    .line 254
    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_26

    const-string v1, ".m4v"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_26

    const-string v1, ".webm"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_27

    :cond_26
    const/4 v0, 0x1

    :cond_27
    return v0
.end method

.method private releaseMediaPlayer()V
    .registers 3

    const/4 v0, 0x0

    .line 448
    iput-boolean v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->videoPrepared:Z

    .line 449
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->mediaPlayer:Landroid/media/MediaPlayer;

    const/4 v1, 0x0

    .line 450
    iput-object v1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_16

    .line 453
    :try_start_a
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v1

    if-eqz v1, :cond_13

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V
    :try_end_13
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_13} :catch_13

    .line 457
    :catch_13
    :cond_13
    :try_start_13
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V
    :try_end_16
    .catch Ljava/lang/Throwable; {:try_start_13 .. :try_end_16} :catch_16

    :catch_16
    :cond_16
    return-void
.end method

.method private startFrameWorker()V
    .registers 5

    .line 313
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->workerRunning:Z

    if-nez v0, :cond_29

    iget-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->frameRefs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_29

    :cond_d
    const/4 v0, 0x1

    .line 316
    iput-boolean v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->workerRunning:Z

    .line 317
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/gen5w/launcher/render/AnimatedMediaLayer$2;

    invoke-direct {v2, p0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer$2;-><init>(Lcom/gen5w/launcher/render/AnimatedMediaLayer;)V

    const-string v3, "gen5w-anim-frames"

    invoke-direct {v1, v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->decodeThread:Ljava/lang/Thread;

    .line 354
    iget-object v1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->decodeThread:Ljava/lang/Thread;

    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 355
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->decodeThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void

    :cond_29
    :goto_29
    return-void
.end method

.method private startMediaPlayer()V
    .registers 9

    .line 387
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->mediaPlayer:Landroid/media/MediaPlayer;

    if-nez v0, :cond_81

    iget-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->videoSurface:Landroid/view/Surface;

    if-eqz v0, :cond_81

    iget-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->videoRef:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_81

    iget-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->assets:Lcom/gen5w/launcher/render/AssetResolver;

    if-nez v0, :cond_15

    goto :goto_81

    .line 391
    :cond_15
    :try_start_15
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    .line 392
    iget-object v1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->videoSurface:Landroid/view/Surface;

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setSurface(Landroid/view/Surface;)V

    const/4 v1, 0x0

    .line 393
    invoke-virtual {v0, v1, v1}, Landroid/media/MediaPlayer;->setVolume(FF)V

    const/4 v1, 0x1

    .line 394
    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setLooping(Z)V

    .line 395
    iget-object v1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->assets:Lcom/gen5w/launcher/render/AssetResolver;

    iget-object v2, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->videoRef:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/gen5w/launcher/render/AssetResolver;->resolveExternalFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_39

    .line 397
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    goto :goto_5a

    .line 399
    :cond_39
    iget-object v1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->assets:Lcom/gen5w/launcher/render/AssetResolver;

    iget-object v2, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->videoRef:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/gen5w/launcher/render/AssetResolver;->openAssetFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v7

    if-nez v7, :cond_47

    .line 401
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V
    :try_end_46
    .catch Ljava/lang/Throwable; {:try_start_15 .. :try_end_46} :catch_7d

    return-void

    .line 405
    :cond_47
    :try_start_47
    invoke-virtual {v7}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v2

    invoke-virtual {v7}, Landroid/content/res/AssetFileDescriptor;->getStartOffset()J

    move-result-wide v3

    invoke-virtual {v7}, Landroid/content/res/AssetFileDescriptor;->getLength()J

    move-result-wide v5

    move-object v1, v0

    invoke-virtual/range {v1 .. v6}, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;JJ)V
    :try_end_57
    .catchall {:try_start_47 .. :try_end_57} :catchall_78

    .line 407
    :try_start_57
    invoke-virtual {v7}, Landroid/content/res/AssetFileDescriptor;->close()V

    .line 410
    :goto_5a
    new-instance v1, Lcom/gen5w/launcher/render/AnimatedMediaLayer$3;

    invoke-direct {v1, p0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer$3;-><init>(Lcom/gen5w/launcher/render/AnimatedMediaLayer;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 422
    new-instance v1, Lcom/gen5w/launcher/render/AnimatedMediaLayer$4;

    invoke-direct {v1, p0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer$4;-><init>(Lcom/gen5w/launcher/render/AnimatedMediaLayer;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnVideoSizeChangedListener(Landroid/media/MediaPlayer$OnVideoSizeChangedListener;)V

    .line 432
    new-instance v1, Lcom/gen5w/launcher/render/AnimatedMediaLayer$5;

    invoke-direct {v1, p0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer$5;-><init>(Lcom/gen5w/launcher/render/AnimatedMediaLayer;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 440
    iput-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 441
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepareAsync()V

    goto :goto_80

    :catchall_78
    move-exception v0

    .line 407
    invoke-virtual {v7}, Landroid/content/res/AssetFileDescriptor;->close()V

    .line 408
    throw v0
    :try_end_7d
    .catch Ljava/lang/Throwable; {:try_start_57 .. :try_end_7d} :catch_7d

    .line 443
    :catch_7d
    invoke-direct {p0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->releaseMediaPlayer()V

    :goto_80
    return-void

    :cond_81
    :goto_81
    return-void
.end method

.method private stopPlayback()V
    .registers 2

    const/4 v0, 0x0

    .line 304
    iput-boolean v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->workerRunning:Z

    .line 305
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->decodeThread:Ljava/lang/Thread;

    if-eqz v0, :cond_f

    .line 306
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->decodeThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    const/4 v0, 0x0

    .line 307
    iput-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->decodeThread:Ljava/lang/Thread;

    .line 309
    :cond_f
    invoke-direct {p0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->releaseMediaPlayer()V

    return-void
.end method

.method private syncPlaybackState()V
    .registers 2

    .line 282
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->externalPaused:Z

    if-nez v0, :cond_1c

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->gatePaused:Z

    if-nez v0, :cond_1c

    .line 283
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->getWindowVisibility()I

    move-result v0

    if-nez v0, :cond_1c

    .line 284
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1c

    .line 285
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    if-eqz v0, :cond_1c

    const/4 v0, 0x1

    goto :goto_1d

    :cond_1c
    const/4 v0, 0x0

    .line 286
    :goto_1d
    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->syncPlaybackState(Z)V

    return-void
.end method

.method private syncPlaybackState(Z)V
    .registers 3

    if-eqz p1, :cond_37

    .line 290
    iget-boolean p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->externalPaused:Z

    if-nez p1, :cond_37

    iget-boolean p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->gatePaused:Z

    if-nez p1, :cond_37

    iget-object p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->kind:Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

    sget-object v0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;->NONE:Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

    if-ne p1, v0, :cond_11

    goto :goto_37

    .line 294
    :cond_11
    iget-object p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->kind:Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

    sget-object v0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;->FRAMES:Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

    if-ne p1, v0, :cond_1b

    .line 295
    invoke-direct {p0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->startFrameWorker()V

    goto :goto_36

    .line 296
    :cond_1b
    iget-object p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->kind:Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

    sget-object v0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;->GIF:Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

    if-ne p1, v0, :cond_25

    .line 297
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->postInvalidateOnAnimation()V

    goto :goto_36

    .line 298
    :cond_25
    iget-object p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->kind:Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

    sget-object v0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;->VIDEO:Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

    if-ne p1, v0, :cond_36

    iget-object p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->videoSurface:Landroid/view/Surface;

    if-eqz p1, :cond_36

    iget-object p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->mediaPlayer:Landroid/media/MediaPlayer;

    if-nez p1, :cond_36

    .line 299
    invoke-direct {p0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->startMediaPlayer()V

    :cond_36
    :goto_36
    return-void

    .line 291
    :cond_37
    :goto_37
    invoke-direct {p0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->stopPlayback()V

    return-void
.end method


# virtual methods
.method public clear()V
    .registers 3

    .line 121
    invoke-direct {p0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->stopPlayback()V

    .line 122
    sget-object v0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;->NONE:Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

    iput-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->kind:Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

    .line 123
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->frameRefs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    .line 124
    iput-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->gifMovie:Landroid/graphics/Movie;

    .line 125
    iput-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->gifSoftCanvas:Landroid/graphics/Canvas;

    .line 126
    iput-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->gifSoftBitmap:Landroid/graphics/Bitmap;

    const-string v1, ""

    .line 127
    iput-object v1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->videoRef:Ljava/lang/String;

    .line 128
    iput-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->posterFallback:Landroid/graphics/Bitmap;

    .line 129
    iput-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->shaderSourceBmp:Landroid/graphics/Bitmap;

    .line 130
    iput-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->cachedBmpShader:Landroid/graphics/BitmapShader;

    .line 131
    iget-object v1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->shaderPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 132
    iget-object v1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->bitmapLock:Ljava/lang/Object;

    monitor-enter v1

    .line 133
    :try_start_25
    iput-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->frontBitmap:Landroid/graphics/Bitmap;

    .line 134
    monitor-exit v1
    :try_end_28
    .catchall {:try_start_25 .. :try_end_28} :catchall_2f

    .line 135
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->removeAllViews()V

    .line 136
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->invalidate()V

    return-void

    :catchall_2f
    move-exception v0

    .line 134
    :try_start_30
    monitor-exit v1
    :try_end_31
    .catchall {:try_start_30 .. :try_end_31} :catchall_2f

    throw v0
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .registers 13

    .line 479
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->getWidth()I

    move-result v6

    .line 480
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->getHeight()I

    move-result v7

    if-lez v6, :cond_fc

    if-gtz v7, :cond_e

    goto/16 :goto_fc

    .line 485
    :cond_e
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->kind:Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

    sget-object v1, Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;->FRAMES:Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

    const/4 v8, 0x0

    if-ne v0, v1, :cond_30

    .line 487
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->bitmapLock:Ljava/lang/Object;

    monitor-enter v0

    .line 488
    :try_start_18
    iget-object v4, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->frontBitmap:Landroid/graphics/Bitmap;

    .line 489
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_18 .. :try_end_1b} :catchall_2d

    if-eqz v4, :cond_d2

    .line 490
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_d2

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, v6

    move v3, v7

    .line 491
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->drawCenterCrop(Landroid/graphics/Canvas;IILandroid/graphics/Bitmap;Z)V

    goto/16 :goto_d2

    :catchall_2d
    move-exception p1

    .line 489
    :try_start_2e
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_2e .. :try_end_2f} :catchall_2d

    throw p1

    .line 493
    :cond_30
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->kind:Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

    sget-object v1, Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;->GIF:Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

    if-ne v0, v1, :cond_ba

    iget-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->gifMovie:Landroid/graphics/Movie;

    if-eqz v0, :cond_ba

    .line 494
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->gifMovie:Landroid/graphics/Movie;

    invoke-virtual {v0}, Landroid/graphics/Movie;->width()I

    move-result v0

    .line 495
    iget-object v1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->gifMovie:Landroid/graphics/Movie;

    invoke-virtual {v1}, Landroid/graphics/Movie;->height()I

    move-result v1

    if-lez v0, :cond_d2

    if-lez v1, :cond_d2

    .line 497
    iget-object v2, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->gifSoftBitmap:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_5e

    iget-object v2, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->gifSoftBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    if-ne v2, v0, :cond_5e

    iget-object v2, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->gifSoftBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    if-eq v2, v1, :cond_6f

    .line 498
    :cond_5e
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->gifSoftBitmap:Landroid/graphics/Bitmap;

    .line 499
    new-instance v0, Landroid/graphics/Canvas;

    iget-object v1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->gifSoftBitmap:Landroid/graphics/Bitmap;

    invoke-direct {v0, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->gifSoftCanvas:Landroid/graphics/Canvas;

    .line 501
    :cond_6f
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->gifMovie:Landroid/graphics/Movie;

    invoke-virtual {v0}, Landroid/graphics/Movie;->duration()I

    move-result v0

    if-gtz v0, :cond_79

    const/16 v0, 0x3e8

    .line 503
    :cond_79
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->gifStartMs:J

    sub-long v9, v1, v3

    int-to-long v0, v0

    rem-long/2addr v9, v0

    long-to-int v0, v9

    .line 504
    iget-object v1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->gifMovie:Landroid/graphics/Movie;

    invoke-virtual {v1, v0}, Landroid/graphics/Movie;->setTime(I)Z

    .line 505
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->gifSoftCanvas:Landroid/graphics/Canvas;

    const/4 v1, 0x0

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    .line 506
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->gifMovie:Landroid/graphics/Movie;

    iget-object v1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->gifSoftCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v0, v1, v8, v8}, Landroid/graphics/Movie;->draw(Landroid/graphics/Canvas;FF)V

    .line 507
    iget-object v4, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->gifSoftBitmap:Landroid/graphics/Bitmap;

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p1

    move v2, v6

    move v3, v7

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->drawCenterCrop(Landroid/graphics/Canvas;IILandroid/graphics/Bitmap;Z)V

    .line 508
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->externalPaused:Z

    if-nez v0, :cond_d2

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->gatePaused:Z

    if-nez v0, :cond_d2

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->getWindowVisibility()I

    move-result v0

    if-nez v0, :cond_d2

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->getVisibility()I

    move-result v0

    if-nez v0, :cond_d2

    .line 509
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->postInvalidateOnAnimation()V

    goto :goto_d2

    .line 512
    :cond_ba
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->kind:Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

    sget-object v1, Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;->VIDEO:Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

    if-ne v0, v1, :cond_d2

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->videoPrepared:Z

    if-nez v0, :cond_d2

    iget-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->posterFallback:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_d2

    .line 513
    iget-object v4, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->posterFallback:Landroid/graphics/Bitmap;

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, v6

    move v3, v7

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->drawCenterCrop(Landroid/graphics/Canvas;IILandroid/graphics/Bitmap;Z)V

    .line 516
    :cond_d2
    :goto_d2
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchDraw(Landroid/graphics/Canvas;)V

    .line 518
    iget v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->dimAlpha:I

    if-lez v0, :cond_fb

    .line 519
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->boundsRect:Landroid/graphics/RectF;

    int-to-float v1, v6

    int-to-float v2, v7

    invoke-virtual {v0, v8, v8, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 520
    iget v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->cornerRadiusPx:F

    const/high16 v1, 0x3f000000    # 0.5f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_f4

    .line 521
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->boundsRect:Landroid/graphics/RectF;

    iget v1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->cornerRadiusPx:F

    iget v2, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->cornerRadiusPx:F

    iget-object v3, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->dimPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto :goto_fb

    .line 523
    :cond_f4
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->boundsRect:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->dimPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :cond_fb
    :goto_fb
    return-void

    .line 482
    :cond_fc
    :goto_fc
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method protected onAttachedToWindow()V
    .registers 1

    .line 271
    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    .line 272
    invoke-direct {p0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->syncPlaybackState()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 1

    .line 277
    invoke-direct {p0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->stopPlayback()V

    .line 278
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    return-void
.end method

.method protected onVisibilityChanged(Landroid/view/View;I)V
    .registers 3

    .line 259
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onVisibilityChanged(Landroid/view/View;I)V

    .line 260
    invoke-direct {p0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->syncPlaybackState()V

    return-void
.end method

.method protected onWindowVisibilityChanged(I)V
    .registers 2

    .line 265
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onWindowVisibilityChanged(I)V

    if-nez p1, :cond_13

    .line 266
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->getWindowToken()Landroid/os/IBinder;

    move-result-object p1

    if-eqz p1, :cond_13

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->getVisibility()I

    move-result p1

    if-nez p1, :cond_13

    const/4 p1, 0x1

    goto :goto_14

    :cond_13
    const/4 p1, 0x0

    :goto_14
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->syncPlaybackState(Z)V

    return-void
.end method

.method public setCornerRadiusPx(F)V
    .registers 4

    const/4 v0, 0x0

    .line 97
    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 98
    iget v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->cornerRadiusPx:F

    sub-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3dcccccd    # 0.1f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_18

    .line 99
    iput p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->cornerRadiusPx:F

    .line 100
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->invalidate()V

    :cond_18
    return-void
.end method

.method public setExternalPaused(Z)V
    .registers 3

    .line 105
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->externalPaused:Z

    if-ne v0, p1, :cond_5

    return-void

    .line 108
    :cond_5
    iput-boolean p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->externalPaused:Z

    .line 109
    invoke-direct {p0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->syncPlaybackState()V

    return-void
.end method

.method public setFrames(Lcom/gen5w/launcher/render/AssetResolver;Ljava/lang/String;IZI)V
    .registers 13

    .line 140
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->clear()V

    if-eqz p1, :cond_ff

    if-eqz p2, :cond_ff

    .line 141
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_13

    goto/16 :goto_ff

    .line 144
    :cond_13
    iput-object p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->assets:Lcom/gen5w/launcher/render/AssetResolver;

    .line 145
    iput-boolean p4, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->preferRgb565:Z

    const/16 p4, 0xf0

    .line 146
    invoke-static {p4, p5}, Ljava/lang/Math;->min(II)I

    move-result p4

    const/4 p5, 0x0

    invoke-static {p5, p4}, Ljava/lang/Math;->max(II)I

    move-result p4

    iput p4, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->dimAlpha:I

    .line 147
    iget-object p4, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->dimPaint:Landroid/graphics/Paint;

    iget v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->dimAlpha:I

    shl-int/lit8 v0, v0, 0x18

    const v1, 0x60b12

    or-int/2addr v0, v1

    invoke-virtual {p4, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 149
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    const-string p4, "^/+|/+$"

    const-string v0, ""

    invoke-virtual {p2, p4, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-lez p3, :cond_40

    goto :goto_42

    :cond_40
    const/16 p3, 0x10

    :goto_42
    const/16 p4, 0x1e

    const/4 v0, 0x1

    :try_start_45
    const-string v1, ".json"

    .line 153
    invoke-virtual {p2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4f

    move-object v1, p2

    goto :goto_60

    :cond_4f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/frames.json"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_60
    const-string v2, ".json"

    .line 154
    invoke-virtual {p2, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_77

    const/16 v2, 0x2f

    invoke-virtual {p2, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    invoke-static {p5, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-virtual {p2, p5, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    goto :goto_78

    :cond_77
    move-object v2, p2

    .line 155
    :goto_78
    invoke-virtual {p1, v1}, Lcom/gen5w/launcher/render/AssetResolver;->readTextAsset(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_d3

    .line 157
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v1, "fps"

    .line 158
    invoke-virtual {v3, v1, p3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {p4, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v1
    :try_end_91
    .catch Ljava/lang/Throwable; {:try_start_45 .. :try_end_91} :catch_d3

    :try_start_91
    const-string p3, "frames"

    .line 159
    invoke-virtual {v3, p3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p3

    if-eqz p3, :cond_d2

    .line 161
    :goto_99
    invoke-virtual {p3}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge p5, v3, :cond_d2

    const-string v3, ""

    .line 162
    invoke-virtual {p3, p5, v3}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 163
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_cf

    .line 164
    iget-object v4, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->frameRefs:Ljava/util/List;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_b8

    goto :goto_cc

    :cond_b8
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_cc
    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_cf
    .catch Ljava/lang/Throwable; {:try_start_91 .. :try_end_cf} :catch_d2

    :cond_cf
    add-int/lit8 p5, p5, 0x1

    goto :goto_99

    :catch_d2
    :cond_d2
    move p3, v1

    .line 172
    :catch_d3
    :cond_d3
    iget-object p5, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->frameRefs:Ljava/util/List;

    invoke-interface {p5}, Ljava/util/List;->isEmpty()Z

    move-result p5

    if-eqz p5, :cond_e4

    .line 173
    iget-object p5, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->frameRefs:Ljava/util/List;

    invoke-virtual {p1, p2}, Lcom/gen5w/launcher/render/AssetResolver;->listImageFrames(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p5, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 175
    :cond_e4
    iget-object p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->frameRefs:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_ed

    return-void

    .line 178
    :cond_ed
    invoke-static {p4, p3}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->frameFps:I

    .line 179
    sget-object p1, Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;->FRAMES:Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

    iput-object p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->kind:Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

    .line 180
    invoke-direct {p0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->syncPlaybackState()V

    return-void

    :cond_ff
    :goto_ff
    return-void
.end method

.method public setGatePaused(Z)V
    .registers 3

    .line 113
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->gatePaused:Z

    if-ne v0, p1, :cond_5

    return-void

    .line 116
    :cond_5
    iput-boolean p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->gatePaused:Z

    .line 117
    invoke-direct {p0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->syncPlaybackState()V

    return-void
.end method

.method public setGif(Lcom/gen5w/launcher/render/AssetResolver;Ljava/lang/String;I)V
    .registers 7

    .line 184
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->clear()V

    if-eqz p1, :cond_6e

    if-eqz p2, :cond_6e

    .line 185
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_12

    goto :goto_6e

    .line 188
    :cond_12
    iput-object p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->assets:Lcom/gen5w/launcher/render/AssetResolver;

    const/16 v0, 0xf0

    .line 189
    invoke-static {v0, p3}, Ljava/lang/Math;->min(II)I

    move-result p3

    const/4 v0, 0x0

    invoke-static {v0, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    iput p3, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->dimAlpha:I

    .line 190
    iget-object p3, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->dimPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->dimAlpha:I

    shl-int/lit8 v1, v1, 0x18

    const v2, 0x60b12

    or-int/2addr v1, v2

    invoke-virtual {p3, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 192
    :try_start_2e
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/gen5w/launcher/render/AssetResolver;->readAssetBytes(Ljava/lang/String;)[B

    move-result-object p1

    if-eqz p1, :cond_6d

    .line 193
    array-length p2, p1

    if-lez p2, :cond_6d

    .line 194
    array-length p2, p1

    invoke-static {p1, v0, p2}, Landroid/graphics/Movie;->decodeByteArray([BII)Landroid/graphics/Movie;

    move-result-object p1

    if-eqz p1, :cond_6d

    .line 195
    invoke-virtual {p1}, Landroid/graphics/Movie;->width()I

    move-result p2

    if-lez p2, :cond_6d

    invoke-virtual {p1}, Landroid/graphics/Movie;->height()I

    move-result p2

    if-lez p2, :cond_6d

    .line 196
    invoke-virtual {p1}, Landroid/graphics/Movie;->width()I

    move-result p2

    const/16 p3, 0x780

    if-gt p2, p3, :cond_6d

    invoke-virtual {p1}, Landroid/graphics/Movie;->height()I

    move-result p2

    const/16 p3, 0x438

    if-gt p2, p3, :cond_6d

    .line 197
    iput-object p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->gifMovie:Landroid/graphics/Movie;

    .line 198
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->gifStartMs:J

    .line 199
    sget-object p1, Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;->GIF:Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

    iput-object p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->kind:Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

    .line 200
    invoke-direct {p0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->syncPlaybackState()V
    :try_end_6d
    .catch Ljava/lang/Throwable; {:try_start_2e .. :try_end_6d} :catch_6d

    :catch_6d
    :cond_6d
    return-void

    :cond_6e
    :goto_6e
    return-void
.end method

.method public setVideo(Lcom/gen5w/launcher/render/AssetResolver;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 6

    .line 208
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->clear()V

    if-eqz p1, :cond_6e

    if-eqz p2, :cond_6e

    .line 209
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_12

    goto :goto_6e

    .line 212
    :cond_12
    iput-object p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->assets:Lcom/gen5w/launcher/render/AssetResolver;

    .line 213
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->videoRef:Ljava/lang/String;

    if-eqz p3, :cond_27

    .line 214
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_27

    invoke-virtual {p1, p3}, Lcom/gen5w/launcher/render/AssetResolver;->loadBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    goto :goto_28

    :cond_27
    const/4 p1, 0x0

    :goto_28
    iput-object p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->posterFallback:Landroid/graphics/Bitmap;

    const/4 p1, 0x0

    const/16 p2, 0xf0

    .line 215
    invoke-static {p2, p4}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->dimAlpha:I

    .line 216
    iget-object p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->dimPaint:Landroid/graphics/Paint;

    iget p2, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->dimAlpha:I

    shl-int/lit8 p2, p2, 0x18

    const p3, 0x60b12

    or-int/2addr p2, p3

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 217
    sget-object p1, Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;->VIDEO:Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

    iput-object p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->kind:Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

    .line 219
    new-instance p1, Landroid/view/TextureView;

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/view/TextureView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->textureView:Landroid/view/TextureView;

    .line 220
    iget-object p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->textureView:Landroid/view/TextureView;

    new-instance p2, Lcom/gen5w/launcher/render/AnimatedMediaLayer$1;

    invoke-direct {p2, p0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer$1;-><init>(Lcom/gen5w/launcher/render/AnimatedMediaLayer;)V

    invoke-virtual {p1, p2}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 243
    iget-object p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->textureView:Landroid/view/TextureView;

    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 p3, 0x11

    const/4 p4, -0x1

    invoke-direct {p2, p4, p4, p3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p0, p1, p2}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 244
    invoke-direct {p0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->syncPlaybackState()V

    return-void

    :cond_6e
    :goto_6e
    return-void
.end method

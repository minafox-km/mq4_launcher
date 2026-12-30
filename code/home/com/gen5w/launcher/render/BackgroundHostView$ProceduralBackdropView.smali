.class final Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;
.super Landroid/view/View;
.source "BackgroundHostView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/BackgroundHostView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ProceduralBackdropView"
.end annotation


# instance fields
.field private animator:Landroid/animation/ValueAnimator;

.field private baseShader:Landroid/graphics/Shader;

.field private bitmap:Landroid/graphics/Bitmap;

.field private cachedH:I

.field private cachedW:I

.field private final dstRect:Landroid/graphics/Rect;

.field private externalPaused:Z

.field private final linePaint:Landroid/graphics/Paint;

.field private orb1Shader:Landroid/graphics/RadialGradient;

.field private orb2Shader:Landroid/graphics/RadialGradient;

.field private orb3Shader:Landroid/graphics/RadialGradient;

.field private final paint:Landroid/graphics/Paint;

.field private phase:F

.field private final shaderMatrix:Landroid/graphics/Matrix;

.field private spec:Lcom/gen5w/launcher/model/BackgroundSpec;

.field private sweepShader:Landroid/graphics/LinearGradient;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 101
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 83
    new-instance p1, Lcom/gen5w/launcher/model/BackgroundSpec;

    invoke-direct {p1}, Lcom/gen5w/launcher/model/BackgroundSpec;-><init>()V

    iput-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->spec:Lcom/gen5w/launcher/model/BackgroundSpec;

    const/4 p1, 0x0

    .line 85
    iput-boolean p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->externalPaused:Z

    .line 86
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->paint:Landroid/graphics/Paint;

    .line 87
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->linePaint:Landroid/graphics/Paint;

    .line 88
    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    iput-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->shaderMatrix:Landroid/graphics/Matrix;

    .line 89
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->dstRect:Landroid/graphics/Rect;

    const/4 p1, 0x0

    .line 90
    iput p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->phase:F

    const/4 p1, -0x1

    .line 92
    iput p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->cachedW:I

    .line 93
    iput p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->cachedH:I

    .line 102
    iget-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->linePaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 103
    iget-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->linePaint:Landroid/graphics/Paint;

    const/high16 v0, 0x3fc00000    # 1.5f

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 104
    iget-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->spec:Lcom/gen5w/launcher/model/BackgroundSpec;

    invoke-direct {p0, p1}, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->rebuildAnimatedShaders(Lcom/gen5w/launcher/model/BackgroundSpec;)V

    return-void
.end method

.method static synthetic access$002(Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;F)F
    .registers 2

    .line 82
    iput p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->phase:F

    return p1
.end method

.method private drawAuroraOrbs(Landroid/graphics/Canvas;IIZ)V
    .registers 15

    int-to-float v6, p2

    .line 249
    iget v0, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->phase:F

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float v0, v0

    const v1, 0x3e0f5c29    # 0.14f

    mul-float v0, v0, v1

    const v2, 0x3e8f5c29    # 0.28f

    add-float/2addr v0, v2

    mul-float v0, v0, v6

    int-to-float v7, p3

    .line 250
    iget v2, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->phase:F

    float-to-double v2, v2

    const-wide v4, 0x3fe6666666666666L    # 0.7

    mul-double v2, v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    double-to-float v2, v2

    const v3, 0x3df5c28f    # 0.12f

    mul-float v2, v2, v3

    const v4, 0x3eb33333    # 0.35f

    add-float/2addr v2, v4

    mul-float v2, v2, v7

    .line 251
    invoke-static {p2, p3}, Ljava/lang/Math;->max(II)I

    move-result v4

    int-to-float v4, v4

    const v5, 0x3f0ccccd    # 0.55f

    mul-float v4, v4, v5

    .line 252
    iget-object v5, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->orb1Shader:Landroid/graphics/RadialGradient;

    if-eqz v5, :cond_5a

    .line 253
    iget-object v5, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->shaderMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v5, v4, v4}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 254
    iget-object v5, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->shaderMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v5, v0, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 255
    iget-object v5, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->orb1Shader:Landroid/graphics/RadialGradient;

    iget-object v8, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->shaderMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v5, v8}, Landroid/graphics/RadialGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 256
    iget-object v5, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->paint:Landroid/graphics/Paint;

    iget-object v8, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->orb1Shader:Landroid/graphics/RadialGradient;

    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 257
    iget-object v5, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_5a
    const/high16 v0, 0x3f400000    # 0.75f

    .line 260
    iget v2, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->phase:F

    float-to-double v4, v2

    const-wide v8, 0x3ff3333333333333L    # 1.2

    add-double/2addr v4, v8

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float v2, v4

    mul-float v2, v2, v3

    add-float/2addr v2, v0

    mul-float v2, v2, v6

    const v0, 0x3f2e147b    # 0.68f

    .line 261
    iget v3, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->phase:F

    float-to-double v3, v3

    const-wide v8, 0x3fe999999999999aL    # 0.8

    mul-double v3, v3, v8

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float v3, v3

    mul-float v3, v3, v1

    add-float/2addr v3, v0

    mul-float v3, v3, v7

    .line 262
    invoke-static {p2, p3}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v0, v0

    const v1, 0x3ef5c28f    # 0.48f

    mul-float v0, v0, v1

    .line 263
    iget-object v1, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->orb2Shader:Landroid/graphics/RadialGradient;

    if-eqz v1, :cond_b1

    .line 264
    iget-object v1, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->shaderMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v1, v0, v0}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 265
    iget-object v1, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->shaderMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 266
    iget-object v1, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->orb2Shader:Landroid/graphics/RadialGradient;

    iget-object v4, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->shaderMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v1, v4}, Landroid/graphics/RadialGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 267
    iget-object v1, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->paint:Landroid/graphics/Paint;

    iget-object v4, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->orb2Shader:Landroid/graphics/RadialGradient;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 268
    iget-object v1, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_b1
    if-eqz p4, :cond_153

    const/high16 p4, 0x3f000000    # 0.5f

    .line 272
    iget v0, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->phase:F

    float-to-double v0, v0

    const-wide v2, 0x3ff4cccccccccccdL    # 1.3

    mul-double v0, v0, v2

    const-wide v2, 0x4000cccccccccccdL    # 2.1

    add-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float v0, v0

    const v1, 0x3e6147ae    # 0.22f

    mul-float v0, v0, v1

    add-float/2addr v0, p4

    mul-float v0, v0, v6

    .line 273
    iget p4, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->phase:F

    float-to-double v2, p4

    const-wide v4, 0x3ff199999999999aL    # 1.1

    mul-double v2, v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    double-to-float p4, v2

    mul-float p4, p4, v1

    const/high16 v8, 0x3e800000    # 0.25f

    add-float/2addr p4, v8

    mul-float p4, p4, v7

    .line 274
    invoke-static {p2, p3}, Ljava/lang/Math;->max(II)I

    move-result p2

    int-to-float p2, p2

    const p3, 0x3ed70a3d    # 0.42f

    mul-float p2, p2, p3

    .line 275
    iget-object p3, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->orb3Shader:Landroid/graphics/RadialGradient;

    if-eqz p3, :cond_113

    .line 276
    iget-object p3, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->shaderMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p3, p2, p2}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 277
    iget-object p3, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->shaderMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p3, v0, p4}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 278
    iget-object p3, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->orb3Shader:Landroid/graphics/RadialGradient;

    iget-object v1, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->shaderMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p3, v1}, Landroid/graphics/RadialGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 279
    iget-object p3, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->paint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->orb3Shader:Landroid/graphics/RadialGradient;

    invoke-virtual {p3, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 280
    iget-object p3, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, p4, p2, p3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 283
    :cond_113
    iget-object p2, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->linePaint:Landroid/graphics/Paint;

    iget-object p3, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->spec:Lcom/gen5w/launcher/model/BackgroundSpec;

    iget p3, p3, Lcom/gen5w/launcher/model/BackgroundSpec;->accentColor:I

    const/16 p4, 0x24

    invoke-static {p3, p4}, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->withAlpha(II)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColor(I)V

    const/4 p2, 0x0

    :goto_123
    const/4 p3, 0x4

    if-ge p2, p3, :cond_153

    int-to-float p3, p2

    const p4, 0x3e23d70a    # 0.16f

    mul-float p3, p3, p4

    add-float/2addr p3, v8

    mul-float p3, p3, v7

    .line 286
    iget p4, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->phase:F

    float-to-double v0, p4

    int-to-double v2, p2

    const-wide v4, 0x3feccccccccccccdL    # 0.9

    mul-double v2, v2, v4

    add-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float p4, v0

    const/high16 v0, 0x42080000    # 34.0f

    mul-float p4, p4, v0

    const/4 v1, 0x0

    add-float v2, p3, p4

    sub-float v4, p3, p4

    .line 287
    iget-object v5, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->linePaint:Landroid/graphics/Paint;

    move-object v0, p1

    move v3, v6

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_123

    .line 290
    :cond_153
    iget-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->paint:Landroid/graphics/Paint;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-void
.end method

.method private drawCenterCropBitmap(Landroid/graphics/Canvas;IILandroid/graphics/Bitmap;)V
    .registers 8

    int-to-float v0, p2

    .line 319
    invoke-virtual {p4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    int-to-float v1, p3

    invoke-virtual {p4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 320
    invoke-virtual {p4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float v1, v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 321
    invoke-virtual {p4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v0

    sub-int/2addr p2, v1

    .line 322
    div-int/lit8 p2, p2, 0x2

    sub-int/2addr p3, v0

    .line 323
    div-int/lit8 p3, p3, 0x2

    .line 324
    iget-object v2, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->dstRect:Landroid/graphics/Rect;

    add-int/2addr v1, p2

    add-int/2addr v0, p3

    invoke-virtual {v2, p2, p3, v1, v0}, Landroid/graphics/Rect;->set(IIII)V

    .line 325
    iget-object p2, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->dstRect:Landroid/graphics/Rect;

    iget-object p3, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->paint:Landroid/graphics/Paint;

    const/4 v0, 0x0

    invoke-virtual {p1, p4, v0, p2, p3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    return-void
.end method

.method private drawGridSweep(Landroid/graphics/Canvas;II)V
    .registers 16

    .line 295
    iget v0, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->phase:F

    float-to-double v0, v0

    const-wide v2, 0x401921fb54442d18L    # 6.283185307179586

    div-double/2addr v0, v2

    const/16 v4, 0x50

    int-to-double v5, v4

    mul-double v0, v0, v5

    double-to-float v0, v0

    .line 296
    iget-object v1, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->linePaint:Landroid/graphics/Paint;

    iget-object v5, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->spec:Lcom/gen5w/launcher/model/BackgroundSpec;

    iget v5, v5, Lcom/gen5w/launcher/model/BackgroundSpec;->accentColor:I

    const/16 v6, 0x2a

    invoke-static {v5, v6}, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->withAlpha(II)I

    move-result v5

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setColor(I)V

    const/16 v1, -0x50

    int-to-float v1, v1

    :goto_21
    add-float/2addr v1, v0

    int-to-float v0, p2

    cmpg-float v5, v1, v0

    if-gez v5, :cond_33

    const/4 v7, 0x0

    int-to-float v9, p3

    .line 298
    iget-object v10, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->linePaint:Landroid/graphics/Paint;

    move-object v5, p1

    move v6, v1

    move v8, v1

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    int-to-float v0, v4

    goto :goto_21

    :cond_33
    const/4 v1, 0x0

    const/4 v11, 0x0

    :goto_35
    int-to-float v9, p3

    cmpg-float v5, v11, v9

    if-gez v5, :cond_47

    const/4 v6, 0x0

    .line 301
    iget-object v10, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->linePaint:Landroid/graphics/Paint;

    move-object v5, p1

    move v7, v11

    move v8, v0

    move v9, v11

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    int-to-float v5, v4

    add-float/2addr v11, v5

    goto :goto_35

    .line 303
    :cond_47
    iget p3, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->phase:F

    float-to-double v4, p3

    div-double/2addr v4, v2

    int-to-double p2, p2

    mul-double v4, v4, p2

    double-to-float p2, v4

    .line 304
    iget-object p3, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->sweepShader:Landroid/graphics/LinearGradient;

    if-eqz p3, :cond_7e

    .line 305
    iget-object p3, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->shaderMatrix:Landroid/graphics/Matrix;

    const/high16 v2, 0x43340000    # 180.0f

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {p3, v2, v3}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 306
    iget-object p3, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->shaderMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p3, p2, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 307
    iget-object p2, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->sweepShader:Landroid/graphics/LinearGradient;

    iget-object p3, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->shaderMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p2, p3}, Landroid/graphics/LinearGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 308
    iget-object p2, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->paint:Landroid/graphics/Paint;

    iget-object p3, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->sweepShader:Landroid/graphics/LinearGradient;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 309
    iget-object v10, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->paint:Landroid/graphics/Paint;

    move-object v5, p1

    move v8, v0

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 310
    iget-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->paint:Landroid/graphics/Paint;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    :cond_7e
    return-void
.end method

.method private rebuildAnimatedShaders(Lcom/gen5w/launcher/model/BackgroundSpec;)V
    .registers 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-eqz v1, :cond_9

    .line 118
    iget v2, v1, Lcom/gen5w/launcher/model/BackgroundSpec;->accentColor:I

    goto :goto_c

    :cond_9
    const v2, -0xc74208

    :goto_c
    if-eqz v1, :cond_11

    .line 119
    iget v1, v1, Lcom/gen5w/launcher/model/BackgroundSpec;->secondaryAccentColor:I

    goto :goto_14

    :cond_11
    const v1, -0x7e7308

    .line 120
    :goto_14
    new-instance v10, Landroid/graphics/RadialGradient;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    const/16 v3, 0x76

    .line 122
    invoke-static {v2, v3}, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->withAlpha(II)I

    move-result v7

    const/4 v11, 0x0

    .line 123
    invoke-static {v2, v11}, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->withAlpha(II)I

    move-result v8

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v3, v10

    invoke-direct/range {v3 .. v9}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    iput-object v10, v0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->orb1Shader:Landroid/graphics/RadialGradient;

    .line 125
    new-instance v3, Landroid/graphics/RadialGradient;

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/high16 v15, 0x3f800000    # 1.0f

    const/16 v4, 0x69

    .line 127
    invoke-static {v1, v4}, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->withAlpha(II)I

    move-result v16

    .line 128
    invoke-static {v1, v11}, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->withAlpha(II)I

    move-result v17

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v12, v3

    invoke-direct/range {v12 .. v18}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    iput-object v3, v0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->orb2Shader:Landroid/graphics/RadialGradient;

    .line 130
    new-instance v1, Landroid/graphics/RadialGradient;

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    const/16 v3, 0x55

    .line 132
    invoke-static {v2, v3}, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->withAlpha(II)I

    move-result v8

    .line 133
    invoke-static {v2, v11}, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->withAlpha(II)I

    move-result v9

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v4, v1

    invoke-direct/range {v4 .. v10}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    iput-object v1, v0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->orb3Shader:Landroid/graphics/RadialGradient;

    .line 135
    new-instance v1, Landroid/graphics/LinearGradient;

    const/high16 v13, -0x40800000    # -1.0f

    const/16 v16, 0x0

    const/4 v3, 0x3

    new-array v3, v3, [I

    aput v11, v3, v11

    const/4 v4, 0x1

    const/16 v5, 0x48

    .line 137
    invoke-static {v2, v5}, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->withAlpha(II)I

    move-result v2

    aput v2, v3, v4

    const/4 v2, 0x2

    aput v11, v3, v2

    const/16 v18, 0x0

    sget-object v19, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v12, v1

    move-object/from16 v17, v3

    invoke-direct/range {v12 .. v19}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v1, v0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->sweepShader:Landroid/graphics/LinearGradient;

    return-void
.end method

.method private stopAnimator()V
    .registers 2

    .line 201
    iget-object v0, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->animator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_c

    .line 202
    iget-object v0, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    const/4 v0, 0x0

    .line 203
    iput-object v0, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->animator:Landroid/animation/ValueAnimator;

    :cond_c
    return-void
.end method

.method private updateAnimatorState()V
    .registers 2

    .line 168
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->externalPaused:Z

    if-nez v0, :cond_18

    .line 169
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->getWindowVisibility()I

    move-result v0

    if-nez v0, :cond_18

    .line 170
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_18

    .line 171
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    if-eqz v0, :cond_18

    const/4 v0, 0x1

    goto :goto_19

    :cond_18
    const/4 v0, 0x0

    .line 168
    :goto_19
    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->updateAnimatorState(Z)V

    return-void
.end method

.method private updateAnimatorState(Z)V
    .registers 5

    const-string v0, "animated_aurora"

    .line 175
    iget-object v1, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->spec:Lcom/gen5w/launcher/model/BackgroundSpec;

    iget-object v1, v1, Lcom/gen5w/launcher/model/BackgroundSpec;->type:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_27

    const-string v0, "animated_grid"

    iget-object v1, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->spec:Lcom/gen5w/launcher/model/BackgroundSpec;

    iget-object v1, v1, Lcom/gen5w/launcher/model/BackgroundSpec;->type:Ljava/lang/String;

    .line 176
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_27

    const-string v0, "animated_mesh"

    iget-object v1, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->spec:Lcom/gen5w/launcher/model/BackgroundSpec;

    iget-object v1, v1, Lcom/gen5w/launcher/model/BackgroundSpec;->type:Ljava/lang/String;

    .line 177
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_25

    goto :goto_27

    :cond_25
    const/4 v0, 0x0

    goto :goto_28

    :cond_27
    :goto_27
    const/4 v0, 0x1

    :goto_28
    if-eqz p1, :cond_7c

    .line 178
    iget-boolean p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->externalPaused:Z

    if-nez p1, :cond_7c

    if-nez v0, :cond_31

    goto :goto_7c

    .line 182
    :cond_31
    iget-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->animator:Landroid/animation/ValueAnimator;

    if-eqz p1, :cond_36

    return-void

    :cond_36
    const/high16 p1, 0x44fa0000    # 2000.0f

    const/high16 v0, 0x45fa0000    # 8000.0f

    const v1, 0x3e4ccccd    # 0.2f

    .line 185
    iget-object v2, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->spec:Lcom/gen5w/launcher/model/BackgroundSpec;

    iget v2, v2, Lcom/gen5w/launcher/model/BackgroundSpec;->speed:F

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    div-float/2addr v0, v1

    invoke-static {p1, v0}, Ljava/lang/Math;->max(FF)F

    move-result p1

    float-to-long v0, p1

    const/4 p1, 0x2

    .line 186
    new-array p1, p1, [F

    fill-array-data p1, :array_80

    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->animator:Landroid/animation/ValueAnimator;

    .line 187
    iget-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 188
    iget-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->animator:Landroid/animation/ValueAnimator;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 189
    iget-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->animator:Landroid/animation/ValueAnimator;

    new-instance v0, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v0}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 190
    iget-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->animator:Landroid/animation/ValueAnimator;

    new-instance v0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView$1;

    invoke-direct {v0, p0}, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView$1;-><init>(Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 197
    iget-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void

    .line 179
    :cond_7c
    :goto_7c
    invoke-direct {p0}, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->stopAnimator()V

    return-void

    :array_80
    .array-data 4
        0x0
        0x40c90fdb
    .end array-data
.end method

.method private static withAlpha(II)I
    .registers 3

    const v0, 0xffffff

    and-int/2addr p0, v0

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x18

    or-int/2addr p0, p1

    return p0
.end method


# virtual methods
.method configure(Lcom/gen5w/launcher/model/BackgroundSpec;Landroid/graphics/Bitmap;)V
    .registers 3

    .line 108
    iput-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->spec:Lcom/gen5w/launcher/model/BackgroundSpec;

    .line 109
    iput-object p2, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->bitmap:Landroid/graphics/Bitmap;

    const/4 p2, -0x1

    .line 110
    iput p2, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->cachedW:I

    const/4 p2, 0x0

    .line 111
    iput-object p2, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->baseShader:Landroid/graphics/Shader;

    .line 112
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->rebuildAnimatedShaders(Lcom/gen5w/launcher/model/BackgroundSpec;)V

    .line 113
    invoke-direct {p0}, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->updateAnimatorState()V

    .line 114
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->invalidate()V

    return-void
.end method

.method protected onAttachedToWindow()V
    .registers 1

    .line 149
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 150
    invoke-direct {p0}, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->updateAnimatorState()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 1

    .line 155
    invoke-direct {p0}, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->stopAnimator()V

    .line 156
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 14

    .line 209
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->getWidth()I

    move-result v0

    .line 210
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->getHeight()I

    move-result v1

    if-lez v0, :cond_dd

    if-gtz v1, :cond_e

    goto/16 :goto_dd

    :cond_e
    const-string v2, "bitmap"

    .line 215
    iget-object v3, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->spec:Lcom/gen5w/launcher/model/BackgroundSpec;

    iget-object v3, v3, Lcom/gen5w/launcher/model/BackgroundSpec;->type:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_45

    iget-object v2, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->bitmap:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_45

    .line 216
    iget-object v2, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->bitmap:Landroid/graphics/Bitmap;

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->drawCenterCropBitmap(Landroid/graphics/Canvas;IILandroid/graphics/Bitmap;)V

    .line 217
    iget-object v2, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->spec:Lcom/gen5w/launcher/model/BackgroundSpec;

    iget v2, v2, Lcom/gen5w/launcher/model/BackgroundSpec;->dimColor:I

    ushr-int/lit8 v2, v2, 0x18

    if-lez v2, :cond_44

    .line 218
    iget-object v2, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 219
    iget-object v2, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->paint:Landroid/graphics/Paint;

    iget-object v3, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->spec:Lcom/gen5w/launcher/model/BackgroundSpec;

    iget v3, v3, Lcom/gen5w/launcher/model/BackgroundSpec;->dimColor:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v5, 0x0

    const/4 v6, 0x0

    int-to-float v7, v0

    int-to-float v8, v1

    .line 220
    iget-object v9, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->paint:Landroid/graphics/Paint;

    move-object v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :cond_44
    return-void

    :cond_45
    const-string v2, "solid"

    .line 225
    iget-object v4, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->spec:Lcom/gen5w/launcher/model/BackgroundSpec;

    iget-object v4, v4, Lcom/gen5w/launcher/model/BackgroundSpec;->type:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6a

    .line 226
    iget-object v2, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 227
    iget-object v2, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->paint:Landroid/graphics/Paint;

    iget-object v3, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->spec:Lcom/gen5w/launcher/model/BackgroundSpec;

    iget v3, v3, Lcom/gen5w/launcher/model/BackgroundSpec;->primaryColor:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v5, 0x0

    const/4 v6, 0x0

    int-to-float v7, v0

    int-to-float v8, v1

    .line 228
    iget-object v9, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->paint:Landroid/graphics/Paint;

    move-object v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-void

    .line 232
    :cond_6a
    iget v2, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->cachedW:I

    if-ne v2, v0, :cond_76

    iget v2, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->cachedH:I

    if-ne v2, v1, :cond_76

    iget-object v2, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->baseShader:Landroid/graphics/Shader;

    if-nez v2, :cond_90

    .line 233
    :cond_76
    iput v0, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->cachedW:I

    .line 234
    iput v1, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->cachedH:I

    .line 235
    new-instance v2, Landroid/graphics/LinearGradient;

    const/4 v5, 0x0

    const/4 v6, 0x0

    int-to-float v7, v0

    int-to-float v8, v1

    iget-object v4, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->spec:Lcom/gen5w/launcher/model/BackgroundSpec;

    iget v9, v4, Lcom/gen5w/launcher/model/BackgroundSpec;->primaryColor:I

    iget-object v4, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->spec:Lcom/gen5w/launcher/model/BackgroundSpec;

    iget v10, v4, Lcom/gen5w/launcher/model/BackgroundSpec;->secondaryColor:I

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v4, v2

    invoke-direct/range {v4 .. v11}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    iput-object v2, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->baseShader:Landroid/graphics/Shader;

    .line 237
    :cond_90
    iget-object v2, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->paint:Landroid/graphics/Paint;

    iget-object v4, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->baseShader:Landroid/graphics/Shader;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v6, 0x0

    const/4 v7, 0x0

    int-to-float v8, v0

    int-to-float v9, v1

    .line 238
    iget-object v10, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->paint:Landroid/graphics/Paint;

    move-object v5, p1

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 239
    iget-object v2, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const-string v2, "animated_aurora"

    .line 241
    iget-object v3, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->spec:Lcom/gen5w/launcher/model/BackgroundSpec;

    iget-object v3, v3, Lcom/gen5w/launcher/model/BackgroundSpec;->type:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_cf

    const-string v2, "animated_mesh"

    iget-object v3, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->spec:Lcom/gen5w/launcher/model/BackgroundSpec;

    iget-object v3, v3, Lcom/gen5w/launcher/model/BackgroundSpec;->type:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_bf

    goto :goto_cf

    :cond_bf
    const-string v2, "animated_grid"

    .line 243
    iget-object v3, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->spec:Lcom/gen5w/launcher/model/BackgroundSpec;

    iget-object v3, v3, Lcom/gen5w/launcher/model/BackgroundSpec;->type:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_dc

    .line 244
    invoke-direct {p0, p1, v0, v1}, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->drawGridSweep(Landroid/graphics/Canvas;II)V

    goto :goto_dc

    :cond_cf
    :goto_cf
    const-string v2, "animated_mesh"

    .line 242
    iget-object v3, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->spec:Lcom/gen5w/launcher/model/BackgroundSpec;

    iget-object v3, v3, Lcom/gen5w/launcher/model/BackgroundSpec;->type:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->drawAuroraOrbs(Landroid/graphics/Canvas;IIZ)V

    :cond_dc
    :goto_dc
    return-void

    :cond_dd
    :goto_dd
    return-void
.end method

.method protected onWindowVisibilityChanged(I)V
    .registers 2

    .line 143
    invoke-super {p0, p1}, Landroid/view/View;->onWindowVisibilityChanged(I)V

    if-nez p1, :cond_d

    .line 144
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->getWindowToken()Landroid/os/IBinder;

    move-result-object p1

    if-eqz p1, :cond_d

    const/4 p1, 0x1

    goto :goto_e

    :cond_d
    const/4 p1, 0x0

    :goto_e
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->updateAnimatorState(Z)V

    return-void
.end method

.method setPaused(Z)V
    .registers 3

    .line 160
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->externalPaused:Z

    if-ne v0, p1, :cond_5

    return-void

    .line 163
    :cond_5
    iput-boolean p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->externalPaused:Z

    .line 164
    invoke-direct {p0}, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->updateAnimatorState()V

    return-void
.end method

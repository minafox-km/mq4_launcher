.class final Lcom/gen5w/launcher/render/TransformTransition$Overlay;
.super Landroid/view/View;
.source "TransformTransition.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/TransformTransition;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Overlay"
.end annotation


# static fields
.field private static final FADE_MS:J = 0x12cL

.field private static final FULL_MS:J = 0x4b0L

.field private static final SWEEP:F = 0.32f


# instance fields
.field private final bmp:Landroid/graphics/Paint;

.field private final color:I

.field private final fill:Landroid/graphics/Paint;

.field private final full:Z

.field private final hot:I

.field private final label:Ljava/lang/String;

.field private final line:Landroid/graphics/Paint;

.field private final m:Landroid/graphics/Matrix;

.field private final newB:Landroid/graphics/Bitmap;

.field private final oldB:Landroid/graphics/Bitmap;

.field private final path:Landroid/graphics/Path;

.field private final pieces:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;"
        }
    .end annotation
.end field

.field private final rf:Landroid/graphics/RectF;

.field private final rnd:Ljava/util/Random;

.field private final src:Landroid/graphics/Rect;

.field private final start:J

.field private final text:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Ljava/util/List;Ljava/lang/String;IZ)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/graphics/Bitmap;",
            "Landroid/graphics/Bitmap;",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;",
            "Ljava/lang/String;",
            "IZ)V"
        }
    .end annotation

    .line 155
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 143
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->start:J

    .line 144
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x2

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->bmp:Landroid/graphics/Paint;

    .line 145
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->fill:Landroid/graphics/Paint;

    .line 146
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->line:Landroid/graphics/Paint;

    .line 147
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->text:Landroid/graphics/Paint;

    .line 148
    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    iput-object p1, p0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->m:Landroid/graphics/Matrix;

    .line 149
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->rf:Landroid/graphics/RectF;

    .line 150
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->path:Landroid/graphics/Path;

    .line 151
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->src:Landroid/graphics/Rect;

    .line 152
    new-instance p1, Ljava/util/Random;

    invoke-direct {p1}, Ljava/util/Random;-><init>()V

    iput-object p1, p0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->rnd:Ljava/util/Random;

    .line 156
    iput-object p2, p0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->oldB:Landroid/graphics/Bitmap;

    .line 157
    iput-object p3, p0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->newB:Landroid/graphics/Bitmap;

    .line 158
    iput-object p4, p0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->pieces:Ljava/util/List;

    .line 159
    iput-object p5, p0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->label:Ljava/lang/String;

    const/high16 p1, -0x1000000

    or-int/2addr p1, p6

    .line 160
    iput p1, p0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->color:I

    .line 161
    iget p1, p0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->color:I

    const/4 p2, -0x1

    const p3, 0x3f0ccccd    # 0.55f

    invoke-static {p1, p2, p3}, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->mix(IIF)I

    move-result p1

    iput p1, p0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->hot:I

    if-eqz p7, :cond_6d

    .line 162
    invoke-interface {p4}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_6d

    const/4 p1, 0x1

    goto :goto_6e

    :cond_6d
    const/4 p1, 0x0

    :goto_6e
    iput-boolean p1, p0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->full:Z

    .line 163
    iget-object p1, p0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->line:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 164
    iget-object p1, p0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->line:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 165
    iget-object p1, p0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->line:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 166
    iget-object p1, p0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->text:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 167
    iget-object p1, p0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->text:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 168
    invoke-virtual {p0, v0}, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->setClickable(Z)V

    return-void
.end method

.method static synthetic access$000(Lcom/gen5w/launcher/render/TransformTransition$Overlay;)Landroid/graphics/Bitmap;
    .registers 1

    .line 134
    iget-object p0, p0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->oldB:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic access$100(Lcom/gen5w/launcher/render/TransformTransition$Overlay;)Landroid/graphics/Bitmap;
    .registers 1

    .line 134
    iget-object p0, p0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->newB:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method private static back(F)F
    .registers 4

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr p0, v0

    mul-float v1, p0, p0

    const v2, 0x40266666    # 2.6f

    mul-float v2, v2, p0

    const p0, 0x3fcccccd    # 1.6f

    add-float/2addr v2, p0

    mul-float v1, v1, v2

    add-float/2addr v1, v0

    return v1
.end method

.method private bolt(Landroid/graphics/Canvas;FIFFI)V
    .registers 26

    move-object/from16 v0, p0

    move/from16 v3, p5

    .line 308
    iget-object v4, v0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->path:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->reset()V

    .line 310
    iget-object v4, v0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->path:Landroid/graphics/Path;

    iget-object v5, v0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->rnd:Ljava/util/Random;

    invoke-virtual {v5}, Ljava/util/Random;->nextFloat()F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    mul-float v5, v5, v6

    const/high16 v7, 0x3f800000    # 1.0f

    sub-float/2addr v5, v7

    mul-float v5, v5, p4

    add-float v5, p2, v5

    const/high16 v8, -0x3ee00000    # -10.0f

    invoke-virtual {v4, v5, v8}, Landroid/graphics/Path;->moveTo(FF)V

    .line 311
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    :goto_26
    add-int/lit8 v9, p3, 0xa

    int-to-float v9, v9

    cmpg-float v9, v8, v9

    const/4 v10, 0x0

    const/4 v11, 0x2

    const/4 v12, 0x1

    if-gez v9, :cond_58

    .line 313
    iget-object v9, v0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->rnd:Ljava/util/Random;

    const/16 v13, 0x11

    invoke-virtual {v9, v13}, Ljava/util/Random;->nextInt(I)I

    move-result v9

    add-int/lit8 v9, v9, 0xe

    int-to-float v9, v9

    add-float/2addr v8, v9

    .line 314
    iget-object v9, v0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->rnd:Ljava/util/Random;

    invoke-virtual {v9}, Ljava/util/Random;->nextFloat()F

    move-result v9

    mul-float v9, v9, v6

    sub-float/2addr v9, v7

    mul-float v9, v9, p4

    add-float v9, p2, v9

    .line 315
    iget-object v13, v0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->path:Landroid/graphics/Path;

    invoke-virtual {v13, v9, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 316
    new-array v11, v11, [F

    aput v9, v11, v10

    aput v8, v11, v12

    invoke-interface {v4, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_26

    .line 318
    :cond_58
    iget-object v1, v0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->line:Landroid/graphics/Paint;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 319
    iget-object v1, v0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->line:Landroid/graphics/Paint;

    move/from16 v2, p6

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 320
    iget-object v1, v0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->path:Landroid/graphics/Path;

    iget-object v2, v0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->line:Landroid/graphics/Paint;

    move-object/from16 v5, p1

    invoke-virtual {v5, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 321
    iget-object v1, v0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->line:Landroid/graphics/Paint;

    sub-float v2, v3, v6

    invoke-static {v7, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/4 v1, 0x0

    :goto_79
    const/4 v2, 0x3

    if-ge v1, v2, :cond_d4

    .line 322
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v3

    if-le v3, v11, :cond_d4

    .line 323
    iget-object v3, v0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->rnd:Ljava/util/Random;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v8

    sub-int/2addr v8, v11

    invoke-virtual {v3, v8}, Ljava/util/Random;->nextInt(I)I

    move-result v3

    add-int/2addr v3, v12

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [F

    .line 324
    aget v8, v3, v10

    aget v3, v3, v12

    move v15, v3

    move v14, v8

    const/4 v3, 0x0

    .line 325
    :goto_9b
    iget-object v8, v0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->rnd:Ljava/util/Random;

    invoke-virtual {v8, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v8

    add-int/2addr v8, v11

    if-ge v3, v8, :cond_d1

    .line 326
    iget-object v8, v0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->rnd:Ljava/util/Random;

    invoke-virtual {v8}, Ljava/util/Random;->nextFloat()F

    move-result v8

    mul-float v8, v8, v6

    sub-float/2addr v8, v7

    const/high16 v9, 0x41d00000    # 26.0f

    mul-float v8, v8, v9

    add-float/2addr v8, v14

    const/high16 v9, 0x41000000    # 8.0f

    add-float/2addr v9, v15

    iget-object v13, v0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->rnd:Ljava/util/Random;

    invoke-virtual {v13}, Ljava/util/Random;->nextFloat()F

    move-result v13

    const/high16 v16, 0x41800000    # 16.0f

    mul-float v13, v13, v16

    add-float/2addr v9, v13

    .line 327
    iget-object v13, v0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->line:Landroid/graphics/Paint;

    move-object/from16 v18, v13

    move-object v13, v5

    move/from16 v16, v8

    move/from16 v17, v9

    invoke-virtual/range {v13 .. v18}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v3, v3, 0x1

    move v14, v8

    move v15, v9

    goto :goto_9b

    :cond_d1
    add-int/lit8 v1, v1, 0x1

    goto :goto_79

    :cond_d4
    return-void
.end method

.method private static clamp(F)F
    .registers 4

    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    const/high16 v2, 0x3f800000    # 1.0f

    if-gez v1, :cond_9

    const/4 p0, 0x0

    goto :goto_f

    :cond_9
    cmpl-float v0, p0, v2

    if-lez v0, :cond_f

    const/high16 p0, 0x3f800000    # 1.0f

    :cond_f
    :goto_f
    return p0
.end method

.method private drawFade(Landroid/graphics/Canvas;F)V
    .registers 6

    .line 193
    iget-object v0, p0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->newB:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 194
    iget-object v0, p0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->bmp:Landroid/graphics/Paint;

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v2, p2

    const/high16 p2, 0x437f0000    # 255.0f

    mul-float v2, v2, p2

    float-to-int p2, v2

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 195
    iget-object p2, p0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->oldB:Landroid/graphics/Bitmap;

    iget-object v0, p0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->bmp:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v1, v1, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 196
    iget-object p1, p0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->bmp:Landroid/graphics/Paint;

    const/16 p2, 0xff

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method private drawSparks(Landroid/graphics/Canvas;FIIFF)V
    .registers 33

    move-object/from16 v7, p0

    move/from16 v8, p4

    const v1, 0x3ea3d70a    # 0.32f

    div-float v9, p2, v1

    const v1, -0x42b33333    # -0.05f

    cmpg-float v1, v9, v1

    if-ltz v1, :cond_17e

    const/high16 v1, 0x3fa00000    # 1.25f

    cmpl-float v1, v9, v1

    if-lez v1, :cond_18

    goto/16 :goto_17e

    :cond_18
    const/high16 v10, 0x3f800000    # 1.0f

    cmpg-float v1, v9, v10

    if-gtz v1, :cond_21

    const/high16 v11, 0x3f800000    # 1.0f

    goto :goto_2e

    :cond_21
    const/4 v1, 0x0

    sub-float v2, v9, v10

    const/high16 v3, 0x3e800000    # 0.25f

    div-float/2addr v2, v3

    sub-float v2, v10, v2

    .line 277
    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    move v11, v1

    .line 278
    :goto_2e
    invoke-static {v9}, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->clamp(F)F

    move-result v1

    float-to-double v1, v1

    const-wide v3, 0x3feb333333333333L    # 0.85

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    double-to-float v12, v1

    .line 279
    iget-object v1, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->rnd:Ljava/util/Random;

    const/high16 v2, 0x447a0000    # 1000.0f

    mul-float v0, p2, v2

    float-to-long v2, v0

    invoke-virtual {v1, v2, v3}, Ljava/util/Random;->setSeed(J)V

    const/4 v0, -0x1

    const/4 v13, -0x1

    :goto_49
    const/high16 v0, 0x435c0000    # 220.0f

    const/high16 v14, 0x437f0000    # 255.0f

    const/4 v1, 0x1

    if-gt v13, v1, :cond_148

    int-to-float v6, v13

    mul-float v1, v6, v12

    const/high16 v2, 0x42200000    # 40.0f

    add-float v2, p5, v2

    mul-float v1, v1, v2

    add-float v15, p5, v1

    const/16 v16, 0x0

    const/4 v1, 0x0

    :goto_5e
    const/4 v2, 0x6

    const/high16 v17, 0x40c00000    # 6.0f

    if-ge v1, v2, :cond_a0

    int-to-float v2, v1

    div-float v2, v2, v17

    sub-float v2, v10, v2

    mul-float v3, v11, v2

    mul-float v3, v3, v2

    const v2, 0x3eb33333    # 0.35f

    mul-float v3, v3, v2

    .line 284
    iget-object v2, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->line:Landroid/graphics/Paint;

    const/high16 v4, 0x41100000    # 9.0f

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 285
    iget-object v2, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->line:Landroid/graphics/Paint;

    iget v5, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->color:I

    mul-float v3, v3, v14

    float-to-int v3, v3

    invoke-static {v5, v3}, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->withAlpha(II)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    mul-int v2, v13, v1

    int-to-float v2, v2

    mul-float v2, v2, v4

    sub-float v20, v15, v2

    const/16 v19, 0x0

    int-to-float v2, v8

    .line 287
    iget-object v3, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->line:Landroid/graphics/Paint;

    move-object/from16 v17, p1

    move/from16 v18, v20

    move/from16 v21, v2

    move-object/from16 v22, v3

    invoke-virtual/range {v17 .. v22}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_5e

    :cond_a0
    const/high16 v4, 0x41600000    # 14.0f

    const/high16 v5, 0x40e00000    # 7.0f

    .line 289
    iget v1, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->color:I

    mul-float v0, v0, v11

    float-to-int v0, v0

    invoke-static {v1, v0}, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->withAlpha(II)I

    move-result v18

    move-object v0, v7

    move-object/from16 v1, p1

    move v2, v15

    move v3, v8

    move/from16 v19, v6

    move/from16 v6, v18

    invoke-direct/range {v0 .. v6}, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->bolt(Landroid/graphics/Canvas;FIFFI)V

    const/high16 v4, 0x41100000    # 9.0f

    const/high16 v5, 0x40400000    # 3.0f

    .line 290
    iget v0, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->hot:I

    mul-float v6, v11, v14

    float-to-int v1, v6

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->withAlpha(II)I

    move-result v14

    move-object v0, v7

    move-object/from16 v1, p1

    move/from16 v18, v6

    move v6, v14

    invoke-direct/range {v0 .. v6}, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->bolt(Landroid/graphics/Canvas;FIFFI)V

    .line 291
    iget-object v0, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->line:Landroid/graphics/Paint;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/4 v0, 0x0

    :goto_d7
    const/16 v1, 0x16

    if-ge v0, v1, :cond_144

    .line 293
    iget-object v1, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->rnd:Ljava/util/Random;

    invoke-virtual {v1}, Ljava/util/Random;->nextFloat()F

    move-result v1

    int-to-float v2, v8

    mul-float v22, v1, v2

    iget-object v1, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->rnd:Ljava/util/Random;

    invoke-virtual {v1}, Ljava/util/Random;->nextFloat()F

    move-result v1

    mul-float v6, v19, v1

    const/high16 v1, 0x42f00000    # 120.0f

    mul-float v6, v6, v1

    sub-float v21, v15, v6

    .line 294
    iget-object v1, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->rnd:Ljava/util/Random;

    invoke-virtual {v1}, Ljava/util/Random;->nextFloat()F

    move-result v1

    const/high16 v2, 0x41800000    # 16.0f

    mul-float v1, v1, v2

    add-float v1, v1, v17

    iget-object v2, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->rnd:Ljava/util/Random;

    invoke-virtual {v2}, Ljava/util/Random;->nextFloat()F

    move-result v2

    const/high16 v3, 0x3f000000    # 0.5f

    sub-float/2addr v2, v3

    const v4, 0x3f99999a    # 1.2f

    mul-float v2, v2, v4

    .line 295
    iget-object v4, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->line:Landroid/graphics/Paint;

    iget v5, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->hot:I

    iget-object v6, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->rnd:Ljava/util/Random;

    invoke-virtual {v6}, Ljava/util/Random;->nextFloat()F

    move-result v6

    mul-float v6, v6, v3

    add-float/2addr v6, v3

    mul-float v6, v6, v18

    float-to-int v3, v6

    invoke-static {v5, v3}, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->withAlpha(II)I

    move-result v3

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setColor(I)V

    mul-float v6, v19, v1

    float-to-double v2, v2

    .line 296
    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float v6, v6, v4

    sub-float v23, v21, v6

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float v1, v1, v2

    add-float v24, v22, v1

    iget-object v1, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->line:Landroid/graphics/Paint;

    move-object/from16 v20, p1

    move-object/from16 v25, v1

    invoke-virtual/range {v20 .. v25}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_d7

    :cond_144
    add-int/lit8 v13, v13, 0x2

    goto/16 :goto_49

    :cond_148
    const v1, 0x3e19999a    # 0.15f

    cmpg-float v2, v9, v1

    if-gez v2, :cond_17d

    div-float/2addr v9, v1

    sub-float/2addr v10, v9

    .line 301
    iget-object v1, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->fill:Landroid/graphics/Paint;

    iget v2, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->hot:I

    mul-float v3, v10, v14

    float-to-int v3, v3

    invoke-static {v2, v3}, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->withAlpha(II)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 302
    iget-object v1, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->rf:Landroid/graphics/RectF;

    const/high16 v2, 0x42700000    # 60.0f

    mul-float v10, v10, v2

    sub-float v2, p5, v10

    const/high16 v3, 0x41200000    # 10.0f

    sub-float/2addr v2, v3

    sub-float v4, p6, v0

    add-float v5, p5, v10

    add-float/2addr v5, v3

    add-float v0, p6, v0

    invoke-virtual {v1, v2, v4, v5, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 303
    iget-object v0, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->rf:Landroid/graphics/RectF;

    iget-object v1, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->fill:Landroid/graphics/Paint;

    move-object/from16 v2, p1

    invoke-virtual {v2, v0, v1}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :cond_17d
    return-void

    :cond_17e
    :goto_17e
    return-void
.end method

.method private drawTransform(Landroid/graphics/Canvas;F)V
    .registers 34

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    .line 200
    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->getWidth()I

    move-result v6

    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->getHeight()I

    move-result v9

    int-to-float v10, v6

    const/high16 v0, 0x40000000    # 2.0f

    div-float v11, v10, v0

    int-to-float v12, v9

    div-float v13, v12, v0

    const/4 v0, 0x4

    const/4 v1, 0x6

    const/16 v2, 0xa

    .line 202
    invoke-static {v0, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {v8, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    const v14, 0x3e19999a    # 0.15f

    sub-float v0, p2, v14

    const v15, 0x3f333333    # 0.7f

    div-float/2addr v0, v15

    .line 204
    invoke-static {v0}, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->clamp(F)F

    move-result v0

    float-to-double v0, v0

    const-wide v16, 0x400921fb54442d18L    # Math.PI

    mul-double v0, v0, v16

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float v0, v0

    const v18, 0x3ca3d70a    # 0.02f

    cmpl-float v1, v0, v18

    const/high16 v5, 0x3f800000    # 1.0f

    if-lez v1, :cond_8b

    .line 206
    iget-object v1, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->line:Landroid/graphics/Paint;

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 207
    iget-object v1, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->line:Landroid/graphics/Paint;

    iget v2, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->color:I

    const/high16 v3, 0x428c0000    # 70.0f

    mul-float v0, v0, v3

    float-to-int v0, v0

    invoke-static {v2, v0}, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->withAlpha(II)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    const/16 v19, 0x0

    const/4 v4, 0x0

    :goto_5a
    if-ge v4, v6, :cond_73

    int-to-float v3, v4

    const/4 v2, 0x0

    .line 208
    iget-object v1, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->line:Landroid/graphics/Paint;

    move-object v0, v8

    move-object/from16 v20, v1

    move v1, v3

    move/from16 v21, v4

    move v4, v12

    const/high16 v22, 0x3f800000    # 1.0f

    move-object/from16 v5, v20

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v4, v21, 0x30

    const/high16 v5, 0x3f800000    # 1.0f

    goto :goto_5a

    :cond_73
    const/high16 v22, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    :goto_76
    if-ge v5, v9, :cond_8d

    const/4 v1, 0x0

    int-to-float v4, v5

    .line 209
    iget-object v3, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->line:Landroid/graphics/Paint;

    move-object v0, v8

    move v2, v4

    move-object/from16 v19, v3

    move v3, v10

    move/from16 v20, v5

    move-object/from16 v5, v19

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v5, v20, 0x30

    goto :goto_76

    :cond_8b
    const/high16 v22, 0x3f800000    # 1.0f

    .line 211
    :cond_8d
    iget-object v0, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->pieces:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_93
    :goto_93
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_26e

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Landroid/graphics/Rect;

    .line 212
    invoke-virtual {v4}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v3

    invoke-virtual {v4}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v0

    const v1, 0x3ea3d70a    # 0.32f

    sub-float v2, v3, v11

    .line 213
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    mul-float v2, v2, v1

    div-float/2addr v2, v11

    add-float v2, v2, v18

    sub-float v1, p2, v2

    const v19, 0x3f0ccccd    # 0.55f

    div-float v1, v1, v19

    .line 214
    invoke-static {v1}, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->clamp(F)F

    move-result v1

    const/16 v19, 0x0

    cmpg-float v20, v1, v19

    const/high16 v21, 0x437f0000    # 255.0f

    const v23, 0x3df5c28f    # 0.12f

    if-gtz v20, :cond_111

    .line 216
    iget-object v0, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->oldB:Landroid/graphics/Bitmap;

    iget-object v1, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->bmp:Landroid/graphics/Paint;

    invoke-virtual {v8, v0, v4, v4, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    sub-float v2, v2, v23

    sub-float v0, p2, v2

    div-float v0, v0, v23

    .line 217
    invoke-static {v0}, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->clamp(F)F

    move-result v0

    cmpl-float v1, v0, v19

    if-lez v1, :cond_93

    .line 219
    iget-object v1, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->line:Landroid/graphics/Paint;

    const/high16 v2, 0x40800000    # 4.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 220
    iget-object v1, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->line:Landroid/graphics/Paint;

    iget v2, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->color:I

    mul-float v0, v0, v21

    float-to-int v0, v0

    invoke-static {v2, v0}, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->withAlpha(II)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 221
    iget v0, v4, Landroid/graphics/Rect;->left:I

    add-int/lit8 v0, v0, 0x2

    int-to-float v1, v0

    iget v0, v4, Landroid/graphics/Rect;->top:I

    add-int/lit8 v0, v0, 0x2

    int-to-float v2, v0

    iget v0, v4, Landroid/graphics/Rect;->right:I

    add-int/lit8 v0, v0, -0x2

    int-to-float v3, v0

    iget v0, v4, Landroid/graphics/Rect;->bottom:I

    add-int/lit8 v0, v0, -0x2

    int-to-float v4, v0

    iget-object v5, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->line:Landroid/graphics/Paint;

    move-object v0, v8

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_93

    :cond_111
    const/high16 v2, 0x3f000000    # 0.5f

    cmpg-float v19, v1, v2

    if-gez v19, :cond_11a

    .line 225
    iget-object v5, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->oldB:Landroid/graphics/Bitmap;

    goto :goto_11c

    :cond_11a
    iget-object v5, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->newB:Landroid/graphics/Bitmap;

    :goto_11c
    move/from16 v24, v3

    float-to-double v2, v1

    mul-double v2, v2, v16

    move/from16 v26, v9

    move-object/from16 v27, v10

    .line 226
    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v9

    double-to-float v9, v9

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v9

    const v10, 0x3d23d70a    # 0.04f

    invoke-static {v10, v9}, Ljava/lang/Math;->max(FF)F

    move-result v9

    .line 227
    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    cmpl-float v3, v24, v11

    const/high16 v10, -0x40800000    # -1.0f

    if-lez v3, :cond_143

    const/high16 v3, 0x3f800000    # 1.0f

    goto :goto_145

    :cond_143
    const/high16 v3, -0x40800000    # -1.0f

    :goto_145
    cmpl-float v19, v0, v13

    if-lez v19, :cond_14b

    const/high16 v10, 0x3f800000    # 1.0f

    :cond_14b
    const/high16 v19, 0x42180000    # 38.0f

    mul-float v19, v19, v3

    mul-float v19, v19, v2

    const/high16 v20, 0x41b00000    # 22.0f

    mul-float v20, v20, v10

    mul-float v20, v20, v2

    const v25, 0x3f59999a    # 0.85f

    cmpl-float v25, v1, v25

    if-lez v25, :cond_177

    const v25, 0x3f59999a    # 0.85f

    sub-float v25, v1, v25

    move/from16 v28, v12

    div-float v12, v25, v14

    .line 231
    invoke-static {v12}, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->back(F)F

    move-result v12

    sub-float v12, v22, v12

    const v25, 0x3f19999a    # 0.6f

    mul-float v12, v12, v25

    mul-float v19, v19, v12

    mul-float v20, v20, v12

    goto :goto_179

    :cond_177
    move/from16 v28, v12

    .line 235
    :goto_179
    iget-object v12, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->m:Landroid/graphics/Matrix;

    invoke-virtual {v12}, Landroid/graphics/Matrix;->reset()V

    .line 236
    iget-object v12, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->m:Landroid/graphics/Matrix;

    move/from16 v29, v13

    move/from16 v14, v24

    neg-float v13, v14

    move/from16 v30, v11

    neg-float v11, v0

    invoke-virtual {v12, v13, v11}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 237
    iget-object v11, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->m:Landroid/graphics/Matrix;

    mul-float v23, v23, v2

    sub-float v12, v22, v23

    invoke-virtual {v11, v9, v12}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 238
    iget-object v11, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->m:Landroid/graphics/Matrix;

    mul-float v3, v3, v10

    const/high16 v10, 0x40e00000    # 7.0f

    mul-float v3, v3, v10

    mul-float v3, v3, v2

    invoke-virtual {v11, v3}, Landroid/graphics/Matrix;->postRotate(F)Z

    .line 239
    iget-object v3, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->m:Landroid/graphics/Matrix;

    add-float v10, v14, v19

    add-float v0, v0, v20

    invoke-virtual {v3, v10, v0}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 240
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 241
    iget-object v0, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->m:Landroid/graphics/Matrix;

    invoke-virtual {v8, v0}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    .line 242
    iget-object v0, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->bmp:Landroid/graphics/Paint;

    invoke-virtual {v8, v5, v4, v4, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    const v0, 0x3d4ccccd    # 0.05f

    cmpl-float v0, v2, v0

    if-lez v0, :cond_1e8

    .line 244
    iget-object v0, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->fill:Landroid/graphics/Paint;

    iget v3, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->color:I

    const/high16 v5, 0x42800000    # 64.0f

    mul-float v5, v5, v2

    float-to-int v5, v5

    invoke-static {v3, v5}, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->withAlpha(II)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 245
    iget-object v0, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->fill:Landroid/graphics/Paint;

    invoke-virtual {v8, v4, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 246
    iget-object v0, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->fill:Landroid/graphics/Paint;

    const/high16 v3, -0x1000000

    const/high16 v5, 0x42b40000    # 90.0f

    mul-float v2, v2, v5

    float-to-int v2, v2

    invoke-static {v3, v2}, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->withAlpha(II)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 247
    iget-object v0, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->fill:Landroid/graphics/Paint;

    invoke-virtual {v8, v4, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    :cond_1e8
    const v0, 0x3e99999a    # 0.3f

    cmpl-float v0, v1, v0

    if-lez v0, :cond_233

    cmpg-float v0, v1, v15

    if-gez v0, :cond_233

    const/high16 v0, 0x3f000000    # 0.5f

    sub-float v0, v1, v0

    .line 250
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v2, 0x3e4ccccd    # 0.2f

    div-float/2addr v0, v2

    sub-float v5, v22, v0

    .line 251
    iget-object v0, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->line:Landroid/graphics/Paint;

    const/high16 v2, 0x40c00000    # 6.0f

    const v3, 0x3e4ccccd    # 0.2f

    invoke-static {v3, v9}, Ljava/lang/Math;->max(FF)F

    move-result v3

    div-float/2addr v2, v3

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 252
    iget-object v0, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->line:Landroid/graphics/Paint;

    iget v2, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->color:I

    mul-float v5, v5, v21

    float-to-int v3, v5

    invoke-static {v2, v3}, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->withAlpha(II)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 253
    iget v0, v4, Landroid/graphics/Rect;->top:I

    int-to-float v2, v0

    iget v0, v4, Landroid/graphics/Rect;->bottom:I

    int-to-float v5, v0

    iget-object v9, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->line:Landroid/graphics/Paint;

    move-object v0, v8

    move v10, v1

    move v1, v14

    move v3, v14

    move-object v11, v4

    move v4, v5

    const/high16 v12, 0x40400000    # 3.0f

    move-object v5, v9

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_237

    :cond_233
    move v10, v1

    move-object v11, v4

    const/high16 v12, 0x40400000    # 3.0f

    .line 255
    :goto_237
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    const v0, 0x3f666666    # 0.9f

    cmpl-float v0, v10, v0

    if-lez v0, :cond_25f

    .line 257
    iget-object v0, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->line:Landroid/graphics/Paint;

    invoke-virtual {v0, v12}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 258
    iget-object v0, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->line:Landroid/graphics/Paint;

    iget v1, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->hot:I

    sub-float v5, v22, v10

    mul-float v5, v5, v21

    const v2, 0x3dcccccd    # 0.1f

    div-float/2addr v5, v2

    float-to-int v2, v5

    invoke-static {v1, v2}, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->withAlpha(II)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 259
    iget-object v0, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->line:Landroid/graphics/Paint;

    invoke-virtual {v8, v11, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    :cond_25f
    move/from16 v9, v26

    move-object/from16 v10, v27

    move/from16 v12, v28

    move/from16 v13, v29

    move/from16 v11, v30

    const v14, 0x3e19999a    # 0.15f

    goto/16 :goto_93

    :cond_26e
    move/from16 v26, v9

    move/from16 v30, v11

    move/from16 v28, v12

    move/from16 v29, v13

    const/high16 v12, 0x40400000    # 3.0f

    move-object v0, v7

    move-object v1, v8

    move/from16 v2, p2

    move v3, v6

    move/from16 v4, v26

    move/from16 v5, v30

    move/from16 v6, v29

    .line 262
    invoke-direct/range {v0 .. v6}, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->drawSparks(Landroid/graphics/Canvas;FIIFF)V

    .line 263
    iget-object v0, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->label:Ljava/lang/String;

    if-eqz v0, :cond_2ed

    const v0, 0x3f3851ec    # 0.72f

    cmpl-float v0, p2, v0

    if-lez v0, :cond_2ed

    const v0, 0x3f3851ec    # 0.72f

    sub-float v0, p2, v0

    float-to-double v0, v0

    mul-double v0, v0, v16

    const-wide v2, 0x3fd1eb8520000000L    # 0.2800000011920929

    div-double/2addr v0, v2

    .line 264
    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float v0, v0

    .line 265
    iget-object v1, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->text:Landroid/graphics/Paint;

    const/high16 v2, 0x40c00000    # 6.0f

    div-float v2, v28, v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 266
    iget-object v1, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->text:Landroid/graphics/Paint;

    iget v2, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->color:I

    const/high16 v3, 0x42dc0000    # 110.0f

    mul-float v3, v3, v0

    float-to-int v3, v3

    invoke-static {v2, v3}, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->withAlpha(II)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 267
    iget-object v1, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->text:Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 268
    iget-object v1, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->label:Ljava/lang/String;

    add-float v11, v30, v12

    const/high16 v2, 0x41900000    # 18.0f

    div-float v2, v28, v2

    add-float v13, v29, v2

    add-float v5, v13, v12

    iget-object v2, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->text:Landroid/graphics/Paint;

    invoke-virtual {v8, v1, v11, v5, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 269
    iget-object v1, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->text:Landroid/graphics/Paint;

    iget v2, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->color:I

    const/high16 v3, 0x43660000    # 230.0f

    mul-float v0, v0, v3

    float-to-int v0, v0

    invoke-static {v2, v0}, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->withAlpha(II)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 270
    iget-object v0, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->label:Ljava/lang/String;

    iget-object v1, v7, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->text:Landroid/graphics/Paint;

    move/from16 v10, v30

    invoke-virtual {v8, v0, v10, v13, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_2ed
    return-void
.end method

.method private static mix(IIF)I
    .registers 7

    .line 349
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    int-to-float v0, v0

    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v1

    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    mul-float v1, v1, p2

    add-float/2addr v0, v1

    float-to-int v0, v0

    .line 350
    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    int-to-float v1, v1

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v2

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v3

    sub-int/2addr v2, v3

    int-to-float v2, v2

    mul-float v2, v2, p2

    add-float/2addr v1, v2

    float-to-int v1, v1

    .line 351
    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result v2

    int-to-float v2, v2

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    sub-int/2addr p1, p0

    int-to-float p0, p1

    mul-float p0, p0, p2

    add-float/2addr v2, p0

    float-to-int p0, v2

    .line 352
    invoke-static {v0, v1, p0}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    return p0
.end method

.method private static withAlpha(II)I
    .registers 3

    const/16 v0, 0xff

    .line 345
    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    shl-int/lit8 p1, p1, 0x18

    const v0, 0xffffff

    and-int/2addr p0, v0

    or-int/2addr p0, p1

    return p0
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 8

    .line 173
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->start:J

    sub-long v4, v0, v2

    .line 174
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->full:Z

    if-eqz v0, :cond_f

    const-wide/16 v0, 0x4b0

    goto :goto_11

    :cond_f
    const-wide/16 v0, 0x12c

    :goto_11
    long-to-float v2, v4

    long-to-float v0, v0

    div-float/2addr v2, v0

    const/high16 v0, 0x3f800000    # 1.0f

    .line 175
    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 176
    iget-boolean v2, p0, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->full:Z

    if-eqz v2, :cond_22

    invoke-direct {p0, p1, v1}, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->drawTransform(Landroid/graphics/Canvas;F)V

    goto :goto_25

    :cond_22
    invoke-direct {p0, p1, v1}, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->drawFade(Landroid/graphics/Canvas;F)V

    :goto_25
    cmpl-float p1, v1, v0

    if-ltz p1, :cond_32

    .line 178
    new-instance p1, Lcom/gen5w/launcher/render/TransformTransition$Overlay$1;

    invoke-direct {p1, p0}, Lcom/gen5w/launcher/render/TransformTransition$Overlay$1;-><init>(Lcom/gen5w/launcher/render/TransformTransition$Overlay;)V

    invoke-virtual {p0, p1}, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->post(Ljava/lang/Runnable;)Z

    goto :goto_35

    .line 188
    :cond_32
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->postInvalidateOnAnimation()V

    :goto_35
    return-void
.end method

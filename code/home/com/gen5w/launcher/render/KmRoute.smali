.class final Lcom/gen5w/launcher/render/KmRoute;
.super Ljava/lang/Object;
.source "KmRoute.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/render/KmRoute$Shown;
    }
.end annotation


# static fields
.field private static final CUT:[F

.field private static final FAR:F = 2200.0f

.field private static final HEAD:Landroid/graphics/Path;

.field private static final HOLD:J = 0x4e20L

.field private static final LINE:Landroid/graphics/Path;

.field private static final P:Landroid/graphics/Paint;

.field private static final REACH:F = 950.0f

.field private static final ROOM:F = 40.0f

.field private static final SURE:I = 0x2bc

.field private static agreed:Z

.field private static volatile busy:Z

.field private static doneFix:J

.field private static doneFor:Ljava/lang/String;

.field private static volatile found:Lcom/gen5w/launcher/render/KmRoute$Shown;

.field private static volatile foundAt:J

.field private static volatile foundTo:I

.field private static from:Lcom/gen5w/launcher/render/MapPack;

.field private static sign:I

.field static told:Z

.field private static turnLeft:I

.field private static turnTo:I

.field private static turnX:D

.field private static turnY:D

.field private static way:Lcom/gen5w/launcher/render/KmWay;

.field private static wholeAt:J

.field static why:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    .line 20
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/render/KmRoute;->LINE:Landroid/graphics/Path;

    .line 21
    const/4 v0, 0x4

    new-array v0, v0, [F

    sput-object v0, Lcom/gen5w/launcher/render/KmRoute;->CUT:[F

    .line 22
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/render/KmRoute;->HEAD:Landroid/graphics/Path;

    .line 23
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lcom/gen5w/launcher/render/KmRoute;->P:Landroid/graphics/Paint;

    .line 35
    const/4 v0, -0x1

    sput v0, Lcom/gen5w/launcher/render/KmRoute;->sign:I

    .line 38
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    sput-wide v0, Lcom/gen5w/launcher/render/KmRoute;->turnX:D

    .line 43
    const-string v0, ""

    sput-object v0, Lcom/gen5w/launcher/render/KmRoute;->doneFor:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    return-void
.end method

.method static synthetic access$000(Lcom/gen5w/launcher/render/MapPack;DDFIIFFILcom/gen5w/launcher/render/KmGuide$Ahead;)V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 13
    invoke-static/range {p0 .. p11}, Lcom/gen5w/launcher/render/KmRoute;->look(Lcom/gen5w/launcher/render/MapPack;DDFIIFFILcom/gen5w/launcher/render/KmGuide$Ahead;)V

    return-void
.end method

.method static synthetic access$102(Lcom/gen5w/launcher/render/KmWay;)Lcom/gen5w/launcher/render/KmWay;
    .registers 1

    .prologue
    .line 13
    sput-object p0, Lcom/gen5w/launcher/render/KmRoute;->way:Lcom/gen5w/launcher/render/KmWay;

    return-object p0
.end method

.method static synthetic access$202(Lcom/gen5w/launcher/render/KmRoute$Shown;)Lcom/gen5w/launcher/render/KmRoute$Shown;
    .registers 1

    .prologue
    .line 13
    sput-object p0, Lcom/gen5w/launcher/render/KmRoute;->found:Lcom/gen5w/launcher/render/KmRoute$Shown;

    return-object p0
.end method

.method static synthetic access$302(Z)Z
    .registers 1

    .prologue
    .line 13
    sput-boolean p0, Lcom/gen5w/launcher/render/KmRoute;->busy:Z

    return p0
.end method

.method private static arrow(Landroid/graphics/Canvas;[FFFIIIF)V
    .registers 20

    .prologue
    .line 374
    const/high16 v2, 0x42080000    # 34.0f

    .line 375
    sget-object v3, Lcom/gen5w/launcher/render/KmRoute;->LINE:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->rewind()V

    .line 377
    mul-int/lit8 v3, p5, 0x2

    aget v5, p1, v3

    .line 378
    mul-int/lit8 v3, p5, 0x2

    add-int/lit8 v3, v3, 0x1

    aget v3, p1, v3

    move v6, v2

    .line 379
    :goto_12
    const/4 v2, 0x0

    cmpl-float v2, v6, v2

    if-lez v2, :cond_147

    .line 380
    move/from16 v0, p5

    move/from16 v1, p4

    if-gt v0, v1, :cond_5f

    move v4, p2

    .line 381
    :goto_1e
    move/from16 v0, p5

    move/from16 v1, p4

    if-gt v0, v1, :cond_66

    move v2, p3

    .line 382
    :goto_25
    sub-float v7, v4, v5

    float-to-double v8, v7

    sub-float v7, v2, v3

    float-to-double v10, v7

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v8

    double-to-float v7, v8

    .line 383
    cmpl-float v8, v7, v6

    if-lez v8, :cond_6d

    .line 384
    sub-float/2addr v4, v5

    mul-float/2addr v4, v6

    div-float/2addr v4, v7

    add-float/2addr v4, v5

    .line 385
    sub-float/2addr v2, v3

    mul-float/2addr v2, v6

    div-float/2addr v2, v7

    add-float/2addr v2, v3

    .line 396
    :cond_3c
    :goto_3c
    sget-object v3, Lcom/gen5w/launcher/render/KmRoute;->LINE:Landroid/graphics/Path;

    invoke-virtual {v3, v4, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 397
    move/from16 v0, p5

    move/from16 v1, p4

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v2

    :goto_49
    move/from16 v0, p6

    if-gt v2, v0, :cond_79

    .line 398
    sget-object v3, Lcom/gen5w/launcher/render/KmRoute;->LINE:Landroid/graphics/Path;

    mul-int/lit8 v4, v2, 0x2

    aget v4, p1, v4

    mul-int/lit8 v5, v2, 0x2

    add-int/lit8 v5, v5, 0x1

    aget v5, p1, v5

    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 397
    add-int/lit8 v2, v2, 0x1

    goto :goto_49

    .line 380
    :cond_5f
    mul-int/lit8 v2, p5, 0x2

    add-int/lit8 v2, v2, -0x2

    aget v4, p1, v2

    goto :goto_1e

    .line 381
    :cond_66
    mul-int/lit8 v2, p5, 0x2

    add-int/lit8 v2, v2, -0x1

    aget v2, p1, v2

    goto :goto_25

    .line 390
    :cond_6d
    move/from16 v0, p5

    move/from16 v1, p4

    if-le v0, v1, :cond_3c

    .line 393
    sub-float/2addr v6, v7

    .line 394
    add-int/lit8 p5, p5, -0x1

    move v3, v2

    move v5, v4

    .line 395
    goto :goto_12

    .line 400
    :cond_79
    mul-int/lit8 v2, p6, 0x2

    aget v4, p1, v2

    .line 401
    mul-int/lit8 v2, p6, 0x2

    add-int/lit8 v2, v2, 0x1

    aget v5, p1, v2

    move v2, p3

    move v3, p2

    .line 404
    :goto_85
    move/from16 v0, p4

    move/from16 v1, p6

    if-ge v0, v1, :cond_b2

    .line 405
    mul-int/lit8 v6, p4, 0x2

    aget v6, p1, v6

    sub-float v6, v4, v6

    float-to-double v6, v6

    mul-int/lit8 v8, p4, 0x2

    add-int/lit8 v8, v8, 0x1

    aget v8, p1, v8

    sub-float v8, v5, v8

    float-to-double v8, v8

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v6

    const-wide/high16 v8, 0x4022000000000000L    # 9.0

    cmpl-double v6, v6, v8

    if-lez v6, :cond_af

    .line 406
    mul-int/lit8 v2, p4, 0x2

    aget v3, p1, v2

    .line 407
    mul-int/lit8 v2, p4, 0x2

    add-int/lit8 v2, v2, 0x1

    aget v2, p1, v2

    .line 404
    :cond_af
    add-int/lit8 p4, p4, 0x1

    goto :goto_85

    .line 410
    :cond_b2
    sub-float v3, v4, v3

    .line 411
    sub-float v2, v5, v2

    .line 412
    const/high16 v6, 0x3f800000    # 1.0f

    float-to-double v8, v3

    float-to-double v10, v2

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v8

    double-to-float v7, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->max(FF)F

    move-result v6

    .line 413
    div-float/2addr v3, v6

    .line 414
    div-float/2addr v2, v6

    .line 415
    const v6, 0x3f59999a    # 0.85f

    mul-float v6, v6, p7

    .line 416
    sget-object v7, Lcom/gen5w/launcher/render/KmRoute;->HEAD:Landroid/graphics/Path;

    invoke-virtual {v7}, Landroid/graphics/Path;->rewind()V

    .line 417
    sget-object v7, Lcom/gen5w/launcher/render/KmRoute;->HEAD:Landroid/graphics/Path;

    mul-float v8, v3, v6

    const v9, 0x3fcccccd    # 1.6f

    mul-float/2addr v8, v9

    add-float/2addr v8, v4

    mul-float v9, v2, v6

    const v10, 0x3fcccccd    # 1.6f

    mul-float/2addr v9, v10

    add-float/2addr v9, v5

    invoke-virtual {v7, v8, v9}, Landroid/graphics/Path;->moveTo(FF)V

    .line 418
    sget-object v7, Lcom/gen5w/launcher/render/KmRoute;->HEAD:Landroid/graphics/Path;

    mul-float v8, v2, v6

    sub-float v8, v4, v8

    mul-float v9, v3, v6

    const v10, 0x3e4ccccd    # 0.2f

    mul-float/2addr v9, v10

    sub-float/2addr v8, v9

    mul-float v9, v3, v6

    add-float/2addr v9, v5

    mul-float v10, v2, v6

    const v11, 0x3e4ccccd    # 0.2f

    mul-float/2addr v10, v11

    sub-float/2addr v9, v10

    invoke-virtual {v7, v8, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 419
    sget-object v7, Lcom/gen5w/launcher/render/KmRoute;->HEAD:Landroid/graphics/Path;

    mul-float v8, v2, v6

    add-float/2addr v4, v8

    mul-float v8, v3, v6

    const v9, 0x3e4ccccd    # 0.2f

    mul-float/2addr v8, v9

    sub-float/2addr v4, v8

    mul-float/2addr v3, v6

    sub-float v3, v5, v3

    mul-float/2addr v2, v6

    const v5, 0x3e4ccccd    # 0.2f

    mul-float/2addr v2, v5

    sub-float v2, v3, v2

    invoke-virtual {v7, v4, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 420
    sget-object v2, Lcom/gen5w/launcher/render/KmRoute;->HEAD:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 421
    sget-object v2, Lcom/gen5w/launcher/render/KmRoute;->P:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 422
    sget-object v2, Lcom/gen5w/launcher/render/KmRoute;->P:Landroid/graphics/Paint;

    const v3, 0x3ed70a3d    # 0.42f

    mul-float v3, v3, p7

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 423
    sget-object v2, Lcom/gen5w/launcher/render/KmRoute;->P:Landroid/graphics/Paint;

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 424
    sget-object v2, Lcom/gen5w/launcher/render/KmRoute;->LINE:Landroid/graphics/Path;

    sget-object v3, Lcom/gen5w/launcher/render/KmRoute;->P:Landroid/graphics/Paint;

    invoke-virtual {p0, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 425
    sget-object v2, Lcom/gen5w/launcher/render/KmRoute;->P:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 426
    sget-object v2, Lcom/gen5w/launcher/render/KmRoute;->HEAD:Landroid/graphics/Path;

    sget-object v3, Lcom/gen5w/launcher/render/KmRoute;->P:Landroid/graphics/Paint;

    invoke-virtual {p0, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 427
    return-void

    :cond_147
    move v2, v3

    move v4, v5

    goto/16 :goto_3c
.end method

.method static draw(Landroid/graphics/Canvas;Lcom/gen5w/launcher/render/FlatMap;)V
    .registers 22

    .prologue
    .line 63
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v16

    .line 64
    move-object/from16 v0, p1

    iget-object v0, v0, Lcom/gen5w/launcher/render/FlatMap;->sheet:Lcom/gen5w/launcher/render/FlatMap$Sheet;

    move-object/from16 v18, v0

    .line 65
    move-object/from16 v0, p1

    iget-object v3, v0, Lcom/gen5w/launcher/render/FlatMap;->pack:Lcom/gen5w/launcher/render/MapPack;

    .line 66
    invoke-static/range {v16 .. v17}, Lcom/gen5w/launcher/render/KmGuide;->on(J)Z

    move-result v2

    if-eqz v2, :cond_1e

    if-eqz v18, :cond_1e

    if-eqz v3, :cond_1e

    move-object/from16 v0, p1

    iget-boolean v2, v0, Lcom/gen5w/launcher/render/FlatMap;->fixed:Z

    if-nez v2, :cond_31

    .line 67
    :cond_1e
    const/4 v2, 0x0

    sput-object v2, Lcom/gen5w/launcher/render/KmRoute;->found:Lcom/gen5w/launcher/render/KmRoute$Shown;

    .line 68
    sget-boolean v2, Lcom/gen5w/launcher/render/KmRoute;->agreed:Z

    if-eqz v2, :cond_2f

    invoke-static/range {v16 .. v17}, Lcom/gen5w/launcher/render/KmGuide;->on(J)Z

    move-result v2

    if-eqz v2, :cond_2f

    const/4 v2, 0x1

    :goto_2c
    sput-boolean v2, Lcom/gen5w/launcher/render/KmRoute;->agreed:Z

    .line 109
    :cond_2e
    :goto_2e
    return-void

    .line 68
    :cond_2f
    const/4 v2, 0x0

    goto :goto_2c

    .line 71
    :cond_31
    invoke-static {}, Lcom/gen5w/launcher/render/KmGuide;->angle()I

    move-result v10

    .line 72
    move-object/from16 v0, p1

    iget v2, v0, Lcom/gen5w/launcher/render/FlatMap;->speed:F

    move-wide/from16 v0, v16

    invoke-static {v2, v0, v1}, Lcom/gen5w/launcher/render/KmGuide;->metres(FJ)I

    move-result v9

    .line 73
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ","

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/gen5w/launcher/render/KmGuide;->told()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 74
    sget-boolean v4, Lcom/gen5w/launcher/render/KmRoute;->busy:Z

    if-nez v4, :cond_cd

    move-object/from16 v0, p1

    iget-wide v4, v0, Lcom/gen5w/launcher/render/FlatMap;->fixAt:J

    sget-wide v6, Lcom/gen5w/launcher/render/KmRoute;->doneFix:J

    cmp-long v4, v4, v6

    if-nez v4, :cond_70

    sget-object v4, Lcom/gen5w/launcher/render/KmRoute;->doneFor:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_cd

    .line 75
    :cond_70
    const/4 v4, 0x1

    sput-boolean v4, Lcom/gen5w/launcher/render/KmRoute;->busy:Z

    .line 76
    move-object/from16 v0, p1

    iget-wide v4, v0, Lcom/gen5w/launcher/render/FlatMap;->fixAt:J

    sput-wide v4, Lcom/gen5w/launcher/render/KmRoute;->doneFix:J

    .line 77
    sput-object v2, Lcom/gen5w/launcher/render/KmRoute;->doneFor:Ljava/lang/String;

    .line 78
    move-object/from16 v0, p1

    iget-wide v4, v0, Lcom/gen5w/launcher/render/FlatMap;->toX:D

    .line 79
    move-object/from16 v0, p1

    iget-wide v6, v0, Lcom/gen5w/launcher/render/FlatMap;->toY:D

    .line 80
    move-object/from16 v0, p1

    iget v8, v0, Lcom/gen5w/launcher/render/FlatMap;->toH:F

    .line 81
    move-object/from16 v0, v18

    iget-wide v12, v0, Lcom/gen5w/launcher/render/FlatMap$Sheet;->scale:D

    invoke-static {v6, v7}, Lcom/gen5w/launcher/render/MapPack;->metre(D)D

    move-result-wide v14

    div-double/2addr v12, v14

    double-to-float v2, v12

    .line 82
    const/high16 v11, 0x42480000    # 50.0f

    div-float/2addr v11, v2

    .line 84
    invoke-virtual/range {p1 .. p1}, Lcom/gen5w/launcher/render/FlatMap;->getWidth()I

    move-result v12

    int-to-float v12, v12

    const/high16 v13, 0x40000000    # 2.0f

    div-float/2addr v12, v13

    float-to-double v12, v12

    invoke-virtual/range {p1 .. p1}, Lcom/gen5w/launcher/render/FlatMap;->getHeight()I

    move-result v14

    int-to-float v14, v14

    const v15, 0x3f23d70a    # 0.64f

    mul-float/2addr v14, v15

    float-to-double v14, v14

    invoke-static {v12, v13, v14, v15}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v12

    double-to-float v12, v12

    div-float v2, v12, v2

    const/high16 v12, 0x42700000    # 60.0f

    add-float/2addr v12, v2

    .line 85
    invoke-static {}, Lcom/gen5w/launcher/render/KmGuide;->rest()I

    move-result v13

    .line 86
    move-object/from16 v0, p1

    iget v2, v0, Lcom/gen5w/launcher/render/FlatMap;->speed:F

    move-wide/from16 v0, v16

    invoke-static {v2, v0, v1}, Lcom/gen5w/launcher/render/KmGuide;->ahead(FJ)Lcom/gen5w/launcher/render/KmGuide$Ahead;

    move-result-object v14

    .line 87
    sget-object v19, Lcom/gen5w/launcher/render/FlatMap;->worker:Landroid/os/Handler;

    new-instance v2, Lcom/gen5w/launcher/render/KmRoute$1;

    move-object/from16 v15, p1

    invoke-direct/range {v2 .. v15}, Lcom/gen5w/launcher/render/KmRoute$1;-><init>(Lcom/gen5w/launcher/render/MapPack;DDFIIFFILcom/gen5w/launcher/render/KmGuide$Ahead;Lcom/gen5w/launcher/render/FlatMap;)V

    move-object/from16 v0, v19

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 102
    :cond_cd
    sget-object v3, Lcom/gen5w/launcher/render/KmRoute;->found:Lcom/gen5w/launcher/render/KmRoute$Shown;

    .line 103
    if-eqz v3, :cond_2e

    iget-object v2, v3, Lcom/gen5w/launcher/render/KmRoute$Shown;->p:[D

    array-length v2, v2

    const/4 v4, 0x4

    if-lt v2, v4, :cond_2e

    sget-wide v4, Lcom/gen5w/launcher/render/KmRoute;->foundAt:J

    sub-long v4, v16, v4

    const-wide/16 v6, 0x1770

    cmp-long v2, v4, v6

    if-gtz v2, :cond_2e

    sget-boolean v2, Lcom/gen5w/launcher/render/KmRoute;->told:Z

    if-nez v2, :cond_e9

    sget v2, Lcom/gen5w/launcher/render/KmRoute;->foundTo:I

    if-ne v2, v10, :cond_2e

    .line 106
    :cond_e9
    move-object/from16 v0, p1

    iget-wide v4, v0, Lcom/gen5w/launcher/render/FlatMap;->fixAt:J

    const-wide/16 v6, 0x0

    cmp-long v2, v4, v6

    if-nez v2, :cond_144

    const/high16 v2, 0x3f800000    # 1.0f

    .line 107
    :goto_f5
    move-object/from16 v0, p1

    iget-wide v4, v0, Lcom/gen5w/launcher/render/FlatMap;->fromX:D

    move-object/from16 v0, p1

    iget-wide v6, v0, Lcom/gen5w/launcher/render/FlatMap;->toX:D

    move-object/from16 v0, p1

    iget-wide v8, v0, Lcom/gen5w/launcher/render/FlatMap;->fromX:D

    sub-double/2addr v6, v8

    float-to-double v8, v2

    mul-double/2addr v6, v8

    add-double/2addr v4, v6

    move-object/from16 v0, p1

    iget-wide v6, v0, Lcom/gen5w/launcher/render/FlatMap;->fromY:D

    move-object/from16 v0, p1

    iget-wide v8, v0, Lcom/gen5w/launcher/render/FlatMap;->toY:D

    move-object/from16 v0, p1

    iget-wide v10, v0, Lcom/gen5w/launcher/render/FlatMap;->fromY:D

    sub-double/2addr v8, v10

    float-to-double v10, v2

    mul-double/2addr v8, v10

    add-double/2addr v6, v8

    move-object/from16 v0, p1

    iget v8, v0, Lcom/gen5w/launcher/render/FlatMap;->fromH:F

    move-object/from16 v0, p1

    iget v9, v0, Lcom/gen5w/launcher/render/FlatMap;->fromH:F

    move-object/from16 v0, p1

    iget v10, v0, Lcom/gen5w/launcher/render/FlatMap;->toH:F

    .line 108
    invoke-static {v9, v10}, Lcom/gen5w/launcher/render/FlatMap;->turn(FF)F

    move-result v9

    mul-float/2addr v2, v9

    add-float/2addr v8, v2

    move-object/from16 v0, v18

    iget-wide v9, v0, Lcom/gen5w/launcher/render/FlatMap$Sheet;->scale:D

    invoke-virtual/range {p1 .. p1}, Lcom/gen5w/launcher/render/FlatMap;->getWidth()I

    move-result v2

    int-to-float v11, v2

    invoke-virtual/range {p1 .. p1}, Lcom/gen5w/launcher/render/FlatMap;->getHeight()I

    move-result v2

    int-to-float v12, v2

    move-object/from16 v0, p1

    iget v13, v0, Lcom/gen5w/launcher/render/FlatMap;->level:I

    invoke-static {}, Lcom/gen5w/launcher/render/DayTheme;->isDay()Z

    move-result v14

    move-object/from16 v2, p0

    .line 107
    invoke-static/range {v2 .. v14}, Lcom/gen5w/launcher/render/KmRoute;->paint(Landroid/graphics/Canvas;Lcom/gen5w/launcher/render/KmRoute$Shown;DDFDFFIZ)V

    goto/16 :goto_2e

    .line 106
    :cond_144
    const/4 v2, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    move-object/from16 v0, p1

    iget-wide v8, v0, Lcom/gen5w/launcher/render/FlatMap;->fixAt:J

    sub-long/2addr v6, v8

    long-to-float v5, v6

    const/high16 v6, 0x447a0000    # 1000.0f

    div-float/2addr v5, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v2

    goto :goto_f5
.end method

.method static fits(Lcom/gen5w/launcher/render/KmGuide$Ahead;II)Ljava/lang/Float;
    .registers 12

    .prologue
    .line 230
    const/16 v0, 0xf

    if-lt p2, v0, :cond_2c

    const/16 v0, 0x159

    if-gt p2, v0, :cond_2c

    const/4 v0, 0x1

    .line 231
    :goto_9
    const/4 v1, -0x1

    sput v1, Lcom/gen5w/launcher/render/KmRoute;->sign:I

    .line 232
    if-ltz p1, :cond_22

    int-to-float v1, p1

    iget v2, p0, Lcom/gen5w/launcher/render/KmGuide$Ahead;->until:F

    const/high16 v3, 0x41f00000    # 30.0f

    sub-float/2addr v2, v3

    cmpl-float v1, v1, v2

    if-gtz v1, :cond_22

    if-nez v0, :cond_30

    const/16 v1, 0x3e8

    if-lt p2, v1, :cond_22

    const/16 v1, 0xbb8

    if-lt p2, v1, :cond_30

    .line 233
    :cond_22
    sget-boolean v0, Lcom/gen5w/launcher/render/KmRoute;->agreed:Z

    if-eqz v0, :cond_2e

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    .line 252
    :goto_2b
    return-object v0

    .line 230
    :cond_2c
    const/4 v0, 0x0

    goto :goto_9

    .line 233
    :cond_2e
    const/4 v0, 0x0

    goto :goto_2b

    .line 235
    :cond_30
    const/4 v4, 0x0

    .line 236
    const-wide v2, 0x4058c00000000000L    # 99.0

    .line 237
    const/4 v1, -0x1

    sput v1, Lcom/gen5w/launcher/render/KmRoute;->sign:I

    .line 238
    const/4 v1, 0x0

    :goto_3a
    iget-object v5, p0, Lcom/gen5w/launcher/render/KmGuide$Ahead;->at:[F

    array-length v5, v5

    if-ge v1, v5, :cond_99

    .line 239
    int-to-float v5, p1

    iget-object v6, p0, Lcom/gen5w/launcher/render/KmGuide$Ahead;->at:[F

    aget v6, v6, v1

    sub-float v8, v5, v6

    .line 240
    const/high16 v5, 0x41c80000    # 25.0f

    const v6, 0x3d8f5c29    # 0.07f

    int-to-float v7, p1

    mul-float/2addr v6, v7

    add-float/2addr v6, v5

    .line 241
    if-eqz v0, :cond_87

    iget-object v5, p0, Lcom/gen5w/launcher/render/KmGuide$Ahead;->turn:[I

    aget v5, v5, v1

    sub-int v5, p2, v5

    rem-int/lit16 v5, v5, 0x168

    add-int/lit16 v5, v5, 0x21c

    rem-int/lit16 v5, v5, 0x168

    add-int/lit16 v5, v5, -0xb4

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    int-to-float v5, v5

    .line 242
    :goto_63
    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v7

    cmpg-float v7, v7, v6

    if-gtz v7, :cond_84

    const/high16 v7, 0x42480000    # 50.0f

    cmpg-float v7, v5, v7

    if-gtz v7, :cond_84

    .line 243
    mul-float v7, v8, v8

    mul-float/2addr v6, v6

    div-float v6, v7, v6

    mul-float/2addr v5, v5

    const/high16 v7, 0x44c80000    # 1600.0f

    div-float/2addr v5, v7

    add-float/2addr v5, v6

    float-to-double v6, v5

    .line 244
    cmpg-double v5, v6, v2

    if-gez v5, :cond_84

    .line 247
    sput v1, Lcom/gen5w/launcher/render/KmRoute;->sign:I

    move-wide v2, v6

    move v4, v8

    .line 238
    :cond_84
    add-int/lit8 v1, v1, 0x1

    goto :goto_3a

    .line 241
    :cond_87
    const/16 v5, 0x7d0

    if-ge p2, v5, :cond_97

    iget-object v5, p0, Lcom/gen5w/launcher/render/KmGuide$Ahead;->turn:[I

    aget v5, v5, v1

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    rsub-int v5, v5, 0xb4

    int-to-float v5, v5

    goto :goto_63

    :cond_97
    const/4 v5, 0x0

    goto :goto_63

    .line 251
    :cond_99
    const-wide v0, 0x4058c00000000000L    # 99.0

    cmpg-double v0, v2, v0

    if-gez v0, :cond_af

    const/4 v0, 0x1

    :goto_a3
    sput-boolean v0, Lcom/gen5w/launcher/render/KmRoute;->agreed:Z

    .line 252
    sget-boolean v0, Lcom/gen5w/launcher/render/KmRoute;->agreed:Z

    if-eqz v0, :cond_b1

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    goto/16 :goto_2b

    .line 251
    :cond_af
    const/4 v0, 0x0

    goto :goto_a3

    .line 252
    :cond_b1
    const/4 v0, 0x0

    goto/16 :goto_2b
.end method

.method static keeps([DDDDF)Z
    .registers 37

    .prologue
    .line 207
    const-wide v8, 0x41cdcd6500000000L    # 1.0E9

    .line 208
    const-wide/16 v4, 0x0

    .line 209
    const-wide/16 v6, 0x0

    .line 210
    move-object/from16 v0, p0

    array-length v2, v0

    add-int/lit8 v2, v2, -0x4

    move v10, v2

    move-wide v12, v6

    :goto_10
    if-ltz v10, :cond_77

    .line 211
    add-int/lit8 v2, v10, 0x2

    aget-wide v2, p0, v2

    aget-wide v6, p0, v10

    sub-double/2addr v2, v6

    mul-double v6, v2, p5

    .line 212
    add-int/lit8 v2, v10, 0x3

    aget-wide v2, p0, v2

    add-int/lit8 v11, v10, 0x1

    aget-wide v14, p0, v11

    sub-double/2addr v2, v14

    mul-double v14, v2, p5

    .line 213
    aget-wide v2, p0, v10

    sub-double v2, p1, v2

    mul-double v16, v2, p5

    .line 214
    add-int/lit8 v2, v10, 0x1

    aget-wide v2, p0, v2

    sub-double v2, p3, v2

    mul-double v18, v2, p5

    .line 215
    mul-double v2, v6, v6

    mul-double v20, v14, v14

    add-double v20, v20, v2

    .line 216
    const-wide/16 v2, 0x0

    cmpl-double v2, v20, v2

    if-nez v2, :cond_60

    const-wide/16 v2, 0x0

    .line 217
    :goto_42
    mul-double/2addr v6, v2

    sub-double v6, v16, v6

    mul-double/2addr v14, v2

    sub-double v14, v18, v14

    invoke-static {v6, v7, v14, v15}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v6

    .line 218
    invoke-static/range {v20 .. v21}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v14

    .line 219
    cmpg-double v11, v6, v8

    if-gez v11, :cond_88

    .line 221
    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    sub-double v2, v4, v2

    mul-double/2addr v2, v14

    add-double/2addr v2, v12

    .line 223
    :goto_5a
    add-double/2addr v12, v14

    .line 210
    add-int/lit8 v10, v10, -0x2

    move-wide v4, v2

    move-wide v8, v6

    goto :goto_10

    .line 216
    :cond_60
    const-wide/16 v2, 0x0

    const-wide/high16 v22, 0x3ff0000000000000L    # 1.0

    mul-double v24, v16, v6

    mul-double v26, v18, v14

    add-double v24, v24, v26

    div-double v24, v24, v20

    invoke-static/range {v22 .. v25}, Ljava/lang/Math;->min(DD)D

    move-result-wide v22

    move-wide/from16 v0, v22

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2

    goto :goto_42

    .line 225
    :cond_77
    const-wide/high16 v2, 0x4036000000000000L    # 22.0

    cmpg-double v2, v8, v2

    if-gtz v2, :cond_86

    move/from16 v0, p7

    float-to-double v2, v0

    cmpl-double v2, v4, v2

    if-ltz v2, :cond_86

    const/4 v2, 0x1

    :goto_85
    return v2

    :cond_86
    const/4 v2, 0x0

    goto :goto_85

    :cond_88
    move-wide v2, v4

    move-wide v6, v8

    goto :goto_5a
.end method

.method private static look(Lcom/gen5w/launcher/render/MapPack;DDFIIFFILcom/gen5w/launcher/render/KmGuide$Ahead;)V
    .registers 35
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 112
    invoke-static/range {p3 .. p4}, Lcom/gen5w/launcher/render/MapPack;->metre(D)D

    move-result-wide v10

    .line 113
    const v4, 0x45098000    # 2200.0f

    const v5, 0x446d8000    # 950.0f

    const/high16 v6, 0x43a50000    # 330.0f

    add-float v6, v6, p9

    const/high16 v7, 0x42c80000    # 100.0f

    div-float/2addr v6, v7

    float-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v6

    double-to-float v6, v6

    const/high16 v7, 0x42c80000    # 100.0f

    mul-float/2addr v6, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v12

    .line 114
    sget-object v4, Lcom/gen5w/launcher/render/KmRoute;->way:Lcom/gen5w/launcher/render/KmWay;

    if-eqz v4, :cond_4e

    sget-object v4, Lcom/gen5w/launcher/render/KmRoute;->from:Lcom/gen5w/launcher/render/MapPack;

    move-object/from16 v0, p0

    if-ne v4, v0, :cond_4e

    sget-object v4, Lcom/gen5w/launcher/render/KmRoute;->way:Lcom/gen5w/launcher/render/KmWay;

    iget v4, v4, Lcom/gen5w/launcher/render/KmWay;->radius:F

    cmpl-float v4, v4, v12

    if-nez v4, :cond_4e

    sget-object v4, Lcom/gen5w/launcher/render/KmRoute;->way:Lcom/gen5w/launcher/render/KmWay;

    iget-wide v4, v4, Lcom/gen5w/launcher/render/KmWay;->midX:D

    sub-double v4, p1, v4

    sget-object v6, Lcom/gen5w/launcher/render/KmRoute;->way:Lcom/gen5w/launcher/render/KmWay;

    iget-wide v6, v6, Lcom/gen5w/launcher/render/KmWay;->midY:D

    sub-double v6, p3, v6

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v4

    mul-double/2addr v4, v10

    const-wide v6, 0x4072c00000000000L    # 300.0

    cmpl-double v4, v4, v6

    if-lez v4, :cond_bf

    .line 115
    :cond_4e
    new-instance v5, Lcom/gen5w/launcher/render/KmWay;

    move-wide/from16 v6, p1

    move-wide/from16 v8, p3

    invoke-direct/range {v5 .. v12}, Lcom/gen5w/launcher/render/KmWay;-><init>(DDDF)V

    .line 117
    const/high16 v4, 0x44960000    # 1200.0f

    cmpl-float v4, v12, v4

    if-lez v4, :cond_ad

    const/4 v4, 0x5

    move v6, v4

    .line 118
    :goto_5f
    float-to-double v8, v12

    div-double/2addr v8, v10

    double-to-int v9, v8

    .line 119
    int-to-double v12, v9

    sub-double v12, p1, v12

    double-to-int v4, v12

    shr-int/lit8 v4, v4, 0x10

    move v8, v4

    :goto_69
    int-to-double v12, v9

    add-double v12, v12, p1

    double-to-int v4, v12

    shr-int/lit8 v4, v4, 0x10

    if-gt v8, v4, :cond_b8

    .line 120
    int-to-double v12, v9

    sub-double v12, p3, v12

    double-to-int v4, v12

    shr-int/lit8 v4, v4, 0x10

    move v7, v4

    :goto_78
    int-to-double v12, v9

    add-double v12, v12, p3

    double-to-int v4, v12

    shr-int/lit8 v4, v4, 0x10

    if-gt v7, v4, :cond_b4

    .line 121
    const/4 v4, 0x6

    const/4 v12, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v8, v7, v4, v12}, Lcom/gen5w/launcher/render/MapPack;->tile(IIIZ)Lcom/gen5w/launcher/render/MapPack$Tile;

    move-result-object v4

    .line 122
    if-eqz v4, :cond_b0

    .line 123
    iget-object v4, v4, Lcom/gen5w/launcher/render/MapPack$Tile;->roads:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :cond_90
    :goto_90
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_b0

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/gen5w/launcher/render/MapPack$Shape;

    .line 124
    iget v13, v4, Lcom/gen5w/launcher/render/MapPack$Shape;->kind:I

    if-gt v13, v6, :cond_90

    .line 125
    iget-object v13, v4, Lcom/gen5w/launcher/render/MapPack$Shape;->rings:[[I

    const/4 v14, 0x0

    aget-object v13, v13, v14

    iget v14, v4, Lcom/gen5w/launcher/render/MapPack$Shape;->kind:I

    iget-object v4, v4, Lcom/gen5w/launcher/render/MapPack$Shape;->name:Ljava/lang/String;

    invoke-virtual {v5, v13, v14, v4}, Lcom/gen5w/launcher/render/KmWay;->add([IILjava/lang/String;)V

    goto :goto_90

    .line 117
    :cond_ad
    const/4 v4, 0x6

    move v6, v4

    goto :goto_5f

    .line 120
    :cond_b0
    add-int/lit8 v4, v7, 0x1

    move v7, v4

    goto :goto_78

    .line 119
    :cond_b4
    add-int/lit8 v4, v8, 0x1

    move v8, v4

    goto :goto_69

    .line 131
    :cond_b8
    invoke-virtual {v5}, Lcom/gen5w/launcher/render/KmWay;->join()V

    .line 132
    sput-object v5, Lcom/gen5w/launcher/render/KmRoute;->way:Lcom/gen5w/launcher/render/KmWay;

    .line 133
    sput-object p0, Lcom/gen5w/launcher/render/KmRoute;->from:Lcom/gen5w/launcher/render/MapPack;

    .line 135
    :cond_bf
    sget-object v4, Lcom/gen5w/launcher/render/KmRoute;->way:Lcom/gen5w/launcher/render/KmWay;

    move/from16 v0, p8

    iput v0, v4, Lcom/gen5w/launcher/render/KmWay;->leg:F

    .line 136
    sget-object v4, Lcom/gen5w/launcher/render/KmRoute;->way:Lcom/gen5w/launcher/render/KmWay;

    const/4 v5, 0x0

    iput v5, v4, Lcom/gen5w/launcher/render/KmWay;->edge:F

    .line 137
    sget-object v5, Lcom/gen5w/launcher/render/KmRoute;->way:Lcom/gen5w/launcher/render/KmWay;

    if-lez p10, :cond_1b2

    move/from16 v0, p10

    int-to-float v4, v0

    :goto_d1
    iput v4, v5, Lcom/gen5w/launcher/render/KmWay;->rest:F

    .line 138
    sget-object v4, Lcom/gen5w/launcher/render/KmRoute;->way:Lcom/gen5w/launcher/render/KmWay;

    const v5, 0x7f7fffff    # Float.MAX_VALUE

    iput v5, v4, Lcom/gen5w/launcher/render/KmWay;->stopAt:F

    .line 139
    sget-object v4, Lcom/gen5w/launcher/render/KmRoute;->way:Lcom/gen5w/launcher/render/KmWay;

    iget-wide v4, v4, Lcom/gen5w/launcher/render/KmWay;->midX:D

    sub-double v4, p1, v4

    mul-double/2addr v4, v10

    double-to-float v13, v4

    .line 140
    sget-object v4, Lcom/gen5w/launcher/render/KmRoute;->way:Lcom/gen5w/launcher/render/KmWay;

    iget-wide v4, v4, Lcom/gen5w/launcher/render/KmWay;->midY:D

    sub-double v4, p3, v4

    mul-double/2addr v4, v10

    double-to-float v14, v4

    .line 141
    sget-wide v4, Lcom/gen5w/launcher/render/KmRoute;->turnX:D

    sget-wide v6, Lcom/gen5w/launcher/render/KmRoute;->turnX:D

    cmpl-double v4, v4, v6

    if-nez v4, :cond_1b7

    sget v4, Lcom/gen5w/launcher/render/KmRoute;->turnTo:I

    move/from16 v0, p7

    if-ne v4, v0, :cond_1b7

    if-ltz p6, :cond_1b7

    sget v4, Lcom/gen5w/launcher/render/KmRoute;->turnLeft:I

    add-int/lit8 v4, v4, 0x3c

    move/from16 v0, p6

    if-gt v0, v4, :cond_1b7

    const/4 v4, 0x1

    move/from16 v22, v4

    .line 142
    :goto_105
    if-ltz p6, :cond_1bc

    const/16 v4, 0xf

    move/from16 v0, p7

    if-lt v0, v4, :cond_113

    const/16 v4, 0x159

    move/from16 v0, p7

    if-le v0, v4, :cond_11f

    :cond_113
    const/16 v4, 0x3e8

    move/from16 v0, p7

    if-lt v0, v4, :cond_1bc

    const/16 v4, 0xfa0

    move/from16 v0, p7

    if-ge v0, v4, :cond_1bc

    :cond_11f
    const/4 v4, 0x1

    move/from16 v21, v4

    .line 143
    :goto_122
    const/4 v4, 0x0

    .line 144
    if-eqz p11, :cond_1c1

    move-object/from16 v0, p11

    iget-boolean v5, v0, Lcom/gen5w/launcher/render/KmGuide$Ahead;->route:Z

    if-eqz v5, :cond_1c1

    const/4 v5, 0x1

    move v6, v5

    .line 145
    :goto_12d
    if-eqz v6, :cond_18f

    .line 147
    move-object/from16 v0, p11

    move/from16 v1, p6

    move/from16 v2, p7

    invoke-static {v0, v1, v2}, Lcom/gen5w/launcher/render/KmRoute;->fits(Lcom/gen5w/launcher/render/KmGuide$Ahead;II)Ljava/lang/Float;

    move-result-object v5

    .line 148
    sget-object v4, Lcom/gen5w/launcher/render/KmRoute;->way:Lcom/gen5w/launcher/render/KmWay;

    move/from16 v0, p9

    iput v0, v4, Lcom/gen5w/launcher/render/KmWay;->edge:F

    .line 149
    sget-object v12, Lcom/gen5w/launcher/render/KmRoute;->way:Lcom/gen5w/launcher/render/KmWay;

    move-object/from16 v0, p11

    iget-object v0, v0, Lcom/gen5w/launcher/render/KmGuide$Ahead;->at:[F

    move-object/from16 v16, v0

    move-object/from16 v0, p11

    iget-object v0, v0, Lcom/gen5w/launcher/render/KmGuide$Ahead;->turn:[I

    move-object/from16 v17, v0

    move-object/from16 v0, p11

    iget v0, v0, Lcom/gen5w/launcher/render/KmGuide$Ahead;->until:F

    move/from16 v18, v0

    if-nez v5, :cond_1c5

    const/16 v19, 0x0

    :goto_157
    sget v20, Lcom/gen5w/launcher/render/KmRoute;->sign:I

    move/from16 v15, p5

    invoke-virtual/range {v12 .. v20}, Lcom/gen5w/launcher/render/KmWay;->follow(FFF[F[IFFI)Lcom/gen5w/launcher/render/KmWay$Line;

    move-result-object v4

    .line 150
    if-nez v4, :cond_18a

    if-eqz v5, :cond_18a

    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v5

    const/4 v7, 0x0

    cmpl-float v5, v5, v7

    if-eqz v5, :cond_18a

    .line 151
    sget-object v12, Lcom/gen5w/launcher/render/KmRoute;->way:Lcom/gen5w/launcher/render/KmWay;

    move-object/from16 v0, p11

    iget-object v0, v0, Lcom/gen5w/launcher/render/KmGuide$Ahead;->at:[F

    move-object/from16 v16, v0

    move-object/from16 v0, p11

    iget-object v0, v0, Lcom/gen5w/launcher/render/KmGuide$Ahead;->turn:[I

    move-object/from16 v17, v0

    move-object/from16 v0, p11

    iget v0, v0, Lcom/gen5w/launcher/render/KmGuide$Ahead;->until:F

    move/from16 v18, v0

    const/16 v19, 0x0

    sget v20, Lcom/gen5w/launcher/render/KmRoute;->sign:I

    move/from16 v15, p5

    invoke-virtual/range {v12 .. v20}, Lcom/gen5w/launcher/render/KmWay;->follow(FFF[F[IFFI)Lcom/gen5w/launcher/render/KmWay$Line;

    move-result-object v4

    .line 153
    :cond_18a
    sget-object v5, Lcom/gen5w/launcher/render/KmRoute;->way:Lcom/gen5w/launcher/render/KmWay;

    const/4 v7, 0x0

    iput v7, v5, Lcom/gen5w/launcher/render/KmWay;->edge:F

    .line 155
    :cond_18f
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v16

    .line 156
    if-nez p11, :cond_1ca

    const/4 v5, 0x1

    :goto_196
    sput v5, Lcom/gen5w/launcher/render/KmRoute;->why:I

    .line 157
    if-eqz v4, :cond_1d4

    .line 158
    sput-wide v16, Lcom/gen5w/launcher/render/KmRoute;->wholeAt:J

    .line 164
    :cond_19c
    if-eqz v4, :cond_204

    const/4 v5, 0x1

    :goto_19f
    sput-boolean v5, Lcom/gen5w/launcher/render/KmRoute;->told:Z

    .line 165
    if-eqz v4, :cond_206

    .line 166
    const-wide/high16 v6, 0x7ff8000000000000L    # Double.NaN

    sput-wide v6, Lcom/gen5w/launcher/render/KmRoute;->turnX:D

    .line 170
    :cond_1a7
    :goto_1a7
    sget-boolean v5, Lcom/gen5w/launcher/render/KmRoute;->told:Z

    if-eqz v5, :cond_23f

    move-object v5, v4

    .line 185
    :cond_1ac
    :goto_1ac
    if-nez v5, :cond_2b7

    .line 186
    const/4 v4, 0x0

    sput-object v4, Lcom/gen5w/launcher/render/KmRoute;->found:Lcom/gen5w/launcher/render/KmRoute$Shown;

    .line 203
    :goto_1b1
    return-void

    .line 137
    :cond_1b2
    const v4, 0x7f7fffff    # Float.MAX_VALUE

    goto/16 :goto_d1

    .line 141
    :cond_1b7
    const/4 v4, 0x0

    move/from16 v22, v4

    goto/16 :goto_105

    .line 142
    :cond_1bc
    const/4 v4, 0x0

    move/from16 v21, v4

    goto/16 :goto_122

    .line 144
    :cond_1c1
    const/4 v5, 0x0

    move v6, v5

    goto/16 :goto_12d

    .line 149
    :cond_1c5
    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v19

    goto :goto_157

    .line 156
    :cond_1ca
    if-nez v6, :cond_1ce

    const/4 v5, 0x2

    goto :goto_196

    :cond_1ce
    if-nez v4, :cond_1d2

    const/4 v5, 0x3

    goto :goto_196

    :cond_1d2
    const/4 v5, 0x0

    goto :goto_196

    .line 159
    :cond_1d4
    if-eqz v6, :cond_19c

    sget-boolean v5, Lcom/gen5w/launcher/render/KmRoute;->told:Z

    if-eqz v5, :cond_19c

    sget-object v5, Lcom/gen5w/launcher/render/KmRoute;->found:Lcom/gen5w/launcher/render/KmRoute$Shown;

    if-eqz v5, :cond_19c

    sget-wide v6, Lcom/gen5w/launcher/render/KmRoute;->wholeAt:J

    sub-long v6, v16, v6

    const-wide/16 v8, 0x4e20

    cmp-long v5, v6, v8

    if-gez v5, :cond_19c

    sget-object v5, Lcom/gen5w/launcher/render/KmRoute;->found:Lcom/gen5w/launcher/render/KmRoute$Shown;

    iget-object v5, v5, Lcom/gen5w/launcher/render/KmRoute$Shown;->p:[D

    const/high16 v6, 0x43160000    # 150.0f

    move/from16 v0, p9

    invoke-static {v0, v6}, Ljava/lang/Math;->min(FF)F

    move-result v12

    move-wide/from16 v6, p1

    move-wide/from16 v8, p3

    invoke-static/range {v5 .. v12}, Lcom/gen5w/launcher/render/KmRoute;->keeps([DDDDF)Z

    move-result v5

    if-eqz v5, :cond_19c

    .line 160
    const/4 v4, 0x4

    sput v4, Lcom/gen5w/launcher/render/KmRoute;->why:I

    .line 161
    sput-wide v16, Lcom/gen5w/launcher/render/KmRoute;->foundAt:J

    goto :goto_1b1

    .line 164
    :cond_204
    const/4 v5, 0x0

    goto :goto_19f

    .line 167
    :cond_206
    if-eqz v21, :cond_1a7

    const/16 v5, 0x2bc

    move/from16 v0, p6

    if-gt v0, v5, :cond_1a7

    .line 168
    sget-object v12, Lcom/gen5w/launcher/render/KmRoute;->way:Lcom/gen5w/launcher/render/KmWay;

    const v18, 0x446d8000    # 950.0f

    if-eqz v22, :cond_239

    sget-wide v4, Lcom/gen5w/launcher/render/KmRoute;->turnX:D

    sget-object v6, Lcom/gen5w/launcher/render/KmRoute;->way:Lcom/gen5w/launcher/render/KmWay;

    iget-wide v6, v6, Lcom/gen5w/launcher/render/KmWay;->midX:D

    sub-double/2addr v4, v6

    mul-double/2addr v4, v10

    double-to-float v0, v4

    move/from16 v19, v0

    :goto_220
    if-eqz v22, :cond_23c

    sget-wide v4, Lcom/gen5w/launcher/render/KmRoute;->turnY:D

    sget-object v6, Lcom/gen5w/launcher/render/KmRoute;->way:Lcom/gen5w/launcher/render/KmWay;

    iget-wide v6, v6, Lcom/gen5w/launcher/render/KmWay;->midY:D

    sub-double/2addr v4, v6

    mul-double/2addr v4, v10

    double-to-float v0, v4

    move/from16 v20, v0

    :goto_22d
    move/from16 v15, p5

    move/from16 v16, p6

    move/from16 v17, p7

    invoke-virtual/range {v12 .. v20}, Lcom/gen5w/launcher/render/KmWay;->find(FFFIIFFF)Lcom/gen5w/launcher/render/KmWay$Line;

    move-result-object v4

    goto/16 :goto_1a7

    :cond_239
    const/high16 v19, 0x7fc00000    # Float.NaN

    goto :goto_220

    :cond_23c
    const/16 v20, 0x0

    goto :goto_22d

    .line 172
    :cond_23f
    if-eqz v4, :cond_270

    iget v5, v4, Lcom/gen5w/launcher/render/KmWay$Line;->turn:I

    if-ltz v5, :cond_270

    .line 173
    sget-object v5, Lcom/gen5w/launcher/render/KmRoute;->way:Lcom/gen5w/launcher/render/KmWay;

    iget-wide v6, v5, Lcom/gen5w/launcher/render/KmWay;->midX:D

    iget-object v5, v4, Lcom/gen5w/launcher/render/KmWay$Line;->xy:[F

    iget v8, v4, Lcom/gen5w/launcher/render/KmWay$Line;->turn:I

    mul-int/lit8 v8, v8, 0x2

    aget v5, v5, v8

    float-to-double v8, v5

    div-double/2addr v8, v10

    add-double/2addr v6, v8

    sput-wide v6, Lcom/gen5w/launcher/render/KmRoute;->turnX:D

    .line 174
    sget-object v5, Lcom/gen5w/launcher/render/KmRoute;->way:Lcom/gen5w/launcher/render/KmWay;

    iget-wide v6, v5, Lcom/gen5w/launcher/render/KmWay;->midY:D

    iget-object v5, v4, Lcom/gen5w/launcher/render/KmWay$Line;->xy:[F

    iget v8, v4, Lcom/gen5w/launcher/render/KmWay$Line;->turn:I

    mul-int/lit8 v8, v8, 0x2

    add-int/lit8 v8, v8, 0x1

    aget v5, v5, v8

    float-to-double v8, v5

    div-double/2addr v8, v10

    add-double/2addr v6, v8

    sput-wide v6, Lcom/gen5w/launcher/render/KmRoute;->turnY:D

    .line 175
    sput p7, Lcom/gen5w/launcher/render/KmRoute;->turnTo:I

    .line 176
    sput p6, Lcom/gen5w/launcher/render/KmRoute;->turnLeft:I

    move-object v5, v4

    goto/16 :goto_1ac

    .line 178
    :cond_270
    const-wide/high16 v4, 0x7ff8000000000000L    # Double.NaN

    sput-wide v4, Lcom/gen5w/launcher/render/KmRoute;->turnX:D

    .line 179
    sget-object v5, Lcom/gen5w/launcher/render/KmRoute;->way:Lcom/gen5w/launcher/render/KmWay;

    if-eqz v21, :cond_2ae

    move/from16 v0, p6

    int-to-float v4, v0

    :goto_27b
    iput v4, v5, Lcom/gen5w/launcher/render/KmWay;->stopAt:F

    .line 180
    const/4 v5, 0x0

    .line 181
    if-eqz v21, :cond_2b2

    move/from16 v0, p6

    int-to-float v4, v0

    :goto_283
    move/from16 v0, p9

    invoke-static {v4, v0}, Ljava/lang/Math;->min(FF)F

    move-result v18

    :goto_289
    if-nez v5, :cond_1ac

    const/high16 v4, 0x41700000    # 15.0f

    cmpl-float v4, v18, v4

    if-lez v4, :cond_1ac

    .line 182
    sget-object v12, Lcom/gen5w/launcher/render/KmRoute;->way:Lcom/gen5w/launcher/render/KmWay;

    const/16 v16, -0x1

    const/16 v17, -0x1

    const/high16 v19, 0x7fc00000    # Float.NaN

    const/16 v20, 0x0

    move/from16 v15, p5

    invoke-virtual/range {v12 .. v20}, Lcom/gen5w/launcher/render/KmWay;->find(FFFIIFFF)Lcom/gen5w/launcher/render/KmWay$Line;

    move-result-object v5

    .line 181
    const/high16 v4, 0x42200000    # 40.0f

    cmpl-float v4, v18, v4

    if-lez v4, :cond_2b5

    const/high16 v4, 0x40400000    # 3.0f

    div-float v4, v18, v4

    :goto_2ab
    move/from16 v18, v4

    goto :goto_289

    .line 179
    :cond_2ae
    const v4, 0x7f7fffff    # Float.MAX_VALUE

    goto :goto_27b

    .line 181
    :cond_2b2
    const/high16 v4, 0x43960000    # 300.0f

    goto :goto_283

    :cond_2b5
    const/4 v4, 0x0

    goto :goto_2ab

    .line 189
    :cond_2b7
    new-instance v6, Lcom/gen5w/launcher/render/KmRoute$Shown;

    invoke-direct {v6}, Lcom/gen5w/launcher/render/KmRoute$Shown;-><init>()V

    .line 190
    iget-object v4, v5, Lcom/gen5w/launcher/render/KmWay$Line;->xy:[F

    array-length v4, v4

    new-array v7, v4, [D

    .line 191
    const/4 v4, 0x0

    :goto_2c2
    add-int/lit8 v8, v4, 0x1

    array-length v9, v7

    if-ge v8, v9, :cond_2e8

    .line 192
    sget-object v8, Lcom/gen5w/launcher/render/KmRoute;->way:Lcom/gen5w/launcher/render/KmWay;

    iget-wide v8, v8, Lcom/gen5w/launcher/render/KmWay;->midX:D

    iget-object v12, v5, Lcom/gen5w/launcher/render/KmWay$Line;->xy:[F

    aget v12, v12, v4

    float-to-double v12, v12

    div-double/2addr v12, v10

    add-double/2addr v8, v12

    aput-wide v8, v7, v4

    .line 193
    add-int/lit8 v8, v4, 0x1

    sget-object v9, Lcom/gen5w/launcher/render/KmRoute;->way:Lcom/gen5w/launcher/render/KmWay;

    iget-wide v12, v9, Lcom/gen5w/launcher/render/KmWay;->midY:D

    iget-object v9, v5, Lcom/gen5w/launcher/render/KmWay$Line;->xy:[F

    add-int/lit8 v14, v4, 0x1

    aget v9, v9, v14

    float-to-double v14, v9

    div-double/2addr v14, v10

    add-double/2addr v12, v14

    aput-wide v12, v7, v8

    .line 191
    add-int/lit8 v4, v4, 0x2

    goto :goto_2c2

    .line 195
    :cond_2e8
    iput-object v7, v6, Lcom/gen5w/launcher/render/KmRoute$Shown;->p:[D

    .line 196
    iget v4, v5, Lcom/gen5w/launcher/render/KmWay$Line;->turn:I

    iput v4, v6, Lcom/gen5w/launcher/render/KmRoute$Shown;->turn:I

    .line 197
    iget v4, v5, Lcom/gen5w/launcher/render/KmWay$Line;->tip:I

    if-lez v4, :cond_315

    iget v4, v5, Lcom/gen5w/launcher/render/KmWay$Line;->tip:I

    :goto_2f4
    iput v4, v6, Lcom/gen5w/launcher/render/KmRoute$Shown;->tip:I

    .line 198
    iget-boolean v4, v5, Lcom/gen5w/launcher/render/KmWay$Line;->stop:Z

    iput-boolean v4, v6, Lcom/gen5w/launcher/render/KmRoute$Shown;->stop:Z

    .line 199
    const/16 v4, 0x3e8

    move/from16 v0, p7

    if-eq v0, v4, :cond_306

    const/16 v4, 0x3e9

    move/from16 v0, p7

    if-ne v0, v4, :cond_318

    :cond_306
    const/4 v4, 0x1

    :goto_307
    iput-boolean v4, v6, Lcom/gen5w/launcher/render/KmRoute$Shown;->back:Z

    .line 200
    sput p7, Lcom/gen5w/launcher/render/KmRoute;->foundTo:I

    .line 201
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    sput-wide v4, Lcom/gen5w/launcher/render/KmRoute;->foundAt:J

    .line 202
    sput-object v6, Lcom/gen5w/launcher/render/KmRoute;->found:Lcom/gen5w/launcher/render/KmRoute$Shown;

    goto/16 :goto_1b1

    .line 197
    :cond_315
    iget v4, v5, Lcom/gen5w/launcher/render/KmWay$Line;->sure:I

    goto :goto_2f4

    .line 199
    :cond_318
    const/4 v4, 0x0

    goto :goto_307
.end method

.method static paint(Landroid/graphics/Canvas;Lcom/gen5w/launcher/render/KmRoute$Shown;DDFDFFIZ)V
    .registers 35

    .prologue
    .line 306
    move-object/from16 v0, p1

    iget-object v14, v0, Lcom/gen5w/launcher/render/KmRoute$Shown;->p:[D

    .line 307
    const/high16 v2, 0x40000000    # 2.0f

    div-float v15, p9, v2

    .line 308
    const v2, 0x3f23d70a    # 0.64f

    mul-float v16, p10, v2

    .line 309
    move/from16 v0, p6

    neg-float v2, v0

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v2

    .line 310
    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float v0, v4

    move/from16 v17, v0

    .line 311
    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v0, v2

    move/from16 v18, v0

    .line 312
    const/4 v6, -0x1

    .line 313
    const/4 v4, 0x0

    .line 314
    const/4 v5, 0x0

    .line 315
    const-wide v8, 0x409fa40000000000L    # 2025.0

    .line 316
    const/4 v7, 0x0

    .line 317
    array-length v2, v14

    new-array v3, v2, [F

    .line 318
    const/4 v2, 0x0

    :goto_30
    add-int/lit8 v10, v2, 0x1

    array-length v11, v14

    if-ge v10, v11, :cond_e9

    .line 319
    aget-wide v10, v14, v2

    sub-double v10, v10, p2

    mul-double v10, v10, p7

    double-to-float v10, v10

    .line 320
    add-int/lit8 v11, v2, 0x1

    aget-wide v12, v14, v11

    sub-double v12, v12, p4

    mul-double v12, v12, p7

    double-to-float v11, v12

    .line 321
    mul-float v12, v10, v17

    add-float/2addr v12, v15

    mul-float v13, v11, v18

    sub-float/2addr v12, v13

    aput v12, v3, v2

    .line 322
    add-int/lit8 v12, v2, 0x1

    mul-float v10, v10, v18

    add-float v10, v10, v16

    mul-float v11, v11, v17

    add-float/2addr v10, v11

    aput v10, v3, v12

    .line 323
    if-lez v2, :cond_c3

    const/high16 v10, 0x43820000    # 260.0f

    cmpg-float v10, v7, v10

    if-gez v10, :cond_c3

    .line 324
    aget v10, v3, v2

    add-int/lit8 v11, v2, -0x2

    aget v11, v3, v11

    sub-float v11, v10, v11

    .line 325
    add-int/lit8 v10, v2, 0x1

    aget v10, v3, v10

    add-int/lit8 v12, v2, -0x1

    aget v12, v3, v12

    sub-float v12, v10, v12

    .line 326
    mul-float v10, v11, v11

    mul-float v13, v12, v12

    add-float v19, v10, v13

    .line 327
    const/4 v10, 0x0

    cmpl-float v10, v19, v10

    if-nez v10, :cond_c7

    const/4 v10, 0x0

    .line 328
    :goto_7e
    add-int/lit8 v13, v2, -0x2

    aget v13, v3, v13

    mul-float/2addr v11, v10

    add-float/2addr v13, v11

    .line 329
    add-int/lit8 v11, v2, -0x1

    aget v11, v3, v11

    mul-float/2addr v10, v12

    add-float v12, v11, v10

    .line 330
    sub-float v10, v13, v15

    sub-float v11, v13, v15

    mul-float/2addr v10, v11

    sub-float v11, v12, v16

    sub-float v20, v12, v16

    mul-float v11, v11, v20

    add-float/2addr v10, v11

    float-to-double v10, v10

    .line 332
    cmpg-double v20, v10, v8

    if-gez v20, :cond_b9

    if-ltz v6, :cond_b4

    move-object/from16 v0, p1

    iget-boolean v0, v0, Lcom/gen5w/launcher/render/KmRoute$Shown;->back:Z

    move/from16 v20, v0

    if-eqz v20, :cond_b4

    div-int/lit8 v20, v2, 0x2

    move-object/from16 v0, p1

    iget v0, v0, Lcom/gen5w/launcher/render/KmRoute$Shown;->turn:I

    move/from16 v21, v0

    move/from16 v0, v20

    move/from16 v1, v21

    if-gt v0, v1, :cond_b9

    .line 334
    :cond_b4
    div-int/lit8 v6, v2, 0x2

    move-wide v8, v10

    move v5, v12

    move v4, v13

    .line 338
    :cond_b9
    float-to-double v10, v7

    move/from16 v0, v19

    float-to-double v12, v0

    invoke-static {v12, v13}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v12

    add-double/2addr v10, v12

    double-to-float v7, v10

    .line 318
    :cond_c3
    add-int/lit8 v2, v2, 0x2

    goto/16 :goto_30

    .line 327
    :cond_c7
    const/4 v10, 0x0

    const/high16 v13, 0x3f800000    # 1.0f

    add-int/lit8 v20, v2, -0x2

    aget v20, v3, v20

    sub-float v20, v15, v20

    mul-float v20, v20, v11

    add-int/lit8 v21, v2, -0x1

    aget v21, v3, v21

    sub-float v21, v16, v21

    mul-float v21, v21, v12

    add-float v20, v20, v21

    div-float v20, v20, v19

    move/from16 v0, v20

    invoke-static {v13, v0}, Ljava/lang/Math;->min(FF)F

    move-result v13

    invoke-static {v10, v13}, Ljava/lang/Math;->max(FF)F

    move-result v10

    goto :goto_7e

    .line 341
    :cond_e9
    if-gez v6, :cond_ec

    .line 370
    :cond_eb
    :goto_eb
    return-void

    .line 344
    :cond_ec
    array-length v2, v3

    div-int/lit8 v2, v2, 0x2

    add-int/lit8 v7, v2, -0x1

    .line 345
    sget-object v2, Lcom/gen5w/launcher/render/KmRoute;->LINE:Landroid/graphics/Path;

    move/from16 v8, p9

    move/from16 v9, p10

    invoke-static/range {v2 .. v9}, Lcom/gen5w/launcher/render/KmRoute;->trace(Landroid/graphics/Path;[FFFIIFF)V

    .line 346
    if-nez p11, :cond_1d1

    const/16 v2, 0xd

    :goto_fe
    int-to-float v2, v2

    invoke-static {}, Lcom/gen5w/launcher/render/KmZoom;->wider()F

    move-result v8

    mul-float v15, v2, v8

    .line 347
    if-eqz p12, :cond_1de

    const/4 v2, -0x1

    .line 348
    :goto_108
    sget-object v8, Lcom/gen5w/launcher/render/KmRoute;->P:Landroid/graphics/Paint;

    sget-object v9, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 349
    sget-object v8, Lcom/gen5w/launcher/render/KmRoute;->P:Landroid/graphics/Paint;

    sget-object v9, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 350
    sget-object v8, Lcom/gen5w/launcher/render/KmRoute;->P:Landroid/graphics/Paint;

    sget-object v9, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 351
    sget-object v8, Lcom/gen5w/launcher/render/KmRoute;->P:Landroid/graphics/Paint;

    const/high16 v9, 0x40c00000    # 6.0f

    add-float/2addr v9, v15

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 352
    sget-object v8, Lcom/gen5w/launcher/render/KmRoute;->P:Landroid/graphics/Paint;

    invoke-virtual {v8, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 353
    sget-object v8, Lcom/gen5w/launcher/render/KmRoute;->LINE:Landroid/graphics/Path;

    sget-object v9, Lcom/gen5w/launcher/render/KmRoute;->P:Landroid/graphics/Paint;

    move-object/from16 v0, p0

    invoke-virtual {v0, v8, v9}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 354
    sget-object v8, Lcom/gen5w/launcher/render/KmRoute;->P:Landroid/graphics/Paint;

    invoke-virtual {v8, v15}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 355
    sget-object v9, Lcom/gen5w/launcher/render/KmRoute;->P:Landroid/graphics/Paint;

    if-eqz p12, :cond_1e3

    const v8, -0xe59901

    :goto_13f
    invoke-virtual {v9, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 356
    sget-object v8, Lcom/gen5w/launcher/render/KmRoute;->LINE:Landroid/graphics/Path;

    sget-object v9, Lcom/gen5w/launcher/render/KmRoute;->P:Landroid/graphics/Paint;

    move-object/from16 v0, p0

    invoke-virtual {v0, v8, v9}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 357
    move-object/from16 v0, p1

    iget v8, v0, Lcom/gen5w/launcher/render/KmRoute$Shown;->tip:I

    invoke-static {v8, v7}, Ljava/lang/Math;->min(II)I

    move-result v14

    .line 358
    move-object/from16 v0, p1

    iget v8, v0, Lcom/gen5w/launcher/render/KmRoute$Shown;->turn:I

    if-lt v8, v6, :cond_16c

    move-object/from16 v0, p1

    iget v8, v0, Lcom/gen5w/launcher/render/KmRoute$Shown;->turn:I

    if-ge v8, v14, :cond_16c

    .line 359
    move-object/from16 v0, p1

    iget v13, v0, Lcom/gen5w/launcher/render/KmRoute$Shown;->turn:I

    move-object/from16 v8, p0

    move-object v9, v3

    move v10, v4

    move v11, v5

    move v12, v6

    invoke-static/range {v8 .. v15}, Lcom/gen5w/launcher/render/KmRoute;->arrow(Landroid/graphics/Canvas;[FFFIIIF)V

    .line 361
    :cond_16c
    move-object/from16 v0, p1

    iget-boolean v4, v0, Lcom/gen5w/launcher/render/KmRoute$Shown;->stop:Z

    if-eqz v4, :cond_eb

    .line 362
    sget-object v4, Lcom/gen5w/launcher/render/KmRoute;->P:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 363
    sget-object v4, Lcom/gen5w/launcher/render/KmRoute;->P:Landroid/graphics/Paint;

    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 364
    mul-int/lit8 v2, v7, 0x2

    aget v2, v3, v2

    mul-int/lit8 v4, v7, 0x2

    add-int/lit8 v4, v4, 0x1

    aget v4, v3, v4

    const v5, 0x3f733333    # 0.95f

    mul-float/2addr v5, v15

    const/high16 v6, 0x40400000    # 3.0f

    add-float/2addr v5, v6

    sget-object v6, Lcom/gen5w/launcher/render/KmRoute;->P:Landroid/graphics/Paint;

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v4, v5, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 365
    sget-object v4, Lcom/gen5w/launcher/render/KmRoute;->P:Landroid/graphics/Paint;

    if-eqz p12, :cond_1e8

    const v2, -0xe59901

    :goto_19d
    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 366
    mul-int/lit8 v2, v7, 0x2

    aget v2, v3, v2

    mul-int/lit8 v4, v7, 0x2

    add-int/lit8 v4, v4, 0x1

    aget v4, v3, v4

    const v5, 0x3f733333    # 0.95f

    mul-float/2addr v5, v15

    sget-object v6, Lcom/gen5w/launcher/render/KmRoute;->P:Landroid/graphics/Paint;

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v4, v5, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 367
    sget-object v2, Lcom/gen5w/launcher/render/KmRoute;->P:Landroid/graphics/Paint;

    const/4 v4, -0x1

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 368
    mul-int/lit8 v2, v7, 0x2

    aget v2, v3, v2

    mul-int/lit8 v4, v7, 0x2

    add-int/lit8 v4, v4, 0x1

    aget v3, v3, v4

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v4, v15

    sget-object v5, Lcom/gen5w/launcher/render/KmRoute;->P:Landroid/graphics/Paint;

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto/16 :goto_eb

    .line 346
    :cond_1d1
    const/4 v2, 0x1

    move/from16 v0, p11

    if-ne v0, v2, :cond_1da

    const/16 v2, 0xa

    goto/16 :goto_fe

    :cond_1da
    const/16 v2, 0x8

    goto/16 :goto_fe

    .line 347
    :cond_1de
    const v2, -0xf7ebda

    goto/16 :goto_108

    .line 355
    :cond_1e3
    const v8, -0xc07301

    goto/16 :goto_13f

    .line 365
    :cond_1e8
    const v2, -0xc07301

    goto :goto_19d
.end method

.method private static seen(FFFFFF)Z
    .registers 14

    .prologue
    .line 257
    const/4 v1, 0x0

    .line 258
    const/high16 v0, 0x3f800000    # 1.0f

    .line 259
    sub-float v4, p2, p0

    .line 260
    sub-float v5, p3, p1

    .line 261
    const/4 v2, 0x0

    move v6, v2

    :goto_9
    const/4 v2, 0x4

    if-ge v6, v2, :cond_56

    .line 262
    if-nez v6, :cond_21

    neg-float v2, v4

    move v3, v2

    .line 263
    :goto_10
    if-nez v6, :cond_2e

    const/high16 v2, 0x42200000    # 40.0f

    add-float/2addr v2, p0

    .line 264
    :goto_15
    const/4 v7, 0x0

    cmpl-float v7, v3, v7

    if-nez v7, :cond_42

    .line 265
    const/4 v3, 0x0

    cmpg-float v2, v2, v3

    if-gez v2, :cond_4c

    .line 266
    const/4 v0, 0x0

    .line 278
    :goto_20
    return v0

    .line 262
    :cond_21
    const/4 v2, 0x1

    if-ne v6, v2, :cond_26

    move v3, v4

    goto :goto_10

    :cond_26
    const/4 v2, 0x2

    if-ne v6, v2, :cond_2c

    neg-float v2, v5

    move v3, v2

    goto :goto_10

    :cond_2c
    move v3, v5

    goto :goto_10

    .line 263
    :cond_2e
    const/4 v2, 0x1

    if-ne v6, v2, :cond_36

    const/high16 v2, 0x42200000    # 40.0f

    add-float/2addr v2, p4

    sub-float/2addr v2, p0

    goto :goto_15

    :cond_36
    const/4 v2, 0x2

    if-ne v6, v2, :cond_3d

    const/high16 v2, 0x42200000    # 40.0f

    add-float/2addr v2, p1

    goto :goto_15

    :cond_3d
    const/high16 v2, 0x42200000    # 40.0f

    add-float/2addr v2, p5

    sub-float/2addr v2, p1

    goto :goto_15

    .line 268
    :cond_42
    const/4 v7, 0x0

    cmpg-float v7, v3, v7

    if-gez v7, :cond_50

    .line 269
    div-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 261
    :cond_4c
    :goto_4c
    add-int/lit8 v2, v6, 0x1

    move v6, v2

    goto :goto_9

    .line 271
    :cond_50
    div-float/2addr v2, v3

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    goto :goto_4c

    .line 274
    :cond_56
    sget-object v2, Lcom/gen5w/launcher/render/KmRoute;->CUT:[F

    const/4 v3, 0x0

    mul-float v6, v1, v4

    add-float/2addr v6, p0

    aput v6, v2, v3

    .line 275
    sget-object v2, Lcom/gen5w/launcher/render/KmRoute;->CUT:[F

    const/4 v3, 0x1

    mul-float v6, v1, v5

    add-float/2addr v6, p1

    aput v6, v2, v3

    .line 276
    sget-object v2, Lcom/gen5w/launcher/render/KmRoute;->CUT:[F

    const/4 v3, 0x2

    mul-float/2addr v4, v0

    add-float/2addr v4, p0

    aput v4, v2, v3

    .line 277
    sget-object v2, Lcom/gen5w/launcher/render/KmRoute;->CUT:[F

    const/4 v3, 0x3

    mul-float v4, v0, v5

    add-float/2addr v4, p1

    aput v4, v2, v3

    .line 278
    cmpg-float v0, v1, v0

    if-gtz v0, :cond_7b

    const/4 v0, 0x1

    goto :goto_20

    :cond_7b
    const/4 v0, 0x0

    goto :goto_20
.end method

.method private static trace(Landroid/graphics/Path;[FFFIIFF)V
    .registers 16

    .prologue
    .line 283
    invoke-virtual {p0}, Landroid/graphics/Path;->rewind()V

    .line 286
    const/high16 v7, 0x7fc00000    # Float.NaN

    .line 287
    const/high16 v6, 0x7fc00000    # Float.NaN

    move v1, p3

    move v0, p2

    .line 288
    :goto_9
    if-gt p4, p5, :cond_5c

    .line 289
    mul-int/lit8 v2, p4, 0x2

    aget v2, p1, v2

    .line 290
    mul-int/lit8 v3, p4, 0x2

    add-int/lit8 v3, v3, 0x1

    aget v3, p1, v3

    move v4, p6

    move v5, p7

    .line 291
    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/KmRoute;->seen(FFFFFF)Z

    move-result v0

    if-eqz v0, :cond_5d

    .line 292
    sget-object v0, Lcom/gen5w/launcher/render/KmRoute;->CUT:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    cmpl-float v0, v0, v7

    if-nez v0, :cond_2f

    sget-object v0, Lcom/gen5w/launcher/render/KmRoute;->CUT:[F

    const/4 v1, 0x1

    aget v0, v0, v1

    cmpl-float v0, v0, v6

    if-eqz v0, :cond_3c

    .line 293
    :cond_2f
    sget-object v0, Lcom/gen5w/launcher/render/KmRoute;->CUT:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    sget-object v1, Lcom/gen5w/launcher/render/KmRoute;->CUT:[F

    const/4 v4, 0x1

    aget v1, v1, v4

    invoke-virtual {p0, v0, v1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 295
    :cond_3c
    sget-object v0, Lcom/gen5w/launcher/render/KmRoute;->CUT:[F

    const/4 v1, 0x2

    aget v0, v0, v1

    sget-object v1, Lcom/gen5w/launcher/render/KmRoute;->CUT:[F

    const/4 v4, 0x3

    aget v1, v1, v4

    invoke-virtual {p0, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 296
    sget-object v0, Lcom/gen5w/launcher/render/KmRoute;->CUT:[F

    const/4 v1, 0x2

    aget v1, v0, v1

    .line 297
    sget-object v0, Lcom/gen5w/launcher/render/KmRoute;->CUT:[F

    const/4 v4, 0x3

    aget v0, v0, v4

    move v4, v0

    move v5, v1

    .line 288
    :goto_55
    add-int/lit8 p4, p4, 0x1

    move v6, v4

    move v7, v5

    move v1, v3

    move v0, v2

    goto :goto_9

    .line 302
    :cond_5c
    return-void

    :cond_5d
    move v4, v6

    move v5, v7

    goto :goto_55
.end method

.method static whole(J)Z
    .registers 6

    .prologue
    .line 59
    sget-object v0, Lcom/gen5w/launcher/render/KmRoute;->found:Lcom/gen5w/launcher/render/KmRoute$Shown;

    if-eqz v0, :cond_14

    sget-boolean v0, Lcom/gen5w/launcher/render/KmRoute;->told:Z

    if-eqz v0, :cond_14

    sget-wide v0, Lcom/gen5w/launcher/render/KmRoute;->foundAt:J

    sub-long v0, p0, v0

    const-wide/16 v2, 0x1770

    cmp-long v0, v0, v2

    if-gez v0, :cond_14

    const/4 v0, 0x1

    :goto_13
    return v0

    :cond_14
    const/4 v0, 0x0

    goto :goto_13
.end method

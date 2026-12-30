.class final Lcom/gen5w/launcher/render/KmGuide;
.super Ljava/lang/Object;
.source "KmGuide.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/render/KmGuide$Ahead;,
        Lcom/gen5w/launcher/render/KmGuide$Music;
    }
.end annotation


# static fields
.field private static final ARROW:Landroid/graphics/Path;

.field private static final BOX:Landroid/graphics/RectF;

.field private static final EDGE:F = 7.0f

.field private static final HOME:Z

.field private static final P:Landroid/graphics/Paint;

.field private static final SOCKET:Ljava/lang/String; = "gen5w_launcher_live"

.field static final TALL:F = 54.0f

.field private static final VIEWS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/ref/WeakReference",
            "<",
            "Landroid/view/View;",
            ">;>;"
        }
    .end annotation
.end field

.field private static volatile ahead:Lcom/gen5w/launcher/render/KmGuide$Ahead;

.field private static volatile angle:I

.field static volatile drive:I

.field private static volatile guideAt:J

.field private static volatile hold:I

.field private static volatile left:I

.field private static volatile name:Ljava/lang/String;

.field static volatile onDrive:Ljava/lang/Runnable;

.field static volatile onPlay:Lcom/gen5w/launcher/render/KmGuide$Music;

.field private static volatile page:Ljava/lang/String;

.field private static reader:Ljava/lang/Thread;

.field private static volatile socket:Landroid/net/LocalSocket;

.field private static volatile time:I

.field private static volatile timeAt:J

.field private static volatile toldAt:J

.field private static volatile turn:I

.field private static volatile tyres:Ljava/lang/String;

.field private static volatile tyresAt:J


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .prologue
    const/4 v2, -0x1

    .line 26
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/render/KmGuide;->VIEWS:Ljava/util/List;

    .line 27
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/render/KmGuide;->ARROW:Landroid/graphics/Path;

    .line 28
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/render/KmGuide;->BOX:Landroid/graphics/RectF;

    .line 29
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lcom/gen5w/launcher/render/KmGuide;->P:Landroid/graphics/Paint;

    .line 36
    sput v2, Lcom/gen5w/launcher/render/KmGuide;->angle:I

    .line 37
    sput v2, Lcom/gen5w/launcher/render/KmGuide;->turn:I

    .line 38
    sput v2, Lcom/gen5w/launcher/render/KmGuide;->left:I

    .line 39
    const-string v0, ""

    sput-object v0, Lcom/gen5w/launcher/render/KmGuide;->name:Ljava/lang/String;

    .line 45
    sput v2, Lcom/gen5w/launcher/render/KmGuide;->hold:I

    .line 131
    sput v2, Lcom/gen5w/launcher/render/KmGuide;->drive:I

    .line 144
    const-string v0, ""

    sput-object v0, Lcom/gen5w/launcher/render/KmGuide;->page:Ljava/lang/String;

    .line 145
    const-class v0, Lcom/gen5w/launcher/render/KmGuide;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.gen5w."

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/gen5w/launcher/render/KmGuide;->HOME:Z

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    return-void
.end method

.method static synthetic access$000(Ljava/lang/Thread;)V
    .registers 1

    .prologue
    .line 24
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmGuide;->follow(Ljava/lang/Thread;)V

    return-void
.end method

.method static ahead(FJ)Lcom/gen5w/launcher/render/KmGuide$Ahead;
    .registers 10

    .prologue
    .line 100
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->ahead:Lcom/gen5w/launcher/render/KmGuide$Ahead;

    .line 101
    if-eqz v0, :cond_e

    iget-wide v2, v0, Lcom/gen5w/launcher/render/KmGuide$Ahead;->told:J

    sub-long v2, p1, v2

    const-wide/16 v4, 0x1770

    cmp-long v1, v2, v4

    if-lez v1, :cond_10

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return-object v0

    :cond_10
    const v1, 0x40666666    # 3.6f

    div-float v1, p0, v1

    const/high16 v2, 0x40200000    # 2.5f

    iget-wide v4, v0, Lcom/gen5w/launcher/render/KmGuide$Ahead;->told:J

    sub-long v4, p1, v4

    long-to-float v3, v4

    const/high16 v4, 0x447a0000    # 1000.0f

    div-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/render/KmGuide$Ahead;->after(F)Lcom/gen5w/launcher/render/KmGuide$Ahead;

    move-result-object v0

    goto :goto_f
.end method

.method static angle()I
    .registers 1

    .prologue
    .line 338
    sget v0, Lcom/gen5w/launcher/render/KmGuide;->angle:I

    return v0
.end method

.method private static arrow(Landroid/graphics/Canvas;FFI)V
    .registers 14

    .prologue
    const/4 v4, 0x0

    const/high16 v3, 0x43340000    # 180.0f

    const/high16 v9, -0x3e780000    # -17.0f

    const/high16 v8, 0x41880000    # 17.0f

    const/4 v1, 0x0

    .line 488
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    .line 489
    invoke-virtual {p0, p1, p2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 490
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->P:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 491
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->P:Landroid/graphics/Paint;

    const/high16 v2, 0x41100000    # 9.0f

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 492
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->P:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 493
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->P:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 494
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->ARROW:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->rewind()V

    .line 498
    const/16 v0, 0x3e8

    if-eq p3, v0, :cond_36

    const/16 v0, 0x3e9

    if-ne p3, v0, :cond_c2

    .line 499
    :cond_36
    const/16 v0, 0x3e8

    if-ne p3, v0, :cond_ba

    const/high16 v0, -0x40800000    # -1.0f

    .line 500
    :goto_3c
    sget-object v2, Lcom/gen5w/launcher/render/KmGuide;->P:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 501
    sget-object v2, Lcom/gen5w/launcher/render/KmGuide;->BOX:Landroid/graphics/RectF;

    const/high16 v5, -0x3e200000    # -28.0f

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-virtual {v2, v9, v5, v8, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 502
    sget-object v2, Lcom/gen5w/launcher/render/KmGuide;->ARROW:Landroid/graphics/Path;

    mul-float v5, v9, v0

    const/high16 v6, 0x41f00000    # 30.0f

    invoke-virtual {v2, v5, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 503
    sget-object v2, Lcom/gen5w/launcher/render/KmGuide;->ARROW:Landroid/graphics/Path;

    mul-float v5, v9, v0

    const/high16 v6, -0x3ed00000    # -11.0f

    invoke-virtual {v2, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 504
    sget-object v6, Lcom/gen5w/launcher/render/KmGuide;->ARROW:Landroid/graphics/Path;

    sget-object v7, Lcom/gen5w/launcher/render/KmGuide;->BOX:Landroid/graphics/RectF;

    cmpl-float v2, v0, v1

    if-lez v2, :cond_bd

    move v5, v3

    :goto_67
    cmpl-float v2, v0, v1

    if-lez v2, :cond_bf

    move v2, v3

    :goto_6c
    invoke-virtual {v6, v7, v5, v2, v4}, Landroid/graphics/Path;->arcTo(Landroid/graphics/RectF;FFZ)V

    .line 505
    sget-object v2, Lcom/gen5w/launcher/render/KmGuide;->ARROW:Landroid/graphics/Path;

    mul-float v4, v8, v0

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-virtual {v2, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 506
    sget-object v2, Lcom/gen5w/launcher/render/KmGuide;->ARROW:Landroid/graphics/Path;

    sget-object v4, Lcom/gen5w/launcher/render/KmGuide;->P:Landroid/graphics/Paint;

    invoke-virtual {p0, v2, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 507
    mul-float v2, v8, v0

    .line 508
    const/high16 v0, 0x41200000    # 10.0f

    .line 542
    :goto_83
    sget-object v4, Lcom/gen5w/launcher/render/KmGuide;->P:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 543
    invoke-virtual {p0, v2, v0}, Landroid/graphics/Canvas;->translate(FF)V

    .line 544
    invoke-virtual {p0, v3}, Landroid/graphics/Canvas;->rotate(F)V

    .line 545
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->ARROW:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->rewind()V

    .line 546
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->ARROW:Landroid/graphics/Path;

    const/high16 v2, -0x3e700000    # -18.0f

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 547
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->ARROW:Landroid/graphics/Path;

    const/high16 v1, 0x40a00000    # 5.0f

    invoke-virtual {v0, v8, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 548
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->ARROW:Landroid/graphics/Path;

    const/high16 v1, 0x40a00000    # 5.0f

    invoke-virtual {v0, v9, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 549
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->ARROW:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 550
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->ARROW:Landroid/graphics/Path;

    sget-object v1, Lcom/gen5w/launcher/render/KmGuide;->P:Landroid/graphics/Paint;

    invoke-virtual {p0, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 551
    invoke-virtual {p0}, Landroid/graphics/Canvas;->restore()V

    .line 552
    return-void

    .line 499
    :cond_ba
    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_3c

    :cond_bd
    move v5, v1

    .line 504
    goto :goto_67

    :cond_bf
    const/high16 v2, -0x3ccc0000    # -180.0f

    goto :goto_6c

    .line 510
    :cond_c2
    const/16 v0, 0x7d0

    if-lt p3, v0, :cond_e8

    const/16 v0, 0xbb8

    if-ge p3, v0, :cond_e8

    .line 511
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->P:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 512
    const/high16 v0, -0x3f800000    # -4.0f

    sget-object v2, Lcom/gen5w/launcher/render/KmGuide;->P:Landroid/graphics/Paint;

    invoke-virtual {p0, v1, v0, v8, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 513
    const/high16 v2, 0x41500000    # 13.0f

    const/high16 v4, 0x42000000    # 32.0f

    sget-object v5, Lcom/gen5w/launcher/render/KmGuide;->P:Landroid/graphics/Paint;

    move-object v0, p0

    move v3, v1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 515
    const/high16 v0, -0x3e400000    # -24.0f

    move v3, v1

    move v2, v1

    .line 516
    goto :goto_83

    .line 517
    :cond_e8
    if-ltz p3, :cond_ee

    const/16 v0, 0xfa0

    if-ne p3, v0, :cond_10b

    .line 518
    :cond_ee
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->P:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 519
    :goto_f5
    const/4 v0, 0x4

    if-ge v4, v0, :cond_105

    .line 520
    mul-int/lit8 v0, v4, 0xf

    rsub-int/lit8 v0, v0, 0x1e

    int-to-float v0, v0

    sget-object v2, Lcom/gen5w/launcher/render/KmGuide;->P:Landroid/graphics/Paint;

    invoke-virtual {p0, v1, v0, v2}, Landroid/graphics/Canvas;->drawPoint(FFLandroid/graphics/Paint;)V

    .line 519
    add-int/lit8 v4, v4, 0x1

    goto :goto_f5

    .line 523
    :cond_105
    const/high16 v0, -0x3e600000    # -20.0f

    move v3, v1

    move v2, v1

    .line 524
    goto/16 :goto_83

    .line 526
    :cond_10b
    int-to-double v2, p3

    invoke-static {v2, v3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v2

    .line 527
    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v5, v6

    .line 528
    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    double-to-float v6, v2

    .line 529
    const/16 v0, 0x64

    if-le p3, v0, :cond_160

    const/16 v0, 0x104

    if-ge p3, v0, :cond_160

    const/4 v0, 0x1

    move v2, v0

    .line 530
    :goto_124
    const/16 v0, 0xf

    if-lt p3, v0, :cond_12c

    const/16 v0, 0x159

    if-le p3, v0, :cond_162

    :cond_12c
    move v3, v1

    .line 531
    :goto_12d
    if-eqz v2, :cond_16c

    const/high16 v0, 0x42080000    # 34.0f

    .line 532
    :goto_131
    sget-object v4, Lcom/gen5w/launcher/render/KmGuide;->P:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 533
    neg-float v4, v5

    if-eqz v2, :cond_16f

    const/16 v2, 0x12

    :goto_13d
    int-to-float v2, v2

    mul-float/2addr v2, v4

    .line 534
    sget-object v4, Lcom/gen5w/launcher/render/KmGuide;->ARROW:Landroid/graphics/Path;

    const/high16 v7, 0x42000000    # 32.0f

    invoke-virtual {v4, v2, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 535
    sget-object v4, Lcom/gen5w/launcher/render/KmGuide;->ARROW:Landroid/graphics/Path;

    invoke-virtual {v4, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 536
    mul-float v4, v5, v0

    add-float/2addr v2, v4

    .line 537
    mul-float/2addr v0, v6

    sub-float v0, v3, v0

    .line 538
    sget-object v3, Lcom/gen5w/launcher/render/KmGuide;->ARROW:Landroid/graphics/Path;

    invoke-virtual {v3, v2, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 539
    sget-object v3, Lcom/gen5w/launcher/render/KmGuide;->ARROW:Landroid/graphics/Path;

    sget-object v4, Lcom/gen5w/launcher/render/KmGuide;->P:Landroid/graphics/Paint;

    invoke-virtual {p0, v3, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 540
    int-to-float v3, p3

    goto/16 :goto_83

    :cond_160
    move v2, v4

    .line 529
    goto :goto_124

    .line 530
    :cond_162
    if-eqz v2, :cond_168

    const/high16 v0, -0x3e600000    # -20.0f

    move v3, v0

    goto :goto_12d

    :cond_168
    const/high16 v0, 0x40800000    # 4.0f

    move v3, v0

    goto :goto_12d

    .line 531
    :cond_16c
    const/high16 v0, 0x41b80000    # 23.0f

    goto :goto_131

    .line 533
    :cond_16f
    const/16 v2, 0x9

    goto :goto_13d
.end method

.method private static close(Landroid/net/LocalSocket;)V
    .registers 2

    .prologue
    .line 175
    if-eqz p0, :cond_8

    .line 176
    :try_start_2
    invoke-virtual {p0}, Landroid/net/LocalSocket;->shutdownInput()V

    .line 177
    invoke-virtual {p0}, Landroid/net/LocalSocket;->close()V
    :try_end_8
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_8} :catch_9

    .line 181
    :cond_8
    :goto_8
    return-void

    .line 179
    :catch_9
    move-exception v0

    goto :goto_8
.end method

.method static draw(Landroid/graphics/Canvas;Landroid/view/View;)V
    .registers 15

    .prologue
    .line 429
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 430
    invoke-static {v2, v3}, Lcom/gen5w/launcher/render/KmGuide;->on(J)Z

    move-result v0

    if-nez v0, :cond_b

    .line 465
    :cond_a
    :goto_a
    return-void

    .line 433
    :cond_b
    sget v8, Lcom/gen5w/launcher/render/KmGuide;->angle:I

    .line 434
    sget v9, Lcom/gen5w/launcher/render/KmGuide;->turn:I

    .line 435
    const/high16 v1, 0x42580000    # 54.0f

    .line 436
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    add-int/lit8 v0, v0, -0xc

    const/16 v4, 0x23c

    invoke-static {v0, v4}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v10, v0

    .line 437
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const/high16 v4, 0x40e00000    # 7.0f

    sub-float/2addr v0, v4

    sub-float v11, v0, v1

    .line 438
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->BOX:Landroid/graphics/RectF;

    const/high16 v4, 0x41400000    # 12.0f

    add-float v5, v11, v1

    invoke-virtual {v0, v4, v11, v10, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 439
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->P:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 440
    sget-object v4, Lcom/gen5w/launcher/render/KmGuide;->P:Landroid/graphics/Paint;

    invoke-static {}, Lcom/gen5w/launcher/render/DayTheme;->isDay()Z

    move-result v0

    if-eqz v0, :cond_132

    const v0, -0xdeba030

    :goto_43
    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 441
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->BOX:Landroid/graphics/RectF;

    const/high16 v4, 0x41800000    # 16.0f

    const/high16 v5, 0x41800000    # 16.0f

    sget-object v6, Lcom/gen5w/launcher/render/KmGuide;->P:Landroid/graphics/Paint;

    invoke-virtual {p0, v0, v4, v5, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 442
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    .line 443
    const/high16 v0, 0x42380000    # 46.0f

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v1, v4

    add-float/2addr v1, v11

    invoke-virtual {p0, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 444
    const v0, 0x3f147ae1    # 0.58f

    const v1, 0x3f147ae1    # 0.58f

    invoke-virtual {p0, v0, v1}, Landroid/graphics/Canvas;->scale(FF)V

    .line 445
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1, v8}, Lcom/gen5w/launcher/render/KmGuide;->arrow(Landroid/graphics/Canvas;FFI)V

    .line 446
    invoke-virtual {p0}, Landroid/graphics/Canvas;->restore()V

    .line 447
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->P:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 448
    sget-wide v0, Lcom/gen5w/launcher/render/KmGuide;->timeAt:J

    sub-long v0, v2, v0

    const-wide/16 v2, 0x1388

    cmp-long v0, v0, v2

    if-gez v0, :cond_137

    sget v0, Lcom/gen5w/launcher/render/KmGuide;->left:I

    sget v1, Lcom/gen5w/launcher/render/KmGuide;->time:I

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/KmGuide;->minutes(II)I

    move-result v0

    .line 449
    :goto_87
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget v2, Lcom/gen5w/launcher/render/KmGuide;->left:I

    invoke-static {v2}, Lcom/gen5w/launcher/render/KmGuide;->far(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-ltz v0, :cond_a0

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v2

    const/16 v3, 0x1e0

    if-ge v2, v3, :cond_13a

    :cond_a0
    const-string v0, ""

    :goto_a2
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 450
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->P:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 451
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->P:Landroid/graphics/Paint;

    const/high16 v2, 0x41a80000    # 21.0f

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 452
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->P:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v12

    .line 453
    const/high16 v0, 0x41800000    # 16.0f

    sub-float v0, v10, v0

    sub-float v2, v0, v12

    const/high16 v0, 0x420c0000    # 35.0f

    add-float v3, v11, v0

    const/high16 v4, 0x41a80000    # 21.0f

    const v5, -0x301f01

    const/high16 v0, 0x40000000    # 2.0f

    add-float v6, v12, v0

    const/4 v7, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v7}, Lcom/gen5w/launcher/render/KmGuide;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIFZ)V

    .line 454
    const/16 v0, 0xfa0

    if-ne v8, v0, :cond_188

    const-string v1, "\uacbd\ub85c \ub2e4\uc2dc \ucc3e\ub294 \uc911"

    .line 455
    :goto_dc
    const/high16 v2, 0x42a00000    # 80.0f

    .line 456
    const/high16 v0, 0x42000000    # 32.0f

    sub-float v0, v10, v0

    sub-float/2addr v0, v12

    sub-float v6, v0, v2

    .line 457
    const/high16 v0, 0x42140000    # 37.0f

    add-float v3, v11, v0

    const/high16 v4, 0x41e80000    # 29.0f

    const/4 v5, -0x1

    const/4 v7, 0x1

    move-object v0, p0

    invoke-static/range {v0 .. v7}, Lcom/gen5w/launcher/render/KmGuide;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIFZ)V

    .line 458
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->P:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 459
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->P:Landroid/graphics/Paint;

    const/high16 v3, 0x41e80000    # 29.0f

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 460
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->P:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    add-float/2addr v0, v2

    const/high16 v1, 0x41400000    # 12.0f

    add-float v9, v0, v1

    .line 461
    const/16 v0, 0xfa0

    if-ne v8, v0, :cond_194

    const-string v1, ""

    .line 462
    :goto_110
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_a

    add-float v0, v2, v6

    sub-float/2addr v0, v9

    const/high16 v3, 0x42700000    # 60.0f

    cmpl-float v0, v0, v3

    if-lez v0, :cond_a

    .line 463
    const/high16 v0, 0x42100000    # 36.0f

    add-float v3, v11, v0

    const/high16 v4, 0x41b00000    # 22.0f

    const/4 v5, -0x1

    add-float v0, v2, v6

    sub-float v6, v0, v9

    const/4 v7, 0x1

    move-object v0, p0

    move v2, v9

    invoke-static/range {v0 .. v7}, Lcom/gen5w/launcher/render/KmGuide;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIFZ)V

    goto/16 :goto_a

    .line 440
    :cond_132
    const v0, -0xdefc074

    goto/16 :goto_43

    .line 448
    :cond_137
    const/4 v0, -0x1

    goto/16 :goto_87

    .line 449
    :cond_13a
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " \u00b7 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x3c

    if-lt v0, v3, :cond_174

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    div-int/lit8 v4, v0, 0x3c

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\uc2dc\uac04 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    rem-int/lit8 v0, v0, 0x3c

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\ubd84"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_16a
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_a2

    :cond_174
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\ubd84"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_16a

    .line 454
    :cond_188
    if-ltz v9, :cond_190

    invoke-static {v9}, Lcom/gen5w/launcher/render/KmGuide;->far(I)Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_dc

    :cond_190
    const-string v1, "\uae38\uc548\ub0b4 \uc911"

    goto/16 :goto_dc

    .line 461
    :cond_194
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1a0

    sget-object v1, Lcom/gen5w/launcher/render/KmGuide;->name:Ljava/lang/String;

    goto/16 :goto_110

    :cond_1a0
    invoke-static {v8}, Lcom/gen5w/launcher/render/KmGuide;->words(I)Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_110
.end method

.method static far(I)Ljava/lang/String;
    .registers 7

    .prologue
    .line 401
    if-gez p0, :cond_5

    .line 402
    const-string v0, ""

    .line 407
    :goto_4
    return-object v0

    .line 404
    :cond_5
    const/16 v0, 0x3e8

    if-ge p0, v0, :cond_25

    .line 405
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v1, 0x64

    if-lt p0, v1, :cond_16

    div-int/lit8 v1, p0, 0xa

    mul-int/lit8 p0, v1, 0xa

    :cond_16
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " m"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    .line 407
    :cond_25
    const v0, 0x186a0

    if-ge p0, v0, :cond_41

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v1, "%.1f km"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    int-to-float v4, p0

    const/high16 v5, 0x447a0000    # 1000.0f

    div-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v0, v1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    :cond_41
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    div-int/lit16 v1, p0, 0x3e8

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " km"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_4
.end method

.method static fill([DLjava/lang/String;)[D
    .registers 11

    .prologue
    const/4 v8, 0x4

    const/4 v1, 0x0

    const-wide/high16 v4, 0x7ff8000000000000L    # Double.NaN

    .line 384
    invoke-static {p1}, Lcom/gen5w/launcher/render/KmGuide;->tyres(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 385
    if-nez v0, :cond_1c

    new-array v0, v1, [Ljava/lang/String;

    .line 386
    :goto_c
    array-length v2, v0

    if-ne v2, v8, :cond_58

    if-ge v1, v8, :cond_58

    .line 387
    aget-wide v2, p0, v1

    aget-wide v6, p0, v1

    cmpl-double v2, v2, v6

    if-nez v2, :cond_23

    .line 386
    :goto_19
    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    .line 385
    :cond_1c
    const-string v2, "/"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    .line 391
    :cond_23
    :try_start_23
    aget-object v2, v0, v1

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v2

    .line 392
    const-wide/high16 v6, 0x4014000000000000L    # 5.0

    cmpl-double v6, v2, v6

    if-ltz v6, :cond_40

    const-wide/high16 v6, 0x4054000000000000L    # 80.0

    cmpg-double v6, v2, v6

    if-gtz v6, :cond_40

    :goto_39
    aput-wide v2, p0, v1
    :try_end_3b
    .catch Ljava/lang/NumberFormatException; {:try_start_23 .. :try_end_3b} :catch_3c

    goto :goto_19

    .line 393
    :catch_3c
    move-exception v2

    .line 394
    aput-wide v4, p0, v1

    goto :goto_19

    .line 392
    :cond_40
    const-wide/high16 v6, 0x4059000000000000L    # 100.0

    cmpl-double v6, v2, v6

    if-ltz v6, :cond_56

    const-wide v6, 0x407e300000000000L    # 483.0

    cmpg-double v6, v2, v6

    if-gtz v6, :cond_56

    const-wide v6, 0x401b947ae147ae14L    # 6.895

    div-double/2addr v2, v6

    goto :goto_39

    :cond_56
    move-wide v2, v4

    goto :goto_39

    .line 397
    :cond_58
    return-object p0
.end method

.method private static follow(Ljava/lang/Thread;)V
    .registers 7

    .prologue
    const/4 v5, -0x1

    .line 184
    :cond_1
    :goto_1
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->reader:Ljava/lang/Thread;

    if-ne v0, p0, :cond_3f

    .line 185
    new-instance v1, Landroid/net/LocalSocket;

    invoke-direct {v1}, Landroid/net/LocalSocket;-><init>()V

    .line 187
    :try_start_a
    new-instance v0, Landroid/net/LocalSocketAddress;

    const-string v2, "gen5w_launcher_live"

    invoke-direct {v0, v2}, Landroid/net/LocalSocketAddress;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Landroid/net/LocalSocket;->connect(Landroid/net/LocalSocketAddress;)V

    .line 188
    const-class v2, Lcom/gen5w/launcher/render/KmGuide;

    monitor-enter v2
    :try_end_17
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_17} :catch_b6
    .catchall {:try_start_a .. :try_end_17} :catchall_f9

    .line 190
    :try_start_17
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->reader:Ljava/lang/Thread;

    if-eq v0, p0, :cond_43

    .line 191
    monitor-exit v2
    :try_end_1c
    .catchall {:try_start_17 .. :try_end_1c} :catchall_b3

    .line 206
    invoke-static {v1}, Lcom/gen5w/launcher/render/KmGuide;->close(Landroid/net/LocalSocket;)V

    .line 207
    const-class v2, Lcom/gen5w/launcher/render/KmGuide;

    monitor-enter v2

    .line 209
    :try_start_22
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->socket:Landroid/net/LocalSocket;

    if-ne v0, v1, :cond_29

    .line 210
    const/4 v0, 0x0

    sput-object v0, Lcom/gen5w/launcher/render/KmGuide;->socket:Landroid/net/LocalSocket;

    .line 212
    :cond_29
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->reader:Ljava/lang/Thread;

    if-eq v0, p0, :cond_31

    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->reader:Ljava/lang/Thread;

    if-nez v0, :cond_3e

    .line 213
    :cond_31
    const/4 v0, -0x1

    sput v0, Lcom/gen5w/launcher/render/KmGuide;->drive:I

    .line 214
    sget v0, Lcom/gen5w/launcher/render/KmGuide;->hold:I

    if-eq v0, v5, :cond_3e

    .line 215
    const/4 v0, -0x1

    sput v0, Lcom/gen5w/launcher/render/KmGuide;->hold:I

    .line 216
    invoke-static {}, Lcom/gen5w/launcher/render/KmGuide;->redraw()V

    .line 219
    :cond_3e
    monitor-exit v2

    .line 225
    :cond_3f
    return-void

    .line 219
    :catchall_40
    move-exception v0

    monitor-exit v2
    :try_end_42
    .catchall {:try_start_22 .. :try_end_42} :catchall_40

    throw v0

    .line 193
    :cond_43
    :try_start_43
    sput-object v1, Lcom/gen5w/launcher/render/KmGuide;->socket:Landroid/net/LocalSocket;

    .line 194
    monitor-exit v2
    :try_end_46
    .catchall {:try_start_43 .. :try_end_46} :catchall_b3

    .line 195
    :try_start_46
    sget-boolean v0, Lcom/gen5w/launcher/render/KmGuide;->HOME:Z

    if-eqz v0, :cond_67

    .line 196
    const-string v0, "R|home"

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmGuide;->say(Ljava/lang/String;)V

    .line 197
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "P|"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lcom/gen5w/launcher/render/KmGuide;->page:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmGuide;->say(Ljava/lang/String;)V

    .line 199
    :cond_67
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {v1}, Landroid/net/LocalSocket;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    const-string v4, "UTF-8"

    invoke-direct {v2, v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    const/16 v3, 0x200

    invoke-direct {v0, v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    .line 200
    :cond_79
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_85

    invoke-static {p0, v2}, Lcom/gen5w/launcher/render/KmGuide;->heard(Ljava/lang/Thread;Ljava/lang/String;)Z
    :try_end_82
    .catch Ljava/lang/Throwable; {:try_start_46 .. :try_end_82} :catch_b6
    .catchall {:try_start_46 .. :try_end_82} :catchall_f9

    move-result v2

    if-nez v2, :cond_79

    .line 206
    :cond_85
    invoke-static {v1}, Lcom/gen5w/launcher/render/KmGuide;->close(Landroid/net/LocalSocket;)V

    .line 207
    const-class v2, Lcom/gen5w/launcher/render/KmGuide;

    monitor-enter v2

    .line 209
    :try_start_8b
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->socket:Landroid/net/LocalSocket;

    if-ne v0, v1, :cond_92

    .line 210
    const/4 v0, 0x0

    sput-object v0, Lcom/gen5w/launcher/render/KmGuide;->socket:Landroid/net/LocalSocket;

    .line 212
    :cond_92
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->reader:Ljava/lang/Thread;

    if-eq v0, p0, :cond_9a

    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->reader:Ljava/lang/Thread;

    if-nez v0, :cond_a7

    .line 213
    :cond_9a
    const/4 v0, -0x1

    sput v0, Lcom/gen5w/launcher/render/KmGuide;->drive:I

    .line 214
    sget v0, Lcom/gen5w/launcher/render/KmGuide;->hold:I

    if-eq v0, v5, :cond_a7

    .line 215
    const/4 v0, -0x1

    sput v0, Lcom/gen5w/launcher/render/KmGuide;->hold:I

    .line 216
    invoke-static {}, Lcom/gen5w/launcher/render/KmGuide;->redraw()V

    .line 219
    :cond_a7
    monitor-exit v2
    :try_end_a8
    .catchall {:try_start_8b .. :try_end_a8} :catchall_f6

    .line 221
    :goto_a8
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->reader:Ljava/lang/Thread;

    if-ne v0, p0, :cond_1

    .line 222
    const-wide/16 v0, 0x1388

    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    goto/16 :goto_1

    .line 194
    :catchall_b3
    move-exception v0

    :try_start_b4
    monitor-exit v2
    :try_end_b5
    .catchall {:try_start_b4 .. :try_end_b5} :catchall_b3

    :try_start_b5
    throw v0
    :try_end_b6
    .catch Ljava/lang/Throwable; {:try_start_b5 .. :try_end_b6} :catch_b6
    .catchall {:try_start_b5 .. :try_end_b6} :catchall_f9

    .line 203
    :catch_b6
    move-exception v0

    .line 204
    :try_start_b7
    const-string v2, "KmGuide"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_cf
    .catchall {:try_start_b7 .. :try_end_cf} :catchall_f9

    .line 206
    invoke-static {v1}, Lcom/gen5w/launcher/render/KmGuide;->close(Landroid/net/LocalSocket;)V

    .line 207
    const-class v2, Lcom/gen5w/launcher/render/KmGuide;

    monitor-enter v2

    .line 209
    :try_start_d5
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->socket:Landroid/net/LocalSocket;

    if-ne v0, v1, :cond_dc

    .line 210
    const/4 v0, 0x0

    sput-object v0, Lcom/gen5w/launcher/render/KmGuide;->socket:Landroid/net/LocalSocket;

    .line 212
    :cond_dc
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->reader:Ljava/lang/Thread;

    if-eq v0, p0, :cond_e4

    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->reader:Ljava/lang/Thread;

    if-nez v0, :cond_f1

    .line 213
    :cond_e4
    const/4 v0, -0x1

    sput v0, Lcom/gen5w/launcher/render/KmGuide;->drive:I

    .line 214
    sget v0, Lcom/gen5w/launcher/render/KmGuide;->hold:I

    if-eq v0, v5, :cond_f1

    .line 215
    const/4 v0, -0x1

    sput v0, Lcom/gen5w/launcher/render/KmGuide;->hold:I

    .line 216
    invoke-static {}, Lcom/gen5w/launcher/render/KmGuide;->redraw()V

    .line 219
    :cond_f1
    monitor-exit v2

    goto :goto_a8

    :catchall_f3
    move-exception v0

    monitor-exit v2
    :try_end_f5
    .catchall {:try_start_d5 .. :try_end_f5} :catchall_f3

    throw v0

    :catchall_f6
    move-exception v0

    :try_start_f7
    monitor-exit v2
    :try_end_f8
    .catchall {:try_start_f7 .. :try_end_f8} :catchall_f6

    throw v0

    .line 206
    :catchall_f9
    move-exception v0

    invoke-static {v1}, Lcom/gen5w/launcher/render/KmGuide;->close(Landroid/net/LocalSocket;)V

    .line 207
    const-class v2, Lcom/gen5w/launcher/render/KmGuide;

    monitor-enter v2

    .line 209
    :try_start_100
    sget-object v3, Lcom/gen5w/launcher/render/KmGuide;->socket:Landroid/net/LocalSocket;

    if-ne v3, v1, :cond_107

    .line 210
    const/4 v1, 0x0

    sput-object v1, Lcom/gen5w/launcher/render/KmGuide;->socket:Landroid/net/LocalSocket;

    .line 212
    :cond_107
    sget-object v1, Lcom/gen5w/launcher/render/KmGuide;->reader:Ljava/lang/Thread;

    if-eq v1, p0, :cond_10f

    sget-object v1, Lcom/gen5w/launcher/render/KmGuide;->reader:Ljava/lang/Thread;

    if-nez v1, :cond_11c

    .line 213
    :cond_10f
    const/4 v1, -0x1

    sput v1, Lcom/gen5w/launcher/render/KmGuide;->drive:I

    .line 214
    sget v1, Lcom/gen5w/launcher/render/KmGuide;->hold:I

    if-eq v1, v5, :cond_11c

    .line 215
    const/4 v1, -0x1

    sput v1, Lcom/gen5w/launcher/render/KmGuide;->hold:I

    .line 216
    invoke-static {}, Lcom/gen5w/launcher/render/KmGuide;->redraw()V

    .line 219
    :cond_11c
    monitor-exit v2
    :try_end_11d
    .catchall {:try_start_100 .. :try_end_11d} :catchall_11e

    .line 220
    throw v0

    .line 219
    :catchall_11e
    move-exception v0

    :try_start_11f
    monitor-exit v2
    :try_end_120
    .catchall {:try_start_11f .. :try_end_120} :catchall_11e

    throw v0
.end method

.method private static heard(Ljava/lang/Thread;Ljava/lang/String;)Z
    .registers 6

    .prologue
    .line 243
    const-class v1, Lcom/gen5w/launcher/render/KmGuide;

    monitor-enter v1

    .line 244
    :try_start_3
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->reader:Ljava/lang/Thread;

    if-eq v0, p0, :cond_a

    .line 245
    const/4 v0, 0x0

    monitor-exit v1

    .line 253
    :goto_9
    return v0

    .line 247
    :cond_a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    invoke-static {p1, v2, v3}, Lcom/gen5w/launcher/render/KmGuide;->line(Ljava/lang/String;J)Z

    move-result v0

    .line 248
    monitor-exit v1
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_1d

    .line 249
    invoke-static {p1}, Lcom/gen5w/launcher/render/KmGuide;->tell(Ljava/lang/String;)V

    .line 250
    if-eqz v0, :cond_1b

    .line 251
    invoke-static {}, Lcom/gen5w/launcher/render/KmGuide;->redraw()V

    .line 253
    :cond_1b
    const/4 v0, 0x1

    goto :goto_9

    .line 248
    :catchall_1d
    move-exception v0

    :try_start_1e
    monitor-exit v1
    :try_end_1f
    .catchall {:try_start_1e .. :try_end_1f} :catchall_1d

    throw v0
.end method

.method static hold()I
    .registers 1

    .prologue
    .line 170
    sget v0, Lcom/gen5w/launcher/render/KmGuide;->hold:I

    return v0
.end method

.method static line(Ljava/lang/String;J)Z
    .registers 12

    .prologue
    const/4 v3, 0x2

    const/4 v0, 0x1

    const/4 v7, -0x1

    const/4 v1, 0x0

    .line 280
    const-string v2, "T|"

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_20

    .line 281
    invoke-virtual {p0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 282
    sget-object v3, Lcom/gen5w/launcher/render/KmGuide;->tyres:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1e

    .line 283
    :goto_18
    sput-object v2, Lcom/gen5w/launcher/render/KmGuide;->tyres:Ljava/lang/String;

    .line 284
    sput-wide p1, Lcom/gen5w/launcher/render/KmGuide;->tyresAt:J

    move v1, v0

    .line 330
    :cond_1d
    :goto_1d
    return v1

    :cond_1e
    move v0, v1

    .line 282
    goto :goto_18

    .line 287
    :cond_20
    const-string v2, "A|"

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_45

    .line 288
    sget v2, Lcom/gen5w/launcher/render/KmGuide;->hold:I

    .line 290
    const/4 v3, 0x2

    :try_start_2b
    invoke-virtual {p0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    sput v3, Lcom/gen5w/launcher/render/KmGuide;->hold:I
    :try_end_39
    .catch Ljava/lang/NumberFormatException; {:try_start_2b .. :try_end_39} :catch_3f

    .line 294
    :goto_39
    sget v3, Lcom/gen5w/launcher/render/KmGuide;->hold:I

    if-eq v2, v3, :cond_43

    :goto_3d
    move v1, v0

    goto :goto_1d

    .line 291
    :catch_3f
    move-exception v3

    .line 292
    sput v7, Lcom/gen5w/launcher/render/KmGuide;->hold:I

    goto :goto_39

    :cond_43
    move v0, v1

    .line 294
    goto :goto_3d

    .line 296
    :cond_45
    const-string v2, "D|"

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_61

    .line 298
    const/4 v0, 0x2

    :try_start_4e
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/gen5w/launcher/render/KmGuide;->drive:I
    :try_end_5c
    .catch Ljava/lang/NumberFormatException; {:try_start_4e .. :try_end_5c} :catch_5d

    goto :goto_1d

    .line 299
    :catch_5d
    move-exception v0

    .line 300
    sput v7, Lcom/gen5w/launcher/render/KmGuide;->drive:I

    goto :goto_1d

    .line 304
    :cond_61
    const-string v2, "P|"

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_70

    .line 305
    invoke-static {p0, p1, p2}, Lcom/gen5w/launcher/render/KmGuide$Ahead;->of(Ljava/lang/String;J)Lcom/gen5w/launcher/render/KmGuide$Ahead;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/render/KmGuide;->ahead:Lcom/gen5w/launcher/render/KmGuide$Ahead;

    goto :goto_1d

    .line 308
    :cond_70
    const-string v2, "G|"

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1d

    .line 311
    const-string v2, "\\|"

    invoke-virtual {p0, v2, v7}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v2

    .line 312
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget v4, Lcom/gen5w/launcher/render/KmGuide;->angle:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ","

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget v4, Lcom/gen5w/launcher/render/KmGuide;->turn:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ","

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget v4, Lcom/gen5w/launcher/render/KmGuide;->left:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ","

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Lcom/gen5w/launcher/render/KmGuide;->name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 313
    invoke-static {p1, p2}, Lcom/gen5w/launcher/render/KmGuide;->on(J)Z

    move-result v4

    .line 314
    array-length v5, v2

    const/4 v6, 0x5

    if-ge v5, v6, :cond_13a

    .line 315
    sput v7, Lcom/gen5w/launcher/render/KmGuide;->left:I

    .line 326
    :goto_bb
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget v5, Lcom/gen5w/launcher/render/KmGuide;->angle:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, ","

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget v5, Lcom/gen5w/launcher/render/KmGuide;->turn:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, ","

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget v5, Lcom/gen5w/launcher/render/KmGuide;->left:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, ","

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v5, Lcom/gen5w/launcher/render/KmGuide;->name:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_f6

    .line 327
    sput-wide p1, Lcom/gen5w/launcher/render/KmGuide;->toldAt:J

    .line 329
    :cond_f6
    sput-wide p1, Lcom/gen5w/launcher/render/KmGuide;->guideAt:J

    .line 330
    invoke-static {p1, p2}, Lcom/gen5w/launcher/render/KmGuide;->on(J)Z

    move-result v2

    if-ne v4, v2, :cond_137

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget v4, Lcom/gen5w/launcher/render/KmGuide;->angle:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ","

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget v4, Lcom/gen5w/launcher/render/KmGuide;->turn:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ","

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget v4, Lcom/gen5w/launcher/render/KmGuide;->left:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ","

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v4, Lcom/gen5w/launcher/render/KmGuide;->name:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1d

    :cond_137
    move v1, v0

    goto/16 :goto_1d

    .line 318
    :cond_13a
    const/4 v5, 0x1

    :try_start_13b
    aget-object v5, v2, v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    sput v5, Lcom/gen5w/launcher/render/KmGuide;->angle:I

    .line 319
    const/4 v5, 0x2

    aget-object v5, v2, v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    sput v5, Lcom/gen5w/launcher/render/KmGuide;->turn:I

    .line 320
    const/4 v5, 0x3

    aget-object v5, v2, v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    sput v5, Lcom/gen5w/launcher/render/KmGuide;->left:I

    .line 321
    const/4 v5, 0x4

    aget-object v2, v2, v5

    sput-object v2, Lcom/gen5w/launcher/render/KmGuide;->name:Ljava/lang/String;
    :try_end_15a
    .catch Ljava/lang/NumberFormatException; {:try_start_13b .. :try_end_15a} :catch_15c

    goto/16 :goto_bb

    .line 322
    :catch_15c
    move-exception v2

    .line 323
    sput v7, Lcom/gen5w/launcher/render/KmGuide;->left:I

    goto/16 :goto_bb
.end method

.method static low(F)F
    .registers 3

    .prologue
    .line 419
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/KmGuide;->on(J)Z

    move-result v0

    if-eqz v0, :cond_12

    const/high16 v0, 0x42580000    # 54.0f

    sub-float v0, p0, v0

    const/high16 v1, 0x40e00000    # 7.0f

    sub-float p0, v0, v1

    :cond_12
    return p0
.end method

.method static metres(FJ)I
    .registers 10

    .prologue
    .line 347
    sget v0, Lcom/gen5w/launcher/render/KmGuide;->turn:I

    if-gez v0, :cond_6

    const/4 v0, -0x1

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x0

    sget v1, Lcom/gen5w/launcher/render/KmGuide;->turn:I

    const v2, 0x40666666    # 3.6f

    div-float v2, p0, v2

    const/high16 v3, 0x40000000    # 2.0f

    sget-wide v4, Lcom/gen5w/launcher/render/KmGuide;->toldAt:J

    sub-long v4, p1, v4

    long-to-float v4, v4

    const/high16 v5, 0x447a0000    # 1000.0f

    div-float/2addr v4, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    sub-int/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_5
.end method

.method static minutes(II)I
    .registers 9

    .prologue
    const/4 v0, -0x1

    .line 363
    const/16 v1, 0x3e8

    if-lt p0, v1, :cond_7

    if-gtz p1, :cond_8

    .line 373
    :cond_7
    :goto_7
    return v0

    .line 366
    :cond_8
    const/4 v1, 0x2

    new-array v2, v1, [F

    fill-array-data v2, :array_36

    array-length v3, v2

    const/4 v1, 0x0

    :goto_10
    if-ge v1, v3, :cond_7

    aget v4, v2, v1

    .line 367
    int-to-float v5, p1

    mul-float/2addr v4, v5

    .line 368
    int-to-float v5, p0

    const v6, 0x3d75c28f    # 0.06f

    mul-float/2addr v5, v6

    div-float/2addr v5, v4

    .line 369
    const/high16 v6, 0x40c00000    # 6.0f

    cmpl-float v6, v5, v6

    if-ltz v6, :cond_32

    const/high16 v6, 0x42fa0000    # 125.0f

    cmpg-float v5, v5, v6

    if-gtz v5, :cond_32

    .line 370
    const/4 v0, 0x1

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_7

    .line 366
    :cond_32
    add-int/lit8 v1, v1, 0x1

    goto :goto_10

    nop

    :array_36
    .array-data 4
        0x3f800000    # 1.0f
        0x3c888889
    .end array-data
.end method

.method static on(J)Z
    .registers 6

    .prologue
    .line 334
    sget v0, Lcom/gen5w/launcher/render/KmGuide;->left:I

    if-lez v0, :cond_10

    sget-wide v0, Lcom/gen5w/launcher/render/KmGuide;->guideAt:J

    sub-long v0, p0, v0

    const-wide/16 v2, 0x2328

    cmp-long v0, v0, v2

    if-gez v0, :cond_10

    const/4 v0, 0x1

    :goto_f
    return v0

    :cond_10
    const/4 v0, 0x0

    goto :goto_f
.end method

.method static page(Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 162
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->page:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_20

    .line 163
    sput-object p0, Lcom/gen5w/launcher/render/KmGuide;->page:Ljava/lang/String;

    .line 164
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "P|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmGuide;->say(Ljava/lang/String;)V

    .line 166
    :cond_20
    return-void
.end method

.method private static declared-synchronized redraw()V
    .registers 3

    .prologue
    .line 228
    const-class v1, Lcom/gen5w/launcher/render/KmGuide;

    monitor-enter v1

    :try_start_3
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->VIEWS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_9
    :goto_9
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_24

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    .line 229
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 230
    if-eqz v0, :cond_9

    .line 231
    invoke-virtual {v0}, Landroid/view/View;->postInvalidate()V
    :try_end_20
    .catchall {:try_start_3 .. :try_end_20} :catchall_21

    goto :goto_9

    .line 228
    :catchall_21
    move-exception v0

    monitor-exit v1

    throw v0

    .line 234
    :cond_24
    monitor-exit v1

    return-void
.end method

.method static rest()I
    .registers 1

    .prologue
    .line 424
    sget v0, Lcom/gen5w/launcher/render/KmGuide;->left:I

    return v0
.end method

.method static room(Ljava/util/List;Landroid/view/View;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Landroid/graphics/RectF;",
            ">;",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    .prologue
    .line 412
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/KmGuide;->on(J)Z

    move-result v0

    if-eqz v0, :cond_29

    .line 413
    new-instance v0, Landroid/graphics/RectF;

    const/4 v1, 0x0

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v2

    int-to-float v2, v2

    invoke-static {v2}, Lcom/gen5w/launcher/render/KmGuide;->low(F)F

    move-result v2

    const/high16 v3, 0x41600000    # 14.0f

    sub-float/2addr v2, v3

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v4

    int-to-float v4, v4

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 415
    :cond_29
    return-void
.end method

.method static say(Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 149
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->socket:Landroid/net/LocalSocket;

    .line 151
    if-eqz v0, :cond_28

    .line 152
    :try_start_4
    const-class v1, Lcom/gen5w/launcher/render/KmGuide;

    monitor-enter v1
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_7} :catch_2c

    .line 153
    :try_start_7
    invoke-virtual {v0}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "UTF-8"

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/OutputStream;->write([B)V

    .line 154
    monitor-exit v1

    .line 159
    :cond_28
    :goto_28
    return-void

    .line 154
    :catchall_29
    move-exception v0

    monitor-exit v1
    :try_end_2b
    .catchall {:try_start_7 .. :try_end_2b} :catchall_29

    :try_start_2b
    throw v0
    :try_end_2c
    .catch Ljava/lang/Throwable; {:try_start_2b .. :try_end_2c} :catch_2c

    .line 156
    :catch_2c
    move-exception v0

    .line 157
    const-string v1, "KmGuide"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "say: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_28
.end method

.method private static tell(Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 258
    const-string v0, "D|"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 259
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->onDrive:Ljava/lang/Runnable;

    .line 260
    if-eqz v0, :cond_f

    .line 261
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 276
    :cond_f
    :goto_f
    return-void

    .line 263
    :cond_10
    const-string v0, "M|"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_20

    const-string v0, "N|"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 264
    :cond_20
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->onPlay:Lcom/gen5w/launcher/render/KmGuide$Music;

    .line 266
    :try_start_22
    const-string v1, "\\|"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 267
    if-eqz v0, :cond_62

    const-string v2, "M|"

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_62

    .line 268
    const/4 v2, 0x1

    aget-object v2, v1, v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x2

    aget-object v1, v1, v3

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v0, v2, v1}, Lcom/gen5w/launcher/render/KmGuide$Music;->play(II)V
    :try_end_43
    .catch Ljava/lang/RuntimeException; {:try_start_22 .. :try_end_43} :catch_44

    goto :goto_f

    .line 272
    :catch_44
    move-exception v0

    .line 273
    const-string v1, "KmGuide"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_f

    .line 269
    :cond_62
    if-eqz v0, :cond_f

    .line 270
    const/4 v2, 0x1

    :try_start_65
    aget-object v1, v1, v2

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v0, v1}, Lcom/gen5w/launcher/render/KmGuide$Music;->taken(I)V
    :try_end_6e
    .catch Ljava/lang/RuntimeException; {:try_start_65 .. :try_end_6e} :catch_44

    goto :goto_f
.end method

.method private static text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIFZ)V
    .registers 16

    .prologue
    const/4 v7, 0x1

    const v6, 0x3f3851ec    # 0.72f

    .line 473
    sget-object v1, Lcom/gen5w/launcher/render/KmGuide;->P:Landroid/graphics/Paint;

    if-eqz p7, :cond_5f

    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    :goto_a
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 474
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->P:Landroid/graphics/Paint;

    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 475
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->P:Landroid/graphics/Paint;

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setColor(I)V

    .line 476
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->P:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    .line 477
    cmpl-float v1, v0, p6

    if-lez v1, :cond_59

    .line 478
    mul-float v1, v0, v6

    cmpl-float v1, v1, p6

    if-lez v1, :cond_4d

    .line 479
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    sget-object v3, Lcom/gen5w/launcher/render/KmGuide;->P:Landroid/graphics/Paint;

    div-float v4, p6, v6

    sub-float/2addr v4, p4

    const/4 v5, 0x0

    invoke-virtual {v3, p1, v7, v4, v5}, Landroid/graphics/Paint;->breakText(Ljava/lang/String;ZF[F)I

    move-result v3

    invoke-static {v7, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u2026"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 481
    :cond_4d
    sget-object v1, Lcom/gen5w/launcher/render/KmGuide;->P:Landroid/graphics/Paint;

    div-float v0, p6, v0

    invoke-static {v6, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    mul-float/2addr v0, p4

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 483
    :cond_59
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->P:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, p2, p3, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 484
    return-void

    .line 473
    :cond_5f
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    goto :goto_a
.end method

.method static told()Ljava/lang/String;
    .registers 2

    .prologue
    .line 342
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget v1, Lcom/gen5w/launcher/render/KmGuide;->turn:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/gen5w/launcher/render/KmGuide;->left:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static trip(Landroid/os/Bundle;)V
    .registers 5

    .prologue
    const/4 v1, 0x0

    .line 353
    :try_start_1
    const-string v0, "com.hkmc.telematics.gis.extra.DestRemainTime"

    invoke-virtual {p0, v0}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 354
    if-nez v0, :cond_13

    move v0, v1

    :goto_a
    sput v0, Lcom/gen5w/launcher/render/KmGuide;->time:I

    .line 355
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sput-wide v2, Lcom/gen5w/launcher/render/KmGuide;->timeAt:J

    .line 359
    :goto_12
    return-void

    .line 354
    :cond_13
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D
    :try_end_1e
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1e} :catch_21

    move-result-wide v2

    double-to-int v0, v2

    goto :goto_a

    .line 356
    :catch_21
    move-exception v0

    .line 357
    sput v1, Lcom/gen5w/launcher/render/KmGuide;->time:I

    goto :goto_12
.end method

.method static tyres(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .prologue
    .line 378
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->tyres:Ljava/lang/String;

    .line 379
    if-eqz v0, :cond_13

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sget-wide v4, Lcom/gen5w/launcher/render/KmGuide;->tyresAt:J

    sub-long/2addr v2, v4

    const-wide/32 v4, 0x927c0

    cmp-long v1, v2, v4

    if-gez v1, :cond_13

    move-object p0, v0

    :cond_13
    return-object p0
.end method

.method static declared-synchronized want(Landroid/view/View;Z)V
    .registers 5

    .prologue
    .line 106
    const-class v1, Lcom/gen5w/launcher/render/KmGuide;

    monitor-enter v1

    :try_start_3
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->VIEWS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_9
    :goto_9
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_26

    .line 107
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 108
    if-eqz v0, :cond_1f

    if-ne v0, p0, :cond_9

    .line 109
    :cond_1f
    invoke-interface {v2}, Ljava/util/Iterator;->remove()V
    :try_end_22
    .catchall {:try_start_3 .. :try_end_22} :catchall_23

    goto :goto_9

    .line 106
    :catchall_23
    move-exception v0

    monitor-exit v1

    throw v0

    .line 112
    :cond_26
    if-eqz p1, :cond_4c

    .line 113
    :try_start_28
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->VIEWS:Ljava/util/List;

    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 114
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->reader:Ljava/lang/Thread;

    if-nez v0, :cond_4a

    .line 115
    new-instance v0, Lcom/gen5w/launcher/render/KmGuide$1;

    const-string v2, "km-guide"

    invoke-direct {v0, v2}, Lcom/gen5w/launcher/render/KmGuide$1;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/gen5w/launcher/render/KmGuide;->reader:Ljava/lang/Thread;

    .line 121
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->reader:Ljava/lang/Thread;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 122
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->reader:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_4a
    .catchall {:try_start_28 .. :try_end_4a} :catchall_23

    .line 128
    :cond_4a
    :goto_4a
    monitor-exit v1

    return-void

    .line 124
    :cond_4c
    :try_start_4c
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->VIEWS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4a

    .line 125
    const/4 v0, 0x0

    sput-object v0, Lcom/gen5w/launcher/render/KmGuide;->reader:Ljava/lang/Thread;

    .line 126
    sget-object v0, Lcom/gen5w/launcher/render/KmGuide;->socket:Landroid/net/LocalSocket;

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmGuide;->close(Landroid/net/LocalSocket;)V
    :try_end_5c
    .catchall {:try_start_4c .. :try_end_5c} :catchall_23

    goto :goto_4a
.end method

.method static words(I)Ljava/lang/String;
    .registers 2

    .prologue
    .line 468
    const/16 v0, 0x3e8

    if-eq p0, v0, :cond_8

    const/16 v0, 0x3e9

    if-ne p0, v0, :cond_b

    :cond_8
    const-string v0, "\uc720\ud134"

    :goto_a
    return-object v0

    :cond_b
    const/16 v0, 0x7d0

    if-lt p0, v0, :cond_16

    const/16 v0, 0xbb8

    if-ge p0, v0, :cond_16

    const-string v0, "\ud68c\uc804\uad50\ucc28\ub85c"

    goto :goto_a

    :cond_16
    if-ltz p0, :cond_1c

    const/16 v0, 0x167

    if-le p0, v0, :cond_1f

    :cond_1c
    const-string v0, ""

    goto :goto_a

    :cond_1f
    const/16 v0, 0xf

    if-lt p0, v0, :cond_27

    const/16 v0, 0x159

    if-le p0, v0, :cond_2a

    :cond_27
    const-string v0, "\uc9c1\uc9c4"

    goto :goto_a

    .line 469
    :cond_2a
    const/16 v0, 0x32

    if-gt p0, v0, :cond_31

    const-string v0, "\uc624\ub978\ucabd \ubc29\ud5a5"

    goto :goto_a

    :cond_31
    const/16 v0, 0xb4

    if-gt p0, v0, :cond_38

    const-string v0, "\uc6b0\ud68c\uc804"

    goto :goto_a

    :cond_38
    const/16 v0, 0x136

    if-lt p0, v0, :cond_3f

    const-string v0, "\uc67c\ucabd \ubc29\ud5a5"

    goto :goto_a

    :cond_3f
    const-string v0, "\uc88c\ud68c\uc804"

    goto :goto_a
.end method

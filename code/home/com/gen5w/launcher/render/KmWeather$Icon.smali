.class final Lcom/gen5w/launcher/render/KmWeather$Icon;
.super Landroid/graphics/drawable/Drawable;
.source "KmWeather.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/KmWeather;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Icon"
.end annotation


# instance fields
.field final day:Z

.field final kind:I

.field private final line:I

.field final night:Z

.field private final p:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;

.field private final r:Landroid/graphics/RectF;

.field private final sun:I

.field private final water:I


# direct methods
.method constructor <init>(IZZ)V
    .registers 6

    .prologue
    .line 405
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 400
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->p:Landroid/graphics/Paint;

    .line 401
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->path:Landroid/graphics/Path;

    .line 402
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->r:Landroid/graphics/RectF;

    .line 406
    iput p1, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->kind:I

    .line 407
    iput-boolean p2, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->night:Z

    .line 408
    iput-boolean p3, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->day:Z

    .line 409
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 410
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 411
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 412
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->p:Landroid/graphics/Paint;

    const v1, 0x3fd9999a    # 1.7f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 413
    if-eqz p3, :cond_52

    const v0, -0xe1dad3

    :goto_41
    iput v0, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->line:I

    .line 414
    if-eqz p3, :cond_56

    const v0, -0x2688fa

    :goto_48
    iput v0, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->sun:I

    .line 415
    if-eqz p3, :cond_5a

    const v0, -0xfd7b39

    :goto_4f
    iput v0, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->water:I

    .line 416
    return-void

    .line 413
    :cond_52
    const v0, -0x70504

    goto :goto_41

    .line 414
    :cond_56
    const v0, -0x440dc

    goto :goto_48

    .line 415
    :cond_5a
    const v0, -0xc74208

    goto :goto_4f
.end method

.method private cloud(Landroid/graphics/Canvas;FF)V
    .registers 16

    .prologue
    const v11, 0x411ccccd    # 9.8f

    const/high16 v10, 0x41a80000    # 21.0f

    const v9, 0x40b33333    # 5.6f

    const/high16 v8, 0x40400000    # 3.0f

    const/high16 v7, 0x41880000    # 17.0f

    .line 441
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->p:Landroid/graphics/Paint;

    iget v1, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->line:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 442
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 443
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->path:Landroid/graphics/Path;

    const/high16 v1, 0x40e00000    # 7.0f

    add-float/2addr v1, p2

    add-float v2, v7, p3

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 444
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->path:Landroid/graphics/Path;

    const v1, 0x408ccccd    # 4.4f

    add-float/2addr v1, p2

    add-float v2, v7, p3

    add-float v3, v8, p2

    const v4, 0x41733333    # 15.2f

    add-float/2addr v4, p3

    add-float v5, v8, p2

    const v6, 0x4154cccd    # 13.3f

    add-float/2addr v6, p3

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 445
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->path:Landroid/graphics/Path;

    add-float v1, v8, p2

    const v2, 0x4134cccd    # 11.3f

    add-float/2addr v2, p3

    const v3, 0x40933333    # 4.6f

    add-float/2addr v3, p2

    add-float v4, v11, p3

    const v5, 0x40d33333    # 6.6f

    add-float/2addr v5, p2

    add-float v6, v11, p3

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 446
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->path:Landroid/graphics/Path;

    const v1, 0x40e66666    # 7.2f

    add-float/2addr v1, p2

    const v2, 0x40e9999a    # 7.3f

    add-float/2addr v2, p3

    const v3, 0x4114cccd    # 9.3f

    add-float/2addr v3, p2

    add-float v4, v9, p3

    const v5, 0x413e6666    # 11.9f

    add-float/2addr v5, p2

    add-float v6, v9, p3

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 447
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->path:Landroid/graphics/Path;

    const/high16 v1, 0x41700000    # 15.0f

    add-float/2addr v1, p2

    add-float v2, v9, p3

    const v3, 0x4189999a    # 17.2f

    add-float/2addr v3, p2

    const v4, 0x40f9999a    # 7.8f

    add-float/2addr v4, p3

    const/high16 v5, 0x418c0000    # 17.5f

    add-float/2addr v5, p2

    const v6, 0x4129999a    # 10.6f

    add-float/2addr v6, p3

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 448
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->path:Landroid/graphics/Path;

    const/high16 v1, 0x419c0000    # 19.5f

    add-float/2addr v1, p2

    const v2, 0x4129999a    # 10.6f

    add-float/2addr v2, p3

    add-float v3, v10, p2

    const/high16 v4, 0x41400000    # 12.0f

    add-float/2addr v4, p3

    add-float v5, v10, p2

    const v6, 0x415ccccd    # 13.8f

    add-float/2addr v6, p3

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 449
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->path:Landroid/graphics/Path;

    add-float v1, v10, p2

    const v2, 0x4179999a    # 15.6f

    add-float/2addr v2, p3

    const v3, 0x419ccccd    # 19.6f

    add-float/2addr v3, p2

    add-float v4, v7, p3

    const v5, 0x418d999a    # 17.7f

    add-float/2addr v5, p2

    add-float v6, v7, p3

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 450
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 451
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 452
    return-void
.end method

.method private drop(Landroid/graphics/Canvas;F)V
    .registers 9

    .prologue
    .line 454
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->p:Landroid/graphics/Paint;

    iget v1, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->water:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const v2, 0x418ccccd    # 17.6f

    const v0, 0x3fb33333    # 1.4f

    sub-float v3, p2, v0

    const v4, 0x41accccd    # 21.6f

    iget-object v5, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->p:Landroid/graphics/Paint;

    move-object v0, p1

    move v1, p2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private flake(Landroid/graphics/Canvas;F)V
    .registers 12

    .prologue
    const v8, 0x41a73333    # 20.9f

    const v2, 0x419ccccd    # 19.6f

    const v7, 0x41926666    # 18.3f

    const/high16 v3, 0x3fc00000    # 1.5f

    const/high16 v6, 0x3f400000    # 0.75f

    .line 457
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->p:Landroid/graphics/Paint;

    iget v1, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->water:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 458
    sub-float v1, p2, v3

    add-float/2addr v3, p2

    iget-object v5, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->p:Landroid/graphics/Paint;

    move-object v0, p1

    move v4, v2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 459
    sub-float v1, p2, v6

    add-float v3, p2, v6

    iget-object v5, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->p:Landroid/graphics/Paint;

    move-object v0, p1

    move v2, v7

    move v4, v8

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 460
    add-float v1, p2, v6

    sub-float v3, p2, v6

    iget-object v5, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->p:Landroid/graphics/Paint;

    move-object v0, p1

    move v2, v7

    move v4, v8

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 461
    return-void
.end method

.method private sun(Landroid/graphics/Canvas;FFFZ)V
    .registers 13

    .prologue
    .line 419
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->p:Landroid/graphics/Paint;

    iget v1, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->sun:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 420
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->night:Z

    if-eqz v0, :cond_98

    .line 421
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 422
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->path:Landroid/graphics/Path;

    const v1, 0x3eb33333    # 0.35f

    mul-float/2addr v1, p4

    add-float/2addr v1, p2

    const/high16 v2, 0x3fa00000    # 1.25f

    mul-float/2addr v2, p4

    sub-float v2, p3, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 423
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->path:Landroid/graphics/Path;

    const v1, 0x3fd9999a    # 1.7f

    mul-float/2addr v1, p4

    sub-float v1, p2, v1

    const v2, 0x3f8ccccd    # 1.1f

    mul-float/2addr v2, p4

    sub-float v2, p3, v2

    const v3, 0x3fd9999a    # 1.7f

    mul-float/2addr v3, p4

    sub-float v3, p2, v3

    const/high16 v4, 0x3fc00000    # 1.5f

    mul-float/2addr v4, p4

    add-float/2addr v4, p3

    const v5, 0x3e99999a    # 0.3f

    mul-float/2addr v5, p4

    add-float/2addr v5, p2

    const v6, 0x3faccccd    # 1.35f

    mul-float/2addr v6, p4

    add-float/2addr v6, p3

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 424
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->path:Landroid/graphics/Path;

    const v1, 0x3f733333    # 0.95f

    mul-float/2addr v1, p4

    add-float/2addr v1, p2

    const v2, 0x3fa66666    # 1.3f

    mul-float/2addr v2, p4

    add-float/2addr v2, p3

    const v3, 0x3faccccd    # 1.35f

    mul-float/2addr v3, p4

    add-float/2addr v3, p2

    const v4, 0x3f666666    # 0.9f

    mul-float/2addr v4, p4

    add-float/2addr v4, p3

    const/high16 v5, 0x3fc00000    # 1.5f

    mul-float/2addr v5, p4

    add-float/2addr v5, p2

    const v6, 0x3ee66666    # 0.45f

    mul-float/2addr v6, p4

    add-float/2addr v6, p3

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 425
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->path:Landroid/graphics/Path;

    const v1, 0x3dcccccd    # 0.1f

    mul-float/2addr v1, p4

    sub-float v1, p2, v1

    const v2, 0x3f4ccccd    # 0.8f

    mul-float/2addr v2, p4

    add-float/2addr v2, p3

    const v3, 0x3f333333    # 0.7f

    mul-float/2addr v3, p4

    sub-float v3, p2, v3

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v4, p4

    sub-float v4, p3, v4

    const v5, 0x3eb33333    # 0.35f

    mul-float/2addr v5, p4

    add-float/2addr v5, p2

    const/high16 v6, 0x3fa00000    # 1.25f

    mul-float/2addr v6, p4

    sub-float v6, p3, v6

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 426
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 427
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 438
    :cond_97
    return-void

    .line 430
    :cond_98
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->r:Landroid/graphics/RectF;

    sub-float v1, p2, p4

    sub-float v2, p3, p4

    add-float v3, p2, p4

    add-float v4, p3, p4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 431
    if-eqz p5, :cond_cb

    iget-object v1, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->r:Landroid/graphics/RectF;

    const/high16 v2, 0x43160000    # 150.0f

    const/high16 v3, 0x43480000    # 200.0f

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->p:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 432
    :goto_b4
    const/4 v0, 0x0

    move v6, v0

    :goto_b6
    const/16 v0, 0x8

    if-ge v6, v0, :cond_97

    .line 433
    if-eqz p5, :cond_d3

    if-eqz v6, :cond_c7

    const/4 v0, 0x1

    if-eq v6, v0, :cond_c7

    const/4 v0, 0x2

    if-eq v6, v0, :cond_c7

    const/4 v0, 0x3

    if-ne v6, v0, :cond_d3

    .line 432
    :cond_c7
    :goto_c7
    add-int/lit8 v0, v6, 0x1

    move v6, v0

    goto :goto_b6

    .line 431
    :cond_cb
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->r:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_b4

    .line 434
    :cond_d3
    mul-int/lit8 v0, v6, 0x2d

    int-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    .line 435
    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    double-to-float v3, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float v0, v0

    .line 436
    const/high16 v1, 0x40000000    # 2.0f

    add-float/2addr v1, p4

    mul-float/2addr v1, v3

    add-float/2addr v1, p2

    const/high16 v2, 0x40000000    # 2.0f

    add-float/2addr v2, p4

    mul-float/2addr v2, v0

    add-float/2addr v2, p3

    const v4, 0x40733333    # 3.8f

    add-float/2addr v4, p4

    mul-float/2addr v3, v4

    add-float/2addr v3, p2

    const v4, 0x40733333    # 3.8f

    add-float/2addr v4, p4

    mul-float/2addr v0, v4

    add-float v4, p3, v0

    iget-object v5, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->p:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_c7
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .registers 12

    .prologue
    const/high16 v3, 0x41980000    # 19.0f

    const/high16 v2, 0x41400000    # 12.0f

    const/high16 v7, 0x41080000    # 8.5f

    const/high16 v6, -0x3fe00000    # -2.5f

    const/4 v5, 0x0

    .line 464
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/KmWeather$Icon;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 465
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 466
    iget v1, v0, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    iget v4, v0, Landroid/graphics/Rect;->top:I

    int-to-float v4, v4

    invoke-virtual {p1, v1, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 467
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    const/high16 v4, 0x41c00000    # 24.0f

    div-float/2addr v1, v4

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    int-to-float v0, v0

    const/high16 v4, 0x41c00000    # 24.0f

    div-float/2addr v0, v4

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Canvas;->scale(FF)V

    .line 468
    iget v0, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->kind:I

    packed-switch v0, :pswitch_data_10a

    .line 489
    :goto_31
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 490
    return-void

    .line 469
    :pswitch_35
    const v4, 0x408ccccd    # 4.4f

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v3, v2

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/KmWeather$Icon;->sun(Landroid/graphics/Canvas;FFFZ)V

    goto :goto_31

    .line 470
    :pswitch_40
    const v4, 0x4059999a    # 3.4f

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p1

    move v2, v7

    move v3, v7

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/KmWeather$Icon;->sun(Landroid/graphics/Canvas;FFFZ)V

    const/high16 v0, 0x3fc00000    # 1.5f

    const/high16 v1, 0x40400000    # 3.0f

    invoke-direct {p0, p1, v0, v1}, Lcom/gen5w/launcher/render/KmWeather$Icon;->cloud(Landroid/graphics/Canvas;FF)V

    goto :goto_31

    .line 471
    :pswitch_53
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-direct {p0, p1, v5, v0}, Lcom/gen5w/launcher/render/KmWeather$Icon;->cloud(Landroid/graphics/Canvas;FF)V

    goto :goto_31

    .line 472
    :pswitch_59
    invoke-direct {p0, p1, v5, v6}, Lcom/gen5w/launcher/render/KmWeather$Icon;->cloud(Landroid/graphics/Canvas;FF)V

    invoke-direct {p0, p1, v7}, Lcom/gen5w/launcher/render/KmWeather$Icon;->drop(Landroid/graphics/Canvas;F)V

    const v0, 0x414b3333    # 12.7f

    invoke-direct {p0, p1, v0}, Lcom/gen5w/launcher/render/KmWeather$Icon;->drop(Landroid/graphics/Canvas;F)V

    const v0, 0x41873333    # 16.9f

    invoke-direct {p0, p1, v0}, Lcom/gen5w/launcher/render/KmWeather$Icon;->drop(Landroid/graphics/Canvas;F)V

    goto :goto_31

    .line 473
    :pswitch_6c
    invoke-direct {p0, p1, v5, v6}, Lcom/gen5w/launcher/render/KmWeather$Icon;->cloud(Landroid/graphics/Canvas;FF)V

    const/high16 v0, 0x40f00000    # 7.5f

    invoke-direct {p0, p1, v0}, Lcom/gen5w/launcher/render/KmWeather$Icon;->flake(Landroid/graphics/Canvas;F)V

    invoke-direct {p0, p1, v2}, Lcom/gen5w/launcher/render/KmWeather$Icon;->flake(Landroid/graphics/Canvas;F)V

    const/high16 v0, 0x41840000    # 16.5f

    invoke-direct {p0, p1, v0}, Lcom/gen5w/launcher/render/KmWeather$Icon;->flake(Landroid/graphics/Canvas;F)V

    goto :goto_31

    .line 474
    :pswitch_7d
    invoke-direct {p0, p1, v5, v6}, Lcom/gen5w/launcher/render/KmWeather$Icon;->cloud(Landroid/graphics/Canvas;FF)V

    const v0, 0x41133333    # 9.2f

    invoke-direct {p0, p1, v0}, Lcom/gen5w/launcher/render/KmWeather$Icon;->drop(Landroid/graphics/Canvas;F)V

    const v0, 0x41733333    # 15.2f

    invoke-direct {p0, p1, v0}, Lcom/gen5w/launcher/render/KmWeather$Icon;->flake(Landroid/graphics/Canvas;F)V

    goto :goto_31

    .line 476
    :pswitch_8d
    invoke-direct {p0, p1, v5, v6}, Lcom/gen5w/launcher/render/KmWeather$Icon;->cloud(Landroid/graphics/Canvas;FF)V

    .line 477
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->p:Landroid/graphics/Paint;

    iget v1, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->sun:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 478
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 479
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->path:Landroid/graphics/Path;

    const/high16 v1, 0x41500000    # 13.0f

    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->path:Landroid/graphics/Path;

    const v1, 0x41233333    # 10.2f

    const v2, 0x418ccccd    # 17.6f

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->path:Landroid/graphics/Path;

    const v1, 0x4159999a    # 13.6f

    const v2, 0x418ccccd    # 17.6f

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->path:Landroid/graphics/Path;

    const v1, 0x41366666    # 11.4f

    const/high16 v2, 0x41b00000    # 22.0f

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 480
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_31

    .line 483
    :pswitch_ce
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->p:Landroid/graphics/Paint;

    iget v1, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->line:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 484
    const/high16 v1, 0x40a00000    # 5.0f

    const/high16 v2, 0x40e00000    # 7.0f

    const/high16 v4, 0x40e00000    # 7.0f

    iget-object v5, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->p:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const/high16 v5, 0x40400000    # 3.0f

    const/high16 v6, 0x41300000    # 11.0f

    const/high16 v7, 0x41800000    # 16.0f

    const/high16 v8, 0x41300000    # 11.0f

    iget-object v9, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->p:Landroid/graphics/Paint;

    move-object v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 485
    const/high16 v5, 0x41000000    # 8.0f

    const/high16 v6, 0x41700000    # 15.0f

    const/high16 v7, 0x41a80000    # 21.0f

    const/high16 v8, 0x41700000    # 15.0f

    iget-object v9, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->p:Landroid/graphics/Paint;

    move-object v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const/high16 v2, 0x40a00000    # 5.0f

    const/high16 v4, 0x41880000    # 17.0f

    iget-object v6, p0, Lcom/gen5w/launcher/render/KmWeather$Icon;->p:Landroid/graphics/Paint;

    move-object v1, p1

    move v5, v3

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_31

    .line 468
    :pswitch_data_10a
    .packed-switch 0x1
        :pswitch_35
        :pswitch_40
        :pswitch_53
        :pswitch_59
        :pswitch_6c
        :pswitch_7d
        :pswitch_8d
        :pswitch_ce
    .end packed-switch
.end method

.method public getOpacity()I
    .registers 2

    .prologue
    .line 494
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .registers 2

    .prologue
    .line 492
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 2

    .prologue
    .line 493
    return-void
.end method

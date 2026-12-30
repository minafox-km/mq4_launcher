.class final Lcom/gen5w/launcher/render/RadioCard$Mute;
.super Landroid/view/View;
.source "RadioCard.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/RadioCard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Mute"
.end annotation


# instance fields
.field private final f:Landroid/graphics/Paint;

.field private final fill:I

.field private final horn:Landroid/graphics/Path;

.field private final ink:I

.field private on:Z

.field private final q:Landroid/graphics/RectF;

.field private final s:Landroid/graphics/Paint;

.field private sound:Z


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .registers 9

    .prologue
    const/high16 v5, 0x41480000    # 12.5f

    const/high16 v4, 0x41180000    # 9.5f

    const/high16 v3, 0x40f00000    # 7.5f

    const/high16 v2, 0x40800000    # 4.0f

    const/4 v1, 0x1

    .line 376
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 369
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/RadioCard$Mute;->f:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/RadioCard$Mute;->s:Landroid/graphics/Paint;

    .line 370
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/RadioCard$Mute;->horn:Landroid/graphics/Path;

    .line 371
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/RadioCard$Mute;->q:Landroid/graphics/RectF;

    .line 373
    iput-boolean v1, p0, Lcom/gen5w/launcher/render/RadioCard$Mute;->sound:Z

    .line 377
    const/high16 v0, -0x1000000

    or-int/2addr v0, p2

    iput v0, p0, Lcom/gen5w/launcher/render/RadioCard$Mute;->fill:I

    .line 378
    iget v0, p0, Lcom/gen5w/launcher/render/RadioCard$Mute;->fill:I

    shr-int/lit8 v0, v0, 0x10

    and-int/lit16 v0, v0, 0xff

    mul-int/lit8 v0, v0, 0x3

    iget v1, p0, Lcom/gen5w/launcher/render/RadioCard$Mute;->fill:I

    shr-int/lit8 v1, v1, 0x8

    and-int/lit16 v1, v1, 0xff

    mul-int/lit8 v1, v1, 0x6

    add-int/2addr v0, v1

    iget v1, p0, Lcom/gen5w/launcher/render/RadioCard$Mute;->fill:I

    and-int/lit16 v1, v1, 0xff

    add-int/2addr v0, v1

    div-int/lit8 v0, v0, 0xa

    .line 379
    const/16 v1, 0x6e

    if-le v0, v1, :cond_a5

    const v0, -0xf4ede0

    :goto_4e
    iput v0, p0, Lcom/gen5w/launcher/render/RadioCard$Mute;->ink:I

    .line 380
    iget-object v0, p0, Lcom/gen5w/launcher/render/RadioCard$Mute;->s:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 381
    iget-object v0, p0, Lcom/gen5w/launcher/render/RadioCard$Mute;->s:Landroid/graphics/Paint;

    const v1, 0x40066666    # 2.1f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 382
    iget-object v0, p0, Lcom/gen5w/launcher/render/RadioCard$Mute;->s:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 383
    iget-object v0, p0, Lcom/gen5w/launcher/render/RadioCard$Mute;->s:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 384
    iget-object v0, p0, Lcom/gen5w/launcher/render/RadioCard$Mute;->horn:Landroid/graphics/Path;

    invoke-virtual {v0, v2, v4}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v0, p0, Lcom/gen5w/launcher/render/RadioCard$Mute;->horn:Landroid/graphics/Path;

    const/high16 v1, 0x41680000    # 14.5f

    invoke-virtual {v0, v2, v1}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Lcom/gen5w/launcher/render/RadioCard$Mute;->horn:Landroid/graphics/Path;

    const/high16 v1, 0x41680000    # 14.5f

    invoke-virtual {v0, v3, v1}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Lcom/gen5w/launcher/render/RadioCard$Mute;->horn:Landroid/graphics/Path;

    const/high16 v1, 0x41940000    # 18.5f

    invoke-virtual {v0, v5, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 385
    iget-object v0, p0, Lcom/gen5w/launcher/render/RadioCard$Mute;->horn:Landroid/graphics/Path;

    const/high16 v1, 0x40b00000    # 5.5f

    invoke-virtual {v0, v5, v1}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Lcom/gen5w/launcher/render/RadioCard$Mute;->horn:Landroid/graphics/Path;

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Lcom/gen5w/launcher/render/RadioCard$Mute;->horn:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 386
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lcom/gen5w/launcher/render/RadioCard$Mute;->setVisibility(I)V

    .line 387
    # getter for: Lcom/gen5w/launcher/render/RadioCard;->MUTES:Lcom/gen5w/launcher/render/Live;
    invoke-static {}, Lcom/gen5w/launcher/render/RadioCard;->access$000()Lcom/gen5w/launcher/render/Live;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/gen5w/launcher/render/Live;->add(Ljava/lang/Object;)V

    .line 388
    return-void

    .line 379
    :cond_a5
    const/4 v0, -0x1

    goto :goto_4e
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 13

    .prologue
    const/high16 v10, 0x41400000    # 12.0f

    const v9, 0x4119999a    # 9.6f

    const/high16 v2, -0x3dcc0000    # -45.0f

    const/high16 v8, 0x41a80000    # 21.0f

    const/high16 v7, 0x40000000    # 2.0f

    .line 402
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/RadioCard$Mute;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/RadioCard$Mute;->getHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 403
    const/4 v3, 0x0

    cmpg-float v3, v1, v3

    if-gtz v3, :cond_1f

    .line 424
    :goto_1e
    return-void

    .line 404
    :cond_1f
    iget-object v3, p0, Lcom/gen5w/launcher/render/RadioCard$Mute;->f:Landroid/graphics/Paint;

    iget v4, p0, Lcom/gen5w/launcher/render/RadioCard$Mute;->fill:I

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 405
    div-float v3, v0, v7

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/RadioCard$Mute;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v7

    div-float v5, v1, v7

    iget-object v6, p0, Lcom/gen5w/launcher/render/RadioCard$Mute;->f:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4, v5, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 406
    const/high16 v3, 0x41b00000    # 22.0f

    mul-float/2addr v1, v3

    const/high16 v3, 0x42400000    # 48.0f

    div-float/2addr v1, v3

    const/high16 v3, 0x41c00000    # 24.0f

    div-float/2addr v1, v3

    .line 407
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 408
    div-float/2addr v0, v7

    mul-float v3, v10, v1

    sub-float/2addr v0, v3

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/RadioCard$Mute;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v7

    mul-float v4, v10, v1

    sub-float/2addr v3, v4

    invoke-virtual {p1, v0, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 409
    invoke-virtual {p1, v1, v1}, Landroid/graphics/Canvas;->scale(FF)V

    .line 410
    iget-object v0, p0, Lcom/gen5w/launcher/render/RadioCard$Mute;->f:Landroid/graphics/Paint;

    iget v1, p0, Lcom/gen5w/launcher/render/RadioCard$Mute;->ink:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 411
    iget-object v0, p0, Lcom/gen5w/launcher/render/RadioCard$Mute;->s:Landroid/graphics/Paint;

    iget v1, p0, Lcom/gen5w/launcher/render/RadioCard$Mute;->ink:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 412
    iget-object v0, p0, Lcom/gen5w/launcher/render/RadioCard$Mute;->horn:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/gen5w/launcher/render/RadioCard$Mute;->f:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 413
    iget-object v0, p0, Lcom/gen5w/launcher/render/RadioCard$Mute;->horn:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/gen5w/launcher/render/RadioCard$Mute;->s:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 414
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/RadioCard$Mute;->sound:Z

    if-eqz v0, :cond_a9

    .line 415
    iget-object v0, p0, Lcom/gen5w/launcher/render/RadioCard$Mute;->q:Landroid/graphics/RectF;

    const/high16 v1, 0x41380000    # 11.5f

    const/high16 v3, 0x41000000    # 8.0f

    const/high16 v4, 0x418c0000    # 17.5f

    const/high16 v5, 0x41800000    # 16.0f

    invoke-virtual {v0, v1, v3, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 416
    iget-object v1, p0, Lcom/gen5w/launcher/render/RadioCard$Mute;->q:Landroid/graphics/RectF;

    const/high16 v3, 0x42b40000    # 90.0f

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/gen5w/launcher/render/RadioCard$Mute;->s:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 417
    iget-object v0, p0, Lcom/gen5w/launcher/render/RadioCard$Mute;->q:Landroid/graphics/RectF;

    const/high16 v1, 0x41200000    # 10.0f

    const v3, 0x40866666    # 4.2f

    const v4, 0x419e6666    # 19.8f

    invoke-virtual {v0, v1, v3, v8, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 418
    iget-object v1, p0, Lcom/gen5w/launcher/render/RadioCard$Mute;->q:Landroid/graphics/RectF;

    const/high16 v3, 0x42b40000    # 90.0f

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/gen5w/launcher/render/RadioCard$Mute;->s:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 423
    :goto_a4
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    goto/16 :goto_1e

    .line 420
    :cond_a9
    const v1, 0x4181999a    # 16.2f

    const v4, 0x41666666    # 14.4f

    iget-object v5, p0, Lcom/gen5w/launcher/render/RadioCard$Mute;->s:Landroid/graphics/Paint;

    move-object v0, p1

    move v2, v9

    move v3, v8

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 421
    const v3, 0x4181999a    # 16.2f

    const v4, 0x41666666    # 14.4f

    iget-object v5, p0, Lcom/gen5w/launcher/render/RadioCard$Mute;->s:Landroid/graphics/Paint;

    move-object v0, p1

    move v1, v8

    move v2, v9

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_a4
.end method

.method set(ZZ)V
    .registers 4

    .prologue
    .line 391
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/RadioCard$Mute;->on:Z

    if-eq p1, v0, :cond_c

    .line 392
    iput-boolean p1, p0, Lcom/gen5w/launcher/render/RadioCard$Mute;->on:Z

    .line 393
    if-eqz p1, :cond_16

    const/4 v0, 0x0

    :goto_9
    invoke-virtual {p0, v0}, Lcom/gen5w/launcher/render/RadioCard$Mute;->setVisibility(I)V

    .line 395
    :cond_c
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/RadioCard$Mute;->sound:Z

    if-eq p2, v0, :cond_15

    .line 396
    iput-boolean p2, p0, Lcom/gen5w/launcher/render/RadioCard$Mute;->sound:Z

    .line 397
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/RadioCard$Mute;->invalidate()V

    .line 399
    :cond_15
    return-void

    .line 393
    :cond_16
    const/16 v0, 0x8

    goto :goto_9
.end method

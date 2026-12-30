.class final Lcom/gen5w/launcher/render/KmDial$Card;
.super Landroid/view/View;
.source "KmDial.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/KmDial;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Card"
.end annotation


# static fields
.field private static final DROP:I = 0x2

.field private static final TAKE:I = 0x3


# instance fields
.field private final bold:Landroid/graphics/Typeface;

.field private held:I

.field private own:Z

.field private final p:Landroid/graphics/Paint;

.field private final phone:Landroid/graphics/Path;

.field private final plain:Landroid/graphics/Typeface;

.field private final r:Landroid/graphics/RectF;

.field private ring:Z

.field private sent:I

.field private sentAt:J

.field private since:J


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 14

    .prologue
    const/high16 v3, 0x41c00000    # 24.0f

    const/high16 v11, 0x41500000    # 13.0f

    const/high16 v1, -0x3e400000    # -24.0f

    const/high16 v10, -0x3ef00000    # -9.0f

    const/high16 v9, 0x41100000    # 9.0f

    .line 282
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 268
    new-instance v0, Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/KmDial$Card;->p:Landroid/graphics/Paint;

    .line 269
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/KmDial$Card;->r:Landroid/graphics/RectF;

    .line 270
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/KmDial$Card;->phone:Landroid/graphics/Path;

    .line 271
    const-string v0, "sans-serif"

    const/4 v2, 0x1

    invoke-static {v0, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/render/KmDial$Card;->bold:Landroid/graphics/Typeface;

    .line 272
    const-string v0, "sans-serif"

    const/4 v2, 0x0

    invoke-static {v0, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/render/KmDial$Card;->plain:Landroid/graphics/Typeface;

    .line 273
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gen5w/launcher/render/KmDial$Card;->ring:Z

    .line 284
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmDial$Card;->phone:Landroid/graphics/Path;

    const/high16 v2, 0x40800000    # 4.0f

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 285
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmDial$Card;->phone:Landroid/graphics/Path;

    const/high16 v2, -0x3ec00000    # -12.0f

    const/high16 v4, -0x3ec00000    # -12.0f

    const/high16 v6, 0x40800000    # 4.0f

    move v5, v3

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 286
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmDial$Card;->phone:Landroid/graphics/Path;

    invoke-virtual {v0, v3, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 287
    iget-object v2, p0, Lcom/gen5w/launcher/render/KmDial$Card;->phone:Landroid/graphics/Path;

    const/high16 v4, 0x41400000    # 12.0f

    const/high16 v5, 0x41b00000    # 22.0f

    const/high16 v7, 0x41980000    # 19.0f

    move v6, v11

    move v8, v11

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 288
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmDial$Card;->phone:Landroid/graphics/Path;

    const/high16 v2, 0x41400000    # 12.0f

    const/high16 v3, 0x41300000    # 11.0f

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 289
    iget-object v2, p0, Lcom/gen5w/launcher/render/KmDial$Card;->phone:Landroid/graphics/Path;

    const/high16 v4, 0x41200000    # 10.0f

    const/high16 v6, 0x41000000    # 8.0f

    const/high16 v8, 0x40a00000    # 5.0f

    move v3, v9

    move v5, v9

    move v7, v9

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 290
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmDial$Card;->phone:Landroid/graphics/Path;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v9, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 291
    iget-object v2, p0, Lcom/gen5w/launcher/render/KmDial$Card;->phone:Landroid/graphics/Path;

    const/high16 v3, 0x40400000    # 3.0f

    const/high16 v4, -0x40800000    # -1.0f

    const/high16 v5, -0x3fc00000    # -3.0f

    const/high16 v6, -0x40800000    # -1.0f

    const/high16 v8, 0x3f800000    # 1.0f

    move v7, v10

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 292
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmDial$Card;->phone:Landroid/graphics/Path;

    const/high16 v2, 0x40a00000    # 5.0f

    invoke-virtual {v0, v10, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 293
    iget-object v2, p0, Lcom/gen5w/launcher/render/KmDial$Card;->phone:Landroid/graphics/Path;

    const/high16 v4, 0x41000000    # 8.0f

    const/high16 v6, 0x41200000    # 10.0f

    const/high16 v7, -0x3ec00000    # -12.0f

    const/high16 v8, 0x41300000    # 11.0f

    move v3, v10

    move v5, v10

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 294
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmDial$Card;->phone:Landroid/graphics/Path;

    const/high16 v2, -0x3e680000    # -19.0f

    invoke-virtual {v0, v2, v11}, Landroid/graphics/Path;->lineTo(FF)V

    .line 295
    iget-object v2, p0, Lcom/gen5w/launcher/render/KmDial$Card;->phone:Landroid/graphics/Path;

    const/high16 v3, -0x3e500000    # -22.0f

    const/high16 v6, 0x41400000    # 12.0f

    move v4, v11

    move v5, v1

    move v7, v1

    move v8, v9

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 296
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmDial$Card;->phone:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 297
    return-void
.end method

.method static synthetic access$102(Lcom/gen5w/launcher/render/KmDial$Card;Z)Z
    .registers 2

    .prologue
    .line 265
    iput-boolean p1, p0, Lcom/gen5w/launcher/render/KmDial$Card;->own:Z

    return p1
.end method

.method private button(Landroid/graphics/Canvas;III)V
    .registers 10

    .prologue
    const v4, 0x3f947ae1    # 1.16f

    .line 379
    invoke-direct {p0, p2}, Lcom/gen5w/launcher/render/KmDial$Card;->place(I)Z

    move-result v0

    if-nez v0, :cond_a

    .line 395
    :goto_9
    return-void

    .line 382
    :cond_a
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmDial$Card;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 383
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmDial$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 384
    iget-object v1, p0, Lcom/gen5w/launcher/render/KmDial$Card;->p:Landroid/graphics/Paint;

    iget v0, p0, Lcom/gen5w/launcher/render/KmDial$Card;->held:I

    if-ne v0, p2, :cond_68

    const/16 v0, 0xaa

    :goto_1e
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 385
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmDial$Card;->r:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    iget-object v1, p0, Lcom/gen5w/launcher/render/KmDial$Card;->r:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    iget-object v2, p0, Lcom/gen5w/launcher/render/KmDial$Card;->r:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    iget-object v3, p0, Lcom/gen5w/launcher/render/KmDial$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 386
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmDial$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setColor(I)V

    .line 387
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 388
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmDial$Card;->r:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    iget-object v1, p0, Lcom/gen5w/launcher/render/KmDial$Card;->r:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 389
    const/4 v0, 0x3

    if-ne p2, v0, :cond_5a

    .line 390
    const/high16 v0, -0x3cf90000    # -135.0f

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->rotate(F)V

    .line 392
    :cond_5a
    invoke-virtual {p1, v4, v4}, Landroid/graphics/Canvas;->scale(FF)V

    .line 393
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmDial$Card;->phone:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/gen5w/launcher/render/KmDial$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 394
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    goto :goto_9

    .line 384
    :cond_68
    const/16 v0, 0xff

    goto :goto_1e
.end method

.method private fit(Ljava/lang/String;F)Ljava/lang/String;
    .registers 8

    .prologue
    const/4 v4, 0x0

    .line 351
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmDial$Card;->p:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/gen5w/launcher/render/KmDial$Card;->bold:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 352
    const/high16 v0, 0x42280000    # 42.0f

    .line 353
    iget-object v1, p0, Lcom/gen5w/launcher/render/KmDial$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 354
    :goto_f
    const/high16 v1, 0x41e00000    # 28.0f

    cmpl-float v1, v0, v1

    if-lez v1, :cond_28

    iget-object v1, p0, Lcom/gen5w/launcher/render/KmDial$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    cmpl-float v1, v1, p2

    if-lez v1, :cond_28

    .line 355
    const/high16 v1, 0x40000000    # 2.0f

    sub-float/2addr v0, v1

    .line 356
    iget-object v1, p0, Lcom/gen5w/launcher/render/KmDial$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    goto :goto_f

    .line 358
    :cond_28
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmDial$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    cmpg-float v0, v0, p2

    if-gtz v0, :cond_33

    .line 365
    :goto_32
    return-object p1

    .line 361
    :cond_33
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    .line 362
    :goto_37
    const/4 v1, 0x1

    if-le v0, v1, :cond_62

    iget-object v1, p0, Lcom/gen5w/launcher/render/KmDial$Card;->p:Landroid/graphics/Paint;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v4, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\u2026"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    cmpl-float v1, v1, p2

    if-lez v1, :cond_62

    .line 363
    add-int/lit8 v0, v0, -0x1

    goto :goto_37

    .line 365
    :cond_62
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v4, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u2026"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_32
.end method

.method private hit(FF)I
    .registers 8

    .prologue
    const/high16 v4, 0x40e00000    # 7.0f

    .line 319
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/KmDial$Card;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x44020000    # 520.0f

    div-float v1, v0, v1

    .line 320
    const/4 v0, 0x3

    :goto_c
    const/4 v2, 0x2

    if-lt v0, v2, :cond_3f

    .line 321
    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/KmDial$Card;->place(I)Z

    move-result v2

    if-eqz v2, :cond_3c

    div-float v2, p1, v1

    iget-object v3, p0, Lcom/gen5w/launcher/render/KmDial$Card;->r:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    sub-float/2addr v3, v4

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_3c

    div-float v2, p1, v1

    iget-object v3, p0, Lcom/gen5w/launcher/render/KmDial$Card;->r:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    add-float/2addr v3, v4

    cmpg-float v2, v2, v3

    if-gtz v2, :cond_3c

    div-float v2, p2, v1

    const/high16 v3, 0x41000000    # 8.0f

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_3c

    div-float v2, p2, v1

    const/high16 v3, 0x42e80000    # 116.0f

    cmpg-float v2, v2, v3

    if-gtz v2, :cond_3c

    .line 325
    :goto_3b
    return v0

    .line 320
    :cond_3c
    add-int/lit8 v0, v0, -0x1

    goto :goto_c

    .line 325
    :cond_3f
    const/4 v0, 0x0

    goto :goto_3b
.end method

.method private place(I)Z
    .registers 9

    .prologue
    const/4 v6, 0x2

    const/high16 v5, 0x42780000    # 62.0f

    .line 312
    if-ne p1, v6, :cond_20

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/KmDial$Card;->ring:Z

    if-eqz v0, :cond_20

    const/high16 v0, 0x43b30000    # 358.0f

    .line 313
    :goto_b
    const/high16 v1, 0x422c0000    # 43.0f

    .line 314
    iget-object v2, p0, Lcom/gen5w/launcher/render/KmDial$Card;->r:Landroid/graphics/RectF;

    sub-float v3, v0, v1

    sub-float v4, v5, v1

    add-float/2addr v0, v1

    add-float/2addr v1, v5

    invoke-virtual {v2, v3, v4, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 315
    if-eq p1, v6, :cond_1e

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/KmDial$Card;->ring:Z

    if-eqz v0, :cond_23

    :cond_1e
    const/4 v0, 0x1

    :goto_1f
    return v0

    .line 312
    :cond_20
    const/high16 v0, 0x43e60000    # 460.0f

    goto :goto_b

    .line 315
    :cond_23
    const/4 v0, 0x0

    goto :goto_1f
.end method

.method private write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZZ)V
    .registers 11

    .prologue
    .line 369
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmDial$Card;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 370
    iget-object v1, p0, Lcom/gen5w/launcher/render/KmDial$Card;->p:Landroid/graphics/Paint;

    if-eqz p7, :cond_29

    iget-object v0, p0, Lcom/gen5w/launcher/render/KmDial$Card;->bold:Landroid/graphics/Typeface;

    :goto_d
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 371
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmDial$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 372
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmDial$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p6}, Landroid/graphics/Paint;->setColor(I)V

    .line 373
    iget-object v1, p0, Lcom/gen5w/launcher/render/KmDial$Card;->p:Landroid/graphics/Paint;

    if-eqz p8, :cond_2c

    sget-object v0, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    :goto_20
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 374
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmDial$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 375
    return-void

    .line 370
    :cond_29
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmDial$Card;->plain:Landroid/graphics/Typeface;

    goto :goto_d

    .line 373
    :cond_2c
    sget-object v0, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    goto :goto_20
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 20

    .prologue
    .line 399
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v16

    .line 400
    invoke-static {}, Lcom/gen5w/launcher/render/DayTheme;->isDay()Z

    move-result v3

    .line 401
    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/render/KmDial$Card;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const/high16 v4, 0x44020000    # 520.0f

    div-float/2addr v2, v4

    .line 402
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 403
    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v2}, Landroid/graphics/Canvas;->scale(FF)V

    .line 404
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/KmDial$Card;->r:Landroid/graphics/RectF;

    const/high16 v4, 0x40000000    # 2.0f

    const/high16 v5, 0x40000000    # 2.0f

    const v6, 0x44018000    # 518.0f

    const/high16 v7, 0x42f40000    # 122.0f

    invoke-virtual {v2, v4, v5, v6, v7}, Landroid/graphics/RectF;->set(FFFF)V

    .line 405
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/KmDial$Card;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 406
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/gen5w/launcher/render/KmDial$Card;->p:Landroid/graphics/Paint;

    if-eqz v3, :cond_175

    const v2, -0x5000001

    :goto_3a
    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 407
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/KmDial$Card;->r:Landroid/graphics/RectF;

    const/high16 v4, 0x41f00000    # 30.0f

    const/high16 v5, 0x41f00000    # 30.0f

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/gen5w/launcher/render/KmDial$Card;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v4, v5, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 408
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/KmDial$Card;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 409
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/KmDial$Card;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x40000000    # 2.0f

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 410
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/gen5w/launcher/render/KmDial$Card;->p:Landroid/graphics/Paint;

    if-eqz v3, :cond_17a

    const v2, -0x302922

    :goto_69
    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 411
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/KmDial$Card;->r:Landroid/graphics/RectF;

    const/high16 v4, 0x41f00000    # 30.0f

    const/high16 v5, 0x41f00000    # 30.0f

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/gen5w/launcher/render/KmDial$Card;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v4, v5, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 412
    if-eqz v3, :cond_17f

    const v8, -0xe9e3dc

    .line 413
    :goto_82
    if-eqz v3, :cond_184

    const v2, -0xaa9f94

    move v11, v2

    .line 414
    :goto_88
    move-object/from16 v0, p0

    iget v2, v0, Lcom/gen5w/launcher/render/KmDial$Card;->sent:I

    if-eqz v2, :cond_18a

    move-object/from16 v0, p0

    iget-wide v2, v0, Lcom/gen5w/launcher/render/KmDial$Card;->sentAt:J

    sub-long v2, v16, v2

    const-wide/16 v4, 0xfa0

    cmp-long v2, v2, v4

    if-gez v2, :cond_18a

    const/4 v2, 0x1

    move v12, v2

    .line 415
    :goto_9c
    const-wide/16 v2, 0x0

    move-object/from16 v0, p0

    iget-wide v4, v0, Lcom/gen5w/launcher/render/KmDial$Card;->since:J

    sub-long v4, v16, v4

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    .line 416
    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v5, "%d:%02d"

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    const/4 v7, 0x0

    const-wide/16 v14, 0x3c

    div-long v14, v2, v14

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    aput-object v9, v6, v7

    const/4 v7, 0x1

    const-wide/16 v14, 0x3c

    rem-long/2addr v2, v14

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, v6, v7

    invoke-static {v4, v5, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    .line 417
    if-eqz v12, :cond_193

    move-object/from16 v0, p0

    iget v2, v0, Lcom/gen5w/launcher/render/KmDial$Card;->sent:I

    const/4 v3, 0x3

    if-ne v2, v3, :cond_18e

    const-string v2, "\ubc1b\ub294 \uc911"

    move-object v13, v2

    .line 418
    :goto_d7
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/gen5w/launcher/render/KmDial$Card;->ring:Z

    if-eqz v2, :cond_1ae

    const/16 v2, 0x13b

    :goto_df
    add-int/lit8 v2, v2, -0x1e

    add-int/lit8 v2, v2, -0xc

    int-to-float v2, v2

    .line 419
    # getter for: Lcom/gen5w/launcher/render/KmDial;->name:Ljava/lang/String;
    invoke-static {}, Lcom/gen5w/launcher/render/KmDial;->access$300()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_1cb

    .line 420
    # getter for: Lcom/gen5w/launcher/render/KmDial;->name:Ljava/lang/String;
    invoke-static {}, Lcom/gen5w/launcher/render/KmDial;->access$300()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v0, p0

    invoke-direct {v0, v3, v2}, Lcom/gen5w/launcher/render/KmDial$Card;->fit(Ljava/lang/String;F)Ljava/lang/String;

    move-result-object v4

    const/high16 v5, 0x41f00000    # 30.0f

    const/high16 v6, 0x42800000    # 64.0f

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/KmDial$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getTextSize()F

    move-result v7

    const/4 v9, 0x1

    const/4 v10, 0x0

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v10}, Lcom/gen5w/launcher/render/KmDial$Card;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZZ)V

    .line 421
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/gen5w/launcher/render/KmDial$Card;->ring:Z

    if-nez v2, :cond_11b

    if-nez v12, :cond_11b

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/gen5w/launcher/render/KmDial$Card;->own:Z

    if-eqz v2, :cond_1b2

    :cond_11b
    move-object v4, v13

    :goto_11c
    const/high16 v5, 0x41f00000    # 30.0f

    const/high16 v6, 0x42c40000    # 98.0f

    const/high16 v7, 0x41b80000    # 23.0f

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move v8, v11

    invoke-direct/range {v2 .. v10}, Lcom/gen5w/launcher/render/KmDial$Card;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZZ)V

    .line 426
    :goto_12c
    const/4 v2, 0x2

    const v3, -0x26c5cf

    const/4 v4, -0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/gen5w/launcher/render/KmDial$Card;->button(Landroid/graphics/Canvas;III)V

    .line 427
    const/4 v2, 0x3

    const v3, -0xe475b5

    const/4 v4, -0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/gen5w/launcher/render/KmDial$Card;->button(Landroid/graphics/Canvas;III)V

    .line 428
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 429
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/gen5w/launcher/render/KmDial$Card;->ring:Z

    if-eqz v2, :cond_165

    if-nez v12, :cond_165

    # getter for: Lcom/gen5w/launcher/render/KmDial;->name:Ljava/lang/String;
    invoke-static {}, Lcom/gen5w/launcher/render/KmDial;->access$300()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_174

    # getter for: Lcom/gen5w/launcher/render/KmDial;->ringAt:J
    invoke-static {}, Lcom/gen5w/launcher/render/KmDial;->access$400()J

    move-result-wide v2

    sub-long v2, v16, v2

    const-wide/16 v4, 0x1388

    cmp-long v2, v2, v4

    if-gez v2, :cond_174

    .line 430
    :cond_165
    if-nez v12, :cond_16d

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/gen5w/launcher/render/KmDial$Card;->ring:Z

    if-eqz v2, :cond_218

    :cond_16d
    const-wide/16 v2, 0x1f4

    :goto_16f
    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lcom/gen5w/launcher/render/KmDial$Card;->postInvalidateDelayed(J)V

    .line 432
    :cond_174
    return-void

    .line 406
    :cond_175
    const v2, -0x5e9e3da

    goto/16 :goto_3a

    .line 410
    :cond_17a
    const v2, -0xc5b9aa

    goto/16 :goto_69

    .line 412
    :cond_17f
    const v8, -0xb0805

    goto/16 :goto_82

    .line 413
    :cond_184
    const v2, -0x4c4034

    move v11, v2

    goto/16 :goto_88

    .line 414
    :cond_18a
    const/4 v2, 0x0

    move v12, v2

    goto/16 :goto_9c

    .line 417
    :cond_18e
    const-string v2, "\ub04a\ub294 \uc911"

    move-object v13, v2

    goto/16 :goto_d7

    :cond_193
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/gen5w/launcher/render/KmDial$Card;->ring:Z

    if-eqz v2, :cond_19e

    const-string v2, "\uc804\ud654\uac00 \uc654\uc5b4\uc694"

    move-object v13, v2

    goto/16 :goto_d7

    :cond_19e
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/gen5w/launcher/render/KmDial$Card;->own:Z

    if-eqz v2, :cond_1a9

    const-string v2, "\uac70\ub294 \uc804\ud654"

    move-object v13, v2

    goto/16 :goto_d7

    :cond_1a9
    const-string v2, "\ud1b5\ud654 \uc911"

    move-object v13, v2

    goto/16 :goto_d7

    .line 418
    :cond_1ae
    const/16 v2, 0x1a1

    goto/16 :goto_df

    .line 421
    :cond_1b2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "  "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto/16 :goto_11c

    .line 423
    :cond_1cb
    const/high16 v5, 0x41f00000    # 30.0f

    const/high16 v6, 0x42780000    # 62.0f

    const/high16 v7, 0x420c0000    # 35.0f

    const/4 v9, 0x1

    const/4 v10, 0x0

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object v4, v13

    invoke-direct/range {v2 .. v10}, Lcom/gen5w/launcher/render/KmDial$Card;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZZ)V

    .line 424
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/gen5w/launcher/render/KmDial$Card;->ring:Z

    if-nez v2, :cond_203

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/gen5w/launcher/render/KmDial$Card;->own:Z

    if-eqz v2, :cond_201

    const-string v4, ""

    :goto_1e9
    const/high16 v5, 0x41f00000    # 30.0f

    const/high16 v6, 0x42c20000    # 97.0f

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/gen5w/launcher/render/KmDial$Card;->ring:Z

    if-eqz v2, :cond_215

    const/high16 v7, 0x41b00000    # 22.0f

    :goto_1f5
    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move v8, v11

    invoke-direct/range {v2 .. v10}, Lcom/gen5w/launcher/render/KmDial$Card;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZZ)V

    goto/16 :goto_12c

    :cond_201
    move-object v4, v14

    goto :goto_1e9

    :cond_203
    # getter for: Lcom/gen5w/launcher/render/KmDial;->ringAt:J
    invoke-static {}, Lcom/gen5w/launcher/render/KmDial;->access$400()J

    move-result-wide v2

    sub-long v2, v16, v2

    const-wide/16 v4, 0x1388

    cmp-long v2, v2, v4

    if-gez v2, :cond_212

    const-string v4, "\ub204\uad6c\uc778\uc9c0 \ud655\uc778\ud558\ub294 \uc911"

    goto :goto_1e9

    :cond_212
    const-string v4, "\uc774\ub984\uc744 \ud655\uc778\ud558\uc9c0 \ubabb\ud588\uc5b4\uc694"

    goto :goto_1e9

    :cond_215
    const/high16 v7, 0x41c80000    # 25.0f

    goto :goto_1f5

    .line 430
    :cond_218
    const-wide/16 v2, 0x3e8

    move-object/from16 v0, p0

    iget-wide v4, v0, Lcom/gen5w/launcher/render/KmDial$Card;->since:J

    sub-long v4, v16, v4

    const-wide/16 v6, 0x3e8

    rem-long/2addr v4, v6

    sub-long/2addr v2, v4

    goto/16 :goto_16f
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 10

    .prologue
    const/4 v7, 0x3

    const/4 v6, 0x1

    const/4 v3, 0x0

    .line 330
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 331
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-direct {p0, v1, v2}, Lcom/gen5w/launcher/render/KmDial$Card;->hit(FF)I

    move-result v1

    .line 332
    if-nez v0, :cond_1b

    .line 333
    iput v1, p0, Lcom/gen5w/launcher/render/KmDial$Card;->held:I

    .line 345
    :cond_17
    :goto_17
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/KmDial$Card;->invalidate()V

    .line 346
    return v6

    .line 334
    :cond_1b
    if-eq v0, v7, :cond_24

    const/4 v2, 0x2

    if-ne v0, v2, :cond_27

    iget v2, p0, Lcom/gen5w/launcher/render/KmDial$Card;->held:I

    if-eq v1, v2, :cond_27

    .line 335
    :cond_24
    iput v3, p0, Lcom/gen5w/launcher/render/KmDial$Card;->held:I

    goto :goto_17

    .line 336
    :cond_27
    if-ne v0, v6, :cond_17

    .line 337
    iget v0, p0, Lcom/gen5w/launcher/render/KmDial$Card;->held:I

    .line 338
    iput v3, p0, Lcom/gen5w/launcher/render/KmDial$Card;->held:I

    .line 339
    if-eqz v0, :cond_17

    if-ne v0, v1, :cond_17

    iget v1, p0, Lcom/gen5w/launcher/render/KmDial$Card;->sent:I

    if-eqz v1, :cond_42

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/gen5w/launcher/render/KmDial$Card;->sentAt:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0xfa0

    cmp-long v1, v2, v4

    if-lez v1, :cond_17

    .line 340
    :cond_42
    iput v0, p0, Lcom/gen5w/launcher/render/KmDial$Card;->sent:I

    .line 341
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/gen5w/launcher/render/KmDial$Card;->sentAt:J

    .line 342
    if-ne v0, v7, :cond_52

    const-string v0, "take"

    :goto_4e
    # invokes: Lcom/gen5w/launcher/render/KmDial;->say(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/gen5w/launcher/render/KmDial;->access$200(Ljava/lang/String;)V

    goto :goto_17

    :cond_52
    const-string v0, "drop"

    goto :goto_4e
.end method

.method state(ZJ)V
    .registers 8

    .prologue
    .line 300
    if-nez p1, :cond_15

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/KmDial$Card;->ring:Z

    if-nez v0, :cond_e

    iget-wide v0, p0, Lcom/gen5w/launcher/render/KmDial$Card;->since:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_15

    .line 301
    :cond_e
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sub-long/2addr v0, p2

    iput-wide v0, p0, Lcom/gen5w/launcher/render/KmDial$Card;->since:J

    .line 303
    :cond_15
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/KmDial$Card;->ring:Z

    if-eq p1, v0, :cond_1c

    .line 304
    const/4 v0, 0x0

    iput v0, p0, Lcom/gen5w/launcher/render/KmDial$Card;->sent:I

    .line 306
    :cond_1c
    iput-boolean p1, p0, Lcom/gen5w/launcher/render/KmDial$Card;->ring:Z

    .line 307
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/KmDial$Card;->invalidate()V

    .line 308
    return-void
.end method

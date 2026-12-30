.class public final Lcom/gen5w/launcher/render/CircularRingGaugeView;
.super Landroid/view/View;
.source "CircularRingGaugeView.java"


# instance fields
.field private accentColor:I

.field private final arcPaint:Landroid/graphics/Paint;

.field private centerText:Ljava/lang/String;

.field private final oval:Landroid/graphics/RectF;

.field private progressPct:F

.field private textSizeOverridePx:F

.field private final trackPaint:Landroid/graphics/Paint;

.field private final valuePaint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .registers 4

    .line 24
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 14
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/gen5w/launcher/render/CircularRingGaugeView;->trackPaint:Landroid/graphics/Paint;

    .line 15
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/gen5w/launcher/render/CircularRingGaugeView;->arcPaint:Landroid/graphics/Paint;

    .line 16
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/gen5w/launcher/render/CircularRingGaugeView;->valuePaint:Landroid/graphics/Paint;

    .line 17
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/gen5w/launcher/render/CircularRingGaugeView;->oval:Landroid/graphics/RectF;

    const/4 p1, 0x0

    .line 18
    iput p1, p0, Lcom/gen5w/launcher/render/CircularRingGaugeView;->progressPct:F

    const-string v0, "--%"

    .line 19
    iput-object v0, p0, Lcom/gen5w/launcher/render/CircularRingGaugeView;->centerText:Ljava/lang/String;

    .line 21
    iput p1, p0, Lcom/gen5w/launcher/render/CircularRingGaugeView;->textSizeOverridePx:F

    .line 25
    iput p2, p0, Lcom/gen5w/launcher/render/CircularRingGaugeView;->accentColor:I

    .line 26
    iget-object p1, p0, Lcom/gen5w/launcher/render/CircularRingGaugeView;->trackPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 27
    iget-object p1, p0, Lcom/gen5w/launcher/render/CircularRingGaugeView;->trackPaint:Landroid/graphics/Paint;

    const v0, 0x44334155

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 28
    iget-object p1, p0, Lcom/gen5w/launcher/render/CircularRingGaugeView;->trackPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 30
    iget-object p1, p0, Lcom/gen5w/launcher/render/CircularRingGaugeView;->arcPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 31
    iget-object p1, p0, Lcom/gen5w/launcher/render/CircularRingGaugeView;->arcPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 32
    iget-object p1, p0, Lcom/gen5w/launcher/render/CircularRingGaugeView;->arcPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 34
    iget-object p1, p0, Lcom/gen5w/launcher/render/CircularRingGaugeView;->valuePaint:Landroid/graphics/Paint;

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 35
    iget-object p1, p0, Lcom/gen5w/launcher/render/CircularRingGaugeView;->valuePaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 36
    iget-object p1, p0, Lcom/gen5w/launcher/render/CircularRingGaugeView;->valuePaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 19

    invoke-static/range {p0 .. p1}, Lcom/gen5w/launcher/render/RpmMode;->draw(Lcom/gen5w/launcher/render/CircularRingGaugeView;Landroid/graphics/Canvas;)Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    :cond_7
    move-object/from16 v0, p0

    .line 70
    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/render/CircularRingGaugeView;->getWidth()I

    move-result v1

    .line 71
    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/render/CircularRingGaugeView;->getHeight()I

    move-result v2

    .line 72
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/16 v4, 0xc

    if-gt v3, v4, :cond_1a

    return-void

    :cond_1a
    const/high16 v4, 0x40c00000    # 6.0f

    int-to-float v5, v3

    const v6, 0x3de147ae    # 0.11f

    mul-float v6, v6, v5

    .line 76
    invoke-static {v4, v6}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 77
    iget-object v6, v0, Lcom/gen5w/launcher/render/CircularRingGaugeView;->trackPaint:Landroid/graphics/Paint;

    invoke-virtual {v6, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 78
    iget-object v6, v0, Lcom/gen5w/launcher/render/CircularRingGaugeView;->arcPaint:Landroid/graphics/Paint;

    invoke-virtual {v6, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v6, 0x3f19999a    # 0.6f

    mul-float v4, v4, v6

    sub-int v6, v1, v3

    int-to-float v6, v6

    const/high16 v7, 0x3f000000    # 0.5f

    mul-float v6, v6, v7

    add-float/2addr v6, v4

    sub-int v3, v2, v3

    int-to-float v3, v3

    mul-float v3, v3, v7

    add-float/2addr v3, v4

    .line 83
    iget-object v8, v0, Lcom/gen5w/launcher/render/CircularRingGaugeView;->oval:Landroid/graphics/RectF;

    add-float v9, v6, v5

    const/high16 v10, 0x40000000    # 2.0f

    mul-float v4, v4, v10

    sub-float/2addr v9, v4

    add-float v10, v3, v5

    sub-float/2addr v10, v4

    invoke-virtual {v8, v6, v3, v9, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 85
    iget-object v12, v0, Lcom/gen5w/launcher/render/CircularRingGaugeView;->oval:Landroid/graphics/RectF;

    const/high16 v13, -0x3d4c0000    # -90.0f

    const/high16 v14, 0x43b40000    # 360.0f

    const/4 v15, 0x0

    iget-object v3, v0, Lcom/gen5w/launcher/render/CircularRingGaugeView;->trackPaint:Landroid/graphics/Paint;

    move-object/from16 v11, p1

    move-object/from16 v16, v3

    invoke-virtual/range {v11 .. v16}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 86
    iget v3, v0, Lcom/gen5w/launcher/render/CircularRingGaugeView;->progressPct:F

    const/high16 v4, 0x42c80000    # 100.0f

    div-float/2addr v3, v4

    const/high16 v4, 0x43b40000    # 360.0f

    mul-float v11, v3, v4

    const/high16 v3, 0x3f800000    # 1.0f

    cmpl-float v3, v11, v3

    if-lez v3, :cond_7d

    .line 88
    iget-object v9, v0, Lcom/gen5w/launcher/render/CircularRingGaugeView;->oval:Landroid/graphics/RectF;

    const/high16 v10, -0x3d4c0000    # -90.0f

    const/4 v12, 0x0

    iget-object v13, v0, Lcom/gen5w/launcher/render/CircularRingGaugeView;->arcPaint:Landroid/graphics/Paint;

    move-object/from16 v8, p1

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 91
    :cond_7d
    iget-object v3, v0, Lcom/gen5w/launcher/render/CircularRingGaugeView;->valuePaint:Landroid/graphics/Paint;

    iget v4, v0, Lcom/gen5w/launcher/render/CircularRingGaugeView;->textSizeOverridePx:F

    const/4 v6, 0x0

    cmpl-float v4, v4, v6

    if-lez v4, :cond_89

    iget v4, v0, Lcom/gen5w/launcher/render/CircularRingGaugeView;->textSizeOverridePx:F

    goto :goto_94

    :cond_89
    const/high16 v4, 0x41600000    # 14.0f

    const v6, 0x3e75c28f    # 0.24f

    mul-float v5, v5, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    :goto_94
    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 92
    iget-object v3, v0, Lcom/gen5w/launcher/render/CircularRingGaugeView;->valuePaint:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v3

    int-to-float v2, v2

    mul-float v2, v2, v7

    .line 93
    iget v4, v3, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget v3, v3, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v4, v3

    mul-float v4, v4, v7

    sub-float/2addr v2, v4

    .line 94
    iget-object v3, v0, Lcom/gen5w/launcher/render/CircularRingGaugeView;->centerText:Ljava/lang/String;

    int-to-float v1, v1

    mul-float v1, v1, v7

    iget-object v4, v0, Lcom/gen5w/launcher/render/CircularRingGaugeView;->valuePaint:Landroid/graphics/Paint;

    move-object/from16 v5, p1

    invoke-virtual {v5, v3, v1, v2, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method public setStyleOptions(Landroid/graphics/Typeface;IFI)V
    .registers 6

    if-eqz p1, :cond_7

    .line 41
    iget-object v0, p0, Lcom/gen5w/launcher/render/CircularRingGaugeView;->valuePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    :cond_7
    if-eqz p2, :cond_e

    .line 44
    iget-object p1, p0, Lcom/gen5w/launcher/render/CircularRingGaugeView;->valuePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    :cond_e
    if-eqz p4, :cond_15

    .line 47
    iget-object p1, p0, Lcom/gen5w/launcher/render/CircularRingGaugeView;->trackPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p4}, Landroid/graphics/Paint;->setColor(I)V

    .line 49
    :cond_15
    iput p3, p0, Lcom/gen5w/launcher/render/CircularRingGaugeView;->textSizeOverridePx:F

    .line 50
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/CircularRingGaugeView;->invalidate()V

    return-void
.end method

.method public setTelemetry(FLjava/lang/String;Z)V
    .registers 6

    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-gez v1, :cond_6

    goto :goto_10

    :cond_6
    const/high16 v1, 0x42c80000    # 100.0f

    .line 54
    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    :goto_10
    if-nez p2, :cond_14

    const-string p2, "--"

    :cond_14
    if-eqz p3, :cond_1a

    const p1, -0xef467f

    goto :goto_1c

    .line 56
    :cond_1a
    iget p1, p0, Lcom/gen5w/launcher/render/CircularRingGaugeView;->accentColor:I

    .line 57
    :goto_1c
    iget p3, p0, Lcom/gen5w/launcher/render/CircularRingGaugeView;->progressPct:F

    sub-float p3, v0, p3

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p3

    const v1, 0x3c23d70a    # 0.01f

    cmpg-float p3, p3, v1

    if-gez p3, :cond_3c

    iget-object p3, p0, Lcom/gen5w/launcher/render/CircularRingGaugeView;->centerText:Ljava/lang/String;

    .line 58
    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_3c

    iget-object p3, p0, Lcom/gen5w/launcher/render/CircularRingGaugeView;->arcPaint:Landroid/graphics/Paint;

    .line 59
    invoke-virtual {p3}, Landroid/graphics/Paint;->getColor()I

    move-result p3

    if-ne p1, p3, :cond_3c

    return-void

    .line 62
    :cond_3c
    iput v0, p0, Lcom/gen5w/launcher/render/CircularRingGaugeView;->progressPct:F

    .line 63
    iput-object p2, p0, Lcom/gen5w/launcher/render/CircularRingGaugeView;->centerText:Ljava/lang/String;

    .line 64
    iget-object p2, p0, Lcom/gen5w/launcher/render/CircularRingGaugeView;->arcPaint:Landroid/graphics/Paint;

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 65
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/CircularRingGaugeView;->invalidate()V

    return-void
.end method

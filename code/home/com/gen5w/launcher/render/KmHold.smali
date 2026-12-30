.class final Lcom/gen5w/launcher/render/KmHold;
.super Landroid/view/View;
.source "KmHold.java"


# static fields
.field static final H:F = 56.0f

.field static final W:F = 260.0f

.field private static final WORDS:Ljava/lang/String; = "AUTO HOLD"


# instance fields
.field private asked:Z

.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field private window:Z


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 4

    .prologue
    .line 21
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 15
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/KmHold;->p:Landroid/graphics/Paint;

    .line 16
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/KmHold;->r:Landroid/graphics/RectF;

    .line 22
    return-void
.end method

.method private ask(Z)V
    .registers 3

    .prologue
    .line 25
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/KmHold;->asked:Z

    if-eq p1, v0, :cond_9

    .line 26
    iput-boolean p1, p0, Lcom/gen5w/launcher/render/KmHold;->asked:Z

    .line 27
    invoke-static {p0, p1}, Lcom/gen5w/launcher/render/KmGuide;->want(Landroid/view/View;Z)V

    .line 29
    :cond_9
    return-void
.end method

.method static colour(IZ)I
    .registers 3

    .prologue
    .line 51
    const/4 v0, 0x2

    if-ne p0, v0, :cond_d

    if-eqz p1, :cond_9

    const v0, -0xed7ec1

    :goto_8
    return v0

    :cond_9
    const v0, -0xca2f81

    goto :goto_8

    :cond_d
    if-eqz p1, :cond_13

    const v0, -0xe1d8d3

    goto :goto_8

    :cond_13
    const v0, -0xe0a07

    goto :goto_8
.end method


# virtual methods
.method protected onDetachedFromWindow()V
    .registers 2

    .prologue
    .line 46
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/KmHold;->ask(Z)V

    .line 47
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 48
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 10

    .prologue
    const/4 v4, 0x0

    const/high16 v3, 0x42a80000    # 84.0f

    const/high16 v7, 0x41ac0000    # 21.5f

    .line 56
    invoke-static {}, Lcom/gen5w/launcher/render/KmGuide;->hold()I

    move-result v0

    .line 57
    if-lez v0, :cond_11

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/KmHold;->getWidth()I

    move-result v1

    if-gtz v1, :cond_12

    .line 81
    :cond_11
    :goto_11
    return-void

    .line 60
    :cond_12
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 61
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/KmHold;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x43820000    # 260.0f

    div-float/2addr v1, v2

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/KmHold;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/high16 v5, 0x42600000    # 56.0f

    div-float/2addr v2, v5

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->scale(FF)V

    .line 62
    iget-object v1, p0, Lcom/gen5w/launcher/render/KmHold;->p:Landroid/graphics/Paint;

    invoke-static {}, Lcom/gen5w/launcher/render/DayTheme;->isDay()Z

    move-result v2

    invoke-static {v0, v2}, Lcom/gen5w/launcher/render/KmHold;->colour(IZ)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 63
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmHold;->p:Landroid/graphics/Paint;

    const-string v1, "sans-serif"

    const/4 v2, 0x1

    invoke-static {v1, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 64
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmHold;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 65
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmHold;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x41b80000    # 23.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 66
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmHold;->p:Landroid/graphics/Paint;

    const-string v1, "AUTO HOLD"

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    .line 67
    const/high16 v1, 0x43480000    # 200.0f

    sub-float v0, v1, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    const/high16 v1, 0x41c00000    # 24.0f

    add-float/2addr v0, v1

    .line 68
    iget-object v1, p0, Lcom/gen5w/launcher/render/KmHold;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 69
    const-string v1, "AUTO HOLD"

    const/high16 v2, 0x42100000    # 36.0f

    add-float/2addr v2, v0

    const v5, 0x4211999a    # 36.4f

    iget-object v6, p0, Lcom/gen5w/launcher/render/KmHold;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v5, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 70
    iget-object v1, p0, Lcom/gen5w/launcher/render/KmHold;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 71
    iget-object v1, p0, Lcom/gen5w/launcher/render/KmHold;->p:Landroid/graphics/Paint;

    const/high16 v2, 0x41a00000    # 20.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 72
    const-string v1, "A"

    const v2, 0x420ccccd    # 35.2f

    iget-object v5, p0, Lcom/gen5w/launcher/render/KmHold;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v2, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 73
    iget-object v1, p0, Lcom/gen5w/launcher/render/KmHold;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 74
    iget-object v1, p0, Lcom/gen5w/launcher/render/KmHold;->p:Landroid/graphics/Paint;

    const v2, 0x40266666    # 2.6f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 75
    iget-object v1, p0, Lcom/gen5w/launcher/render/KmHold;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 76
    const/high16 v1, 0x41e00000    # 28.0f

    const v2, 0x4169999a    # 14.6f

    iget-object v5, p0, Lcom/gen5w/launcher/render/KmHold;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 77
    iget-object v1, p0, Lcom/gen5w/launcher/render/KmHold;->r:Landroid/graphics/RectF;

    sub-float v2, v0, v7

    const/high16 v5, 0x40d00000    # 6.5f

    add-float/2addr v0, v7

    const/high16 v6, 0x42460000    # 49.5f

    invoke-virtual {v1, v2, v5, v0, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 78
    iget-object v1, p0, Lcom/gen5w/launcher/render/KmHold;->r:Landroid/graphics/RectF;

    const/high16 v2, -0x3dd80000    # -42.0f

    iget-object v5, p0, Lcom/gen5w/launcher/render/KmHold;->p:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 79
    iget-object v1, p0, Lcom/gen5w/launcher/render/KmHold;->r:Landroid/graphics/RectF;

    const/high16 v2, 0x430a0000    # 138.0f

    iget-object v5, p0, Lcom/gen5w/launcher/render/KmHold;->p:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 80
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    goto/16 :goto_11
.end method

.method protected onVisibilityChanged(Landroid/view/View;I)V
    .registers 4

    .prologue
    .line 33
    invoke-super {p0, p1, p2}, Landroid/view/View;->onVisibilityChanged(Landroid/view/View;I)V

    .line 34
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/KmHold;->window:Z

    if-eqz v0, :cond_12

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/KmHold;->isShown()Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    :goto_e
    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/KmHold;->ask(Z)V

    .line 35
    return-void

    .line 34
    :cond_12
    const/4 v0, 0x0

    goto :goto_e
.end method

.method protected onWindowVisibilityChanged(I)V
    .registers 5

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 39
    invoke-super {p0, p1}, Landroid/view/View;->onWindowVisibilityChanged(I)V

    .line 40
    if-nez p1, :cond_18

    move v0, v1

    :goto_8
    iput-boolean v0, p0, Lcom/gen5w/launcher/render/KmHold;->window:Z

    .line 41
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/KmHold;->window:Z

    if-eqz v0, :cond_1a

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/KmHold;->isShown()Z

    move-result v0

    if-eqz v0, :cond_1a

    :goto_14
    invoke-direct {p0, v1}, Lcom/gen5w/launcher/render/KmHold;->ask(Z)V

    .line 42
    return-void

    :cond_18
    move v0, v2

    .line 40
    goto :goto_8

    :cond_1a
    move v1, v2

    .line 41
    goto :goto_14
.end method

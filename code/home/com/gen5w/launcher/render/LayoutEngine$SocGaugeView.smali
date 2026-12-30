.class public final Lcom/gen5w/launcher/render/LayoutEngine$SocGaugeView;
.super Landroid/view/View;
.source "LayoutEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/LayoutEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "SocGaugeView"
.end annotation


# instance fields
.field private accentColor:I

.field private charging:Z

.field private final fillPaint:Landroid/graphics/Paint;

.field private progressPct:F

.field private final rect:Landroid/graphics/RectF;

.field private final trackPaint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .registers 4

    .line 2370
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2362
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$SocGaugeView;->trackPaint:Landroid/graphics/Paint;

    .line 2363
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$SocGaugeView;->fillPaint:Landroid/graphics/Paint;

    .line 2364
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$SocGaugeView;->rect:Landroid/graphics/RectF;

    const/4 p1, 0x0

    .line 2365
    iput p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$SocGaugeView;->progressPct:F

    const/4 p1, 0x0

    .line 2366
    iput-boolean p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$SocGaugeView;->charging:Z

    .line 2371
    iput p2, p0, Lcom/gen5w/launcher/render/LayoutEngine$SocGaugeView;->accentColor:I

    .line 2372
    iget-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$SocGaugeView;->trackPaint:Landroid/graphics/Paint;

    const v0, 0x55293b52

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 2373
    iget-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$SocGaugeView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 9

    .line 2389
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/LayoutEngine$SocGaugeView;->getWidth()I

    move-result v0

    .line 2390
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/LayoutEngine$SocGaugeView;->getHeight()I

    move-result v1

    if-lez v0, :cond_49

    if-gtz v1, :cond_d

    goto :goto_49

    :cond_d
    int-to-float v1, v1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v2, v2, v1

    .line 2395
    iget-object v3, p0, Lcom/gen5w/launcher/render/LayoutEngine$SocGaugeView;->rect:Landroid/graphics/RectF;

    int-to-float v0, v0

    const/4 v4, 0x0

    invoke-virtual {v3, v4, v4, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2396
    iget-object v3, p0, Lcom/gen5w/launcher/render/LayoutEngine$SocGaugeView;->rect:Landroid/graphics/RectF;

    iget-object v5, p0, Lcom/gen5w/launcher/render/LayoutEngine$SocGaugeView;->trackPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v2, v2, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2397
    iget v3, p0, Lcom/gen5w/launcher/render/LayoutEngine$SocGaugeView;->progressPct:F

    cmpl-float v3, v3, v4

    if-lez v3, :cond_28

    move v3, v1

    goto :goto_29

    :cond_28
    const/4 v3, 0x0

    :goto_29
    iget v5, p0, Lcom/gen5w/launcher/render/LayoutEngine$SocGaugeView;->progressPct:F

    const/high16 v6, 0x42c80000    # 100.0f

    div-float/2addr v5, v6

    mul-float v5, v5, v0

    invoke-static {v3, v5}, Ljava/lang/Math;->max(FF)F

    move-result v3

    cmpl-float v5, v3, v4

    if-lez v5, :cond_48

    .line 2399
    iget-object v5, p0, Lcom/gen5w/launcher/render/LayoutEngine$SocGaugeView;->rect:Landroid/graphics/RectF;

    invoke-static {v0, v3}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-virtual {v5, v4, v4, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2400
    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$SocGaugeView;->rect:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/gen5w/launcher/render/LayoutEngine$SocGaugeView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v2, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_48
    return-void

    :cond_49
    :goto_49
    return-void
.end method

.method public setProgress(FZ)V
    .registers 5

    const/high16 v0, 0x42c80000    # 100.0f

    .line 2377
    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 2378
    iget v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$SocGaugeView;->progressPct:F

    sub-float v0, p1, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3c23d70a    # 0.01f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1f

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$SocGaugeView;->charging:Z

    if-ne p2, v0, :cond_1f

    return-void

    .line 2381
    :cond_1f
    iput p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$SocGaugeView;->progressPct:F

    .line 2382
    iput-boolean p2, p0, Lcom/gen5w/launcher/render/LayoutEngine$SocGaugeView;->charging:Z

    .line 2383
    iget-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$SocGaugeView;->fillPaint:Landroid/graphics/Paint;

    if-eqz p2, :cond_2b

    const p2, -0xef467f

    goto :goto_2d

    :cond_2b
    iget p2, p0, Lcom/gen5w/launcher/render/LayoutEngine$SocGaugeView;->accentColor:I

    :goto_2d
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 2384
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/LayoutEngine$SocGaugeView;->invalidate()V

    return-void
.end method

.class abstract Lcom/gen5w/launcher/render/FrontPage$Part;
.super Landroid/view/View;
.source "FrontPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/FrontPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x402
    name = "Part"
.end annotation


# instance fields
.field private final at:[F

.field private final bold:Landroid/graphics/Typeface;

.field final p:Landroid/graphics/Paint;

.field private final plain:Landroid/graphics/Typeface;

.field final r:Landroid/graphics/RectF;

.field final synthetic this$0:Lcom/gen5w/launcher/render/FrontPage;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/FrontPage;Landroid/content/Context;[F)V
    .registers 6

    .prologue
    .line 306
    iput-object p1, p0, Lcom/gen5w/launcher/render/FrontPage$Part;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    .line 307
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 301
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Part;->p:Landroid/graphics/Paint;

    .line 302
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Part;->r:Landroid/graphics/RectF;

    .line 303
    const-string v0, "sans-serif"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Part;->bold:Landroid/graphics/Typeface;

    const-string v0, "sans-serif"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Part;->plain:Landroid/graphics/Typeface;

    .line 308
    iput-object p3, p0, Lcom/gen5w/launcher/render/FrontPage$Part;->at:[F

    .line 309
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 8

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 312
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 313
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/FrontPage$Part;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/gen5w/launcher/render/FrontPage$Part;->at:[F

    const/4 v2, 0x2

    aget v1, v1, v2

    iget-object v2, p0, Lcom/gen5w/launcher/render/FrontPage$Part;->at:[F

    aget v2, v2, v4

    sub-float/2addr v1, v2

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/FrontPage$Part;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/gen5w/launcher/render/FrontPage$Part;->at:[F

    const/4 v3, 0x3

    aget v2, v2, v3

    iget-object v3, p0, Lcom/gen5w/launcher/render/FrontPage$Part;->at:[F

    aget v3, v3, v5

    sub-float/2addr v2, v3

    div-float/2addr v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->scale(FF)V

    .line 314
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Part;->at:[F

    aget v0, v0, v4

    neg-float v0, v0

    iget-object v1, p0, Lcom/gen5w/launcher/render/FrontPage$Part;->at:[F

    aget v1, v1, v5

    neg-float v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 315
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Part;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 316
    invoke-virtual {p0, p1}, Lcom/gen5w/launcher/render/FrontPage$Part;->paint(Landroid/graphics/Canvas;)V

    .line 317
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 318
    return-void
.end method

.method abstract paint(Landroid/graphics/Canvas;)V
.end method

.method plate(Landroid/graphics/Canvas;FFFF)V
    .registers 9

    .prologue
    const/high16 v2, 0x41900000    # 18.0f

    .line 333
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Part;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 334
    iget-object v1, p0, Lcom/gen5w/launcher/render/FrontPage$Part;->p:Landroid/graphics/Paint;

    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Part;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->day:Z
    invoke-static {v0}, Lcom/gen5w/launcher/render/FrontPage;->access$700(Lcom/gen5w/launcher/render/FrontPage;)Z

    move-result v0

    if-eqz v0, :cond_26

    const v0, 0x14203040

    :goto_16
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 335
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Part;->r:Landroid/graphics/RectF;

    invoke-virtual {v0, p2, p3, p4, p5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 336
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Part;->r:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/gen5w/launcher/render/FrontPage$Part;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v2, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 337
    return-void

    .line 334
    :cond_26
    const v0, 0x14ffffff

    goto :goto_16
.end method

.method write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZF)F
    .registers 11

    .prologue
    .line 323
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Part;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 324
    iget-object v1, p0, Lcom/gen5w/launcher/render/FrontPage$Part;->p:Landroid/graphics/Paint;

    if-eqz p7, :cond_32

    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Part;->bold:Landroid/graphics/Typeface;

    :goto_d
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 325
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Part;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 326
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Part;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p6}, Landroid/graphics/Paint;->setColor(I)V

    .line 327
    const/4 v0, 0x0

    cmpl-float v0, p8, v0

    if-lez v0, :cond_25

    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Part;->p:Landroid/graphics/Paint;

    invoke-static {p2, v0, p8}, Lcom/gen5w/launcher/render/Playing;->fit(Ljava/lang/String;Landroid/graphics/Paint;F)Ljava/lang/String;

    move-result-object p2

    .line 328
    :cond_25
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Part;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 329
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Part;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    add-float/2addr v0, p3

    return v0

    .line 324
    :cond_32
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Part;->plain:Landroid/graphics/Typeface;

    goto :goto_d
.end method

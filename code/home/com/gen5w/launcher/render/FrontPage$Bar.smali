.class final Lcom/gen5w/launcher/render/FrontPage$Bar;
.super Lcom/gen5w/launcher/render/FrontPage$Part;
.source "FrontPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/FrontPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Bar"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/render/FrontPage;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/FrontPage;Landroid/content/Context;)V
    .registers 4

    .prologue
    .line 460
    iput-object p1, p0, Lcom/gen5w/launcher/render/FrontPage$Bar;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->LINE:[F
    invoke-static {}, Lcom/gen5w/launcher/render/FrontPage;->access$2600()[F

    move-result-object v0

    invoke-direct {p0, p1, p2, v0}, Lcom/gen5w/launcher/render/FrontPage$Part;-><init>(Lcom/gen5w/launcher/render/FrontPage;Landroid/content/Context;[F)V

    return-void
.end method


# virtual methods
.method paint(Landroid/graphics/Canvas;)V
    .registers 14

    .prologue
    const/4 v7, 0x0

    const/high16 v11, 0x41d80000    # 27.0f

    const/high16 v2, 0x40c00000    # 6.0f

    const/high16 v5, 0x40a00000    # 5.0f

    const/high16 v4, 0x40200000    # 2.5f

    .line 463
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Bar;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->now:Lcom/gen5w/launcher/render/Playing;
    invoke-static {v0}, Lcom/gen5w/launcher/render/FrontPage;->access$100(Lcom/gen5w/launcher/render/FrontPage;)Lcom/gen5w/launcher/render/Playing;

    move-result-object v0

    iget v0, v0, Lcom/gen5w/launcher/render/Playing;->part:I

    if-gez v0, :cond_14

    .line 475
    :goto_13
    return-void

    .line 464
    :cond_14
    # getter for: Lcom/gen5w/launcher/render/FrontPage;->LINE:[F
    invoke-static {}, Lcom/gen5w/launcher/render/FrontPage;->access$2600()[F

    move-result-object v0

    aget v3, v0, v7

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->LINE:[F
    invoke-static {}, Lcom/gen5w/launcher/render/FrontPage;->access$2600()[F

    move-result-object v0

    const/4 v1, 0x2

    aget v0, v0, v1

    sub-float/2addr v0, v3

    sub-float v9, v0, v2

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->LINE:[F
    invoke-static {}, Lcom/gen5w/launcher/render/FrontPage;->access$2600()[F

    move-result-object v0

    const/4 v1, 0x1

    aget v0, v0, v1

    add-float v10, v0, v2

    .line 465
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Bar;->r:Landroid/graphics/RectF;

    add-float v1, v3, v9

    add-float v2, v10, v5

    invoke-virtual {v0, v3, v10, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 466
    iget-object v1, p0, Lcom/gen5w/launcher/render/FrontPage$Bar;->p:Landroid/graphics/Paint;

    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Bar;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->day:Z
    invoke-static {v0}, Lcom/gen5w/launcher/render/FrontPage;->access$700(Lcom/gen5w/launcher/render/FrontPage;)Z

    move-result v0

    if-eqz v0, :cond_b1

    const v0, 0x24182130

    :goto_43
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 467
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Bar;->r:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/gen5w/launcher/render/FrontPage$Bar;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v4, v4, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 468
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Bar;->r:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/gen5w/launcher/render/FrontPage$Bar;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->now:Lcom/gen5w/launcher/render/Playing;
    invoke-static {v1}, Lcom/gen5w/launcher/render/FrontPage;->access$100(Lcom/gen5w/launcher/render/FrontPage;)Lcom/gen5w/launcher/render/Playing;

    move-result-object v1

    iget v1, v1, Lcom/gen5w/launcher/render/Playing;->part:I

    int-to-float v1, v1

    mul-float/2addr v1, v9

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float/2addr v1, v2

    invoke-static {v5, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    add-float/2addr v1, v3

    add-float v2, v10, v5

    invoke-virtual {v0, v3, v10, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 469
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Bar;->p:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/gen5w/launcher/render/FrontPage$Bar;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->accent:I
    invoke-static {v1}, Lcom/gen5w/launcher/render/FrontPage;->access$2400(Lcom/gen5w/launcher/render/FrontPage;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 470
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Bar;->r:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/gen5w/launcher/render/FrontPage$Bar;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v4, v4, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 471
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Bar;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->now:Lcom/gen5w/launcher/render/Playing;
    invoke-static {v0}, Lcom/gen5w/launcher/render/FrontPage;->access$100(Lcom/gen5w/launcher/render/FrontPage;)Lcom/gen5w/launcher/render/Playing;

    move-result-object v0

    iget-object v2, v0, Lcom/gen5w/launcher/render/Playing;->now:Ljava/lang/String;

    add-float v4, v10, v11

    const/high16 v5, 0x41980000    # 19.0f

    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Bar;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # invokes: Lcom/gen5w/launcher/render/FrontPage;->dim()I
    invoke-static {v0}, Lcom/gen5w/launcher/render/FrontPage;->access$2200(Lcom/gen5w/launcher/render/FrontPage;)I

    move-result v6

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v8}, Lcom/gen5w/launcher/render/FrontPage$Bar;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZF)F

    .line 472
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Bar;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 473
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Bar;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->now:Lcom/gen5w/launcher/render/Playing;
    invoke-static {v0}, Lcom/gen5w/launcher/render/FrontPage;->access$100(Lcom/gen5w/launcher/render/FrontPage;)Lcom/gen5w/launcher/render/Playing;

    move-result-object v0

    iget-object v0, v0, Lcom/gen5w/launcher/render/Playing;->end:Ljava/lang/String;

    add-float v1, v3, v9

    add-float v2, v10, v11

    iget-object v3, p0, Lcom/gen5w/launcher/render/FrontPage$Bar;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 474
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Bar;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    goto/16 :goto_13

    .line 466
    :cond_b1
    const v0, 0x33ffffff

    goto :goto_43
.end method

.class final Lcom/gen5w/launcher/render/MapCard$Cover;
.super Landroid/view/View;
.source "MapCard.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/MapCard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Cover"
.end annotation


# instance fields
.field private big:Ljava/lang/String;

.field private last:Landroid/graphics/Bitmap;

.field private small:Ljava/lang/String;

.field private final t:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 4

    .prologue
    .line 501
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 496
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/MapCard$Cover;->t:Landroid/graphics/Paint;

    .line 497
    const-string v0, "\uc9c0\ub3c4\ub97c \ubd88\ub7ec\uc624\ub294 \uc911"

    iput-object v0, p0, Lcom/gen5w/launcher/render/MapCard$Cover;->big:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/gen5w/launcher/render/MapCard$Cover;->small:Ljava/lang/String;

    .line 502
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$Cover;->t:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 503
    return-void
.end method


# virtual methods
.method last(Landroid/graphics/Bitmap;)V
    .registers 2

    .prologue
    .line 513
    iput-object p1, p0, Lcom/gen5w/launcher/render/MapCard$Cover;->last:Landroid/graphics/Bitmap;

    .line 514
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/MapCard$Cover;->invalidate()V

    .line 515
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 10

    .prologue
    const/4 v6, 0x0

    const/high16 v7, 0x40000000    # 2.0f

    .line 518
    invoke-static {}, Lcom/gen5w/launcher/render/DayTheme;->isDay()Z

    move-result v1

    .line 519
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/MapCard$Cover;->getWidth()I

    move-result v0

    int-to-float v2, v0

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/MapCard$Cover;->getHeight()I

    move-result v0

    int-to-float v3, v0

    .line 520
    if-eqz v1, :cond_87

    const v0, -0x171310

    :goto_16
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 521
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$Cover;->last:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_32

    .line 522
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$Cover;->last:Landroid/graphics/Bitmap;

    const/4 v4, 0x0

    new-instance v5, Landroid/graphics/RectF;

    invoke-direct {v5, v6, v6, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v6, p0, Lcom/gen5w/launcher/render/MapCard$Cover;->t:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v4, v5, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 523
    if-eqz v1, :cond_8b

    const v0, -0x4c000001

    :goto_2f
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 525
    :cond_32
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$Cover;->t:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 526
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$Cover;->t:Landroid/graphics/Paint;

    const/high16 v4, 0x41c00000    # 24.0f

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 527
    iget-object v4, p0, Lcom/gen5w/launcher/render/MapCard$Cover;->t:Landroid/graphics/Paint;

    if-eqz v1, :cond_8e

    const v0, -0xe1dad3

    :goto_47
    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 528
    iget-object v4, p0, Lcom/gen5w/launcher/render/MapCard$Cover;->big:Ljava/lang/String;

    div-float v5, v2, v7

    div-float v6, v3, v7

    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$Cover;->small:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_92

    const/high16 v0, -0x3f400000    # -6.0f

    :goto_5a
    add-float/2addr v0, v6

    iget-object v6, p0, Lcom/gen5w/launcher/render/MapCard$Cover;->t:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v5, v0, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 529
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$Cover;->t:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 530
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$Cover;->t:Landroid/graphics/Paint;

    const/high16 v4, 0x41900000    # 18.0f

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 531
    iget-object v4, p0, Lcom/gen5w/launcher/render/MapCard$Cover;->t:Landroid/graphics/Paint;

    if-eqz v1, :cond_95

    const v0, -0xb5a99e

    :goto_75
    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 532
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$Cover;->small:Ljava/lang/String;

    div-float v1, v2, v7

    div-float v2, v3, v7

    const/high16 v3, 0x41e00000    # 28.0f

    add-float/2addr v2, v3

    iget-object v3, p0, Lcom/gen5w/launcher/render/MapCard$Cover;->t:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 533
    return-void

    .line 520
    :cond_87
    const v0, -0xebe7e3

    goto :goto_16

    .line 523
    :cond_8b
    const/high16 v0, -0x5a000000

    goto :goto_2f

    .line 527
    :cond_8e
    const v0, -0x70504

    goto :goto_47

    .line 528
    :cond_92
    const/high16 v0, 0x41000000    # 8.0f

    goto :goto_5a

    .line 531
    :cond_95
    const v0, -0x362e27

    goto :goto_75
.end method

.method say(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 506
    iput-object p1, p0, Lcom/gen5w/launcher/render/MapCard$Cover;->big:Ljava/lang/String;

    .line 507
    iput-object p2, p0, Lcom/gen5w/launcher/render/MapCard$Cover;->small:Ljava/lang/String;

    .line 508
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/gen5w/launcher/render/MapCard$Cover;->setVisibility(I)V

    .line 509
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/MapCard$Cover;->invalidate()V

    .line 510
    return-void
.end method

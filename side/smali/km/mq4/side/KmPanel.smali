.class public final Lkm/mq4/side/KmPanel;
.super Landroid/graphics/drawable/Drawable;
.source "KmPanel.java"


# instance fields
.field private final bm:Landroid/graphics/Bitmap;

.field private final day:Z

.field private final density:F

.field private final edge:Landroid/graphics/Paint;

.field private final fill:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field private final shine:Landroid/graphics/Paint;


# direct methods
.method private constructor <init>(Landroid/view/View;F)V
    .registers 7

    .prologue
    const/4 v0, 0x0

    const/4 v3, 0x1

    .line 33
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 25
    new-instance v1, Landroid/graphics/Paint;

    const/4 v2, 0x3

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lkm/mq4/side/KmPanel;->fill:Landroid/graphics/Paint;

    .line 26
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lkm/mq4/side/KmPanel;->edge:Landroid/graphics/Paint;

    .line 27
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Lkm/mq4/side/KmPanel;->r:Landroid/graphics/RectF;

    .line 31
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lkm/mq4/side/KmPanel;->shine:Landroid/graphics/Paint;

    .line 34
    iput p2, p0, Lkm/mq4/side/KmPanel;->density:F

    .line 35
    invoke-static {}, Lkm/mq4/side/Theme;->isDay()Z

    move-result v2

    .line 39
    :try_start_28
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    if-eqz v2, :cond_7d

    const-string v1, "km/side_bkg_day.jpg"

    :goto_34
    invoke-virtual {v3, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;
    :try_end_37
    .catch Ljava/lang/Throwable; {:try_start_28 .. :try_end_37} :catch_80
    .catchall {:try_start_28 .. :try_end_37} :catchall_8a

    move-result-object v1

    .line 40
    :try_start_38
    invoke-static {v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;
    :try_end_3b
    .catch Ljava/lang/Throwable; {:try_start_38 .. :try_end_3b} :catch_a7
    .catchall {:try_start_38 .. :try_end_3b} :catchall_a3

    move-result-object v0

    .line 43
    if-eqz v1, :cond_41

    :try_start_3e
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_41
    .catch Ljava/lang/Throwable; {:try_start_3e .. :try_end_41} :catch_9f

    .line 45
    :cond_41
    :goto_41
    iput-object v0, p0, Lkm/mq4/side/KmPanel;->bm:Landroid/graphics/Bitmap;

    .line 46
    iget-object v0, p0, Lkm/mq4/side/KmPanel;->bm:Landroid/graphics/Bitmap;

    if-nez v0, :cond_51

    iget-object v1, p0, Lkm/mq4/side/KmPanel;->fill:Landroid/graphics/Paint;

    if-eqz v2, :cond_93

    const v0, -0x110c0e

    :goto_4e
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 47
    :cond_51
    iget-object v0, p0, Lkm/mq4/side/KmPanel;->edge:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 48
    iget-object v0, p0, Lkm/mq4/side/KmPanel;->edge:Landroid/graphics/Paint;

    const/high16 v1, 0x3fc00000    # 1.5f

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3, p2}, Ljava/lang/Math;->max(FF)F

    move-result v3

    mul-float/2addr v1, v3

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 49
    iget-object v1, p0, Lkm/mq4/side/KmPanel;->edge:Landroid/graphics/Paint;

    if-eqz v2, :cond_97

    const v0, -0x4c000001

    :goto_6d
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 50
    iget-object v1, p0, Lkm/mq4/side/KmPanel;->shine:Landroid/graphics/Paint;

    if-eqz v2, :cond_9b

    const v0, -0x27000001

    :goto_77
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 51
    iput-boolean v2, p0, Lkm/mq4/side/KmPanel;->day:Z

    .line 52
    return-void

    .line 39
    :cond_7d
    :try_start_7d
    const-string v1, "km/side_bkg.jpg"
    :try_end_7f
    .catch Ljava/lang/Throwable; {:try_start_7d .. :try_end_7f} :catch_80
    .catchall {:try_start_7d .. :try_end_7f} :catchall_8a

    goto :goto_34

    .line 41
    :catch_80
    move-exception v1

    move-object v1, v0

    .line 43
    :goto_82
    if-eqz v1, :cond_41

    :try_start_84
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_87
    .catch Ljava/lang/Throwable; {:try_start_84 .. :try_end_87} :catch_88

    goto :goto_41

    :catch_88
    move-exception v1

    goto :goto_41

    :catchall_8a
    move-exception v1

    move-object v2, v1

    move-object v3, v0

    :goto_8d
    if-eqz v3, :cond_92

    :try_start_8f
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_92
    .catch Ljava/lang/Throwable; {:try_start_8f .. :try_end_92} :catch_a1

    .line 44
    :cond_92
    :goto_92
    throw v2

    .line 46
    :cond_93
    const v0, -0xf5ebec

    goto :goto_4e

    .line 49
    :cond_97
    const v0, 0x1cffffff

    goto :goto_6d

    .line 50
    :cond_9b
    const v0, 0x14ffffff

    goto :goto_77

    .line 43
    :catch_9f
    move-exception v1

    goto :goto_41

    :catch_a1
    move-exception v0

    goto :goto_92

    :catchall_a3
    move-exception v0

    move-object v2, v0

    move-object v3, v1

    goto :goto_8d

    .line 41
    :catch_a7
    move-exception v3

    goto :goto_82
.end method

.method public static bg(Landroid/view/View;I)V
    .registers 4

    .prologue
    .line 56
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 57
    new-instance v1, Lkm/mq4/side/KmPanel;

    invoke-direct {v1, p0, v0}, Lkm/mq4/side/KmPanel;-><init>(Landroid/view/View;F)V

    invoke-virtual {p0, v1}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 58
    invoke-static {p0}, Lkm/mq4/side/KmPanel;->watchDayNight(Landroid/view/View;)V

    .line 59
    return-void
.end method

.method private static watchDayNight(Landroid/view/View;)V
    .registers 5

    .prologue
    .line 67
    new-instance v0, Lkm/mq4/side/KmPanel$1;

    invoke-direct {v0, p0}, Lkm/mq4/side/KmPanel$1;-><init>(Landroid/view/View;)V

    const-wide/16 v2, 0x7d0

    invoke-virtual {p0, v0, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 85
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .registers 6

    .prologue
    .line 105
    const/high16 v0, -0x1000000

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 106
    const/high16 v0, 0x41f00000    # 30.0f

    iget v1, p0, Lkm/mq4/side/KmPanel;->density:F

    mul-float/2addr v0, v1

    .line 107
    iget-object v1, p0, Lkm/mq4/side/KmPanel;->r:Landroid/graphics/RectF;

    iget-object v2, p0, Lkm/mq4/side/KmPanel;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v0, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 108
    iget-object v1, p0, Lkm/mq4/side/KmPanel;->r:Landroid/graphics/RectF;

    iget-object v2, p0, Lkm/mq4/side/KmPanel;->shine:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v0, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 109
    iget-object v1, p0, Lkm/mq4/side/KmPanel;->edge:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    .line 110
    iget-object v2, p0, Lkm/mq4/side/KmPanel;->r:Landroid/graphics/RectF;

    invoke-virtual {v2, v1, v1}, Landroid/graphics/RectF;->inset(FF)V

    .line 111
    iget-object v2, p0, Lkm/mq4/side/KmPanel;->r:Landroid/graphics/RectF;

    iget-object v3, p0, Lkm/mq4/side/KmPanel;->edge:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0, v0, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 112
    iget-object v0, p0, Lkm/mq4/side/KmPanel;->r:Landroid/graphics/RectF;

    neg-float v2, v1

    neg-float v1, v1

    invoke-virtual {v0, v2, v1}, Landroid/graphics/RectF;->inset(FF)V

    .line 113
    return-void
.end method

.method public getOpacity()I
    .registers 2

    .prologue
    .line 123
    const/4 v0, -0x1

    return v0
.end method

.method protected onBoundsChange(Landroid/graphics/Rect;)V
    .registers 10

    .prologue
    const/high16 v7, 0x40000000    # 2.0f

    .line 89
    invoke-super {p0, p1}, Landroid/graphics/drawable/Drawable;->onBoundsChange(Landroid/graphics/Rect;)V

    .line 90
    iget-object v0, p0, Lkm/mq4/side/KmPanel;->r:Landroid/graphics/RectF;

    invoke-virtual {v0, p1}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    .line 91
    invoke-virtual {p1}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 101
    :cond_10
    :goto_10
    return-void

    .line 92
    :cond_11
    iget-object v0, p0, Lkm/mq4/side/KmPanel;->bm:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_10

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    if-lez v0, :cond_10

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v0

    if-lez v0, :cond_10

    .line 93
    new-instance v0, Landroid/graphics/BitmapShader;

    iget-object v1, p0, Lkm/mq4/side/KmPanel;->bm:Landroid/graphics/Bitmap;

    sget-object v2, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v3, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v0, v1, v2, v3}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    .line 94
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lkm/mq4/side/KmPanel;->bm:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lkm/mq4/side/KmPanel;->bm:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 95
    new-instance v2, Landroid/graphics/Matrix;

    invoke-direct {v2}, Landroid/graphics/Matrix;-><init>()V

    .line 96
    invoke-virtual {v2, v1, v1}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 97
    iget v3, p1, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v4

    int-to-float v4, v4

    iget-object v5, p0, Lkm/mq4/side/KmPanel;->bm:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, v1

    sub-float/2addr v4, v5

    div-float/2addr v4, v7

    add-float/2addr v3, v4

    iget v4, p1, Landroid/graphics/Rect;->top:I

    int-to-float v4, v4

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v5

    int-to-float v5, v5

    iget-object v6, p0, Lkm/mq4/side/KmPanel;->bm:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v1, v6

    sub-float v1, v5, v1

    div-float/2addr v1, v7

    add-float/2addr v1, v4

    invoke-virtual {v2, v3, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 98
    invoke-virtual {v0, v2}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 99
    iget-object v1, p0, Lkm/mq4/side/KmPanel;->fill:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_10
.end method

.method public setAlpha(I)V
    .registers 2

    .prologue
    .line 116
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 2

    .prologue
    .line 119
    return-void
.end method

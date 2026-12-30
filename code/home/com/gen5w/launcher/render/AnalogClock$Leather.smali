.class final Lcom/gen5w/launcher/render/AnalogClock$Leather;
.super Landroid/view/View;
.source "AnalogClock.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/AnalogClock;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Leather"
.end annotation


# instance fields
.field private final bmp:Landroid/graphics/Bitmap;

.field private final edge:Landroid/graphics/Paint;

.field private final m:Landroid/graphics/Matrix;

.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field private final shader:Landroid/graphics/BitmapShader;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 6

    .prologue
    .line 77
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 69
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock$Leather;->p:Landroid/graphics/Paint;

    .line 70
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock$Leather;->edge:Landroid/graphics/Paint;

    .line 71
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock$Leather;->r:Landroid/graphics/RectF;

    .line 72
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock$Leather;->m:Landroid/graphics/Matrix;

    .line 78
    const-string v0, "clock_leather.jpg"

    # invokes: Lcom/gen5w/launcher/render/AnalogClock;->picture(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    invoke-static {p1, v0}, Lcom/gen5w/launcher/render/AnalogClock;->access$000(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock$Leather;->bmp:Landroid/graphics/Bitmap;

    .line 79
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock$Leather;->bmp:Landroid/graphics/Bitmap;

    if-nez v0, :cond_4b

    const/4 v0, 0x0

    :goto_2e
    iput-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock$Leather;->shader:Landroid/graphics/BitmapShader;

    .line 80
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock$Leather;->shader:Landroid/graphics/BitmapShader;

    if-eqz v0, :cond_57

    iget-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock$Leather;->p:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/gen5w/launcher/render/AnalogClock$Leather;->shader:Landroid/graphics/BitmapShader;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 81
    :goto_3b
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock$Leather;->edge:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 82
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock$Leather;->edge:Landroid/graphics/Paint;

    const v1, 0x20ffffff

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 83
    return-void

    .line 79
    :cond_4b
    new-instance v0, Landroid/graphics/BitmapShader;

    iget-object v1, p0, Lcom/gen5w/launcher/render/AnalogClock$Leather;->bmp:Landroid/graphics/Bitmap;

    sget-object v2, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v3, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v0, v1, v2, v3}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    goto :goto_2e

    .line 80
    :cond_57
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock$Leather;->p:Landroid/graphics/Paint;

    const v1, -0xefeeed

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_3b
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 12

    .prologue
    const/high16 v9, 0x3f400000    # 0.75f

    const/4 v8, 0x0

    .line 86
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/AnalogClock$Leather;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/AnalogClock$Leather;->getHeight()I

    move-result v1

    .line 87
    if-lez v0, :cond_f

    if-gtz v1, :cond_10

    .line 98
    :cond_f
    :goto_f
    return-void

    .line 88
    :cond_10
    int-to-float v2, v1

    const/high16 v3, 0x44070000    # 540.0f

    div-float/2addr v2, v3

    const/high16 v3, 0x41e00000    # 28.0f

    mul-float/2addr v3, v2

    .line 89
    iget-object v4, p0, Lcom/gen5w/launcher/render/AnalogClock$Leather;->shader:Landroid/graphics/BitmapShader;

    if-eqz v4, :cond_39

    .line 90
    iget-object v4, p0, Lcom/gen5w/launcher/render/AnalogClock$Leather;->m:Landroid/graphics/Matrix;

    int-to-float v5, v0

    iget-object v6, p0, Lcom/gen5w/launcher/render/AnalogClock$Leather;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v5, v6

    int-to-float v6, v1

    iget-object v7, p0, Lcom/gen5w/launcher/render/AnalogClock$Leather;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    int-to-float v7, v7

    div-float/2addr v6, v7

    invoke-virtual {v4, v5, v6}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 91
    iget-object v4, p0, Lcom/gen5w/launcher/render/AnalogClock$Leather;->shader:Landroid/graphics/BitmapShader;

    iget-object v5, p0, Lcom/gen5w/launcher/render/AnalogClock$Leather;->m:Landroid/graphics/Matrix;

    invoke-virtual {v4, v5}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 93
    :cond_39
    iget-object v4, p0, Lcom/gen5w/launcher/render/AnalogClock$Leather;->r:Landroid/graphics/RectF;

    int-to-float v0, v0

    int-to-float v1, v1

    invoke-virtual {v4, v8, v8, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 94
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock$Leather;->r:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/gen5w/launcher/render/AnalogClock$Leather;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v3, v3, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 95
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock$Leather;->edge:Landroid/graphics/Paint;

    const/high16 v1, 0x3fc00000    # 1.5f

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 96
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock$Leather;->r:Landroid/graphics/RectF;

    mul-float v1, v9, v2

    mul-float/2addr v2, v9

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->inset(FF)V

    .line 97
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock$Leather;->r:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/gen5w/launcher/render/AnalogClock$Leather;->edge:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v3, v3, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto :goto_f
.end method

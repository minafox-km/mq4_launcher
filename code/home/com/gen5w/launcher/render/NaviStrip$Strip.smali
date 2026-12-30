.class final Lcom/gen5w/launcher/render/NaviStrip$Strip;
.super Landroid/view/View;
.source "NaviStrip.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/NaviStrip;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Strip"
.end annotation


# static fields
.field private static final ORANGE:I = -0x4ca4


# instance fields
.field private final bold:Landroid/graphics/Typeface;

.field private cover:Landroid/graphics/Bitmap;

.field final day:Z

.field private downX:F

.field private downY:F

.field private now:Lcom/gen5w/launcher/render/Playing;

.field private final p:Landroid/graphics/Paint;

.field private final plain:Landroid/graphics/Typeface;

.field private final r:Landroid/graphics/RectF;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 4

    .prologue
    .line 284
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 276
    invoke-static {}, Lcom/gen5w/launcher/render/DayTheme;->isDay()Z

    move-result v0

    iput-boolean v0, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->day:Z

    .line 277
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->p:Landroid/graphics/Paint;

    .line 278
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->r:Landroid/graphics/RectF;

    .line 279
    const-string v0, "sans-serif"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->bold:Landroid/graphics/Typeface;

    const-string v0, "sans-serif"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->plain:Landroid/graphics/Typeface;

    .line 280
    new-instance v0, Lcom/gen5w/launcher/render/Playing;

    invoke-direct {v0}, Lcom/gen5w/launcher/render/Playing;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->now:Lcom/gen5w/launcher/render/Playing;

    .line 284
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 14

    .prologue
    const/high16 v11, 0x40800000    # 4.0f

    const/high16 v3, 0x44020000    # 520.0f

    const/4 v1, 0x0

    const/high16 v4, 0x42b80000    # 92.0f

    .line 294
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 295
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/NaviStrip$Strip;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v3

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/NaviStrip$Strip;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v4

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->scale(FF)V

    .line 296
    iget-object v0, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 297
    iget-object v2, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->p:Landroid/graphics/Paint;

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->day:Z

    if-eqz v0, :cond_fa

    const v0, -0xd0c0907

    :goto_29
    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 298
    iget-object v5, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->p:Landroid/graphics/Paint;

    move-object v0, p1

    move v2, v1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 299
    iget-object v0, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->r:Landroid/graphics/RectF;

    invoke-virtual {v0, v1, v1, v4, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 300
    iget-object v6, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->cover:Landroid/graphics/Bitmap;

    iget-object v7, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->r:Landroid/graphics/RectF;

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->day:Z

    if-eqz v0, :cond_ff

    const v8, -0x837560

    :goto_43
    iget-boolean v9, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->day:Z

    iget-object v10, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->p:Landroid/graphics/Paint;

    move-object v5, p1

    invoke-static/range {v5 .. v10}, Lcom/gen5w/launcher/render/Playing;->square(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;IZLandroid/graphics/Paint;)V

    .line 301
    iget-object v2, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->p:Landroid/graphics/Paint;

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->day:Z

    if-eqz v0, :cond_104

    const v0, 0x2e182130

    :goto_54
    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 302
    iget-object v10, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->p:Landroid/graphics/Paint;

    move-object v5, p1

    move v6, v4

    move v7, v1

    move v8, v3

    move v9, v11

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 303
    iget-object v0, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->now:Lcom/gen5w/launcher/render/Playing;

    iget v0, v0, Lcom/gen5w/launcher/render/Playing;->part:I

    if-lez v0, :cond_89

    .line 304
    iget-object v2, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->p:Landroid/graphics/Paint;

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->day:Z

    if-eqz v0, :cond_109

    const v0, -0x1778d6

    :goto_70
    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 305
    const/high16 v0, 0x43d60000    # 428.0f

    iget-object v2, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->now:Lcom/gen5w/launcher/render/Playing;

    iget v2, v2, Lcom/gen5w/launcher/render/Playing;->part:I

    int-to-float v2, v2

    mul-float/2addr v0, v2

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float/2addr v0, v2

    add-float v8, v4, v0

    iget-object v10, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->p:Landroid/graphics/Paint;

    move-object v5, p1

    move v6, v4

    move v7, v1

    move v9, v11

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 307
    :cond_89
    const/high16 v2, 0x42e00000    # 112.0f

    sub-float v0, v3, v2

    const/high16 v1, 0x41900000    # 18.0f

    sub-float v3, v0, v1

    .line 308
    iget-object v0, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->now:Lcom/gen5w/launcher/render/Playing;

    iget-object v0, v0, Lcom/gen5w/launcher/render/Playing;->artist:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_10d

    const/4 v0, 0x1

    .line 309
    :goto_9c
    iget-object v1, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->p:Landroid/graphics/Paint;

    iget-object v4, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->bold:Landroid/graphics/Typeface;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 310
    iget-object v1, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x41e80000    # 29.0f

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 311
    iget-object v4, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->p:Landroid/graphics/Paint;

    iget-boolean v1, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->day:Z

    if-eqz v1, :cond_10f

    const v1, -0xe7ded0

    :goto_b3
    invoke-virtual {v4, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 312
    iget-object v1, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->now:Lcom/gen5w/launcher/render/Playing;

    iget-object v1, v1, Lcom/gen5w/launcher/render/Playing;->title:Ljava/lang/String;

    iget-object v4, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->p:Landroid/graphics/Paint;

    invoke-static {v1, v4, v3}, Lcom/gen5w/launcher/render/Playing;->fit(Ljava/lang/String;Landroid/graphics/Paint;F)Ljava/lang/String;

    move-result-object v4

    if-eqz v0, :cond_113

    const/high16 v1, 0x42300000    # 44.0f

    :goto_c4
    iget-object v5, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v2, v1, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 313
    if-eqz v0, :cond_f6

    .line 314
    iget-object v0, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->p:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->plain:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 315
    iget-object v0, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x41b00000    # 22.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 316
    iget-object v1, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->p:Landroid/graphics/Paint;

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->day:Z

    if-eqz v0, :cond_116

    const v0, -0xc0b29d

    :goto_e2
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 317
    iget-object v0, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->now:Lcom/gen5w/launcher/render/Playing;

    iget-object v0, v0, Lcom/gen5w/launcher/render/Playing;->artist:Ljava/lang/String;

    iget-object v1, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->p:Landroid/graphics/Paint;

    invoke-static {v0, v1, v3}, Lcom/gen5w/launcher/render/Playing;->fit(Ljava/lang/String;Landroid/graphics/Paint;F)Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x42980000    # 76.0f

    iget-object v3, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 319
    :cond_f6
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 320
    return-void

    .line 297
    :cond_fa
    const v0, -0xdebe7e2

    goto/16 :goto_29

    .line 300
    :cond_ff
    const v8, -0x80735f

    goto/16 :goto_43

    .line 301
    :cond_104
    const v0, 0x40ffffff    # 7.9999995f

    goto/16 :goto_54

    .line 304
    :cond_109
    const/16 v0, -0x4ca4

    goto/16 :goto_70

    .line 308
    :cond_10d
    const/4 v0, 0x0

    goto :goto_9c

    .line 311
    :cond_10f
    const v1, -0x70504

    goto :goto_b3

    .line 312
    :cond_113
    const/high16 v1, 0x42680000    # 58.0f

    goto :goto_c4

    .line 316
    :cond_116
    const v0, -0x362e27

    goto :goto_e2
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 8

    .prologue
    const/high16 v5, 0x41c00000    # 24.0f

    const/4 v4, 0x1

    .line 323
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_16

    .line 324
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->downX:F

    .line 325
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->downY:F

    .line 333
    :cond_15
    :goto_15
    return v4

    .line 326
    :cond_16
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-ne v0, v4, :cond_15

    .line 327
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v1, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->downX:F

    sub-float/2addr v0, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iget v2, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->downY:F

    sub-float/2addr v1, v2

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/NaviStrip$Strip;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x42b80000    # 92.0f

    div-float/2addr v2, v3

    .line 328
    const/high16 v3, 0x42700000    # 60.0f

    mul-float/2addr v3, v2

    cmpl-float v3, v0, v3

    if-gtz v3, :cond_40

    const/high16 v3, 0x41f00000    # 30.0f

    mul-float/2addr v3, v2

    cmpl-float v3, v1, v3

    if-lez v3, :cond_47

    .line 329
    :cond_40
    # setter for: Lcom/gen5w/launcher/render/NaviStrip;->dismissed:Z
    invoke-static {v4}, Lcom/gen5w/launcher/render/NaviStrip;->access$202(Z)Z

    .line 330
    # invokes: Lcom/gen5w/launcher/render/NaviStrip;->remove()V
    invoke-static {}, Lcom/gen5w/launcher/render/NaviStrip;->access$800()V

    goto :goto_15

    .line 331
    :cond_47
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    mul-float v3, v5, v2

    cmpg-float v0, v0, v3

    if-gez v0, :cond_15

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    mul-float v1, v5, v2

    cmpg-float v0, v0, v1

    if-gez v0, :cond_15

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/NaviStrip$Strip;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/MusicSource;->open(Landroid/content/Context;)V

    goto :goto_15
.end method

.method set(Lcom/gen5w/launcher/render/Playing;Landroid/graphics/Bitmap;)V
    .registers 5

    .prologue
    .line 287
    invoke-virtual {p1}, Lcom/gen5w/launcher/render/Playing;->key()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->now:Lcom/gen5w/launcher/render/Playing;

    invoke-virtual {v1}, Lcom/gen5w/launcher/render/Playing;->key()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_27

    iget v0, p1, Lcom/gen5w/launcher/render/Playing;->part:I

    iget-object v1, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->now:Lcom/gen5w/launcher/render/Playing;

    iget v1, v1, Lcom/gen5w/launcher/render/Playing;->part:I

    if-ne v0, v1, :cond_27

    iget-object v0, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->cover:Landroid/graphics/Bitmap;

    if-ne p2, v0, :cond_27

    const/4 v0, 0x1

    .line 288
    :goto_1d
    iput-object p1, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->now:Lcom/gen5w/launcher/render/Playing;

    .line 289
    iput-object p2, p0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->cover:Landroid/graphics/Bitmap;

    .line 290
    if-nez v0, :cond_26

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/NaviStrip$Strip;->invalidate()V

    .line 291
    :cond_26
    return-void

    .line 287
    :cond_27
    const/4 v0, 0x0

    goto :goto_1d
.end method

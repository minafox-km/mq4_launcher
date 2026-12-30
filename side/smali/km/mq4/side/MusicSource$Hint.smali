.class final Lkm/mq4/side/MusicSource$Hint;
.super Landroid/view/View;
.source "MusicSource.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkm/mq4/side/MusicSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Hint"
.end annotation


# instance fields
.field private final accent:I

.field private at:I

.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field private text:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .registers 5

    .prologue
    .line 297
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 290
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lkm/mq4/side/MusicSource$Hint;->p:Landroid/graphics/Paint;

    .line 291
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lkm/mq4/side/MusicSource$Hint;->r:Landroid/graphics/RectF;

    .line 298
    const/high16 v0, -0x1000000

    or-int/2addr v0, p2

    iput v0, p0, Lkm/mq4/side/MusicSource$Hint;->accent:I

    .line 299
    iget-object v0, p0, Lkm/mq4/side/MusicSource$Hint;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 300
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lkm/mq4/side/MusicSource$Hint;->setVisibility(I)V

    .line 301
    return-void
.end method

.method private stay(J)V
    .registers 4

    .prologue
    .line 331
    invoke-virtual {p0, p0}, Lkm/mq4/side/MusicSource$Hint;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 332
    invoke-virtual {p0}, Lkm/mq4/side/MusicSource$Hint;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 333
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Lkm/mq4/side/MusicSource$Hint;->setAlpha(F)V

    .line 334
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lkm/mq4/side/MusicSource$Hint;->setVisibility(I)V

    .line 335
    invoke-virtual {p0, p0, p1, p2}, Lkm/mq4/side/MusicSource$Hint;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 336
    return-void
.end method


# virtual methods
.method hide()V
    .registers 5

    .prologue
    .line 339
    invoke-virtual {p0, p0}, Lkm/mq4/side/MusicSource$Hint;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 340
    invoke-virtual {p0}, Lkm/mq4/side/MusicSource$Hint;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v2, 0xb4

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lkm/mq4/side/MusicSource$Hint$2;

    invoke-direct {v1, p0}, Lkm/mq4/side/MusicSource$Hint$2;-><init>(Lkm/mq4/side/MusicSource$Hint;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 342
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 343
    return-void
.end method

.method protected onAttachedToWindow()V
    .registers 2

    .prologue
    .line 304
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 305
    invoke-virtual {p0}, Lkm/mq4/side/MusicSource$Hint;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    # setter for: Lkm/mq4/side/MusicSource;->app:Landroid/content/Context;
    invoke-static {v0}, Lkm/mq4/side/MusicSource;->access$802(Landroid/content/Context;)Landroid/content/Context;

    .line 306
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    # setter for: Lkm/mq4/side/MusicSource;->hint:Ljava/lang/ref/WeakReference;
    invoke-static {v0}, Lkm/mq4/side/MusicSource;->access$902(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;

    .line 307
    new-instance v0, Lkm/mq4/side/MusicSource$Hint$1;

    invoke-direct {v0, p0}, Lkm/mq4/side/MusicSource$Hint$1;-><init>(Lkm/mq4/side/MusicSource$Hint;)V

    # invokes: Lkm/mq4/side/MusicSource;->work(Ljava/lang/Runnable;)V
    invoke-static {v0}, Lkm/mq4/side/MusicSource;->access$1400(Ljava/lang/Runnable;)V

    .line 310
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 1

    .prologue
    .line 313
    invoke-virtual {p0, p0}, Lkm/mq4/side/MusicSource$Hint;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 314
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 315
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 16

    .prologue
    const/high16 v9, 0x41880000    # 17.0f

    const/4 v1, 0x1

    const/4 v5, 0x0

    const/4 v2, 0x0

    const/high16 v13, 0x40000000    # 2.0f

    .line 350
    invoke-virtual {p0}, Lkm/mq4/side/MusicSource$Hint;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lkm/mq4/side/MusicSource$Hint;->getHeight()I

    move-result v3

    int-to-float v6, v3

    const/high16 v3, 0x42480000    # 50.0f

    div-float v3, v6, v3

    .line 351
    cmpg-float v4, v0, v5

    if-gtz v4, :cond_1a

    .line 377
    :cond_19
    :goto_19
    return-void

    .line 352
    :cond_1a
    iget-object v4, p0, Lkm/mq4/side/MusicSource$Hint;->r:Landroid/graphics/RectF;

    invoke-virtual {v4, v5, v5, v0, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 353
    iget-object v4, p0, Lkm/mq4/side/MusicSource$Hint;->p:Landroid/graphics/Paint;

    const v5, -0x19f4f1ee

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 354
    iget-object v4, p0, Lkm/mq4/side/MusicSource$Hint;->r:Landroid/graphics/RectF;

    div-float v5, v6, v13

    div-float v7, v6, v13

    iget-object v8, p0, Lkm/mq4/side/MusicSource$Hint;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v5, v7, v8}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 355
    iget-object v4, p0, Lkm/mq4/side/MusicSource$Hint;->p:Landroid/graphics/Paint;

    mul-float v5, v9, v3

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 356
    div-float v4, v6, v13

    mul-float v5, v9, v3

    const v7, 0x3eb851ec    # 0.36f

    mul-float/2addr v5, v7

    add-float v7, v4, v5

    .line 357
    iget-object v4, p0, Lkm/mq4/side/MusicSource$Hint;->text:Ljava/lang/String;

    if-eqz v4, :cond_5f

    .line 358
    iget-object v1, p0, Lkm/mq4/side/MusicSource$Hint;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 359
    iget-object v1, p0, Lkm/mq4/side/MusicSource$Hint;->p:Landroid/graphics/Paint;

    const v2, -0x70504

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 360
    iget-object v1, p0, Lkm/mq4/side/MusicSource$Hint;->text:Ljava/lang/String;

    div-float/2addr v0, v13

    iget-object v2, p0, Lkm/mq4/side/MusicSource$Hint;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v7, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_19

    .line 363
    :cond_5f
    const/high16 v4, 0x40a00000    # 5.0f

    mul-float v8, v4, v3

    mul-float v3, v13, v8

    sub-float/2addr v0, v3

    const/high16 v3, 0x40400000    # 3.0f

    div-float v9, v0, v3

    .line 364
    iget v0, p0, Lkm/mq4/side/MusicSource$Hint;->accent:I

    shr-int/lit8 v0, v0, 0x10

    and-int/lit16 v0, v0, 0xff

    mul-int/lit8 v0, v0, 0x3

    iget v3, p0, Lkm/mq4/side/MusicSource$Hint;->accent:I

    shr-int/lit8 v3, v3, 0x8

    and-int/lit16 v3, v3, 0xff

    mul-int/lit8 v3, v3, 0x6

    add-int/2addr v0, v3

    iget v3, p0, Lkm/mq4/side/MusicSource$Hint;->accent:I

    and-int/lit16 v3, v3, 0xff

    add-int/2addr v0, v3

    div-int/lit8 v0, v0, 0xa

    const/16 v3, 0x6e

    if-le v0, v3, :cond_f5

    move v0, v1

    :goto_87
    move v5, v2

    .line 365
    :goto_88
    const/4 v3, 0x3

    if-ge v5, v3, :cond_19

    .line 366
    iget v3, p0, Lkm/mq4/side/MusicSource$Hint;->at:I

    if-ne v5, v3, :cond_f7

    move v4, v1

    .line 367
    :goto_90
    if-eqz v4, :cond_bd

    .line 368
    iget-object v3, p0, Lkm/mq4/side/MusicSource$Hint;->r:Landroid/graphics/RectF;

    int-to-float v10, v5

    mul-float/2addr v10, v9

    add-float/2addr v10, v8

    add-int/lit8 v11, v5, 0x1

    int-to-float v11, v11

    mul-float/2addr v11, v9

    add-float/2addr v11, v8

    sub-float v12, v6, v8

    invoke-virtual {v3, v10, v8, v11, v12}, Landroid/graphics/RectF;->set(FFFF)V

    .line 369
    iget-object v3, p0, Lkm/mq4/side/MusicSource$Hint;->p:Landroid/graphics/Paint;

    iget v10, p0, Lkm/mq4/side/MusicSource$Hint;->accent:I

    invoke-virtual {v3, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 370
    iget-object v3, p0, Lkm/mq4/side/MusicSource$Hint;->r:Landroid/graphics/RectF;

    iget-object v10, p0, Lkm/mq4/side/MusicSource$Hint;->r:Landroid/graphics/RectF;

    invoke-virtual {v10}, Landroid/graphics/RectF;->height()F

    move-result v10

    div-float/2addr v10, v13

    iget-object v11, p0, Lkm/mq4/side/MusicSource$Hint;->r:Landroid/graphics/RectF;

    invoke-virtual {v11}, Landroid/graphics/RectF;->height()F

    move-result v11

    div-float/2addr v11, v13

    iget-object v12, p0, Lkm/mq4/side/MusicSource$Hint;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v10, v11, v12}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 372
    :cond_bd
    iget-object v10, p0, Lkm/mq4/side/MusicSource$Hint;->p:Landroid/graphics/Paint;

    if-eqz v4, :cond_f9

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    :goto_c3
    invoke-virtual {v10, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 373
    iget-object v10, p0, Lkm/mq4/side/MusicSource$Hint;->p:Landroid/graphics/Paint;

    if-eqz v4, :cond_fe

    if-eqz v0, :cond_fc

    const v3, -0xf4ede0

    :goto_cf
    invoke-virtual {v10, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 374
    if-nez v5, :cond_117

    # getter for: Lkm/mq4/side/MusicSource;->modes:[I
    invoke-static {}, Lkm/mq4/side/MusicSource;->access$100()[I

    move-result-object v3

    # getter for: Lkm/mq4/side/MusicSource;->now:I
    invoke-static {}, Lkm/mq4/side/MusicSource;->access$200()I

    move-result v4

    invoke-static {v2, v3, v4}, Lkm/mq4/side/MusicSource;->modeOf(I[II)I

    move-result v3

    const/16 v4, 0x74

    if-ne v3, v4, :cond_114

    const-string v3, "\uc548\ub4dc\ub85c\uc774\ub4dc"

    .line 375
    :goto_e6
    int-to-float v4, v5

    const/high16 v10, 0x3f000000    # 0.5f

    add-float/2addr v4, v10

    mul-float/2addr v4, v9

    add-float/2addr v4, v8

    iget-object v10, p0, Lkm/mq4/side/MusicSource$Hint;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4, v7, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 365
    add-int/lit8 v3, v5, 0x1

    move v5, v3

    goto :goto_88

    :cond_f5
    move v0, v2

    .line 364
    goto :goto_87

    :cond_f7
    move v4, v2

    .line 366
    goto :goto_90

    .line 372
    :cond_f9
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    goto :goto_c3

    .line 373
    :cond_fc
    const/4 v3, -0x1

    goto :goto_cf

    :cond_fe
    # getter for: Lkm/mq4/side/MusicSource;->modes:[I
    invoke-static {}, Lkm/mq4/side/MusicSource;->access$100()[I

    move-result-object v3

    # getter for: Lkm/mq4/side/MusicSource;->now:I
    invoke-static {}, Lkm/mq4/side/MusicSource;->access$200()I

    move-result v4

    invoke-static {v5, v3, v4}, Lkm/mq4/side/MusicSource;->modeOf(I[II)I

    move-result v3

    if-nez v3, :cond_110

    const v3, 0x4df8fafc    # 5.2214976E8f

    goto :goto_cf

    :cond_110
    const v3, -0x26070504

    goto :goto_cf

    .line 374
    :cond_114
    const-string v3, "\uce74\ud50c\ub808\uc774"

    goto :goto_e6

    :cond_117
    if-ne v5, v1, :cond_11c

    const-string v3, "\ube14\ub8e8\ud22c\uc2a4"

    goto :goto_e6

    :cond_11c
    const-string v3, "\ub77c\ub514\uc624"

    goto :goto_e6
.end method

.method public run()V
    .registers 1

    .prologue
    .line 346
    invoke-virtual {p0}, Lkm/mq4/side/MusicSource$Hint;->hide()V

    .line 347
    return-void
.end method

.method say(Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 325
    iput-object p1, p0, Lkm/mq4/side/MusicSource$Hint;->text:Ljava/lang/String;

    .line 326
    invoke-virtual {p0}, Lkm/mq4/side/MusicSource$Hint;->invalidate()V

    .line 327
    const-wide/16 v0, 0xa28

    invoke-direct {p0, v0, v1}, Lkm/mq4/side/MusicSource$Hint;->stay(J)V

    .line 328
    return-void
.end method

.method show(IJ)V
    .registers 6

    .prologue
    .line 318
    iget v0, p0, Lkm/mq4/side/MusicSource$Hint;->at:I

    if-ne p1, v0, :cond_e

    iget-object v0, p0, Lkm/mq4/side/MusicSource$Hint;->text:Ljava/lang/String;

    if-nez v0, :cond_e

    invoke-virtual {p0}, Lkm/mq4/side/MusicSource$Hint;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_11

    :cond_e
    invoke-virtual {p0}, Lkm/mq4/side/MusicSource$Hint;->invalidate()V

    .line 319
    :cond_11
    iput p1, p0, Lkm/mq4/side/MusicSource$Hint;->at:I

    .line 320
    const/4 v0, 0x0

    iput-object v0, p0, Lkm/mq4/side/MusicSource$Hint;->text:Ljava/lang/String;

    .line 321
    invoke-direct {p0, p2, p3}, Lkm/mq4/side/MusicSource$Hint;->stay(J)V

    .line 322
    return-void
.end method

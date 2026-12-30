.class final Lcom/gen5w/launcher/render/Columns$Column;
.super Landroid/widget/FrameLayout;
.source "Columns.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/Columns;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Column"
.end annotation


# instance fields
.field private at:I

.field private final away:Ljava/lang/Runnable;

.field private dy:F

.field private glide:Landroid/animation/ValueAnimator;

.field final ids:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private marks:Z

.field private moving:Z

.field private next:I

.field private final p:Landroid/graphics/Paint;

.field private place:Landroid/widget/FrameLayout$LayoutParams;

.field private final r:Landroid/graphics/RectF;

.field private final s:F


# direct methods
.method constructor <init>(Landroid/content/Context;IF)V
    .registers 6

    .prologue
    .line 265
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 254
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/Columns$Column;->ids:Ljava/util/List;

    .line 256
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/Columns$Column;->p:Landroid/graphics/Paint;

    .line 257
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/Columns$Column;->r:Landroid/graphics/RectF;

    .line 259
    const/4 v0, -0x1

    iput v0, p0, Lcom/gen5w/launcher/render/Columns$Column;->next:I

    .line 293
    new-instance v0, Lcom/gen5w/launcher/render/Columns$Column$1;

    invoke-direct {v0, p0}, Lcom/gen5w/launcher/render/Columns$Column$1;-><init>(Lcom/gen5w/launcher/render/Columns$Column;)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/Columns$Column;->away:Ljava/lang/Runnable;

    .line 266
    iput p3, p0, Lcom/gen5w/launcher/render/Columns$Column;->s:F

    .line 267
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/gen5w/launcher/render/Columns$Column;->setClipChildren(Z)V

    .line 268
    return-void
.end method

.method static synthetic access$000(Lcom/gen5w/launcher/render/Columns$Column;)Landroid/widget/FrameLayout$LayoutParams;
    .registers 2

    .prologue
    .line 253
    iget-object v0, p0, Lcom/gen5w/launcher/render/Columns$Column;->place:Landroid/widget/FrameLayout$LayoutParams;

    return-object v0
.end method

.method static synthetic access$002(Lcom/gen5w/launcher/render/Columns$Column;Landroid/widget/FrameLayout$LayoutParams;)Landroid/widget/FrameLayout$LayoutParams;
    .registers 2

    .prologue
    .line 253
    iput-object p1, p0, Lcom/gen5w/launcher/render/Columns$Column;->place:Landroid/widget/FrameLayout$LayoutParams;

    return-object p1
.end method

.method static synthetic access$100(Lcom/gen5w/launcher/render/Columns$Column;)I
    .registers 2

    .prologue
    .line 253
    iget v0, p0, Lcom/gen5w/launcher/render/Columns$Column;->at:I

    return v0
.end method

.method static synthetic access$102(Lcom/gen5w/launcher/render/Columns$Column;I)I
    .registers 2

    .prologue
    .line 253
    iput p1, p0, Lcom/gen5w/launcher/render/Columns$Column;->at:I

    return p1
.end method

.method static synthetic access$200(Lcom/gen5w/launcher/render/Columns$Column;)V
    .registers 1

    .prologue
    .line 253
    invoke-direct {p0}, Lcom/gen5w/launcher/render/Columns$Column;->stand()V

    return-void
.end method

.method static synthetic access$302(Lcom/gen5w/launcher/render/Columns$Column;Z)Z
    .registers 2

    .prologue
    .line 253
    iput-boolean p1, p0, Lcom/gen5w/launcher/render/Columns$Column;->marks:Z

    return p1
.end method

.method static synthetic access$502(Lcom/gen5w/launcher/render/Columns$Column;F)F
    .registers 2

    .prologue
    .line 253
    iput p1, p0, Lcom/gen5w/launcher/render/Columns$Column;->dy:F

    return p1
.end method

.method static synthetic access$600(Lcom/gen5w/launcher/render/Columns$Column;)V
    .registers 1

    .prologue
    .line 253
    invoke-direct {p0}, Lcom/gen5w/launcher/render/Columns$Column;->place()V

    return-void
.end method

.method static synthetic access$702(Lcom/gen5w/launcher/render/Columns$Column;Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;
    .registers 2

    .prologue
    .line 253
    iput-object p1, p0, Lcom/gen5w/launcher/render/Columns$Column;->glide:Landroid/animation/ValueAnimator;

    return-object p1
.end method

.method static synthetic access$802(Lcom/gen5w/launcher/render/Columns$Column;Z)Z
    .registers 2

    .prologue
    .line 253
    iput-boolean p1, p0, Lcom/gen5w/launcher/render/Columns$Column;->moving:Z

    return p1
.end method

.method static synthetic access$900(Lcom/gen5w/launcher/render/Columns$Column;)Ljava/lang/Runnable;
    .registers 2

    .prologue
    .line 253
    iget-object v0, p0, Lcom/gen5w/launcher/render/Columns$Column;->away:Ljava/lang/Runnable;

    return-object v0
.end method

.method private begin()V
    .registers 2

    .prologue
    .line 301
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/Columns$Column;->moving:Z

    if-eqz v0, :cond_5

    .line 305
    :goto_4
    return-void

    .line 302
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gen5w/launcher/render/Columns$Column;->marks:Z

    iput-boolean v0, p0, Lcom/gen5w/launcher/render/Columns$Column;->moving:Z

    .line 303
    iget-object v0, p0, Lcom/gen5w/launcher/render/Columns$Column;->away:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/gen5w/launcher/render/Columns$Column;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 304
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Columns$Column;->invalidate()V

    goto :goto_4
.end method

.method private place()V
    .registers 4

    .prologue
    .line 330
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Columns$Column;->card()Landroid/view/View;

    move-result-object v0

    iget v1, p0, Lcom/gen5w/launcher/render/Columns$Column;->dy:F

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationY(F)V

    .line 331
    iget v0, p0, Lcom/gen5w/launcher/render/Columns$Column;->next:I

    if-ltz v0, :cond_25

    iget v0, p0, Lcom/gen5w/launcher/render/Columns$Column;->next:I

    invoke-virtual {p0, v0}, Lcom/gen5w/launcher/render/Columns$Column;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    iget v0, p0, Lcom/gen5w/launcher/render/Columns$Column;->dy:F

    const/4 v2, 0x0

    cmpg-float v0, v0, v2

    if-gez v0, :cond_26

    iget v0, p0, Lcom/gen5w/launcher/render/Columns$Column;->dy:F

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Columns$Column;->getHeight()I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v0, v2

    :goto_22
    invoke-virtual {v1, v0}, Landroid/view/View;->setTranslationY(F)V

    .line 332
    :cond_25
    return-void

    .line 331
    :cond_26
    iget v0, p0, Lcom/gen5w/launcher/render/Columns$Column;->dy:F

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Columns$Column;->getHeight()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v0, v2

    goto :goto_22
.end method

.method private settle(Z)V
    .registers 7

    .prologue
    const/4 v0, 0x0

    .line 357
    if-eqz p1, :cond_3c

    iget v1, p0, Lcom/gen5w/launcher/render/Columns$Column;->next:I

    move v2, v1

    .line 358
    :goto_6
    if-nez p1, :cond_40

    .line 359
    :goto_8
    const/4 v1, 0x2

    new-array v1, v1, [F

    const/4 v3, 0x0

    iget v4, p0, Lcom/gen5w/launcher/render/Columns$Column;->dy:F

    aput v4, v1, v3

    const/4 v3, 0x1

    aput v0, v1, v3

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/render/Columns$Column;->glide:Landroid/animation/ValueAnimator;

    .line 360
    iget-object v3, p0, Lcom/gen5w/launcher/render/Columns$Column;->glide:Landroid/animation/ValueAnimator;

    if-eqz p1, :cond_53

    const-wide/16 v0, 0xf0

    :goto_1f
    invoke-virtual {v3, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 361
    iget-object v0, p0, Lcom/gen5w/launcher/render/Columns$Column;->glide:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/gen5w/launcher/render/Columns$Column$2;

    invoke-direct {v1, p0}, Lcom/gen5w/launcher/render/Columns$Column$2;-><init>(Lcom/gen5w/launcher/render/Columns$Column;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 367
    iget-object v0, p0, Lcom/gen5w/launcher/render/Columns$Column;->glide:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/gen5w/launcher/render/Columns$Column$3;

    invoke-direct {v1, p0, v2}, Lcom/gen5w/launcher/render/Columns$Column$3;-><init>(Lcom/gen5w/launcher/render/Columns$Column;I)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 381
    iget-object v0, p0, Lcom/gen5w/launcher/render/Columns$Column;->glide:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 382
    return-void

    .line 357
    :cond_3c
    iget v1, p0, Lcom/gen5w/launcher/render/Columns$Column;->at:I

    move v2, v1

    goto :goto_6

    .line 358
    :cond_40
    iget v1, p0, Lcom/gen5w/launcher/render/Columns$Column;->dy:F

    cmpg-float v0, v1, v0

    if-gez v0, :cond_4d

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Columns$Column;->getHeight()I

    move-result v0

    neg-int v0, v0

    int-to-float v0, v0

    goto :goto_8

    :cond_4d
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Columns$Column;->getHeight()I

    move-result v0

    int-to-float v0, v0

    goto :goto_8

    .line 360
    :cond_53
    const-wide/16 v0, 0xaa

    goto :goto_1f
.end method

.method private stand()V
    .registers 6

    .prologue
    const/4 v1, 0x0

    const/4 v4, 0x0

    .line 278
    const/4 v0, -0x1

    iput v0, p0, Lcom/gen5w/launcher/render/Columns$Column;->next:I

    .line 279
    iput v4, p0, Lcom/gen5w/launcher/render/Columns$Column;->dy:F

    move v0, v1

    .line 280
    :goto_8
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Columns$Column;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_22

    .line 281
    invoke-virtual {p0, v0}, Lcom/gen5w/launcher/render/Columns$Column;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 282
    invoke-virtual {v3, v4}, Landroid/view/View;->setTranslationY(F)V

    .line 283
    iget v2, p0, Lcom/gen5w/launcher/render/Columns$Column;->at:I

    if-ne v0, v2, :cond_20

    move v2, v1

    :goto_1a
    invoke-virtual {v3, v2}, Landroid/view/View;->setVisibility(I)V

    .line 280
    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    .line 283
    :cond_20
    const/4 v2, 0x4

    goto :goto_1a

    .line 285
    :cond_22
    return-void
.end method


# virtual methods
.method busy()Z
    .registers 2

    .prologue
    .line 274
    iget-object v0, p0, Lcom/gen5w/launcher/render/Columns$Column;->glide:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x0

    goto :goto_5
.end method

.method card()Landroid/view/View;
    .registers 2

    .prologue
    .line 272
    iget v0, p0, Lcom/gen5w/launcher/render/Columns$Column;->at:I

    invoke-virtual {p0, v0}, Lcom/gen5w/launcher/render/Columns$Column;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .registers 15

    .prologue
    .line 391
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/Columns$Column;->moving:Z

    if-eqz v0, :cond_20

    .line 392
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 393
    const/high16 v0, -0x3de00000    # -40.0f

    iget v1, p0, Lcom/gen5w/launcher/render/Columns$Column;->s:F

    mul-float/2addr v0, v1

    const/4 v1, 0x0

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Columns$Column;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x42200000    # 40.0f

    iget v4, p0, Lcom/gen5w/launcher/render/Columns$Column;->s:F

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Columns$Column;->getHeight()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 395
    :cond_20
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchDraw(Landroid/graphics/Canvas;)V

    .line 396
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/Columns$Column;->moving:Z

    if-eqz v0, :cond_2a

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 397
    :cond_2a
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Columns$Column;->getChildCount()I

    move-result v4

    .line 398
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/Columns$Column;->marks:Z

    if-eqz v0, :cond_35

    const/4 v0, 0x2

    if-ge v4, v0, :cond_36

    .line 411
    :cond_35
    return-void

    .line 399
    :cond_36
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Columns$Column;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    add-int/lit8 v1, v4, -0x1

    int-to-float v1, v1

    const/high16 v2, 0x41700000    # 15.0f

    mul-float/2addr v1, v2

    const/high16 v2, 0x41500000    # 13.0f

    add-float/2addr v1, v2

    iget v2, p0, Lcom/gen5w/launcher/render/Columns$Column;->s:F

    mul-float/2addr v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    sub-float v3, v0, v1

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Columns$Column;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x41500000    # 13.0f

    iget v2, p0, Lcom/gen5w/launcher/render/Columns$Column;->s:F

    mul-float/2addr v1, v2

    sub-float v5, v0, v1

    .line 400
    iget v0, p0, Lcom/gen5w/launcher/render/Columns$Column;->next:I

    if-ltz v0, :cond_f1

    iget v0, p0, Lcom/gen5w/launcher/render/Columns$Column;->dy:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Columns$Column;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    cmpl-float v0, v0, v1

    if-lez v0, :cond_f1

    iget v0, p0, Lcom/gen5w/launcher/render/Columns$Column;->next:I

    .line 401
    :goto_73
    const/4 v1, 0x0

    move v2, v1

    :goto_75
    if-ge v2, v4, :cond_35

    .line 402
    if-ne v2, v0, :cond_f4

    const/high16 v1, 0x41980000    # 19.0f

    :goto_7b
    iget v6, p0, Lcom/gen5w/launcher/render/Columns$Column;->s:F

    mul-float/2addr v6, v1

    .line 403
    iget-object v1, p0, Lcom/gen5w/launcher/render/Columns$Column;->r:Landroid/graphics/RectF;

    const v7, 0x3f99999a    # 1.2f

    iget v8, p0, Lcom/gen5w/launcher/render/Columns$Column;->s:F

    mul-float/2addr v7, v8

    sub-float v7, v5, v7

    const v8, 0x3f99999a    # 1.2f

    iget v9, p0, Lcom/gen5w/launcher/render/Columns$Column;->s:F

    mul-float/2addr v8, v9

    sub-float v8, v3, v8

    const v9, 0x40c66666    # 6.2f

    iget v10, p0, Lcom/gen5w/launcher/render/Columns$Column;->s:F

    mul-float/2addr v9, v10

    add-float/2addr v9, v5

    add-float v10, v3, v6

    const v11, 0x3f99999a    # 1.2f

    iget v12, p0, Lcom/gen5w/launcher/render/Columns$Column;->s:F

    mul-float/2addr v11, v12

    add-float/2addr v10, v11

    invoke-virtual {v1, v7, v8, v9, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 404
    iget-object v1, p0, Lcom/gen5w/launcher/render/Columns$Column;->p:Landroid/graphics/Paint;

    const v7, -0x7fefebe8

    invoke-virtual {v1, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 405
    iget-object v1, p0, Lcom/gen5w/launcher/render/Columns$Column;->r:Landroid/graphics/RectF;

    const v7, 0x406ccccd    # 3.7f

    iget v8, p0, Lcom/gen5w/launcher/render/Columns$Column;->s:F

    mul-float/2addr v7, v8

    const v8, 0x406ccccd    # 3.7f

    iget v9, p0, Lcom/gen5w/launcher/render/Columns$Column;->s:F

    mul-float/2addr v8, v9

    iget-object v9, p0, Lcom/gen5w/launcher/render/Columns$Column;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v7, v8, v9}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 406
    iget-object v1, p0, Lcom/gen5w/launcher/render/Columns$Column;->r:Landroid/graphics/RectF;

    const/high16 v7, 0x40a00000    # 5.0f

    iget v8, p0, Lcom/gen5w/launcher/render/Columns$Column;->s:F

    mul-float/2addr v7, v8

    add-float/2addr v7, v5

    add-float v8, v3, v6

    invoke-virtual {v1, v5, v3, v7, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 407
    iget-object v7, p0, Lcom/gen5w/launcher/render/Columns$Column;->p:Landroid/graphics/Paint;

    if-ne v2, v0, :cond_f7

    const v1, -0xe0b09

    :goto_d2
    invoke-virtual {v7, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 408
    iget-object v1, p0, Lcom/gen5w/launcher/render/Columns$Column;->r:Landroid/graphics/RectF;

    const/high16 v7, 0x40200000    # 2.5f

    iget v8, p0, Lcom/gen5w/launcher/render/Columns$Column;->s:F

    mul-float/2addr v7, v8

    const/high16 v8, 0x40200000    # 2.5f

    iget v9, p0, Lcom/gen5w/launcher/render/Columns$Column;->s:F

    mul-float/2addr v8, v9

    iget-object v9, p0, Lcom/gen5w/launcher/render/Columns$Column;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v7, v8, v9}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 409
    const/high16 v1, 0x41100000    # 9.0f

    iget v7, p0, Lcom/gen5w/launcher/render/Columns$Column;->s:F

    mul-float/2addr v1, v7

    add-float/2addr v1, v6

    add-float/2addr v3, v1

    .line 401
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_75

    .line 400
    :cond_f1
    iget v0, p0, Lcom/gen5w/launcher/render/Columns$Column;->at:I

    goto :goto_73

    .line 402
    :cond_f4
    const/high16 v1, 0x40c00000    # 6.0f

    goto :goto_7b

    .line 407
    :cond_f7
    const v1, -0x660e0b09

    goto :goto_d2
.end method

.method drag(F)V
    .registers 6

    .prologue
    const/4 v3, 0x0

    .line 309
    invoke-direct {p0}, Lcom/gen5w/launcher/render/Columns$Column;->begin()V

    .line 310
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Columns$Column;->getChildCount()I

    move-result v1

    .line 311
    const/4 v0, 0x2

    if-ge v1, v0, :cond_2d

    .line 312
    const/high16 v0, -0x3dc80000    # -46.0f

    iget v1, p0, Lcom/gen5w/launcher/render/Columns$Column;->s:F

    mul-float/2addr v0, v1

    const/high16 v1, 0x42380000    # 46.0f

    iget v2, p0, Lcom/gen5w/launcher/render/Columns$Column;->s:F

    mul-float/2addr v1, v2

    const v2, 0x3e4ccccd    # 0.2f

    mul-float/2addr v2, p1

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/render/Columns$Column;->dy:F

    .line 313
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Columns$Column;->card()Landroid/view/View;

    move-result-object v0

    iget v1, p0, Lcom/gen5w/launcher/render/Columns$Column;->dy:F

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationY(F)V

    .line 327
    :goto_2c
    return-void

    .line 316
    :cond_2d
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Columns$Column;->getHeight()I

    move-result v0

    int-to-float v0, v0

    .line 317
    neg-float v2, v0

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/render/Columns$Column;->dy:F

    .line 318
    iget v0, p0, Lcom/gen5w/launcher/render/Columns$Column;->dy:F

    cmpl-float v0, v0, v3

    if-eqz v0, :cond_6c

    .line 319
    iget v2, p0, Lcom/gen5w/launcher/render/Columns$Column;->at:I

    iget v0, p0, Lcom/gen5w/launcher/render/Columns$Column;->dy:F

    cmpg-float v0, v0, v3

    if-gez v0, :cond_70

    const/4 v0, 0x1

    :goto_4c
    add-int/2addr v0, v2

    rem-int/2addr v0, v1

    add-int/2addr v0, v1

    rem-int/2addr v0, v1

    .line 320
    iget v1, p0, Lcom/gen5w/launcher/render/Columns$Column;->next:I

    if-eq v0, v1, :cond_6c

    .line 321
    iget v1, p0, Lcom/gen5w/launcher/render/Columns$Column;->next:I

    if-ltz v1, :cond_62

    iget v1, p0, Lcom/gen5w/launcher/render/Columns$Column;->next:I

    invoke-virtual {p0, v1}, Lcom/gen5w/launcher/render/Columns$Column;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 322
    :cond_62
    iput v0, p0, Lcom/gen5w/launcher/render/Columns$Column;->next:I

    .line 323
    invoke-virtual {p0, v0}, Lcom/gen5w/launcher/render/Columns$Column;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 326
    :cond_6c
    invoke-direct {p0}, Lcom/gen5w/launcher/render/Columns$Column;->place()V

    goto :goto_2c

    .line 319
    :cond_70
    const/4 v0, -0x1

    goto :goto_4c
.end method

.method drop(F)V
    .registers 8

    .prologue
    const/4 v5, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 336
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v3, 0x43e10000    # 450.0f

    iget v4, p0, Lcom/gen5w/launcher/render/Columns$Column;->s:F

    mul-float/2addr v3, v4

    cmpl-float v0, v0, v3

    if-lez v0, :cond_2f

    move v0, v1

    .line 337
    :goto_11
    iget v3, p0, Lcom/gen5w/launcher/render/Columns$Column;->next:I

    if-ltz v3, :cond_48

    iget v3, p0, Lcom/gen5w/launcher/render/Columns$Column;->dy:F

    cmpl-float v3, v3, v5

    if-eqz v3, :cond_48

    if-eqz v0, :cond_35

    cmpg-float v0, p1, v5

    if-gez v0, :cond_31

    move v0, v1

    :goto_22
    iget v3, p0, Lcom/gen5w/launcher/render/Columns$Column;->dy:F

    cmpg-float v3, v3, v5

    if-gez v3, :cond_33

    move v3, v1

    :goto_29
    if-ne v0, v3, :cond_48

    :cond_2b
    :goto_2b
    invoke-direct {p0, v1}, Lcom/gen5w/launcher/render/Columns$Column;->settle(Z)V

    .line 338
    return-void

    :cond_2f
    move v0, v2

    .line 336
    goto :goto_11

    :cond_31
    move v0, v2

    .line 337
    goto :goto_22

    :cond_33
    move v3, v2

    goto :goto_29

    :cond_35
    iget v0, p0, Lcom/gen5w/launcher/render/Columns$Column;->dy:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Columns$Column;->getHeight()I

    move-result v3

    int-to-float v3, v3

    const v4, 0x3e3851ec    # 0.18f

    mul-float/2addr v3, v4

    cmpl-float v0, v0, v3

    if-gtz v0, :cond_2b

    :cond_48
    move v1, v2

    goto :goto_2b
.end method

.method go(I)V
    .registers 4

    .prologue
    .line 341
    iget v0, p0, Lcom/gen5w/launcher/render/Columns$Column;->at:I

    if-eq p1, v0, :cond_8

    iget-object v0, p0, Lcom/gen5w/launcher/render/Columns$Column;->glide:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_9

    .line 354
    :cond_8
    :goto_8
    return-void

    .line 342
    :cond_9
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Columns$Column;->isShown()Z

    move-result v0

    if-eqz v0, :cond_15

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Columns$Column;->getHeight()I

    move-result v0

    if-gtz v0, :cond_22

    .line 343
    :cond_15
    iput p1, p0, Lcom/gen5w/launcher/render/Columns$Column;->at:I

    .line 344
    invoke-direct {p0}, Lcom/gen5w/launcher/render/Columns$Column;->stand()V

    .line 345
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Columns$Column;->getContext()Landroid/content/Context;

    move-result-object v0

    # invokes: Lcom/gen5w/launcher/render/Columns;->turned(Landroid/content/Context;)V
    invoke-static {v0}, Lcom/gen5w/launcher/render/Columns;->access$400(Landroid/content/Context;)V

    goto :goto_8

    .line 348
    :cond_22
    invoke-direct {p0}, Lcom/gen5w/launcher/render/Columns$Column;->begin()V

    .line 349
    iput p1, p0, Lcom/gen5w/launcher/render/Columns$Column;->next:I

    .line 350
    invoke-virtual {p0, p1}, Lcom/gen5w/launcher/render/Columns$Column;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 351
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lcom/gen5w/launcher/render/Columns$Column;->dy:F

    .line 352
    invoke-direct {p0}, Lcom/gen5w/launcher/render/Columns$Column;->place()V

    .line 353
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/Columns$Column;->settle(Z)V

    goto :goto_8
.end method

.method protected onDetachedFromWindow()V
    .registers 2

    .prologue
    .line 385
    iget-object v0, p0, Lcom/gen5w/launcher/render/Columns$Column;->away:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/gen5w/launcher/render/Columns$Column;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 386
    iget-object v0, p0, Lcom/gen5w/launcher/render/Columns$Column;->glide:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/gen5w/launcher/render/Columns$Column;->glide:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 387
    :cond_e
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    .line 388
    return-void
.end method

.method settled()V
    .registers 2

    .prologue
    .line 289
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Columns$Column;->card()Landroid/view/View;

    move-result-object v0

    .line 290
    if-eqz v0, :cond_9

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    .line 291
    :cond_9
    return-void
.end method

.method shown()I
    .registers 3

    .prologue
    .line 270
    iget-object v0, p0, Lcom/gen5w/launcher/render/Columns$Column;->ids:Ljava/util/List;

    iget v1, p0, Lcom/gen5w/launcher/render/Columns$Column;->at:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

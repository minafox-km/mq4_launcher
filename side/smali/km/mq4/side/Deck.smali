.class Lkm/mq4/side/Deck;
.super Landroid/view/ViewGroup;
.source "Deck.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkm/mq4/side/Deck$Listener;,
        Lkm/mq4/side/Deck$Page;
    }
.end annotation


# instance fields
.field private active:Z

.field private downX:F

.field private downY:F

.field private dragging:Z

.field private from:F

.field private glide:Landroid/animation/ValueAnimator;

.field private listener:Lkm/mq4/side/Deck$Listener;

.field private final mark:Landroid/graphics/Paint;

.field private marksUntil:J

.field private page:I

.field private pos:F

.field private final r:Landroid/graphics/RectF;

.field private final slop:I

.field private speed:Landroid/view/VelocityTracker;

.field private final vertical:Z


# direct methods
.method constructor <init>(Landroid/content/Context;Z)V
    .registers 5

    .prologue
    .line 41
    invoke-direct {p0, p1}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    .line 30
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lkm/mq4/side/Deck;->mark:Landroid/graphics/Paint;

    .line 31
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lkm/mq4/side/Deck;->r:Landroid/graphics/RectF;

    .line 42
    iput-boolean p2, p0, Lkm/mq4/side/Deck;->vertical:Z

    .line 43
    const/16 v0, 0xc

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lkm/mq4/side/Deck;->slop:I

    .line 44
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lkm/mq4/side/Deck;->setWillNotDraw(Z)V

    .line 45
    return-void
.end method

.method static synthetic access$002(Lkm/mq4/side/Deck;F)F
    .registers 2

    .prologue
    .line 24
    iput p1, p0, Lkm/mq4/side/Deck;->pos:F

    return p1
.end method

.method static synthetic access$100(Lkm/mq4/side/Deck;)V
    .registers 1

    .prologue
    .line 24
    invoke-direct {p0}, Lkm/mq4/side/Deck;->place()V

    return-void
.end method

.method static synthetic access$200(Lkm/mq4/side/Deck;)Landroid/animation/ValueAnimator;
    .registers 2

    .prologue
    .line 24
    iget-object v0, p0, Lkm/mq4/side/Deck;->glide:Landroid/animation/ValueAnimator;

    return-object v0
.end method

.method static synthetic access$202(Lkm/mq4/side/Deck;Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;
    .registers 2

    .prologue
    .line 24
    iput-object p1, p0, Lkm/mq4/side/Deck;->glide:Landroid/animation/ValueAnimator;

    return-object p1
.end method

.method static synthetic access$300(Lkm/mq4/side/Deck;I)V
    .registers 2

    .prologue
    .line 24
    invoke-direct {p0, p1}, Lkm/mq4/side/Deck;->settle(I)V

    return-void
.end method

.method private along(Landroid/view/MotionEvent;)Z
    .registers 8

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    const v5, 0x3f933333    # 1.15f

    .line 162
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    iget v3, p0, Lkm/mq4/side/Deck;->downX:F

    sub-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    iget v4, p0, Lkm/mq4/side/Deck;->downY:F

    sub-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    .line 163
    iget-boolean v4, p0, Lkm/mq4/side/Deck;->vertical:Z

    if-eqz v4, :cond_2e

    iget v4, p0, Lkm/mq4/side/Deck;->slop:I

    int-to-float v4, v4

    cmpl-float v4, v3, v4

    if-lez v4, :cond_2c

    mul-float/2addr v2, v5

    cmpl-float v2, v3, v2

    if-lez v2, :cond_2c

    :cond_2b
    :goto_2b
    return v0

    :cond_2c
    move v0, v1

    goto :goto_2b

    :cond_2e
    iget v4, p0, Lkm/mq4/side/Deck;->slop:I

    int-to-float v4, v4

    cmpl-float v4, v2, v4

    if-lez v4, :cond_3a

    mul-float/2addr v3, v5

    cmpl-float v2, v2, v3

    if-gtz v2, :cond_2b

    :cond_3a
    move v0, v1

    goto :goto_2b
.end method

.method private down(Landroid/view/MotionEvent;)V
    .registers 4

    .prologue
    .line 176
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lkm/mq4/side/Deck;->downX:F

    .line 177
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lkm/mq4/side/Deck;->downY:F

    .line 178
    const/4 v0, 0x0

    iput-boolean v0, p0, Lkm/mq4/side/Deck;->dragging:Z

    .line 179
    iget-object v0, p0, Lkm/mq4/side/Deck;->speed:Landroid/view/VelocityTracker;

    if-nez v0, :cond_19

    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Lkm/mq4/side/Deck;->speed:Landroid/view/VelocityTracker;

    .line 180
    :cond_19
    iget-object v0, p0, Lkm/mq4/side/Deck;->speed:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->clear()V

    .line 181
    iget-object v0, p0, Lkm/mq4/side/Deck;->speed:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 182
    iget-object v0, p0, Lkm/mq4/side/Deck;->glide:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_3f

    iget v0, p0, Lkm/mq4/side/Deck;->pos:F

    iget v1, p0, Lkm/mq4/side/Deck;->pos:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3d23d70a    # 0.04f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_3f

    invoke-direct {p0, p1}, Lkm/mq4/side/Deck;->grab(Landroid/view/MotionEvent;)V

    .line 183
    :cond_3f
    return-void
.end method

.method private glideTo(F)V
    .registers 6

    .prologue
    .line 126
    invoke-direct {p0}, Lkm/mq4/side/Deck;->stop()V

    .line 127
    const/4 v0, 0x2

    new-array v0, v0, [F

    const/4 v1, 0x0

    iget v2, p0, Lkm/mq4/side/Deck;->pos:F

    aput v2, v0, v1

    const/4 v1, 0x1

    aput p1, v0, v1

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lkm/mq4/side/Deck;->glide:Landroid/animation/ValueAnimator;

    .line 128
    const-wide/16 v2, 0x104

    invoke-virtual {v0, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 129
    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    const v2, 0x3fcccccd    # 1.6f

    invoke-direct {v1, v2}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 130
    new-instance v1, Lkm/mq4/side/Deck$1;

    invoke-direct {v1, p0}, Lkm/mq4/side/Deck$1;-><init>(Lkm/mq4/side/Deck;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 136
    new-instance v1, Lkm/mq4/side/Deck$2;

    invoke-direct {v1, p0, v0, p1}, Lkm/mq4/side/Deck$2;-><init>(Lkm/mq4/side/Deck;Landroid/animation/ValueAnimator;F)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 143
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 144
    return-void
.end method

.method private grab(Landroid/view/MotionEvent;)V
    .registers 6

    .prologue
    const/4 v3, 0x1

    .line 167
    iput-boolean v3, p0, Lkm/mq4/side/Deck;->dragging:Z

    .line 168
    invoke-direct {p0}, Lkm/mq4/side/Deck;->stop()V

    .line 169
    iget v1, p0, Lkm/mq4/side/Deck;->pos:F

    iget-boolean v0, p0, Lkm/mq4/side/Deck;->vertical:Z

    if-eqz v0, :cond_29

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    :goto_10
    invoke-direct {p0}, Lkm/mq4/side/Deck;->size()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v0, v2

    add-float/2addr v0, v1

    iput v0, p0, Lkm/mq4/side/Deck;->from:F

    .line 170
    invoke-virtual {p0}, Lkm/mq4/side/Deck;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 171
    if-eqz v0, :cond_22

    invoke-interface {v0, v3}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 172
    :cond_22
    const-wide/32 v0, 0xea60

    invoke-virtual {p0, v0, v1}, Lkm/mq4/side/Deck;->marks(J)V

    .line 173
    return-void

    .line 169
    :cond_29
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    goto :goto_10
.end method

.method static offset(IFI)F
    .registers 6

    .prologue
    .line 66
    int-to-float v0, p0

    sub-float/2addr v0, p1

    int-to-float v1, p2

    rem-float/2addr v0, v1

    .line 67
    const/4 v1, 0x0

    cmpg-float v1, v0, v1

    if-gez v1, :cond_b

    int-to-float v1, p2

    add-float/2addr v0, v1

    .line 68
    :cond_b
    int-to-float v1, p2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    cmpl-float v1, v0, v1

    if-lez v1, :cond_15

    int-to-float v1, p2

    sub-float/2addr v0, v1

    :cond_15
    return v0
.end method

.method private place()V
    .registers 10

    .prologue
    const/4 v3, 0x0

    const/4 v1, 0x0

    .line 76
    invoke-virtual {p0}, Lkm/mq4/side/Deck;->getChildCount()I

    move-result v5

    invoke-direct {p0}, Lkm/mq4/side/Deck;->size()I

    move-result v6

    move v4, v1

    .line 77
    :goto_b
    if-ge v4, v5, :cond_4e

    .line 78
    invoke-virtual {p0, v4}, Lkm/mq4/side/Deck;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    .line 79
    iget v0, p0, Lkm/mq4/side/Deck;->pos:F

    invoke-static {v4, v0, v5}, Lkm/mq4/side/Deck;->offset(IFI)F

    move-result v2

    .line 80
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v8, 0x3f7fbe77    # 0.999f

    cmpg-float v0, v0, v8

    if-gez v0, :cond_3e

    const/4 v0, 0x1

    .line 81
    :goto_23
    iget-boolean v8, p0, Lkm/mq4/side/Deck;->vertical:Z

    if-eqz v8, :cond_42

    if-eqz v0, :cond_40

    int-to-float v8, v6

    mul-float/2addr v2, v8

    :goto_2b
    invoke-virtual {v7, v2}, Landroid/view/View;->setTranslationY(F)V

    .line 82
    :goto_2e
    if-eqz v0, :cond_4c

    move v0, v1

    .line 83
    :goto_31
    invoke-virtual {v7}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-eq v2, v0, :cond_3a

    invoke-virtual {v7, v0}, Landroid/view/View;->setVisibility(I)V

    .line 77
    :cond_3a
    add-int/lit8 v0, v4, 0x1

    move v4, v0

    goto :goto_b

    :cond_3e
    move v0, v1

    .line 80
    goto :goto_23

    :cond_40
    move v2, v3

    .line 81
    goto :goto_2b

    :cond_42
    if-eqz v0, :cond_4a

    int-to-float v8, v6

    mul-float/2addr v2, v8

    :goto_46
    invoke-virtual {v7, v2}, Landroid/view/View;->setTranslationX(F)V

    goto :goto_2e

    :cond_4a
    move v2, v3

    goto :goto_46

    .line 82
    :cond_4c
    const/4 v0, 0x4

    goto :goto_31

    .line 85
    :cond_4e
    invoke-virtual {p0}, Lkm/mq4/side/Deck;->invalidate()V

    .line 86
    return-void
.end method

.method private release(FF)V
    .registers 9

    .prologue
    const/4 v1, -0x1

    const/4 v0, 0x1

    const/4 v5, 0x0

    const/4 v2, 0x0

    .line 234
    iput-boolean v2, p0, Lkm/mq4/side/Deck;->dragging:Z

    .line 236
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const/high16 v4, 0x43e10000    # 450.0f

    cmpl-float v3, v3, v4

    if-lez v3, :cond_35

    cmpg-float v3, p2, v5

    if-gez v3, :cond_2d

    move v4, v0

    :goto_15
    cmpg-float v3, p1, v5

    if-gez v3, :cond_2f

    move v3, v0

    :goto_1a
    if-ne v4, v3, :cond_33

    cmpg-float v2, p1, v5

    if-gez v2, :cond_31

    .line 238
    :cond_20
    :goto_20
    iget v1, p0, Lkm/mq4/side/Deck;->page:I

    add-int/2addr v0, v1

    int-to-float v0, v0

    invoke-direct {p0, v0}, Lkm/mq4/side/Deck;->glideTo(F)V

    .line 239
    const-wide/16 v0, 0x578

    invoke-virtual {p0, v0, v1}, Lkm/mq4/side/Deck;->marks(J)V

    .line 240
    return-void

    :cond_2d
    move v4, v2

    .line 236
    goto :goto_15

    :cond_2f
    move v3, v2

    goto :goto_1a

    :cond_31
    move v0, v1

    goto :goto_20

    :cond_33
    move v0, v2

    goto :goto_20

    .line 237
    :cond_35
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const v4, 0x3e19999a    # 0.15f

    cmpl-float v3, v3, v4

    if-lez v3, :cond_46

    cmpg-float v2, p1, v5

    if-ltz v2, :cond_20

    move v0, v1

    goto :goto_20

    :cond_46
    move v0, v2

    goto :goto_20
.end method

.method private settle(I)V
    .registers 5

    .prologue
    .line 147
    invoke-virtual {p0}, Lkm/mq4/side/Deck;->getChildCount()I

    move-result v0

    rem-int v1, p1, v0

    add-int/2addr v1, v0

    rem-int v0, v1, v0

    iget v1, p0, Lkm/mq4/side/Deck;->page:I

    .line 148
    int-to-float v2, v0

    iput v2, p0, Lkm/mq4/side/Deck;->pos:F

    .line 149
    iput v0, p0, Lkm/mq4/side/Deck;->page:I

    .line 150
    invoke-direct {p0}, Lkm/mq4/side/Deck;->place()V

    .line 151
    if-ne v0, v1, :cond_16

    .line 157
    :cond_15
    :goto_15
    return-void

    .line 152
    :cond_16
    iget-boolean v2, p0, Lkm/mq4/side/Deck;->active:Z

    if-eqz v2, :cond_22

    .line 153
    const/4 v2, 0x0

    invoke-direct {p0, v1, v2}, Lkm/mq4/side/Deck;->tell(IZ)V

    .line 154
    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lkm/mq4/side/Deck;->tell(IZ)V

    .line 156
    :cond_22
    iget-object v1, p0, Lkm/mq4/side/Deck;->listener:Lkm/mq4/side/Deck$Listener;

    if-eqz v1, :cond_15

    iget-object v1, p0, Lkm/mq4/side/Deck;->listener:Lkm/mq4/side/Deck$Listener;

    invoke-interface {v1, v0}, Lkm/mq4/side/Deck$Listener;->onPage(I)V

    goto :goto_15
.end method

.method private size()I
    .registers 3

    .prologue
    .line 72
    const/4 v1, 0x1

    iget-boolean v0, p0, Lkm/mq4/side/Deck;->vertical:Z

    if-eqz v0, :cond_e

    invoke-virtual {p0}, Lkm/mq4/side/Deck;->getHeight()I

    move-result v0

    :goto_9
    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0

    :cond_e
    invoke-virtual {p0}, Lkm/mq4/side/Deck;->getWidth()I

    move-result v0

    goto :goto_9
.end method

.method private stop()V
    .registers 3

    .prologue
    .line 116
    iget-object v0, p0, Lkm/mq4/side/Deck;->glide:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_12

    .line 117
    iget-object v0, p0, Lkm/mq4/side/Deck;->glide:Landroid/animation/ValueAnimator;

    .line 118
    const/4 v1, 0x0

    iput-object v1, p0, Lkm/mq4/side/Deck;->glide:Landroid/animation/ValueAnimator;

    .line 119
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->removeAllListeners()V

    .line 120
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->removeAllUpdateListeners()V

    .line 121
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 123
    :cond_12
    return-void
.end method

.method private tell(IZ)V
    .registers 5

    .prologue
    .line 98
    invoke-virtual {p0, p1}, Lkm/mq4/side/Deck;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 99
    instance-of v1, v0, Lkm/mq4/side/Deck;

    if-eqz v1, :cond_e

    check-cast v0, Lkm/mq4/side/Deck;

    invoke-virtual {v0, p2}, Lkm/mq4/side/Deck;->active(Z)V

    .line 101
    :cond_d
    :goto_d
    return-void

    .line 100
    :cond_e
    instance-of v1, v0, Lkm/mq4/side/Deck$Page;

    if-eqz v1, :cond_d

    check-cast v0, Lkm/mq4/side/Deck$Page;

    invoke-interface {v0, p2}, Lkm/mq4/side/Deck$Page;->active(Z)V

    goto :goto_d
.end method


# virtual methods
.method active(Z)V
    .registers 3

    .prologue
    .line 92
    iget-boolean v0, p0, Lkm/mq4/side/Deck;->active:Z

    if-ne v0, p1, :cond_5

    .line 95
    :goto_4
    return-void

    .line 93
    :cond_5
    iput-boolean p1, p0, Lkm/mq4/side/Deck;->active:Z

    .line 94
    iget v0, p0, Lkm/mq4/side/Deck;->page:I

    invoke-direct {p0, v0, p1}, Lkm/mq4/side/Deck;->tell(IZ)V

    goto :goto_4
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .registers 23

    .prologue
    .line 256
    invoke-super/range {p0 .. p1}, Landroid/view/ViewGroup;->dispatchDraw(Landroid/graphics/Canvas;)V

    .line 257
    move-object/from16 v0, p0

    iget-wide v2, v0, Lkm/mq4/side/Deck;->marksUntil:J

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    sub-long v8, v2, v4

    .line 258
    invoke-virtual/range {p0 .. p0}, Lkm/mq4/side/Deck;->getChildCount()I

    move-result v10

    .line 259
    const-wide/16 v2, 0x0

    cmp-long v2, v8, v2

    if-lez v2, :cond_1a

    const/4 v2, 0x2

    if-ge v10, v2, :cond_1b

    .line 278
    :cond_1a
    :goto_1a
    return-void

    .line 260
    :cond_1b
    const/high16 v2, 0x3f800000    # 1.0f

    long-to-float v3, v8

    const/high16 v4, 0x437a0000    # 250.0f

    div-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v11

    invoke-virtual/range {p0 .. p0}, Lkm/mq4/side/Deck;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x44200000    # 640.0f

    div-float/2addr v2, v3

    invoke-virtual/range {p0 .. p0}, Lkm/mq4/side/Deck;->getHeight()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x44340000    # 720.0f

    div-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v12

    .line 261
    add-int/lit8 v2, v10, -0x1

    int-to-float v2, v2

    const/high16 v3, 0x41700000    # 15.0f

    mul-float/2addr v2, v3

    const/high16 v3, 0x41980000    # 19.0f

    add-float/2addr v2, v3

    mul-float v3, v2, v12

    const/high16 v2, 0x40a00000    # 5.0f

    mul-float v13, v2, v12

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lkm/mq4/side/Deck;->vertical:Z

    if-eqz v2, :cond_e9

    invoke-virtual/range {p0 .. p0}, Lkm/mq4/side/Deck;->getHeight()I

    move-result v2

    :goto_52
    int-to-float v2, v2

    sub-float/2addr v2, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float v3, v2, v3

    .line 262
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lkm/mq4/side/Deck;->vertical:Z

    if-eqz v2, :cond_ef

    invoke-virtual/range {p0 .. p0}, Lkm/mq4/side/Deck;->getWidth()I

    move-result v2

    :goto_62
    int-to-float v2, v2

    const/high16 v4, 0x41200000    # 10.0f

    mul-float/2addr v4, v12

    sub-float v14, v2, v4

    .line 263
    move-object/from16 v0, p0

    iget v2, v0, Lkm/mq4/side/Deck;->pos:F

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    rem-int/2addr v2, v10

    add-int/2addr v2, v10

    rem-int v15, v2, v10

    .line 264
    invoke-static {}, Lkm/mq4/side/Theme;->isDay()Z

    move-result v16

    .line 265
    const/4 v2, 0x0

    move v6, v2

    move v7, v3

    :goto_7b
    if-ge v6, v10, :cond_139

    .line 266
    if-ne v6, v15, :cond_f5

    const/high16 v2, 0x41980000    # 19.0f

    :goto_81
    mul-float v17, v2, v12

    .line 267
    const/4 v2, 0x0

    move v5, v2

    :goto_85
    const/4 v2, 0x2

    if-ge v5, v2, :cond_12c

    .line 268
    if-nez v5, :cond_f8

    const v2, 0x3f99999a    # 1.2f

    mul-float/2addr v2, v12

    move v4, v2

    .line 269
    :goto_8f
    if-nez v5, :cond_fb

    const/4 v2, 0x1

    :goto_92
    move/from16 v0, v16

    if-ne v2, v0, :cond_fd

    const v2, 0xffffff

    move v3, v2

    :goto_9a
    if-nez v5, :cond_102

    const/16 v2, 0x80

    .line 270
    :goto_9e
    move-object/from16 v0, p0

    iget-object v0, v0, Lkm/mq4/side/Deck;->mark:Landroid/graphics/Paint;

    move-object/from16 v18, v0

    int-to-float v2, v2

    mul-float/2addr v2, v11

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    shl-int/lit8 v2, v2, 0x18

    or-int/2addr v2, v3

    move-object/from16 v0, v18

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 271
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lkm/mq4/side/Deck;->vertical:Z

    if-eqz v2, :cond_10a

    move-object/from16 v0, p0

    iget-object v2, v0, Lkm/mq4/side/Deck;->r:Landroid/graphics/RectF;

    const/high16 v3, 0x40000000    # 2.0f

    div-float v3, v13, v3

    sub-float v3, v14, v3

    sub-float/2addr v3, v4

    sub-float v18, v7, v4

    const/high16 v19, 0x40000000    # 2.0f

    div-float v19, v13, v19

    add-float v19, v19, v14

    add-float v19, v19, v4

    add-float v20, v7, v17

    add-float v4, v4, v20

    move/from16 v0, v18

    move/from16 v1, v19

    invoke-virtual {v2, v3, v0, v1, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 273
    :goto_d8
    move-object/from16 v0, p0

    iget-object v2, v0, Lkm/mq4/side/Deck;->r:Landroid/graphics/RectF;

    move-object/from16 v0, p0

    iget-object v3, v0, Lkm/mq4/side/Deck;->mark:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v13, v13, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 267
    add-int/lit8 v2, v5, 0x1

    move v5, v2

    goto :goto_85

    .line 261
    :cond_e9
    invoke-virtual/range {p0 .. p0}, Lkm/mq4/side/Deck;->getWidth()I

    move-result v2

    goto/16 :goto_52

    .line 262
    :cond_ef
    invoke-virtual/range {p0 .. p0}, Lkm/mq4/side/Deck;->getHeight()I

    move-result v2

    goto/16 :goto_62

    .line 266
    :cond_f5
    const/high16 v2, 0x40c00000    # 6.0f

    goto :goto_81

    .line 268
    :cond_f8
    const/4 v2, 0x0

    move v4, v2

    goto :goto_8f

    .line 269
    :cond_fb
    const/4 v2, 0x0

    goto :goto_92

    :cond_fd
    const v2, 0x101418

    move v3, v2

    goto :goto_9a

    :cond_102
    if-ne v6, v15, :cond_107

    const/16 v2, 0xf2

    goto :goto_9e

    :cond_107
    const/16 v2, 0x80

    goto :goto_9e

    .line 272
    :cond_10a
    move-object/from16 v0, p0

    iget-object v2, v0, Lkm/mq4/side/Deck;->r:Landroid/graphics/RectF;

    sub-float v3, v7, v4

    const/high16 v18, 0x40000000    # 2.0f

    div-float v18, v13, v18

    sub-float v18, v14, v18

    sub-float v18, v18, v4

    add-float v19, v7, v17

    add-float v19, v19, v4

    const/high16 v20, 0x40000000    # 2.0f

    div-float v20, v13, v20

    add-float v20, v20, v14

    add-float v4, v4, v20

    move/from16 v0, v18

    move/from16 v1, v19

    invoke-virtual {v2, v3, v0, v1, v4}, Landroid/graphics/RectF;->set(FFFF)V

    goto :goto_d8

    .line 275
    :cond_12c
    const/high16 v2, 0x41100000    # 9.0f

    mul-float/2addr v2, v12

    add-float v2, v2, v17

    add-float v3, v7, v2

    .line 265
    add-int/lit8 v2, v6, 0x1

    move v6, v2

    move v7, v3

    goto/16 :goto_7b

    .line 277
    :cond_139
    const-wide/32 v2, 0xea5f

    cmp-long v2, v8, v2

    if-gez v2, :cond_1a

    const-wide/16 v2, 0x12c

    cmp-long v2, v8, v2

    if-lez v2, :cond_151

    const-wide/16 v2, 0xfa

    sub-long v2, v8, v2

    :goto_14a
    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lkm/mq4/side/Deck;->postInvalidateDelayed(J)V

    goto/16 :goto_1a

    :cond_151
    const-wide/16 v2, 0x10

    goto :goto_14a
.end method

.method go(IZ)V
    .registers 7

    .prologue
    .line 104
    invoke-virtual {p0}, Lkm/mq4/side/Deck;->getChildCount()I

    move-result v0

    .line 105
    if-nez v0, :cond_7

    .line 113
    :goto_6
    return-void

    .line 106
    :cond_7
    const/4 v1, 0x0

    add-int/lit8 v2, v0, -0x1

    invoke-static {v2, p1}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 107
    if-eqz p2, :cond_27

    invoke-virtual {p0}, Lkm/mq4/side/Deck;->getWidth()I

    move-result v2

    if-lez v2, :cond_27

    .line 108
    iget v2, p0, Lkm/mq4/side/Deck;->pos:F

    iget v3, p0, Lkm/mq4/side/Deck;->pos:F

    invoke-static {v1, v3, v0}, Lkm/mq4/side/Deck;->offset(IFI)F

    move-result v0

    add-float/2addr v0, v2

    invoke-direct {p0, v0}, Lkm/mq4/side/Deck;->glideTo(F)V

    goto :goto_6

    .line 111
    :cond_27
    invoke-direct {p0}, Lkm/mq4/side/Deck;->stop()V

    .line 112
    invoke-direct {p0, v1}, Lkm/mq4/side/Deck;->settle(I)V

    goto :goto_6
.end method

.method listen(Lkm/mq4/side/Deck$Listener;)V
    .registers 2

    .prologue
    .line 47
    iput-object p1, p0, Lkm/mq4/side/Deck;->listener:Lkm/mq4/side/Deck$Listener;

    return-void
.end method

.method marks(J)V
    .registers 6

    .prologue
    .line 251
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    add-long/2addr v0, p1

    iput-wide v0, p0, Lkm/mq4/side/Deck;->marksUntil:J

    .line 252
    invoke-virtual {p0}, Lkm/mq4/side/Deck;->invalidate()V

    .line 253
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 2

    .prologue
    .line 243
    invoke-direct {p0}, Lkm/mq4/side/Deck;->stop()V

    .line 244
    iget v0, p0, Lkm/mq4/side/Deck;->page:I

    int-to-float v0, v0

    iput v0, p0, Lkm/mq4/side/Deck;->pos:F

    .line 245
    invoke-super {p0}, Landroid/view/ViewGroup;->onDetachedFromWindow()V

    .line 246
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 5

    .prologue
    const/4 v2, 0x0

    .line 186
    invoke-virtual {p0}, Lkm/mq4/side/Deck;->getChildCount()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_a

    const/4 v0, 0x0

    .line 200
    :goto_9
    return v0

    .line 187
    :cond_a
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    packed-switch v0, :pswitch_data_38

    .line 200
    :cond_11
    :goto_11
    iget-boolean v0, p0, Lkm/mq4/side/Deck;->dragging:Z

    goto :goto_9

    .line 189
    :pswitch_14
    invoke-direct {p0, p1}, Lkm/mq4/side/Deck;->down(Landroid/view/MotionEvent;)V

    goto :goto_11

    .line 192
    :pswitch_18
    iget-object v0, p0, Lkm/mq4/side/Deck;->speed:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_21

    iget-object v0, p0, Lkm/mq4/side/Deck;->speed:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 193
    :cond_21
    iget-boolean v0, p0, Lkm/mq4/side/Deck;->dragging:Z

    if-nez v0, :cond_11

    invoke-direct {p0, p1}, Lkm/mq4/side/Deck;->along(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-direct {p0, p1}, Lkm/mq4/side/Deck;->grab(Landroid/view/MotionEvent;)V

    goto :goto_11

    .line 197
    :pswitch_2f
    iget-boolean v0, p0, Lkm/mq4/side/Deck;->dragging:Z

    if-eqz v0, :cond_11

    invoke-direct {p0, v2, v2}, Lkm/mq4/side/Deck;->release(FF)V

    goto :goto_11

    .line 187
    nop

    :pswitch_data_38
    .packed-switch 0x0
        :pswitch_14
        :pswitch_2f
        :pswitch_18
        :pswitch_2f
    .end packed-switch
.end method

.method protected onLayout(ZIIII)V
    .registers 11

    .prologue
    const/4 v1, 0x0

    .line 60
    move v0, v1

    :goto_2
    invoke-virtual {p0}, Lkm/mq4/side/Deck;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_16

    invoke-virtual {p0, v0}, Lkm/mq4/side/Deck;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    sub-int v3, p4, p2

    sub-int v4, p5, p3

    invoke-virtual {v2, v1, v1, v3, v4}, Landroid/view/View;->layout(IIII)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 61
    :cond_16
    invoke-direct {p0}, Lkm/mq4/side/Deck;->place()V

    .line 62
    return-void
.end method

.method protected onMeasure(II)V
    .registers 9

    .prologue
    const/high16 v0, 0x40000000    # 2.0f

    .line 53
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v2

    .line 54
    invoke-static {v1, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    invoke-static {v2, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    .line 55
    const/4 v0, 0x0

    :goto_13
    invoke-virtual {p0}, Lkm/mq4/side/Deck;->getChildCount()I

    move-result v5

    if-ge v0, v5, :cond_23

    invoke-virtual {p0, v0}, Lkm/mq4/side/Deck;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5, v3, v4}, Landroid/view/View;->measure(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_13

    .line 56
    :cond_23
    invoke-virtual {p0, v1, v2}, Lkm/mq4/side/Deck;->setMeasuredDimension(II)V

    .line 57
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 6

    .prologue
    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v0, 0x0

    .line 204
    invoke-virtual {p0}, Lkm/mq4/side/Deck;->getChildCount()I

    move-result v1

    const/4 v2, 0x2

    if-ge v1, v2, :cond_c

    const/4 v0, 0x0

    .line 229
    :goto_b
    return v0

    .line 205
    :cond_c
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    packed-switch v1, :pswitch_data_a2

    .line 229
    :cond_13
    :goto_13
    const/4 v0, 0x1

    goto :goto_b

    .line 207
    :pswitch_15
    iget-object v0, p0, Lkm/mq4/side/Deck;->speed:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lkm/mq4/side/Deck;->speed:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 208
    :cond_1e
    iget-boolean v0, p0, Lkm/mq4/side/Deck;->dragging:Z

    if-nez v0, :cond_2b

    invoke-direct {p0, p1}, Lkm/mq4/side/Deck;->along(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_2b

    invoke-direct {p0, p1}, Lkm/mq4/side/Deck;->grab(Landroid/view/MotionEvent;)V

    .line 209
    :cond_2b
    iget-boolean v0, p0, Lkm/mq4/side/Deck;->dragging:Z

    if-eqz v0, :cond_13

    .line 210
    iget v1, p0, Lkm/mq4/side/Deck;->from:F

    iget-boolean v0, p0, Lkm/mq4/side/Deck;->vertical:Z

    if-eqz v0, :cond_57

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    :goto_39
    invoke-direct {p0}, Lkm/mq4/side/Deck;->size()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v0, v2

    sub-float v0, v1, v0

    .line 211
    iget v1, p0, Lkm/mq4/side/Deck;->page:I

    int-to-float v1, v1

    sub-float/2addr v1, v3

    iget v2, p0, Lkm/mq4/side/Deck;->page:I

    int-to-float v2, v2

    add-float/2addr v2, v3

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lkm/mq4/side/Deck;->pos:F

    .line 212
    invoke-direct {p0}, Lkm/mq4/side/Deck;->place()V

    goto :goto_13

    .line 210
    :cond_57
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    goto :goto_39

    .line 216
    :pswitch_5c
    iget-boolean v1, p0, Lkm/mq4/side/Deck;->dragging:Z

    if-eqz v1, :cond_13

    .line 218
    iget-object v1, p0, Lkm/mq4/side/Deck;->speed:Landroid/view/VelocityTracker;

    if-eqz v1, :cond_75

    .line 219
    iget-object v0, p0, Lkm/mq4/side/Deck;->speed:Landroid/view/VelocityTracker;

    const/16 v1, 0x3e8

    invoke-virtual {v0, v1}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 220
    iget-boolean v0, p0, Lkm/mq4/side/Deck;->vertical:Z

    if-eqz v0, :cond_8a

    iget-object v0, p0, Lkm/mq4/side/Deck;->speed:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result v0

    .line 222
    :cond_75
    :goto_75
    iget-boolean v1, p0, Lkm/mq4/side/Deck;->vertical:Z

    if-eqz v1, :cond_91

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iget v2, p0, Lkm/mq4/side/Deck;->downY:F

    sub-float/2addr v1, v2

    :goto_80
    invoke-direct {p0}, Lkm/mq4/side/Deck;->size()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-direct {p0, v1, v0}, Lkm/mq4/side/Deck;->release(FF)V

    goto :goto_13

    .line 220
    :cond_8a
    iget-object v0, p0, Lkm/mq4/side/Deck;->speed:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result v0

    goto :goto_75

    .line 222
    :cond_91
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iget v2, p0, Lkm/mq4/side/Deck;->downX:F

    sub-float/2addr v1, v2

    goto :goto_80

    .line 226
    :pswitch_99
    iget-boolean v1, p0, Lkm/mq4/side/Deck;->dragging:Z

    if-eqz v1, :cond_13

    invoke-direct {p0, v0, v0}, Lkm/mq4/side/Deck;->release(FF)V

    goto/16 :goto_13

    .line 205
    :pswitch_data_a2
    .packed-switch 0x1
        :pswitch_5c
        :pswitch_15
        :pswitch_99
    .end packed-switch
.end method

.method page()I
    .registers 2

    .prologue
    .line 48
    iget v0, p0, Lkm/mq4/side/Deck;->page:I

    return v0
.end method

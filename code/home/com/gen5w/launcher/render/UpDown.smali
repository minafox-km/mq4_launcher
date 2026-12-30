.class abstract Lcom/gen5w/launcher/render/UpDown;
.super Ljava/lang/Object;
.source "UpDown.java"


# static fields
.field private static final CARDS:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap",
            "<",
            "Lcom/gen5w/launcher/render/HorizontalPagerView;",
            "Lcom/gen5w/launcher/render/UpDown;",
            ">;"
        }
    .end annotation
.end field

.field static final FAR:F = 60.0f

.field private static downX:F

.field private static downY:F

.field private static now:Lcom/gen5w/launcher/render/UpDown;

.field private static second:Z

.field private static slop:I

.field private static speed:Landroid/view/VelocityTracker;

.field private static state:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 19
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/render/UpDown;->CARDS:Ljava/util/WeakHashMap;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .prologue
    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static down(Lcom/gen5w/launcher/render/HorizontalPagerView;Landroid/view/MotionEvent;)V
    .registers 7

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 63
    sget-object v0, Lcom/gen5w/launcher/render/UpDown;->CARDS:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gen5w/launcher/render/UpDown;

    sput-object v0, Lcom/gen5w/launcher/render/UpDown;->now:Lcom/gen5w/launcher/render/UpDown;

    .line 64
    sget-object v0, Lcom/gen5w/launcher/render/UpDown;->now:Lcom/gen5w/launcher/render/UpDown;

    if-eqz v0, :cond_27

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getScrollX()I

    move-result v0

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getCurrentPage()I

    move-result v3

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getWidth()I

    move-result v4

    mul-int/2addr v3, v4

    if-ne v0, v3, :cond_27

    move v0, v1

    :goto_20
    sput v0, Lcom/gen5w/launcher/render/UpDown;->state:I

    .line 65
    sget v0, Lcom/gen5w/launcher/render/UpDown;->state:I

    if-nez v0, :cond_29

    .line 74
    :cond_26
    :goto_26
    return-void

    :cond_27
    move v0, v2

    .line 64
    goto :goto_20

    .line 66
    :cond_29
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getCurrentPage()I

    move-result v0

    if-eqz v0, :cond_6d

    :goto_2f
    sput-boolean v1, Lcom/gen5w/launcher/render/UpDown;->second:Z

    .line 67
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    sput v0, Lcom/gen5w/launcher/render/UpDown;->downX:F

    .line 68
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    sput v0, Lcom/gen5w/launcher/render/UpDown;->downY:F

    .line 69
    sget v0, Lcom/gen5w/launcher/render/UpDown;->slop:I

    if-nez v0, :cond_4f

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v0

    sput v0, Lcom/gen5w/launcher/render/UpDown;->slop:I

    .line 70
    :cond_4f
    sget-object v0, Lcom/gen5w/launcher/render/UpDown;->speed:Landroid/view/VelocityTracker;

    if-nez v0, :cond_59

    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/render/UpDown;->speed:Landroid/view/VelocityTracker;

    .line 71
    :cond_59
    sget-object v0, Lcom/gen5w/launcher/render/UpDown;->speed:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->clear()V

    .line 72
    sget-object v0, Lcom/gen5w/launcher/render/UpDown;->speed:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 73
    sget-boolean v0, Lcom/gen5w/launcher/render/UpDown;->second:Z

    if-nez v0, :cond_26

    sget-object v0, Lcom/gen5w/launcher/render/UpDown;->now:Lcom/gen5w/launcher/render/UpDown;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/UpDown;->begin()V

    goto :goto_26

    :cond_6d
    move v1, v2

    .line 66
    goto :goto_2f
.end method

.method static intercept(Lcom/gen5w/launcher/render/HorizontalPagerView;Landroid/view/MotionEvent;)Z
    .registers 5

    .prologue
    const/4 v0, 0x0

    .line 43
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    .line 44
    if-nez v1, :cond_b

    invoke-static {p0, p1}, Lcom/gen5w/launcher/render/UpDown;->down(Lcom/gen5w/launcher/render/HorizontalPagerView;Landroid/view/MotionEvent;)V

    .line 47
    :cond_a
    :goto_a
    return v0

    .line 45
    :cond_b
    const/4 v2, 0x2

    if-ne v1, v2, :cond_13

    invoke-static {p0, p1}, Lcom/gen5w/launcher/render/UpDown;->move(Lcom/gen5w/launcher/render/HorizontalPagerView;Landroid/view/MotionEvent;)Z

    move-result v0

    goto :goto_a

    .line 46
    :cond_13
    const/4 v2, 0x1

    if-eq v1, v2, :cond_19

    const/4 v2, 0x3

    if-ne v1, v2, :cond_a

    :cond_19
    sput v0, Lcom/gen5w/launcher/render/UpDown;->state:I

    goto :goto_a
.end method

.method private static move(Lcom/gen5w/launcher/render/HorizontalPagerView;Landroid/view/MotionEvent;)Z
    .registers 10

    .prologue
    const/4 v7, 0x2

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 77
    sget v2, Lcom/gen5w/launcher/render/UpDown;->state:I

    if-eqz v2, :cond_15

    sget-object v2, Lcom/gen5w/launcher/render/UpDown;->now:Lcom/gen5w/launcher/render/UpDown;

    if-eqz v2, :cond_15

    sget-object v2, Lcom/gen5w/launcher/render/UpDown;->CARDS:Ljava/util/WeakHashMap;

    invoke-virtual {v2, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    sget-object v3, Lcom/gen5w/launcher/render/UpDown;->now:Lcom/gen5w/launcher/render/UpDown;

    if-eq v2, v3, :cond_16

    .line 99
    :cond_15
    :goto_15
    return v0

    .line 78
    :cond_16
    sget-object v2, Lcom/gen5w/launcher/render/UpDown;->speed:Landroid/view/VelocityTracker;

    invoke-virtual {v2, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 79
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    sget v3, Lcom/gen5w/launcher/render/UpDown;->downX:F

    sub-float/2addr v2, v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    sget v4, Lcom/gen5w/launcher/render/UpDown;->downY:F

    sub-float/2addr v3, v4

    .line 80
    sget v4, Lcom/gen5w/launcher/render/UpDown;->state:I

    if-ne v4, v1, :cond_4a

    .line 81
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v4

    sget v5, Lcom/gen5w/launcher/render/UpDown;->slop:I

    int-to-float v5, v5

    cmpl-float v4, v4, v5

    if-lez v4, :cond_50

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v4

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v5

    cmpl-float v4, v4, v5

    if-ltz v4, :cond_50

    sput v0, Lcom/gen5w/launcher/render/UpDown;->state:I

    .line 88
    :cond_46
    :goto_46
    sget v2, Lcom/gen5w/launcher/render/UpDown;->state:I

    if-ne v2, v7, :cond_15

    .line 90
    :cond_4a
    sget-boolean v2, Lcom/gen5w/launcher/render/UpDown;->second:Z

    if-eqz v2, :cond_81

    move v0, v1

    goto :goto_15

    .line 82
    :cond_50
    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v4

    sget v5, Lcom/gen5w/launcher/render/UpDown;->slop:I

    int-to-float v5, v5

    const/high16 v6, 0x3fc00000    # 1.5f

    mul-float/2addr v5, v6

    cmpl-float v4, v4, v5

    if-lez v4, :cond_46

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v4

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const v5, 0x3f99999a    # 1.2f

    mul-float/2addr v2, v5

    cmpl-float v2, v4, v2

    if-lez v2, :cond_46

    .line 83
    sput v7, Lcom/gen5w/launcher/render/UpDown;->state:I

    .line 84
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getCurrentPage()I

    move-result v2

    invoke-static {p0, v2}, Lcom/gen5w/launcher/render/PageLoop;->settle(Lcom/gen5w/launcher/render/HorizontalPagerView;I)V

    .line 85
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    .line 86
    if-eqz v2, :cond_46

    invoke-interface {v2, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    goto :goto_46

    .line 91
    :cond_81
    sget-object v2, Lcom/gen5w/launcher/render/UpDown;->now:Lcom/gen5w/launcher/render/UpDown;

    invoke-virtual {v2, p0}, Lcom/gen5w/launcher/render/UpDown;->moved(Lcom/gen5w/launcher/render/HorizontalPagerView;)Landroid/view/View;

    move-result-object v2

    .line 92
    if-eqz v2, :cond_b1

    .line 93
    const/high16 v4, -0x3d240000    # -110.0f

    const/high16 v5, 0x42dc0000    # 110.0f

    const v6, 0x3ee66666    # 0.45f

    mul-float/2addr v6, v3

    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 94
    invoke-virtual {v2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 95
    invoke-virtual {v2, v4}, Landroid/view/View;->setTranslationY(F)V

    .line 96
    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const/high16 v6, 0x435c0000    # 220.0f

    div-float/2addr v4, v6

    sub-float v4, v5, v4

    invoke-virtual {v2, v4}, Landroid/view/View;->setAlpha(F)V

    .line 98
    :cond_b1
    sget-object v2, Lcom/gen5w/launcher/render/UpDown;->now:Lcom/gen5w/launcher/render/UpDown;

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const/high16 v5, 0x42700000    # 60.0f

    cmpl-float v4, v4, v5

    if-lez v4, :cond_c3

    const/4 v0, 0x0

    cmpg-float v0, v3, v0

    if-gez v0, :cond_c9

    move v0, v1

    :cond_c3
    :goto_c3
    invoke-virtual {v2, v0}, Lcom/gen5w/launcher/render/UpDown;->pull(I)V

    move v0, v1

    .line 99
    goto/16 :goto_15

    .line 98
    :cond_c9
    const/4 v0, -0x1

    goto :goto_c3
.end method

.method static on(Lcom/gen5w/launcher/render/HorizontalPagerView;Lcom/gen5w/launcher/render/UpDown;)V
    .registers 3

    .prologue
    .line 27
    sget-object v0, Lcom/gen5w/launcher/render/UpDown;->CARDS:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0, p1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 28
    return-void
.end method

.method private static release(Lcom/gen5w/launcher/render/HorizontalPagerView;F)V
    .registers 9

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v6, 0x0

    .line 103
    sget-object v0, Lcom/gen5w/launcher/render/UpDown;->speed:Landroid/view/VelocityTracker;

    const/16 v3, 0x3e8

    invoke-virtual {v0, v3}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 104
    sget-object v0, Lcom/gen5w/launcher/render/UpDown;->speed:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result v0

    .line 105
    cmpl-float v3, p1, v6

    if-eqz v3, :cond_64

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const/high16 v4, 0x42700000    # 60.0f

    cmpl-float v3, v3, v4

    if-gtz v3, :cond_34

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const/high16 v4, 0x43fa0000    # 500.0f

    cmpl-float v3, v3, v4

    if-lez v3, :cond_64

    cmpg-float v0, v0, v6

    if-gez v0, :cond_60

    move v3, v1

    :goto_2d
    cmpg-float v0, p1, v6

    if-gez v0, :cond_62

    move v0, v1

    :goto_32
    if-ne v3, v0, :cond_64

    :cond_34
    move v0, v1

    .line 106
    :goto_35
    sget-object v3, Lcom/gen5w/launcher/render/UpDown;->now:Lcom/gen5w/launcher/render/UpDown;

    invoke-virtual {v3, p0}, Lcom/gen5w/launcher/render/UpDown;->moved(Lcom/gen5w/launcher/render/HorizontalPagerView;)Landroid/view/View;

    move-result-object v3

    .line 107
    if-eqz v3, :cond_54

    invoke-virtual {v3}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    invoke-virtual {v3, v6}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v3, v4}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    const-wide/16 v4, 0xdc

    invoke-virtual {v3, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 108
    :cond_54
    sget-object v3, Lcom/gen5w/launcher/render/UpDown;->now:Lcom/gen5w/launcher/render/UpDown;

    if-eqz v0, :cond_68

    cmpg-float v0, p1, v6

    if-gez v0, :cond_66

    :goto_5c
    invoke-virtual {v3, v1}, Lcom/gen5w/launcher/render/UpDown;->end(I)V

    .line 109
    return-void

    :cond_60
    move v3, v2

    .line 105
    goto :goto_2d

    :cond_62
    move v0, v2

    goto :goto_32

    :cond_64
    move v0, v2

    goto :goto_35

    .line 108
    :cond_66
    const/4 v1, -0x1

    goto :goto_5c

    :cond_68
    move v1, v2

    goto :goto_5c
.end method

.method static touch(Lcom/gen5w/launcher/render/HorizontalPagerView;Landroid/view/MotionEvent;)Z
    .registers 7

    .prologue
    const/4 v4, 0x2

    const/4 v2, 0x0

    const/4 v0, 0x1

    .line 52
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v3

    .line 53
    if-ne v3, v4, :cond_e

    invoke-static {p0, p1}, Lcom/gen5w/launcher/render/UpDown;->move(Lcom/gen5w/launcher/render/HorizontalPagerView;Landroid/view/MotionEvent;)Z

    move-result v0

    .line 59
    :goto_d
    return v0

    .line 54
    :cond_e
    sget v1, Lcom/gen5w/launcher/render/UpDown;->state:I

    if-ne v1, v4, :cond_3c

    sget-object v1, Lcom/gen5w/launcher/render/UpDown;->CARDS:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sget-object v4, Lcom/gen5w/launcher/render/UpDown;->now:Lcom/gen5w/launcher/render/UpDown;

    if-ne v1, v4, :cond_3c

    sget-object v1, Lcom/gen5w/launcher/render/UpDown;->now:Lcom/gen5w/launcher/render/UpDown;

    if-eqz v1, :cond_3c

    move v1, v0

    .line 55
    :goto_21
    if-eq v3, v0, :cond_26

    const/4 v4, 0x3

    if-ne v3, v4, :cond_3a

    .line 56
    :cond_26
    sput v2, Lcom/gen5w/launcher/render/UpDown;->state:I

    .line 57
    if-eqz v1, :cond_3a

    sget-boolean v2, Lcom/gen5w/launcher/render/UpDown;->second:Z

    if-nez v2, :cond_3a

    if-ne v3, v0, :cond_3e

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    sget v2, Lcom/gen5w/launcher/render/UpDown;->downY:F

    sub-float/2addr v0, v2

    :goto_37
    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/UpDown;->release(Lcom/gen5w/launcher/render/HorizontalPagerView;F)V

    :cond_3a
    move v0, v1

    .line 59
    goto :goto_d

    :cond_3c
    move v1, v2

    .line 54
    goto :goto_21

    .line 57
    :cond_3e
    const/4 v0, 0x0

    goto :goto_37
.end method


# virtual methods
.method begin()V
    .registers 1

    .prologue
    .line 34
    return-void
.end method

.method abstract end(I)V
.end method

.method abstract moved(Lcom/gen5w/launcher/render/HorizontalPagerView;)Landroid/view/View;
.end method

.method pull(I)V
    .registers 2

    .prologue
    .line 37
    return-void
.end method

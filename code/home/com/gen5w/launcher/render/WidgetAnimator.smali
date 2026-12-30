.class public final Lcom/gen5w/launcher/render/WidgetAnimator;
.super Ljava/lang/Object;
.source "WidgetAnimator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;
    }
.end annotation


# static fields
.field private static final DECEL:Landroid/view/animation/DecelerateInterpolator;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 19
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/render/WidgetAnimator;->DECEL:Landroid/view/animation/DecelerateInterpolator;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Landroid/view/animation/DecelerateInterpolator;
    .registers 1

    .line 18
    sget-object v0, Lcom/gen5w/launcher/render/WidgetAnimator;->DECEL:Landroid/view/animation/DecelerateInterpolator;

    return-object v0
.end method

.method public static attach(Landroid/view/View;Lcom/gen5w/launcher/model/AnimationSpec;)Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;
    .registers 3

    const/4 v0, 0x1

    .line 65
    invoke-static {p0, p1, v0}, Lcom/gen5w/launcher/render/WidgetAnimator;->attach(Landroid/view/View;Lcom/gen5w/launcher/model/AnimationSpec;Z)Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;

    move-result-object p0

    return-object p0
.end method

.method public static attach(Landroid/view/View;Lcom/gen5w/launcher/model/AnimationSpec;Z)Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;
    .registers 6

    const/4 v0, 0x0

    if-eqz p0, :cond_7f

    if-nez p1, :cond_7

    goto/16 :goto_7f

    :cond_7
    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz p2, :cond_27

    .line 73
    iget p2, p1, Lcom/gen5w/launcher/model/AnimationSpec;->pressScale:F

    const/high16 v2, 0x3f000000    # 0.5f

    cmpl-float p2, p2, v2

    if-lez p2, :cond_1c

    iget p2, p1, Lcom/gen5w/launcher/model/AnimationSpec;->pressScale:F

    cmpg-float p2, p2, v1

    if-gez p2, :cond_1c

    iget p2, p1, Lcom/gen5w/launcher/model/AnimationSpec;->pressScale:F

    goto :goto_1f

    :cond_1c
    const p2, 0x3f75c28f    # 0.96f

    .line 74
    :goto_1f
    new-instance v2, Lcom/gen5w/launcher/render/WidgetAnimator$1;

    invoke-direct {v2, p2}, Lcom/gen5w/launcher/render/WidgetAnimator$1;-><init>(F)V

    invoke-virtual {p0, v2}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 97
    :cond_27
    iget p2, p1, Lcom/gen5w/launcher/model/AnimationSpec;->enterDelayMs:I

    if-gtz p2, :cond_2f

    iget p2, p1, Lcom/gen5w/launcher/model/AnimationSpec;->enterDurationMs:I

    if-lez p2, :cond_61

    :cond_2f
    const/4 p2, 0x0

    .line 98
    invoke-virtual {p0, p2}, Landroid/view/View;->setAlpha(F)V

    const/high16 v2, 0x41400000    # 12.0f

    .line 99
    invoke-virtual {p0, v2}, Landroid/view/View;->setTranslationY(F)V

    .line 100
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    .line 101
    invoke-virtual {v2, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 102
    invoke-virtual {v1, p2}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    iget v1, p1, Lcom/gen5w/launcher/model/AnimationSpec;->enterDelayMs:I

    int-to-long v1, v1

    .line 103
    invoke-virtual {p2, v1, v2}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    const/16 v1, 0x78

    iget v2, p1, Lcom/gen5w/launcher/model/AnimationSpec;->enterDurationMs:I

    .line 104
    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {p2, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    sget-object v1, Lcom/gen5w/launcher/render/WidgetAnimator;->DECEL:Landroid/view/animation/DecelerateInterpolator;

    .line 105
    invoke-virtual {p2, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    .line 106
    invoke-virtual {p2}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 109
    :cond_61
    invoke-static {p0, p1}, Lcom/gen5w/launcher/render/WidgetAnimator;->createIdleAnimator(Landroid/view/View;Lcom/gen5w/launcher/model/AnimationSpec;)Landroid/animation/Animator;

    move-result-object p1

    if-eqz p1, :cond_7e

    .line 111
    new-instance p2, Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;

    invoke-direct {p2, p0, p1}, Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;-><init>(Landroid/view/View;Landroid/animation/Animator;)V

    .line 112
    new-instance v0, Lcom/gen5w/launcher/render/WidgetAnimator$2;

    invoke-direct {v0, p2, p1}, Lcom/gen5w/launcher/render/WidgetAnimator$2;-><init>(Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;Landroid/animation/Animator;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 125
    invoke-virtual {p0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p0

    if-eqz p0, :cond_7d

    .line 126
    invoke-virtual {p1}, Landroid/animation/Animator;->start()V

    :cond_7d
    return-object p2

    :cond_7e
    return-object v0

    :cond_7f
    :goto_7f
    return-object v0
.end method

.method public static createIdleAnimator(Landroid/view/View;Lcom/gen5w/launcher/model/AnimationSpec;)Landroid/animation/Animator;
    .registers 12

    .line 134
    iget-object v0, p1, Lcom/gen5w/launcher/model/AnimationSpec;->idleEffect:Ljava/lang/String;

    if-nez v0, :cond_7

    const-string v0, "none"

    goto :goto_9

    :cond_7
    iget-object v0, p1, Lcom/gen5w/launcher/model/AnimationSpec;->idleEffect:Ljava/lang/String;

    :goto_9
    const/high16 v1, 0x442f0000    # 700.0f

    const v2, 0x45098000    # 2200.0f

    const v3, 0x3e4ccccd    # 0.2f

    .line 135
    iget v4, p1, Lcom/gen5w/launcher/model/AnimationSpec;->idleSpeed:F

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    div-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    float-to-long v1, v1

    .line 136
    iget p1, p1, Lcom/gen5w/launcher/model/AnimationSpec;->idleIntensity:F

    const-string v3, "pulse"

    .line 138
    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, -0x1

    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    if-eqz v3, :cond_59

    const v0, 0x3ee66666    # 0.45f

    const v3, 0x3e75c28f    # 0.24f

    mul-float p1, p1, v3

    sub-float p1, v9, p1

    .line 139
    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    const-string v0, "alpha"

    .line 140
    new-array v3, v5, [F

    aput v9, v3, v8

    aput p1, v3, v7

    aput v9, v3, v6

    invoke-static {p0, v0, v3}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    .line 141
    invoke-virtual {p0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 142
    invoke-virtual {p0, v4}, Landroid/animation/ObjectAnimator;->setRepeatCount(I)V

    .line 143
    new-instance p1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {p1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {p0, p1}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    return-object p0

    :cond_59
    const-string v3, "breathe"

    .line 146
    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a4

    const v0, 0x3c83126f    # 0.016f

    mul-float v0, v0, p1

    add-float/2addr v0, v9

    const v3, 0x3c449ba6    # 0.012f

    mul-float p1, p1, v3

    sub-float/2addr v9, p1

    const-string p1, "scaleX"

    .line 149
    new-array v3, v5, [F

    aput v9, v3, v8

    aput v0, v3, v7

    aput v9, v3, v6

    invoke-static {p0, p1, v3}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    .line 150
    invoke-virtual {p1, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 151
    invoke-virtual {p1, v4}, Landroid/animation/ObjectAnimator;->setRepeatCount(I)V

    const-string v3, "scaleY"

    .line 152
    new-array v5, v5, [F

    aput v9, v5, v8

    aput v0, v5, v7

    aput v9, v5, v6

    invoke-static {p0, v3, v5}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    .line 153
    invoke-virtual {p0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 154
    invoke-virtual {p0, v4}, Landroid/animation/ObjectAnimator;->setRepeatCount(I)V

    .line 155
    new-instance v0, Landroid/animation/AnimatorSet;

    invoke-direct {v0}, Landroid/animation/AnimatorSet;-><init>()V

    .line 156
    new-array v1, v6, [Landroid/animation/Animator;

    aput-object p1, v1, v8

    aput-object p0, v1, v7

    invoke-virtual {v0, v1}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    return-object v0

    :cond_a4
    const-string v3, "float"

    .line 159
    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c6

    const/high16 v0, 0x40800000    # 4.0f

    mul-float p1, p1, v0

    const-string v0, "translationY"

    .line 161
    new-array v3, v5, [F

    neg-float v5, p1

    aput v5, v3, v8

    aput p1, v3, v7

    aput v5, v3, v6

    invoke-static {p0, v0, v3}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    .line 162
    invoke-virtual {p0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 163
    invoke-virtual {p0, v4}, Landroid/animation/ObjectAnimator;->setRepeatCount(I)V

    return-object p0

    :cond_c6
    const/4 p0, 0x0

    return-object p0
.end method

.method public static createPulseAnimator(Landroid/view/View;)Landroid/animation/ObjectAnimator;
    .registers 3

    const-string v0, "alpha"

    const/4 v1, 0x3

    .line 170
    new-array v1, v1, [F

    fill-array-data v1, :array_16

    invoke-static {p0, v0, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    const-wide/16 v0, 0x640

    .line 171
    invoke-virtual {p0, v0, v1}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    const/4 v0, -0x1

    .line 172
    invoke-virtual {p0, v0}, Landroid/animation/ObjectAnimator;->setRepeatCount(I)V

    return-object p0

    :array_16
    .array-data 4
        0x3f800000    # 1.0f
        0x3f3851ec    # 0.72f
        0x3f800000    # 1.0f
    .end array-data
.end method

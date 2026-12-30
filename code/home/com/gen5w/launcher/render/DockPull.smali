.class final Lcom/gen5w/launcher/render/DockPull;
.super Landroid/view/View;
.source "DockPull.java"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field private static final EDGE:F = 36.0f

.field private static final STAY:J = 0x1388L

.field private static fresh:Z

.field private static last:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Lcom/gen5w/launcher/render/DockPull;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private dock:Landroid/view/View;

.field private downY:F

.field private pulling:Z

.field private shown:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    .line 19
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/gen5w/launcher/render/DockPull;->last:Ljava/lang/ref/WeakReference;

    .line 20
    const/4 v0, 0x1

    sput-boolean v0, Lcom/gen5w/launcher/render/DockPull;->fresh:Z

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .registers 3

    .prologue
    .line 27
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 23
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gen5w/launcher/render/DockPull;->shown:Z

    .line 28
    return-void
.end method

.method static synthetic access$000(Lcom/gen5w/launcher/render/DockPull;)Landroid/view/View;
    .registers 2

    .prologue
    .line 16
    iget-object v0, p0, Lcom/gen5w/launcher/render/DockPull;->dock:Landroid/view/View;

    return-object v0
.end method

.method static synthetic access$002(Lcom/gen5w/launcher/render/DockPull;Landroid/view/View;)Landroid/view/View;
    .registers 2

    .prologue
    .line 16
    iput-object p1, p0, Lcom/gen5w/launcher/render/DockPull;->dock:Landroid/view/View;

    return-object p1
.end method

.method static synthetic access$100(Lcom/gen5w/launcher/render/DockPull;I)V
    .registers 2

    .prologue
    .line 16
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/render/DockPull;->find(I)V

    return-void
.end method

.method static synthetic access$200()Z
    .registers 1

    .prologue
    .line 16
    sget-boolean v0, Lcom/gen5w/launcher/render/DockPull;->fresh:Z

    return v0
.end method

.method static synthetic access$202(Z)Z
    .registers 1

    .prologue
    .line 16
    sput-boolean p0, Lcom/gen5w/launcher/render/DockPull;->fresh:Z

    return p0
.end method

.method static synthetic access$300(Lcom/gen5w/launcher/render/DockPull;Z)V
    .registers 2

    .prologue
    .line 16
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/render/DockPull;->hide(Z)V

    return-void
.end method

.method static synthetic access$400(Lcom/gen5w/launcher/render/DockPull;)Z
    .registers 2

    .prologue
    .line 16
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/DockPull;->shown:Z

    return v0
.end method

.method static synthetic access$500(Lcom/gen5w/launcher/render/DockPull;)Z
    .registers 2

    .prologue
    .line 16
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/DockPull;->pulling:Z

    return v0
.end method

.method static away()V
    .registers 2

    .prologue
    .line 32
    sget-object v0, Lcom/gen5w/launcher/render/DockPull;->last:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gen5w/launcher/render/DockPull;

    .line 33
    if-eqz v0, :cond_e

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gen5w/launcher/render/DockPull;->hide(Z)V

    .line 34
    :cond_e
    return-void
.end method

.method private find(I)V
    .registers 6

    .prologue
    .line 43
    new-instance v0, Lcom/gen5w/launcher/render/DockPull$1;

    invoke-direct {v0, p0, p1}, Lcom/gen5w/launcher/render/DockPull$1;-><init>(Lcom/gen5w/launcher/render/DockPull;I)V

    const-wide/16 v2, 0x32

    invoke-virtual {p0, v0, v2, v3}, Lcom/gen5w/launcher/render/DockPull;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 58
    return-void
.end method

.method private hide(Z)V
    .registers 4

    .prologue
    .line 71
    iget-object v0, p0, Lcom/gen5w/launcher/render/DockPull;->dock:Landroid/view/View;

    if-nez v0, :cond_5

    .line 75
    :goto_4
    return-void

    .line 72
    :cond_5
    invoke-virtual {p0, p0}, Lcom/gen5w/launcher/render/DockPull;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 73
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gen5w/launcher/render/DockPull;->shown:Z

    .line 74
    iget-object v0, p0, Lcom/gen5w/launcher/render/DockPull;->dock:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40800000    # 4.0f

    add-float/2addr v0, v1

    invoke-direct {p0, v0, p1}, Lcom/gen5w/launcher/render/DockPull;->move(FZ)V

    goto :goto_4
.end method

.method private move(FZ)V
    .registers 7

    .prologue
    .line 85
    iget-object v0, p0, Lcom/gen5w/launcher/render/DockPull;->dock:Landroid/view/View;

    .line 86
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 87
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 88
    new-instance v1, Lcom/gen5w/launcher/render/DockPull$2;

    invoke-direct {v1, p0, v0}, Lcom/gen5w/launcher/render/DockPull$2;-><init>(Lcom/gen5w/launcher/render/DockPull;Landroid/view/View;)V

    .line 94
    if-eqz p2, :cond_2a

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 99
    :goto_29
    return-void

    .line 96
    :cond_2a
    invoke-virtual {v0, p1}, Landroid/view/View;->setTranslationY(F)V

    .line 97
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    goto :goto_29
.end method

.method private show()V
    .registers 3

    .prologue
    const/4 v1, 0x1

    .line 78
    iput-boolean v1, p0, Lcom/gen5w/launcher/render/DockPull;->shown:Z

    .line 79
    const/4 v0, 0x0

    invoke-direct {p0, v0, v1}, Lcom/gen5w/launcher/render/DockPull;->move(FZ)V

    .line 80
    invoke-virtual {p0, p0}, Lcom/gen5w/launcher/render/DockPull;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 81
    const-wide/16 v0, 0x1388

    invoke-virtual {p0, p0, v0, v1}, Lcom/gen5w/launcher/render/DockPull;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 82
    return-void
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .registers 2

    .prologue
    .line 37
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 38
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/gen5w/launcher/render/DockPull;->last:Ljava/lang/ref/WeakReference;

    .line 39
    const/16 v0, 0x14

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/DockPull;->find(I)V

    .line 40
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 1

    .prologue
    .line 61
    invoke-virtual {p0, p0}, Lcom/gen5w/launcher/render/DockPull;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 62
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 63
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 8

    .prologue
    const/4 v5, 0x0

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 102
    iget-object v2, p0, Lcom/gen5w/launcher/render/DockPull;->dock:Landroid/view/View;

    if-nez v2, :cond_8

    .line 127
    :cond_7
    :goto_7
    return v0

    .line 103
    :cond_8
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iget-object v3, p0, Lcom/gen5w/launcher/render/DockPull;->dock:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x40800000    # 4.0f

    add-float/2addr v3, v4

    .line 104
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v4

    packed-switch v4, :pswitch_data_80

    .line 125
    iput-boolean v0, p0, Lcom/gen5w/launcher/render/DockPull;->pulling:Z

    .line 126
    invoke-direct {p0, v1}, Lcom/gen5w/launcher/render/DockPull;->hide(Z)V

    move v0, v1

    .line 127
    goto :goto_7

    .line 106
    :pswitch_24
    iget-boolean v3, p0, Lcom/gen5w/launcher/render/DockPull;->shown:Z

    if-eqz v3, :cond_2c

    .line 107
    invoke-direct {p0, v1}, Lcom/gen5w/launcher/render/DockPull;->hide(Z)V

    goto :goto_7

    .line 110
    :cond_2c
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/DockPull;->getHeight()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x42100000    # 36.0f

    sub-float/2addr v3, v4

    cmpg-float v3, v2, v3

    if-ltz v3, :cond_7

    .line 111
    iput v2, p0, Lcom/gen5w/launcher/render/DockPull;->downY:F

    .line 112
    iput-boolean v1, p0, Lcom/gen5w/launcher/render/DockPull;->pulling:Z

    .line 113
    iget-object v2, p0, Lcom/gen5w/launcher/render/DockPull;->dock:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 114
    iget-object v2, p0, Lcom/gen5w/launcher/render/DockPull;->dock:Landroid/view/View;

    invoke-virtual {v2, v0}, Landroid/view/View;->setVisibility(I)V

    move v0, v1

    .line 115
    goto :goto_7

    .line 117
    :pswitch_4c
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/DockPull;->pulling:Z

    if-eqz v0, :cond_63

    iget-object v0, p0, Lcom/gen5w/launcher/render/DockPull;->dock:Landroid/view/View;

    iget v4, p0, Lcom/gen5w/launcher/render/DockPull;->downY:F

    sub-float v2, v4, v2

    invoke-static {v5, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    sub-float v2, v3, v2

    invoke-static {v5, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setTranslationY(F)V

    :cond_63
    move v0, v1

    .line 118
    goto :goto_7

    .line 120
    :pswitch_65
    iget-boolean v3, p0, Lcom/gen5w/launcher/render/DockPull;->pulling:Z

    if-nez v3, :cond_6b

    move v0, v1

    goto :goto_7

    .line 121
    :cond_6b
    iput-boolean v0, p0, Lcom/gen5w/launcher/render/DockPull;->pulling:Z

    .line 122
    iget v0, p0, Lcom/gen5w/launcher/render/DockPull;->downY:F

    sub-float/2addr v0, v2

    const/high16 v2, 0x41900000    # 18.0f

    cmpl-float v0, v0, v2

    if-lez v0, :cond_7b

    invoke-direct {p0}, Lcom/gen5w/launcher/render/DockPull;->show()V

    :goto_79
    move v0, v1

    .line 123
    goto :goto_7

    .line 122
    :cond_7b
    invoke-direct {p0, v1}, Lcom/gen5w/launcher/render/DockPull;->hide(Z)V

    goto :goto_79

    .line 104
    nop

    :pswitch_data_80
    .packed-switch 0x0
        :pswitch_24
        :pswitch_65
        :pswitch_4c
    .end packed-switch
.end method

.method public run()V
    .registers 2

    .prologue
    .line 67
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/DockPull;->hide(Z)V

    .line 68
    return-void
.end method

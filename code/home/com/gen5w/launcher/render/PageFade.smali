.class final Lcom/gen5w/launcher/render/PageFade;
.super Ljava/lang/Object;
.source "PageFade.java"

# interfaces
.implements Ljava/lang/Runnable;
.implements Landroid/view/View$OnAttachStateChangeListener;
.implements Landroid/view/ViewTreeObserver$OnScrollChangedListener;


# static fields
.field private static final ALL:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap",
            "<",
            "Landroid/view/View;",
            "Lcom/gen5w/launcher/render/PageFade;",
            ">;"
        }
    .end annotation
.end field

.field private static final STAY:J = 0x5dcL


# instance fields
.field private final bar:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private lastX:I

.field private shown:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 16
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/render/PageFade;->ALL:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/PageFade;->bar:Ljava/lang/ref/WeakReference;

    .line 24
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    .line 25
    invoke-virtual {p1, p0}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 26
    return-void
.end method

.method static changed(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 29
    sget-object v0, Lcom/gen5w/launcher/render/PageFade;->ALL:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gen5w/launcher/render/PageFade;

    .line 30
    if-nez v0, :cond_15

    .line 31
    sget-object v0, Lcom/gen5w/launcher/render/PageFade;->ALL:Ljava/util/WeakHashMap;

    new-instance v1, Lcom/gen5w/launcher/render/PageFade;

    invoke-direct {v1, p0}, Lcom/gen5w/launcher/render/PageFade;-><init>(Landroid/view/View;)V

    invoke-virtual {v0, p0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    :cond_14
    :goto_14
    return-void

    .line 34
    :cond_15
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    if-lez v1, :cond_14

    invoke-direct {v0, p0}, Lcom/gen5w/launcher/render/PageFade;->show(Landroid/view/View;)V

    goto :goto_14
.end method

.method private show(Landroid/view/View;)V
    .registers 6

    .prologue
    .line 38
    invoke-virtual {p1, p0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 39
    const-wide/16 v0, 0x5dc

    invoke-virtual {p1, p0, v0, v1}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 40
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/PageFade;->shown:Z

    if-eqz v0, :cond_d

    .line 44
    :goto_c
    return-void

    .line 41
    :cond_d
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gen5w/launcher/render/PageFade;->shown:Z

    .line 42
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 43
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v2, 0x78

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_c
.end method


# virtual methods
.method public onScrollChanged()V
    .registers 6

    .prologue
    .line 72
    iget-object v0, p0, Lcom/gen5w/launcher/render/PageFade;->bar:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 73
    if-nez v0, :cond_10

    const/4 v1, 0x0

    .line 74
    :goto_b
    instance-of v2, v1, Landroid/view/ViewGroup;

    if-nez v2, :cond_15

    .line 84
    :cond_f
    :goto_f
    return-void

    .line 73
    :cond_10
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    goto :goto_b

    .line 75
    :cond_15
    check-cast v1, Landroid/view/ViewGroup;

    .line 76
    const/4 v2, 0x0

    :goto_18
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_f

    .line 77
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 78
    instance-of v4, v3, Lcom/gen5w/launcher/render/HorizontalPagerView;

    if-nez v4, :cond_29

    .line 76
    add-int/lit8 v2, v2, 0x1

    goto :goto_18

    .line 79
    :cond_29
    invoke-virtual {v3}, Landroid/view/View;->getScrollX()I

    move-result v1

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v2

    .line 80
    iget v3, p0, Lcom/gen5w/launcher/render/PageFade;->lastX:I

    if-eq v1, v3, :cond_3e

    if-lez v2, :cond_3e

    rem-int v2, v1, v2

    if-eqz v2, :cond_3e

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/PageFade;->show(Landroid/view/View;)V

    .line 81
    :cond_3e
    iput v1, p0, Lcom/gen5w/launcher/render/PageFade;->lastX:I

    goto :goto_f
.end method

.method public onViewAttachedToWindow(Landroid/view/View;)V
    .registers 5

    .prologue
    const/4 v2, 0x3

    .line 55
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 56
    instance-of v0, v1, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v0, :cond_18

    move-object v0, v1

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    iget v0, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    if-eq v0, v2, :cond_18

    move-object v0, v1

    .line 57
    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    iput v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 58
    invoke-virtual {p1, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 60
    :cond_18
    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->addOnScrollChangedListener(Landroid/view/ViewTreeObserver$OnScrollChangedListener;)V

    .line 61
    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 64
    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnScrollChangedListener(Landroid/view/ViewTreeObserver$OnScrollChangedListener;)V

    .line 65
    invoke-virtual {p1, p0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 66
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gen5w/launcher/render/PageFade;->shown:Z

    .line 67
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    .line 68
    return-void
.end method

.method public run()V
    .registers 5

    .prologue
    .line 47
    iget-object v0, p0, Lcom/gen5w/launcher/render/PageFade;->bar:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 48
    if-nez v0, :cond_b

    .line 52
    :goto_a
    return-void

    .line 49
    :cond_b
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/gen5w/launcher/render/PageFade;->shown:Z

    .line 50
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 51
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v2, 0x15e

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_a
.end method

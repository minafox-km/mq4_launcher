.class public final Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;
.super Ljava/lang/Object;
.source "WidgetAnimator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/WidgetAnimator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "IdleHandle"
.end annotation


# instance fields
.field public final animator:Landroid/animation/Animator;

.field private paused:Z

.field public final target:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;Landroid/animation/Animator;)V
    .registers 4

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 26
    iput-boolean v0, p0, Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;->paused:Z

    .line 29
    iput-object p1, p0, Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;->target:Landroid/view/View;

    .line 30
    iput-object p2, p0, Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;->animator:Landroid/animation/Animator;

    return-void
.end method

.method static synthetic access$100(Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;)Z
    .registers 1

    .line 23
    iget-boolean p0, p0, Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;->paused:Z

    return p0
.end method

.method private static resetTransform(Landroid/view/View;)V
    .registers 2

    if-eqz p0, :cond_11

    const/high16 v0, 0x3f800000    # 1.0f

    .line 56
    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    .line 57
    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleX(F)V

    .line 58
    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleY(F)V

    const/4 v0, 0x0

    .line 59
    invoke-virtual {p0, v0}, Landroid/view/View;->setTranslationY(F)V

    :cond_11
    return-void
.end method


# virtual methods
.method public release()V
    .registers 2

    const/4 v0, 0x1

    .line 49
    iput-boolean v0, p0, Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;->paused:Z

    .line 50
    iget-object v0, p0, Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;->animator:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->cancel()V

    .line 51
    iget-object v0, p0, Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;->target:Landroid/view/View;

    invoke-static {v0}, Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;->resetTransform(Landroid/view/View;)V

    return-void
.end method

.method public setPaused(Z)V
    .registers 3

    .line 34
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;->paused:Z

    if-ne v0, p1, :cond_5

    return-void

    .line 37
    :cond_5
    iput-boolean p1, p0, Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;->paused:Z

    if-eqz p1, :cond_14

    .line 39
    iget-object p1, p0, Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;->animator:Landroid/animation/Animator;

    invoke-virtual {p1}, Landroid/animation/Animator;->cancel()V

    .line 40
    iget-object p1, p0, Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;->target:Landroid/view/View;

    invoke-static {p1}, Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;->resetTransform(Landroid/view/View;)V

    goto :goto_31

    .line 41
    :cond_14
    iget-object p1, p0, Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;->target:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p1

    if-eqz p1, :cond_31

    iget-object p1, p0, Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;->target:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_31

    .line 42
    iget-object p1, p0, Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;->animator:Landroid/animation/Animator;

    invoke-virtual {p1}, Landroid/animation/Animator;->isStarted()Z

    move-result p1

    if-nez p1, :cond_31

    .line 43
    iget-object p1, p0, Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;->animator:Landroid/animation/Animator;

    invoke-virtual {p1}, Landroid/animation/Animator;->start()V

    :cond_31
    :goto_31
    return-void
.end method

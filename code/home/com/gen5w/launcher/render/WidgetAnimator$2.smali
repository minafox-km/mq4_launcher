.class Lcom/gen5w/launcher/render/WidgetAnimator$2;
.super Ljava/lang/Object;
.source "WidgetAnimator.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/WidgetAnimator;->attach(Landroid/view/View;Lcom/gen5w/launcher/model/AnimationSpec;Z)Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$handle:Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;

.field final synthetic val$idle:Landroid/animation/Animator;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;Landroid/animation/Animator;)V
    .registers 3

    .line 112
    iput-object p1, p0, Lcom/gen5w/launcher/render/WidgetAnimator$2;->val$handle:Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;

    iput-object p2, p0, Lcom/gen5w/launcher/render/WidgetAnimator$2;->val$idle:Landroid/animation/Animator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onViewAttachedToWindow(Landroid/view/View;)V
    .registers 2

    .line 115
    iget-object p1, p0, Lcom/gen5w/launcher/render/WidgetAnimator$2;->val$handle:Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;

    # getter for: Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;->paused:Z
    invoke-static {p1}, Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;->access$100(Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;)Z

    move-result p1

    if-nez p1, :cond_15

    iget-object p1, p0, Lcom/gen5w/launcher/render/WidgetAnimator$2;->val$idle:Landroid/animation/Animator;

    invoke-virtual {p1}, Landroid/animation/Animator;->isStarted()Z

    move-result p1

    if-nez p1, :cond_15

    .line 116
    iget-object p1, p0, Lcom/gen5w/launcher/render/WidgetAnimator$2;->val$idle:Landroid/animation/Animator;

    invoke-virtual {p1}, Landroid/animation/Animator;->start()V

    :cond_15
    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .registers 2

    .line 122
    iget-object p1, p0, Lcom/gen5w/launcher/render/WidgetAnimator$2;->val$idle:Landroid/animation/Animator;

    invoke-virtual {p1}, Landroid/animation/Animator;->cancel()V

    return-void
.end method

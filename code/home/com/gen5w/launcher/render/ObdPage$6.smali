.class Lcom/gen5w/launcher/render/ObdPage$6;
.super Landroid/animation/AnimatorListenerAdapter;
.source "ObdPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/ObdPage;->settle(ZF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/render/ObdPage;

.field final synthetic val$turn:Z


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/ObdPage;Z)V
    .registers 3

    .prologue
    .line 702
    iput-object p1, p0, Lcom/gen5w/launcher/render/ObdPage$6;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    iput-boolean p2, p0, Lcom/gen5w/launcher/render/ObdPage$6;->val$turn:Z

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 4

    .prologue
    .line 704
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$6;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    const/4 v1, 0x0

    # setter for: Lcom/gen5w/launcher/render/ObdPage;->glide:Landroid/animation/ValueAnimator;
    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/ObdPage;->access$2402(Lcom/gen5w/launcher/render/ObdPage;Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;

    .line 705
    iget-object v1, p0, Lcom/gen5w/launcher/render/ObdPage$6;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage$6;->val$turn:Z

    if-eqz v0, :cond_16

    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$6;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    # getter for: Lcom/gen5w/launcher/render/ObdPage;->side:I
    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->access$2500(Lcom/gen5w/launcher/render/ObdPage;)I

    move-result v0

    :goto_12
    # invokes: Lcom/gen5w/launcher/render/ObdPage;->finish(I)V
    invoke-static {v1, v0}, Lcom/gen5w/launcher/render/ObdPage;->access$2200(Lcom/gen5w/launcher/render/ObdPage;I)V

    .line 706
    return-void

    .line 705
    :cond_16
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$6;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    # getter for: Lcom/gen5w/launcher/render/ObdPage;->page:I
    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->access$2000(Lcom/gen5w/launcher/render/ObdPage;)I

    move-result v0

    goto :goto_12
.end method

.class Lcom/gen5w/launcher/render/Columns$Column$3;
.super Landroid/animation/AnimatorListenerAdapter;
.source "Columns.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/Columns$Column;->settle(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/render/Columns$Column;

.field final synthetic val$to:I


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/Columns$Column;I)V
    .registers 3

    .prologue
    .line 367
    iput-object p1, p0, Lcom/gen5w/launcher/render/Columns$Column$3;->this$0:Lcom/gen5w/launcher/render/Columns$Column;

    iput p2, p0, Lcom/gen5w/launcher/render/Columns$Column$3;->val$to:I

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 8

    .prologue
    const/4 v1, 0x0

    .line 369
    iget-object v0, p0, Lcom/gen5w/launcher/render/Columns$Column$3;->this$0:Lcom/gen5w/launcher/render/Columns$Column;

    const/4 v2, 0x0

    # setter for: Lcom/gen5w/launcher/render/Columns$Column;->glide:Landroid/animation/ValueAnimator;
    invoke-static {v0, v2}, Lcom/gen5w/launcher/render/Columns$Column;->access$702(Lcom/gen5w/launcher/render/Columns$Column;Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;

    .line 370
    iget-object v0, p0, Lcom/gen5w/launcher/render/Columns$Column$3;->this$0:Lcom/gen5w/launcher/render/Columns$Column;

    # getter for: Lcom/gen5w/launcher/render/Columns$Column;->at:I
    invoke-static {v0}, Lcom/gen5w/launcher/render/Columns$Column;->access$100(Lcom/gen5w/launcher/render/Columns$Column;)I

    move-result v0

    iget v2, p0, Lcom/gen5w/launcher/render/Columns$Column$3;->val$to:I

    if-eq v0, v2, :cond_51

    const/4 v0, 0x1

    .line 371
    :goto_12
    iget-object v2, p0, Lcom/gen5w/launcher/render/Columns$Column$3;->this$0:Lcom/gen5w/launcher/render/Columns$Column;

    iget v3, p0, Lcom/gen5w/launcher/render/Columns$Column$3;->val$to:I

    # setter for: Lcom/gen5w/launcher/render/Columns$Column;->at:I
    invoke-static {v2, v3}, Lcom/gen5w/launcher/render/Columns$Column;->access$102(Lcom/gen5w/launcher/render/Columns$Column;I)I

    .line 372
    iget-object v2, p0, Lcom/gen5w/launcher/render/Columns$Column$3;->this$0:Lcom/gen5w/launcher/render/Columns$Column;

    # setter for: Lcom/gen5w/launcher/render/Columns$Column;->moving:Z
    invoke-static {v2, v1}, Lcom/gen5w/launcher/render/Columns$Column;->access$802(Lcom/gen5w/launcher/render/Columns$Column;Z)Z

    .line 373
    iget-object v1, p0, Lcom/gen5w/launcher/render/Columns$Column$3;->this$0:Lcom/gen5w/launcher/render/Columns$Column;

    # invokes: Lcom/gen5w/launcher/render/Columns$Column;->stand()V
    invoke-static {v1}, Lcom/gen5w/launcher/render/Columns$Column;->access$200(Lcom/gen5w/launcher/render/Columns$Column;)V

    .line 374
    iget-object v1, p0, Lcom/gen5w/launcher/render/Columns$Column$3;->this$0:Lcom/gen5w/launcher/render/Columns$Column;

    invoke-virtual {v1}, Lcom/gen5w/launcher/render/Columns$Column;->settled()V

    .line 375
    iget-object v1, p0, Lcom/gen5w/launcher/render/Columns$Column$3;->this$0:Lcom/gen5w/launcher/render/Columns$Column;

    invoke-virtual {v1}, Lcom/gen5w/launcher/render/Columns$Column;->invalidate()V

    .line 376
    iget-object v1, p0, Lcom/gen5w/launcher/render/Columns$Column$3;->this$0:Lcom/gen5w/launcher/render/Columns$Column;

    iget-object v2, p0, Lcom/gen5w/launcher/render/Columns$Column$3;->this$0:Lcom/gen5w/launcher/render/Columns$Column;

    # getter for: Lcom/gen5w/launcher/render/Columns$Column;->away:Ljava/lang/Runnable;
    invoke-static {v2}, Lcom/gen5w/launcher/render/Columns$Column;->access$900(Lcom/gen5w/launcher/render/Columns$Column;)Ljava/lang/Runnable;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/gen5w/launcher/render/Columns$Column;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 377
    iget-object v1, p0, Lcom/gen5w/launcher/render/Columns$Column$3;->this$0:Lcom/gen5w/launcher/render/Columns$Column;

    iget-object v2, p0, Lcom/gen5w/launcher/render/Columns$Column$3;->this$0:Lcom/gen5w/launcher/render/Columns$Column;

    # getter for: Lcom/gen5w/launcher/render/Columns$Column;->away:Ljava/lang/Runnable;
    invoke-static {v2}, Lcom/gen5w/launcher/render/Columns$Column;->access$900(Lcom/gen5w/launcher/render/Columns$Column;)Ljava/lang/Runnable;

    move-result-object v2

    const-wide/16 v4, 0x514

    invoke-virtual {v1, v2, v4, v5}, Lcom/gen5w/launcher/render/Columns$Column;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 378
    if-eqz v0, :cond_50

    iget-object v0, p0, Lcom/gen5w/launcher/render/Columns$Column$3;->this$0:Lcom/gen5w/launcher/render/Columns$Column;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/Columns$Column;->getContext()Landroid/content/Context;

    move-result-object v0

    # invokes: Lcom/gen5w/launcher/render/Columns;->turned(Landroid/content/Context;)V
    invoke-static {v0}, Lcom/gen5w/launcher/render/Columns;->access$400(Landroid/content/Context;)V

    .line 379
    :cond_50
    return-void

    :cond_51
    move v0, v1

    .line 370
    goto :goto_12
.end method

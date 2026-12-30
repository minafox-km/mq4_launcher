.class Lkm/mq4/side/Deck$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "Deck.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkm/mq4/side/Deck;->glideTo(F)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkm/mq4/side/Deck;

.field final synthetic val$g:Landroid/animation/ValueAnimator;

.field final synthetic val$to:F


# direct methods
.method constructor <init>(Lkm/mq4/side/Deck;Landroid/animation/ValueAnimator;F)V
    .registers 4

    .prologue
    .line 136
    iput-object p1, p0, Lkm/mq4/side/Deck$2;->this$0:Lkm/mq4/side/Deck;

    iput-object p2, p0, Lkm/mq4/side/Deck$2;->val$g:Landroid/animation/ValueAnimator;

    iput p3, p0, Lkm/mq4/side/Deck$2;->val$to:F

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 4

    .prologue
    .line 138
    iget-object v0, p0, Lkm/mq4/side/Deck$2;->this$0:Lkm/mq4/side/Deck;

    # getter for: Lkm/mq4/side/Deck;->glide:Landroid/animation/ValueAnimator;
    invoke-static {v0}, Lkm/mq4/side/Deck;->access$200(Lkm/mq4/side/Deck;)Landroid/animation/ValueAnimator;

    move-result-object v0

    iget-object v1, p0, Lkm/mq4/side/Deck$2;->val$g:Landroid/animation/ValueAnimator;

    if-eq v0, v1, :cond_b

    .line 141
    :goto_a
    return-void

    .line 139
    :cond_b
    iget-object v0, p0, Lkm/mq4/side/Deck$2;->this$0:Lkm/mq4/side/Deck;

    const/4 v1, 0x0

    # setter for: Lkm/mq4/side/Deck;->glide:Landroid/animation/ValueAnimator;
    invoke-static {v0, v1}, Lkm/mq4/side/Deck;->access$202(Lkm/mq4/side/Deck;Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;

    .line 140
    iget-object v0, p0, Lkm/mq4/side/Deck$2;->this$0:Lkm/mq4/side/Deck;

    iget v1, p0, Lkm/mq4/side/Deck$2;->val$to:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    # invokes: Lkm/mq4/side/Deck;->settle(I)V
    invoke-static {v0, v1}, Lkm/mq4/side/Deck;->access$300(Lkm/mq4/side/Deck;I)V

    goto :goto_a
.end method

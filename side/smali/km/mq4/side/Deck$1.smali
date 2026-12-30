.class Lkm/mq4/side/Deck$1;
.super Ljava/lang/Object;
.source "Deck.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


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


# direct methods
.method constructor <init>(Lkm/mq4/side/Deck;)V
    .registers 2

    .prologue
    .line 130
    iput-object p1, p0, Lkm/mq4/side/Deck$1;->this$0:Lkm/mq4/side/Deck;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 4

    .prologue
    .line 132
    iget-object v1, p0, Lkm/mq4/side/Deck$1;->this$0:Lkm/mq4/side/Deck;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    # setter for: Lkm/mq4/side/Deck;->pos:F
    invoke-static {v1, v0}, Lkm/mq4/side/Deck;->access$002(Lkm/mq4/side/Deck;F)F

    .line 133
    iget-object v0, p0, Lkm/mq4/side/Deck$1;->this$0:Lkm/mq4/side/Deck;

    # invokes: Lkm/mq4/side/Deck;->place()V
    invoke-static {v0}, Lkm/mq4/side/Deck;->access$100(Lkm/mq4/side/Deck;)V

    .line 134
    return-void
.end method

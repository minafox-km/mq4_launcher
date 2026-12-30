.class Lcom/gen5w/launcher/render/InteractiveCardFrame$1;
.super Ljava/lang/Object;
.source "InteractiveCardFrame.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/InteractiveCardFrame;->syncAnimator(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/render/InteractiveCardFrame;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/InteractiveCardFrame;)V
    .registers 2

    .line 155
    iput-object p1, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame$1;->this$0:Lcom/gen5w/launcher/render/InteractiveCardFrame;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 3

    .line 158
    iget-object v0, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame$1;->this$0:Lcom/gen5w/launcher/render/InteractiveCardFrame;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    # setter for: Lcom/gen5w/launcher/render/InteractiveCardFrame;->phase:F
    invoke-static {v0, p1}, Lcom/gen5w/launcher/render/InteractiveCardFrame;->access$002(Lcom/gen5w/launcher/render/InteractiveCardFrame;F)F

    .line 159
    iget-object p1, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame$1;->this$0:Lcom/gen5w/launcher/render/InteractiveCardFrame;

    invoke-virtual {p1}, Lcom/gen5w/launcher/render/InteractiveCardFrame;->invalidate()V

    return-void
.end method

.class Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView$1;
.super Ljava/lang/Object;
.source "BackgroundHostView.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->updateAnimatorState(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;)V
    .registers 2

    .line 190
    iput-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView$1;->this$0:Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 3

    .line 193
    iget-object v0, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView$1;->this$0:Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    # setter for: Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->phase:F
    invoke-static {v0, p1}, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->access$002(Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;F)F

    .line 194
    iget-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView$1;->this$0:Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;

    invoke-virtual {p1}, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->invalidate()V

    return-void
.end method

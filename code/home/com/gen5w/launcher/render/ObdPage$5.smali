.class Lcom/gen5w/launcher/render/ObdPage$5;
.super Ljava/lang/Object;
.source "ObdPage.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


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


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/ObdPage;)V
    .registers 2

    .prologue
    .line 699
    iput-object p1, p0, Lcom/gen5w/launcher/render/ObdPage$5;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 4

    .prologue
    .line 700
    iget-object v1, p0, Lcom/gen5w/launcher/render/ObdPage$5;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    # invokes: Lcom/gen5w/launcher/render/ObdPage;->place(F)V
    invoke-static {v1, v0}, Lcom/gen5w/launcher/render/ObdPage;->access$2300(Lcom/gen5w/launcher/render/ObdPage;F)V

    return-void
.end method

.class Lcom/gen5w/launcher/render/Columns$Column$2;
.super Ljava/lang/Object;
.source "Columns.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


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


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/Columns$Column;)V
    .registers 2

    .prologue
    .line 361
    iput-object p1, p0, Lcom/gen5w/launcher/render/Columns$Column$2;->this$0:Lcom/gen5w/launcher/render/Columns$Column;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 4

    .prologue
    .line 363
    iget-object v1, p0, Lcom/gen5w/launcher/render/Columns$Column$2;->this$0:Lcom/gen5w/launcher/render/Columns$Column;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    # setter for: Lcom/gen5w/launcher/render/Columns$Column;->dy:F
    invoke-static {v1, v0}, Lcom/gen5w/launcher/render/Columns$Column;->access$502(Lcom/gen5w/launcher/render/Columns$Column;F)F

    .line 364
    iget-object v0, p0, Lcom/gen5w/launcher/render/Columns$Column$2;->this$0:Lcom/gen5w/launcher/render/Columns$Column;

    # invokes: Lcom/gen5w/launcher/render/Columns$Column;->place()V
    invoke-static {v0}, Lcom/gen5w/launcher/render/Columns$Column;->access$600(Lcom/gen5w/launcher/render/Columns$Column;)V

    .line 365
    return-void
.end method

.class Lcom/gen5w/launcher/render/TransformTransition$Overlay$1;
.super Ljava/lang/Object;
.source "TransformTransition.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/TransformTransition$Overlay;->onDraw(Landroid/graphics/Canvas;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/render/TransformTransition$Overlay;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/TransformTransition$Overlay;)V
    .registers 2

    .line 178
    iput-object p1, p0, Lcom/gen5w/launcher/render/TransformTransition$Overlay$1;->this$0:Lcom/gen5w/launcher/render/TransformTransition$Overlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 181
    iget-object v0, p0, Lcom/gen5w/launcher/render/TransformTransition$Overlay$1;->this$0:Lcom/gen5w/launcher/render/TransformTransition$Overlay;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_f

    .line 182
    iget-object v1, p0, Lcom/gen5w/launcher/render/TransformTransition$Overlay$1;->this$0:Lcom/gen5w/launcher/render/TransformTransition$Overlay;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 183
    :cond_f
    iget-object v0, p0, Lcom/gen5w/launcher/render/TransformTransition$Overlay$1;->this$0:Lcom/gen5w/launcher/render/TransformTransition$Overlay;

    # getter for: Lcom/gen5w/launcher/render/TransformTransition$Overlay;->oldB:Landroid/graphics/Bitmap;
    invoke-static {v0}, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->access$000(Lcom/gen5w/launcher/render/TransformTransition$Overlay;)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 184
    iget-object v0, p0, Lcom/gen5w/launcher/render/TransformTransition$Overlay$1;->this$0:Lcom/gen5w/launcher/render/TransformTransition$Overlay;

    # getter for: Lcom/gen5w/launcher/render/TransformTransition$Overlay;->newB:Landroid/graphics/Bitmap;
    invoke-static {v0}, Lcom/gen5w/launcher/render/TransformTransition$Overlay;->access$100(Lcom/gen5w/launcher/render/TransformTransition$Overlay;)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    return-void
.end method

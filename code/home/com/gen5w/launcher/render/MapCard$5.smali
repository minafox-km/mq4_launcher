.class Lcom/gen5w/launcher/render/MapCard$5;
.super Ljava/lang/Object;
.source "MapCard.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/MapCard;->surfaceView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/render/MapCard;

.field final synthetic val$v:Landroid/view/TextureView;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/MapCard;Landroid/view/TextureView;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 320
    iput-object p1, p0, Lcom/gen5w/launcher/render/MapCard$5;->this$0:Lcom/gen5w/launcher/render/MapCard;

    iput-object p2, p0, Lcom/gen5w/launcher/render/MapCard$5;->val$v:Landroid/view/TextureView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .registers 6

    .prologue
    .line 322
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$5;->val$v:Landroid/view/TextureView;

    iget-object v1, p0, Lcom/gen5w/launcher/render/MapCard$5;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # getter for: Lcom/gen5w/launcher/render/MapCard;->view:Landroid/view/TextureView;
    invoke-static {v1}, Lcom/gen5w/launcher/render/MapCard;->access$600(Lcom/gen5w/launcher/render/MapCard;)Landroid/view/TextureView;

    move-result-object v1

    if-ne v0, v1, :cond_17

    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$5;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # getter for: Lcom/gen5w/launcher/render/MapCard;->active:Z
    invoke-static {v0}, Lcom/gen5w/launcher/render/MapCard;->access$500(Lcom/gen5w/launcher/render/MapCard;)Z

    move-result v0

    if-eqz v0, :cond_17

    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$5;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # invokes: Lcom/gen5w/launcher/render/MapCard;->hand(Landroid/graphics/SurfaceTexture;II)V
    invoke-static {v0, p1, p2, p3}, Lcom/gen5w/launcher/render/MapCard;->access$2000(Lcom/gen5w/launcher/render/MapCard;Landroid/graphics/SurfaceTexture;II)V

    .line 323
    :cond_17
    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .registers 4

    .prologue
    .line 328
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$5;->val$v:Landroid/view/TextureView;

    iget-object v1, p0, Lcom/gen5w/launcher/render/MapCard$5;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # getter for: Lcom/gen5w/launcher/render/MapCard;->view:Landroid/view/TextureView;
    invoke-static {v1}, Lcom/gen5w/launcher/render/MapCard;->access$600(Lcom/gen5w/launcher/render/MapCard;)Landroid/view/TextureView;

    move-result-object v1

    if-ne v0, v1, :cond_f

    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$5;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # invokes: Lcom/gen5w/launcher/render/MapCard;->drop()V
    invoke-static {v0}, Lcom/gen5w/launcher/render/MapCard;->access$1400(Lcom/gen5w/launcher/render/MapCard;)V

    .line 329
    :cond_f
    # getter for: Lcom/gen5w/launcher/render/MapCard;->worker:Landroid/os/Handler;
    invoke-static {}, Lcom/gen5w/launcher/render/MapCard;->access$2100()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/gen5w/launcher/render/MapCard$5$1;

    invoke-direct {v1, p0, p1}, Lcom/gen5w/launcher/render/MapCard$5$1;-><init>(Lcom/gen5w/launcher/render/MapCard$5;Landroid/graphics/SurfaceTexture;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 334
    const/4 v0, 0x0

    return v0
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .registers 4

    .prologue
    .line 325
    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .registers 4

    .prologue
    .line 338
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$5;->val$v:Landroid/view/TextureView;

    iget-object v1, p0, Lcom/gen5w/launcher/render/MapCard$5;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # getter for: Lcom/gen5w/launcher/render/MapCard;->view:Landroid/view/TextureView;
    invoke-static {v1}, Lcom/gen5w/launcher/render/MapCard;->access$600(Lcom/gen5w/launcher/render/MapCard;)Landroid/view/TextureView;

    move-result-object v1

    if-ne v0, v1, :cond_f

    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$5;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # invokes: Lcom/gen5w/launcher/render/MapCard;->frame()V
    invoke-static {v0}, Lcom/gen5w/launcher/render/MapCard;->access$2200(Lcom/gen5w/launcher/render/MapCard;)V

    .line 339
    :cond_f
    return-void
.end method

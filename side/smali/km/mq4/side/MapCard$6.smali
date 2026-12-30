.class Lkm/mq4/side/MapCard$6;
.super Ljava/lang/Object;
.source "MapCard.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkm/mq4/side/MapCard;->surfaceView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkm/mq4/side/MapCard;

.field final synthetic val$v:Landroid/view/TextureView;


# direct methods
.method constructor <init>(Lkm/mq4/side/MapCard;Landroid/view/TextureView;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 269
    iput-object p1, p0, Lkm/mq4/side/MapCard$6;->this$0:Lkm/mq4/side/MapCard;

    iput-object p2, p0, Lkm/mq4/side/MapCard$6;->val$v:Landroid/view/TextureView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .registers 6

    .prologue
    .line 271
    iget-object v0, p0, Lkm/mq4/side/MapCard$6;->val$v:Landroid/view/TextureView;

    iget-object v1, p0, Lkm/mq4/side/MapCard$6;->this$0:Lkm/mq4/side/MapCard;

    # getter for: Lkm/mq4/side/MapCard;->view:Landroid/view/TextureView;
    invoke-static {v1}, Lkm/mq4/side/MapCard;->access$700(Lkm/mq4/side/MapCard;)Landroid/view/TextureView;

    move-result-object v1

    if-ne v0, v1, :cond_17

    iget-object v0, p0, Lkm/mq4/side/MapCard$6;->this$0:Lkm/mq4/side/MapCard;

    # getter for: Lkm/mq4/side/MapCard;->active:Z
    invoke-static {v0}, Lkm/mq4/side/MapCard;->access$600(Lkm/mq4/side/MapCard;)Z

    move-result v0

    if-eqz v0, :cond_17

    iget-object v0, p0, Lkm/mq4/side/MapCard$6;->this$0:Lkm/mq4/side/MapCard;

    # invokes: Lkm/mq4/side/MapCard;->hand(Landroid/graphics/SurfaceTexture;II)V
    invoke-static {v0, p1, p2, p3}, Lkm/mq4/side/MapCard;->access$2100(Lkm/mq4/side/MapCard;Landroid/graphics/SurfaceTexture;II)V

    .line 272
    :cond_17
    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .registers 4

    .prologue
    .line 277
    iget-object v0, p0, Lkm/mq4/side/MapCard$6;->val$v:Landroid/view/TextureView;

    iget-object v1, p0, Lkm/mq4/side/MapCard$6;->this$0:Lkm/mq4/side/MapCard;

    # getter for: Lkm/mq4/side/MapCard;->view:Landroid/view/TextureView;
    invoke-static {v1}, Lkm/mq4/side/MapCard;->access$700(Lkm/mq4/side/MapCard;)Landroid/view/TextureView;

    move-result-object v1

    if-ne v0, v1, :cond_f

    iget-object v0, p0, Lkm/mq4/side/MapCard$6;->this$0:Lkm/mq4/side/MapCard;

    # invokes: Lkm/mq4/side/MapCard;->drop()V
    invoke-static {v0}, Lkm/mq4/side/MapCard;->access$1500(Lkm/mq4/side/MapCard;)V

    .line 278
    :cond_f
    # getter for: Lkm/mq4/side/MapCard;->worker:Landroid/os/Handler;
    invoke-static {}, Lkm/mq4/side/MapCard;->access$2200()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lkm/mq4/side/MapCard$6$1;

    invoke-direct {v1, p0, p1}, Lkm/mq4/side/MapCard$6$1;-><init>(Lkm/mq4/side/MapCard$6;Landroid/graphics/SurfaceTexture;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 283
    const/4 v0, 0x0

    return v0
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .registers 4

    .prologue
    .line 274
    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .registers 4

    .prologue
    .line 287
    iget-object v0, p0, Lkm/mq4/side/MapCard$6;->val$v:Landroid/view/TextureView;

    iget-object v1, p0, Lkm/mq4/side/MapCard$6;->this$0:Lkm/mq4/side/MapCard;

    # getter for: Lkm/mq4/side/MapCard;->view:Landroid/view/TextureView;
    invoke-static {v1}, Lkm/mq4/side/MapCard;->access$700(Lkm/mq4/side/MapCard;)Landroid/view/TextureView;

    move-result-object v1

    if-ne v0, v1, :cond_f

    iget-object v0, p0, Lkm/mq4/side/MapCard$6;->this$0:Lkm/mq4/side/MapCard;

    # invokes: Lkm/mq4/side/MapCard;->frame()V
    invoke-static {v0}, Lkm/mq4/side/MapCard;->access$2300(Lkm/mq4/side/MapCard;)V

    .line 288
    :cond_f
    return-void
.end method

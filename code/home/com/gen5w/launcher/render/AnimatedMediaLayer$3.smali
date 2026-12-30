.class Lcom/gen5w/launcher/render/AnimatedMediaLayer$3;
.super Ljava/lang/Object;
.source "AnimatedMediaLayer.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnPreparedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/AnimatedMediaLayer;->startMediaPlayer()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/render/AnimatedMediaLayer;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/AnimatedMediaLayer;)V
    .registers 2

    .line 410
    iput-object p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$3;->this$0:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPrepared(Landroid/media/MediaPlayer;)V
    .registers 5

    .line 413
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$3;->this$0:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    const/4 v1, 0x1

    # setter for: Lcom/gen5w/launcher/render/AnimatedMediaLayer;->videoPrepared:Z
    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->access$1002(Lcom/gen5w/launcher/render/AnimatedMediaLayer;Z)Z

    .line 414
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$3;->this$0:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getVideoWidth()I

    move-result v1

    # setter for: Lcom/gen5w/launcher/render/AnimatedMediaLayer;->videoWidth:I
    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->access$1102(Lcom/gen5w/launcher/render/AnimatedMediaLayer;I)I

    .line 415
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$3;->this$0:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getVideoHeight()I

    move-result v1

    # setter for: Lcom/gen5w/launcher/render/AnimatedMediaLayer;->videoHeight:I
    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->access$1202(Lcom/gen5w/launcher/render/AnimatedMediaLayer;I)I

    .line 416
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$3;->this$0:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    # getter for: Lcom/gen5w/launcher/render/AnimatedMediaLayer;->textureView:Landroid/view/TextureView;
    invoke-static {v0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->access$1300(Lcom/gen5w/launcher/render/AnimatedMediaLayer;)Landroid/view/TextureView;

    move-result-object v0

    if-eqz v0, :cond_39

    .line 417
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$3;->this$0:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    iget-object v1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$3;->this$0:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    # getter for: Lcom/gen5w/launcher/render/AnimatedMediaLayer;->textureView:Landroid/view/TextureView;
    invoke-static {v1}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->access$1300(Lcom/gen5w/launcher/render/AnimatedMediaLayer;)Landroid/view/TextureView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/TextureView;->getWidth()I

    move-result v1

    iget-object v2, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$3;->this$0:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    # getter for: Lcom/gen5w/launcher/render/AnimatedMediaLayer;->textureView:Landroid/view/TextureView;
    invoke-static {v2}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->access$1300(Lcom/gen5w/launcher/render/AnimatedMediaLayer;)Landroid/view/TextureView;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/TextureView;->getHeight()I

    move-result v2

    # invokes: Lcom/gen5w/launcher/render/AnimatedMediaLayer;->applyVideoCropTransform(II)V
    invoke-static {v0, v1, v2}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->access$200(Lcom/gen5w/launcher/render/AnimatedMediaLayer;II)V

    .line 419
    :cond_39
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    return-void
.end method

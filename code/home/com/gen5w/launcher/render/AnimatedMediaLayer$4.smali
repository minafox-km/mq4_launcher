.class Lcom/gen5w/launcher/render/AnimatedMediaLayer$4;
.super Ljava/lang/Object;
.source "AnimatedMediaLayer.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnVideoSizeChangedListener;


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

    .line 422
    iput-object p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$4;->this$0:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onVideoSizeChanged(Landroid/media/MediaPlayer;II)V
    .registers 4

    .line 425
    iget-object p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$4;->this$0:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    # setter for: Lcom/gen5w/launcher/render/AnimatedMediaLayer;->videoWidth:I
    invoke-static {p1, p2}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->access$1102(Lcom/gen5w/launcher/render/AnimatedMediaLayer;I)I

    .line 426
    iget-object p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$4;->this$0:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    # setter for: Lcom/gen5w/launcher/render/AnimatedMediaLayer;->videoHeight:I
    invoke-static {p1, p3}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->access$1202(Lcom/gen5w/launcher/render/AnimatedMediaLayer;I)I

    .line 427
    iget-object p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$4;->this$0:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    # getter for: Lcom/gen5w/launcher/render/AnimatedMediaLayer;->textureView:Landroid/view/TextureView;
    invoke-static {p1}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->access$1300(Lcom/gen5w/launcher/render/AnimatedMediaLayer;)Landroid/view/TextureView;

    move-result-object p1

    if-eqz p1, :cond_2b

    .line 428
    iget-object p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$4;->this$0:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    iget-object p2, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$4;->this$0:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    # getter for: Lcom/gen5w/launcher/render/AnimatedMediaLayer;->textureView:Landroid/view/TextureView;
    invoke-static {p2}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->access$1300(Lcom/gen5w/launcher/render/AnimatedMediaLayer;)Landroid/view/TextureView;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/TextureView;->getWidth()I

    move-result p2

    iget-object p3, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$4;->this$0:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    # getter for: Lcom/gen5w/launcher/render/AnimatedMediaLayer;->textureView:Landroid/view/TextureView;
    invoke-static {p3}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->access$1300(Lcom/gen5w/launcher/render/AnimatedMediaLayer;)Landroid/view/TextureView;

    move-result-object p3

    invoke-virtual {p3}, Landroid/view/TextureView;->getHeight()I

    move-result p3

    # invokes: Lcom/gen5w/launcher/render/AnimatedMediaLayer;->applyVideoCropTransform(II)V
    invoke-static {p1, p2, p3}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->access$200(Lcom/gen5w/launcher/render/AnimatedMediaLayer;II)V

    :cond_2b
    return-void
.end method

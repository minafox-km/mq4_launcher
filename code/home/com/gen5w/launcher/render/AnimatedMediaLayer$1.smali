.class Lcom/gen5w/launcher/render/AnimatedMediaLayer$1;
.super Ljava/lang/Object;
.source "AnimatedMediaLayer.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/AnimatedMediaLayer;->setVideo(Lcom/gen5w/launcher/render/AssetResolver;Ljava/lang/String;Ljava/lang/String;I)V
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

    .line 220
    iput-object p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$1;->this$0:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .registers 4

    .line 223
    iget-object p2, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$1;->this$0:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    new-instance p3, Landroid/view/Surface;

    invoke-direct {p3, p1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    # setter for: Lcom/gen5w/launcher/render/AnimatedMediaLayer;->videoSurface:Landroid/view/Surface;
    invoke-static {p2, p3}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->access$002(Lcom/gen5w/launcher/render/AnimatedMediaLayer;Landroid/view/Surface;)Landroid/view/Surface;

    .line 224
    iget-object p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$1;->this$0:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    # invokes: Lcom/gen5w/launcher/render/AnimatedMediaLayer;->startMediaPlayer()V
    invoke-static {p1}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->access$100(Lcom/gen5w/launcher/render/AnimatedMediaLayer;)V

    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .registers 3

    .line 234
    iget-object p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$1;->this$0:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    # invokes: Lcom/gen5w/launcher/render/AnimatedMediaLayer;->releaseMediaPlayer()V
    invoke-static {p1}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->access$300(Lcom/gen5w/launcher/render/AnimatedMediaLayer;)V

    .line 235
    iget-object p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$1;->this$0:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    const/4 v0, 0x0

    # setter for: Lcom/gen5w/launcher/render/AnimatedMediaLayer;->videoSurface:Landroid/view/Surface;
    invoke-static {p1, v0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->access$002(Lcom/gen5w/launcher/render/AnimatedMediaLayer;Landroid/view/Surface;)Landroid/view/Surface;

    const/4 p1, 0x1

    return p1
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .registers 4

    .line 229
    iget-object p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$1;->this$0:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    # invokes: Lcom/gen5w/launcher/render/AnimatedMediaLayer;->applyVideoCropTransform(II)V
    invoke-static {p1, p2, p3}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->access$200(Lcom/gen5w/launcher/render/AnimatedMediaLayer;II)V

    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .registers 2

    return-void
.end method

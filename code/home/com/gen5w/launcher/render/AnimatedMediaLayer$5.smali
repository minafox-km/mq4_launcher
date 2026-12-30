.class Lcom/gen5w/launcher/render/AnimatedMediaLayer$5;
.super Ljava/lang/Object;
.source "AnimatedMediaLayer.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnErrorListener;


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

    .line 432
    iput-object p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$5;->this$0:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Landroid/media/MediaPlayer;II)Z
    .registers 4

    .line 435
    iget-object p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$5;->this$0:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    # invokes: Lcom/gen5w/launcher/render/AnimatedMediaLayer;->releaseMediaPlayer()V
    invoke-static {p1}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->access$300(Lcom/gen5w/launcher/render/AnimatedMediaLayer;)V

    .line 436
    iget-object p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$5;->this$0:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    invoke-virtual {p1}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->invalidate()V

    const/4 p1, 0x1

    return p1
.end method

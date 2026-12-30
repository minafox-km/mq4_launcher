.class Lkm/mq4/side/MapCard$13;
.super Ljava/lang/Object;
.source "MapCard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkm/mq4/side/MapCard;->onSizeChanged(IIII)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkm/mq4/side/MapCard;


# direct methods
.method constructor <init>(Lkm/mq4/side/MapCard;)V
    .registers 2

    .prologue
    .line 441
    iput-object p1, p0, Lkm/mq4/side/MapCard$13;->this$0:Lkm/mq4/side/MapCard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 442
    iget-object v0, p0, Lkm/mq4/side/MapCard$13;->this$0:Lkm/mq4/side/MapCard;

    # getter for: Lkm/mq4/side/MapCard;->active:Z
    invoke-static {v0}, Lkm/mq4/side/MapCard;->access$600(Lkm/mq4/side/MapCard;)Z

    move-result v0

    if-eqz v0, :cond_15

    iget-object v0, p0, Lkm/mq4/side/MapCard$13;->this$0:Lkm/mq4/side/MapCard;

    # getter for: Lkm/mq4/side/MapCard;->view:Landroid/view/TextureView;
    invoke-static {v0}, Lkm/mq4/side/MapCard;->access$700(Lkm/mq4/side/MapCard;)Landroid/view/TextureView;

    move-result-object v0

    if-nez v0, :cond_15

    iget-object v0, p0, Lkm/mq4/side/MapCard$13;->this$0:Lkm/mq4/side/MapCard;

    # invokes: Lkm/mq4/side/MapCard;->surfaceView()V
    invoke-static {v0}, Lkm/mq4/side/MapCard;->access$800(Lkm/mq4/side/MapCard;)V

    :cond_15
    return-void
.end method

.class Lkm/mq4/side/MapCard$11$1;
.super Ljava/lang/Object;
.source "MapCard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkm/mq4/side/MapCard$11;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lkm/mq4/side/MapCard$11;


# direct methods
.method constructor <init>(Lkm/mq4/side/MapCard$11;)V
    .registers 2

    .prologue
    .line 375
    iput-object p1, p0, Lkm/mq4/side/MapCard$11$1;->this$1:Lkm/mq4/side/MapCard$11;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 376
    iget-object v0, p0, Lkm/mq4/side/MapCard$11$1;->this$1:Lkm/mq4/side/MapCard$11;

    iget-object v0, v0, Lkm/mq4/side/MapCard$11;->this$0:Lkm/mq4/side/MapCard;

    # getter for: Lkm/mq4/side/MapCard;->flat:Z
    invoke-static {v0}, Lkm/mq4/side/MapCard;->access$1600(Lkm/mq4/side/MapCard;)Z

    move-result v0

    if-nez v0, :cond_25

    iget-object v0, p0, Lkm/mq4/side/MapCard$11$1;->this$1:Lkm/mq4/side/MapCard$11;

    iget-object v0, v0, Lkm/mq4/side/MapCard$11;->this$0:Lkm/mq4/side/MapCard;

    # getter for: Lkm/mq4/side/MapCard;->active:Z
    invoke-static {v0}, Lkm/mq4/side/MapCard;->access$600(Lkm/mq4/side/MapCard;)Z

    move-result v0

    if-eqz v0, :cond_25

    iget-object v0, p0, Lkm/mq4/side/MapCard$11$1;->this$1:Lkm/mq4/side/MapCard$11;

    iget-object v0, v0, Lkm/mq4/side/MapCard$11;->this$0:Lkm/mq4/side/MapCard;

    # getter for: Lkm/mq4/side/MapCard;->view:Landroid/view/TextureView;
    invoke-static {v0}, Lkm/mq4/side/MapCard;->access$700(Lkm/mq4/side/MapCard;)Landroid/view/TextureView;

    move-result-object v0

    if-nez v0, :cond_25

    iget-object v0, p0, Lkm/mq4/side/MapCard$11$1;->this$1:Lkm/mq4/side/MapCard$11;

    iget-object v0, v0, Lkm/mq4/side/MapCard$11;->this$0:Lkm/mq4/side/MapCard;

    # invokes: Lkm/mq4/side/MapCard;->next()V
    invoke-static {v0}, Lkm/mq4/side/MapCard;->access$1800(Lkm/mq4/side/MapCard;)V

    :cond_25
    return-void
.end method

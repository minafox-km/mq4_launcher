.class Lkm/mq4/side/MapCard$11;
.super Ljava/lang/Object;
.source "MapCard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkm/mq4/side/MapCard;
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
    .line 370
    iput-object p1, p0, Lkm/mq4/side/MapCard$11;->this$0:Lkm/mq4/side/MapCard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 372
    iget-object v0, p0, Lkm/mq4/side/MapCard$11;->this$0:Lkm/mq4/side/MapCard;

    # getter for: Lkm/mq4/side/MapCard;->flat:Z
    invoke-static {v0}, Lkm/mq4/side/MapCard;->access$1600(Lkm/mq4/side/MapCard;)Z

    move-result v0

    if-nez v0, :cond_20

    iget-object v0, p0, Lkm/mq4/side/MapCard$11;->this$0:Lkm/mq4/side/MapCard;

    # getter for: Lkm/mq4/side/MapCard;->active:Z
    invoke-static {v0}, Lkm/mq4/side/MapCard;->access$600(Lkm/mq4/side/MapCard;)Z

    move-result v0

    if-eqz v0, :cond_20

    iget-object v0, p0, Lkm/mq4/side/MapCard$11;->this$0:Lkm/mq4/side/MapCard;

    # getter for: Lkm/mq4/side/MapCard;->live:Z
    invoke-static {v0}, Lkm/mq4/side/MapCard;->access$1300(Lkm/mq4/side/MapCard;)Z

    move-result v0

    if-nez v0, :cond_20

    iget-object v0, p0, Lkm/mq4/side/MapCard$11;->this$0:Lkm/mq4/side/MapCard;

    # getter for: Lkm/mq4/side/MapCard;->view:Landroid/view/TextureView;
    invoke-static {v0}, Lkm/mq4/side/MapCard;->access$700(Lkm/mq4/side/MapCard;)Landroid/view/TextureView;

    move-result-object v0

    if-nez v0, :cond_21

    .line 378
    :cond_20
    :goto_20
    return-void

    .line 373
    :cond_21
    iget-object v0, p0, Lkm/mq4/side/MapCard$11;->this$0:Lkm/mq4/side/MapCard;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    # getter for: Lkm/mq4/side/MapCard;->WAY:[Ljava/lang/String;
    invoke-static {}, Lkm/mq4/side/MapCard;->access$1000()[Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lkm/mq4/side/MapCard$11;->this$0:Lkm/mq4/side/MapCard;

    # getter for: Lkm/mq4/side/MapCard;->way:I
    invoke-static {v3}, Lkm/mq4/side/MapCard;->access$1100(Lkm/mq4/side/MapCard;)I

    move-result v3

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ": no picture, "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lkm/mq4/side/MapCard$11;->this$0:Lkm/mq4/side/MapCard;

    # getter for: Lkm/mq4/side/MapCard;->frames:I
    invoke-static {v2}, Lkm/mq4/side/MapCard;->access$2600(Lkm/mq4/side/MapCard;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " frames"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    # invokes: Lkm/mq4/side/MapCard;->note(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lkm/mq4/side/MapCard;->access$500(Lkm/mq4/side/MapCard;Ljava/lang/String;)V

    .line 374
    iget-object v0, p0, Lkm/mq4/side/MapCard$11;->this$0:Lkm/mq4/side/MapCard;

    # invokes: Lkm/mq4/side/MapCard;->drop()V
    invoke-static {v0}, Lkm/mq4/side/MapCard;->access$1500(Lkm/mq4/side/MapCard;)V

    .line 375
    # getter for: Lkm/mq4/side/MapCard;->MAIN:Landroid/os/Handler;
    invoke-static {}, Lkm/mq4/side/MapCard;->access$200()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lkm/mq4/side/MapCard$11$1;

    invoke-direct {v1, p0}, Lkm/mq4/side/MapCard$11$1;-><init>(Lkm/mq4/side/MapCard$11;)V

    const-wide/16 v2, 0x190

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_20
.end method

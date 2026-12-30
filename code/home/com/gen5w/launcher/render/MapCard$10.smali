.class Lcom/gen5w/launcher/render/MapCard$10;
.super Ljava/lang/Object;
.source "MapCard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/MapCard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/render/MapCard;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/MapCard;)V
    .registers 2

    .prologue
    .line 421
    iput-object p1, p0, Lcom/gen5w/launcher/render/MapCard$10;->this$0:Lcom/gen5w/launcher/render/MapCard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 423
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$10;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # getter for: Lcom/gen5w/launcher/render/MapCard;->flat:Z
    invoke-static {v0}, Lcom/gen5w/launcher/render/MapCard;->access$1500(Lcom/gen5w/launcher/render/MapCard;)Z

    move-result v0

    if-nez v0, :cond_20

    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$10;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # getter for: Lcom/gen5w/launcher/render/MapCard;->active:Z
    invoke-static {v0}, Lcom/gen5w/launcher/render/MapCard;->access$500(Lcom/gen5w/launcher/render/MapCard;)Z

    move-result v0

    if-eqz v0, :cond_20

    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$10;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # getter for: Lcom/gen5w/launcher/render/MapCard;->live:Z
    invoke-static {v0}, Lcom/gen5w/launcher/render/MapCard;->access$1200(Lcom/gen5w/launcher/render/MapCard;)Z

    move-result v0

    if-nez v0, :cond_20

    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$10;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # getter for: Lcom/gen5w/launcher/render/MapCard;->view:Landroid/view/TextureView;
    invoke-static {v0}, Lcom/gen5w/launcher/render/MapCard;->access$600(Lcom/gen5w/launcher/render/MapCard;)Landroid/view/TextureView;

    move-result-object v0

    if-nez v0, :cond_21

    .line 429
    :cond_20
    :goto_20
    return-void

    .line 424
    :cond_21
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$10;->this$0:Lcom/gen5w/launcher/render/MapCard;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    # getter for: Lcom/gen5w/launcher/render/MapCard;->WAY:[Ljava/lang/String;
    invoke-static {}, Lcom/gen5w/launcher/render/MapCard;->access$900()[Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/gen5w/launcher/render/MapCard$10;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # getter for: Lcom/gen5w/launcher/render/MapCard;->way:I
    invoke-static {v3}, Lcom/gen5w/launcher/render/MapCard;->access$1000(Lcom/gen5w/launcher/render/MapCard;)I

    move-result v3

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ": no picture, "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/gen5w/launcher/render/MapCard$10;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # getter for: Lcom/gen5w/launcher/render/MapCard;->frames:I
    invoke-static {v2}, Lcom/gen5w/launcher/render/MapCard;->access$2500(Lcom/gen5w/launcher/render/MapCard;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " frames"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    # invokes: Lcom/gen5w/launcher/render/MapCard;->note(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/MapCard;->access$400(Lcom/gen5w/launcher/render/MapCard;Ljava/lang/String;)V

    .line 425
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$10;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # invokes: Lcom/gen5w/launcher/render/MapCard;->drop()V
    invoke-static {v0}, Lcom/gen5w/launcher/render/MapCard;->access$1400(Lcom/gen5w/launcher/render/MapCard;)V

    .line 426
    # getter for: Lcom/gen5w/launcher/render/MapCard;->MAIN:Landroid/os/Handler;
    invoke-static {}, Lcom/gen5w/launcher/render/MapCard;->access$200()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/gen5w/launcher/render/MapCard$10$1;

    invoke-direct {v1, p0}, Lcom/gen5w/launcher/render/MapCard$10$1;-><init>(Lcom/gen5w/launcher/render/MapCard$10;)V

    const-wide/16 v2, 0x190

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_20
.end method

.class Lcom/gen5w/launcher/render/MapCard$10$1;
.super Ljava/lang/Object;
.source "MapCard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/MapCard$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/gen5w/launcher/render/MapCard$10;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/MapCard$10;)V
    .registers 2

    .prologue
    .line 426
    iput-object p1, p0, Lcom/gen5w/launcher/render/MapCard$10$1;->this$1:Lcom/gen5w/launcher/render/MapCard$10;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 427
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$10$1;->this$1:Lcom/gen5w/launcher/render/MapCard$10;

    iget-object v0, v0, Lcom/gen5w/launcher/render/MapCard$10;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # getter for: Lcom/gen5w/launcher/render/MapCard;->flat:Z
    invoke-static {v0}, Lcom/gen5w/launcher/render/MapCard;->access$1500(Lcom/gen5w/launcher/render/MapCard;)Z

    move-result v0

    if-nez v0, :cond_25

    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$10$1;->this$1:Lcom/gen5w/launcher/render/MapCard$10;

    iget-object v0, v0, Lcom/gen5w/launcher/render/MapCard$10;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # getter for: Lcom/gen5w/launcher/render/MapCard;->active:Z
    invoke-static {v0}, Lcom/gen5w/launcher/render/MapCard;->access$500(Lcom/gen5w/launcher/render/MapCard;)Z

    move-result v0

    if-eqz v0, :cond_25

    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$10$1;->this$1:Lcom/gen5w/launcher/render/MapCard$10;

    iget-object v0, v0, Lcom/gen5w/launcher/render/MapCard$10;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # getter for: Lcom/gen5w/launcher/render/MapCard;->view:Landroid/view/TextureView;
    invoke-static {v0}, Lcom/gen5w/launcher/render/MapCard;->access$600(Lcom/gen5w/launcher/render/MapCard;)Landroid/view/TextureView;

    move-result-object v0

    if-nez v0, :cond_25

    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$10$1;->this$1:Lcom/gen5w/launcher/render/MapCard$10;

    iget-object v0, v0, Lcom/gen5w/launcher/render/MapCard$10;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # invokes: Lcom/gen5w/launcher/render/MapCard;->next()V
    invoke-static {v0}, Lcom/gen5w/launcher/render/MapCard;->access$1700(Lcom/gen5w/launcher/render/MapCard;)V

    :cond_25
    return-void
.end method

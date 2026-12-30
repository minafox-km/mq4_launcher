.class Lcom/gen5w/launcher/render/MapCard$12;
.super Ljava/lang/Object;
.source "MapCard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/MapCard;->onSizeChanged(IIII)V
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
    .line 480
    iput-object p1, p0, Lcom/gen5w/launcher/render/MapCard$12;->this$0:Lcom/gen5w/launcher/render/MapCard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 481
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$12;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # getter for: Lcom/gen5w/launcher/render/MapCard;->active:Z
    invoke-static {v0}, Lcom/gen5w/launcher/render/MapCard;->access$500(Lcom/gen5w/launcher/render/MapCard;)Z

    move-result v0

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$12;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # getter for: Lcom/gen5w/launcher/render/MapCard;->view:Landroid/view/TextureView;
    invoke-static {v0}, Lcom/gen5w/launcher/render/MapCard;->access$600(Lcom/gen5w/launcher/render/MapCard;)Landroid/view/TextureView;

    move-result-object v0

    if-nez v0, :cond_15

    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$12;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # invokes: Lcom/gen5w/launcher/render/MapCard;->surfaceView()V
    invoke-static {v0}, Lcom/gen5w/launcher/render/MapCard;->access$700(Lcom/gen5w/launcher/render/MapCard;)V

    :cond_15
    return-void
.end method

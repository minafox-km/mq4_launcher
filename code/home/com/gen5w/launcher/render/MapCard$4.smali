.class Lcom/gen5w/launcher/render/MapCard$4;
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
    .line 268
    iput-object p1, p0, Lcom/gen5w/launcher/render/MapCard$4;->this$0:Lcom/gen5w/launcher/render/MapCard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 270
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$4;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # getter for: Lcom/gen5w/launcher/render/MapCard;->flat:Z
    invoke-static {v0}, Lcom/gen5w/launcher/render/MapCard;->access$1500(Lcom/gen5w/launcher/render/MapCard;)Z

    move-result v0

    if-nez v0, :cond_20

    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$4;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # getter for: Lcom/gen5w/launcher/render/MapCard;->active:Z
    invoke-static {v0}, Lcom/gen5w/launcher/render/MapCard;->access$500(Lcom/gen5w/launcher/render/MapCard;)Z

    move-result v0

    if-eqz v0, :cond_20

    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$4;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # getter for: Lcom/gen5w/launcher/render/MapCard;->view:Landroid/view/TextureView;
    invoke-static {v0}, Lcom/gen5w/launcher/render/MapCard;->access$600(Lcom/gen5w/launcher/render/MapCard;)Landroid/view/TextureView;

    move-result-object v0

    if-nez v0, :cond_20

    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$4;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # getter for: Lcom/gen5w/launcher/render/MapCard;->navi:Landroid/os/IBinder;
    invoke-static {v0}, Lcom/gen5w/launcher/render/MapCard;->access$300(Lcom/gen5w/launcher/render/MapCard;)Landroid/os/IBinder;

    move-result-object v0

    if-nez v0, :cond_21

    .line 274
    :cond_20
    :goto_20
    return-void

    .line 271
    :cond_21
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$4;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # getter for: Lcom/gen5w/launcher/render/MapCard;->WAY:[Ljava/lang/String;
    invoke-static {}, Lcom/gen5w/launcher/render/MapCard;->access$900()[Ljava/lang/String;

    move-result-object v1

    array-length v1, v1

    # setter for: Lcom/gen5w/launcher/render/MapCard;->left:I
    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/MapCard;->access$1802(Lcom/gen5w/launcher/render/MapCard;I)I

    .line 272
    :goto_2b
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$4;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # getter for: Lcom/gen5w/launcher/render/MapCard;->left:I
    invoke-static {v0}, Lcom/gen5w/launcher/render/MapCard;->access$1800(Lcom/gen5w/launcher/render/MapCard;)I

    move-result v0

    if-lez v0, :cond_51

    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$4;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # invokes: Lcom/gen5w/launcher/render/MapCard;->prefs()Landroid/content/SharedPreferences;
    invoke-static {v0}, Lcom/gen5w/launcher/render/MapCard;->access$1100(Lcom/gen5w/launcher/render/MapCard;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "map_bad"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    iget-object v2, p0, Lcom/gen5w/launcher/render/MapCard$4;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # getter for: Lcom/gen5w/launcher/render/MapCard;->way:I
    invoke-static {v2}, Lcom/gen5w/launcher/render/MapCard;->access$1000(Lcom/gen5w/launcher/render/MapCard;)I

    move-result v2

    shl-int/2addr v1, v2

    and-int/2addr v0, v1

    if-eqz v0, :cond_51

    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$4;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # invokes: Lcom/gen5w/launcher/render/MapCard;->step()V
    invoke-static {v0}, Lcom/gen5w/launcher/render/MapCard;->access$1900(Lcom/gen5w/launcher/render/MapCard;)V

    goto :goto_2b

    .line 273
    :cond_51
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$4;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # getter for: Lcom/gen5w/launcher/render/MapCard;->left:I
    invoke-static {v0}, Lcom/gen5w/launcher/render/MapCard;->access$1800(Lcom/gen5w/launcher/render/MapCard;)I

    move-result v0

    if-lez v0, :cond_20

    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$4;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # invokes: Lcom/gen5w/launcher/render/MapCard;->surfaceView()V
    invoke-static {v0}, Lcom/gen5w/launcher/render/MapCard;->access$700(Lcom/gen5w/launcher/render/MapCard;)V

    goto :goto_20
.end method

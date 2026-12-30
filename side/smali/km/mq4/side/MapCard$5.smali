.class Lkm/mq4/side/MapCard$5;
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
    .line 217
    iput-object p1, p0, Lkm/mq4/side/MapCard$5;->this$0:Lkm/mq4/side/MapCard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 219
    iget-object v0, p0, Lkm/mq4/side/MapCard$5;->this$0:Lkm/mq4/side/MapCard;

    # getter for: Lkm/mq4/side/MapCard;->flat:Z
    invoke-static {v0}, Lkm/mq4/side/MapCard;->access$1600(Lkm/mq4/side/MapCard;)Z

    move-result v0

    if-nez v0, :cond_20

    iget-object v0, p0, Lkm/mq4/side/MapCard$5;->this$0:Lkm/mq4/side/MapCard;

    # getter for: Lkm/mq4/side/MapCard;->active:Z
    invoke-static {v0}, Lkm/mq4/side/MapCard;->access$600(Lkm/mq4/side/MapCard;)Z

    move-result v0

    if-eqz v0, :cond_20

    iget-object v0, p0, Lkm/mq4/side/MapCard$5;->this$0:Lkm/mq4/side/MapCard;

    # getter for: Lkm/mq4/side/MapCard;->view:Landroid/view/TextureView;
    invoke-static {v0}, Lkm/mq4/side/MapCard;->access$700(Lkm/mq4/side/MapCard;)Landroid/view/TextureView;

    move-result-object v0

    if-nez v0, :cond_20

    iget-object v0, p0, Lkm/mq4/side/MapCard$5;->this$0:Lkm/mq4/side/MapCard;

    # getter for: Lkm/mq4/side/MapCard;->navi:Landroid/os/IBinder;
    invoke-static {v0}, Lkm/mq4/side/MapCard;->access$400(Lkm/mq4/side/MapCard;)Landroid/os/IBinder;

    move-result-object v0

    if-nez v0, :cond_21

    .line 223
    :cond_20
    :goto_20
    return-void

    .line 220
    :cond_21
    iget-object v0, p0, Lkm/mq4/side/MapCard$5;->this$0:Lkm/mq4/side/MapCard;

    # getter for: Lkm/mq4/side/MapCard;->WAY:[Ljava/lang/String;
    invoke-static {}, Lkm/mq4/side/MapCard;->access$1000()[Ljava/lang/String;

    move-result-object v1

    array-length v1, v1

    # setter for: Lkm/mq4/side/MapCard;->left:I
    invoke-static {v0, v1}, Lkm/mq4/side/MapCard;->access$1902(Lkm/mq4/side/MapCard;I)I

    .line 221
    :goto_2b
    iget-object v0, p0, Lkm/mq4/side/MapCard$5;->this$0:Lkm/mq4/side/MapCard;

    # getter for: Lkm/mq4/side/MapCard;->left:I
    invoke-static {v0}, Lkm/mq4/side/MapCard;->access$1900(Lkm/mq4/side/MapCard;)I

    move-result v0

    if-lez v0, :cond_51

    iget-object v0, p0, Lkm/mq4/side/MapCard$5;->this$0:Lkm/mq4/side/MapCard;

    # invokes: Lkm/mq4/side/MapCard;->prefs()Landroid/content/SharedPreferences;
    invoke-static {v0}, Lkm/mq4/side/MapCard;->access$1200(Lkm/mq4/side/MapCard;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "map_bad"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    iget-object v2, p0, Lkm/mq4/side/MapCard$5;->this$0:Lkm/mq4/side/MapCard;

    # getter for: Lkm/mq4/side/MapCard;->way:I
    invoke-static {v2}, Lkm/mq4/side/MapCard;->access$1100(Lkm/mq4/side/MapCard;)I

    move-result v2

    shl-int/2addr v1, v2

    and-int/2addr v0, v1

    if-eqz v0, :cond_51

    iget-object v0, p0, Lkm/mq4/side/MapCard$5;->this$0:Lkm/mq4/side/MapCard;

    # invokes: Lkm/mq4/side/MapCard;->step()V
    invoke-static {v0}, Lkm/mq4/side/MapCard;->access$2000(Lkm/mq4/side/MapCard;)V

    goto :goto_2b

    .line 222
    :cond_51
    iget-object v0, p0, Lkm/mq4/side/MapCard$5;->this$0:Lkm/mq4/side/MapCard;

    # getter for: Lkm/mq4/side/MapCard;->left:I
    invoke-static {v0}, Lkm/mq4/side/MapCard;->access$1900(Lkm/mq4/side/MapCard;)I

    move-result v0

    if-lez v0, :cond_20

    iget-object v0, p0, Lkm/mq4/side/MapCard$5;->this$0:Lkm/mq4/side/MapCard;

    # invokes: Lkm/mq4/side/MapCard;->surfaceView()V
    invoke-static {v0}, Lkm/mq4/side/MapCard;->access$800(Lkm/mq4/side/MapCard;)V

    goto :goto_20
.end method

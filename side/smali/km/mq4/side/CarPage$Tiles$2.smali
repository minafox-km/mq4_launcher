.class Lkm/mq4/side/CarPage$Tiles$2;
.super Ljava/lang/Object;
.source "CarPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkm/mq4/side/CarPage$Tiles;->tap(Lkm/mq4/side/CarPage$Tile;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lkm/mq4/side/CarPage$Tiles;

.field final synthetic val$was:I

.field final synthetic val$x:Lkm/mq4/side/CarPage$Tile;


# direct methods
.method constructor <init>(Lkm/mq4/side/CarPage$Tiles;Lkm/mq4/side/CarPage$Tile;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 288
    iput-object p1, p0, Lkm/mq4/side/CarPage$Tiles$2;->this$1:Lkm/mq4/side/CarPage$Tiles;

    iput-object p2, p0, Lkm/mq4/side/CarPage$Tiles$2;->val$x:Lkm/mq4/side/CarPage$Tile;

    iput p3, p0, Lkm/mq4/side/CarPage$Tiles$2;->val$was:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 290
    iget-object v0, p0, Lkm/mq4/side/CarPage$Tiles$2;->val$x:Lkm/mq4/side/CarPage$Tile;

    iget-object v0, v0, Lkm/mq4/side/CarPage$Tile;->cmd:Ljava/lang/String;

    const-string v1, ""

    invoke-static {v0, v1}, Lkm/mq4/side/HomeCar;->command(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 291
    const-wide/16 v2, 0x1f4

    invoke-static {v2, v3}, Lkm/mq4/side/CarFeed;->kick(J)V

    .line 292
    if-nez v0, :cond_12

    .line 301
    :goto_11
    return-void

    .line 293
    :cond_12
    iget-object v1, p0, Lkm/mq4/side/CarPage$Tiles$2;->this$1:Lkm/mq4/side/CarPage$Tiles;

    new-instance v2, Lkm/mq4/side/CarPage$Tiles$2$1;

    invoke-direct {v2, p0, v0}, Lkm/mq4/side/CarPage$Tiles$2$1;-><init>(Lkm/mq4/side/CarPage$Tiles$2;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lkm/mq4/side/CarPage$Tiles;->post(Ljava/lang/Runnable;)Z

    goto :goto_11
.end method

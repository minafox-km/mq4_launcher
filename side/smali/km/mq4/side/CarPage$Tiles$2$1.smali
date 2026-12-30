.class Lkm/mq4/side/CarPage$Tiles$2$1;
.super Ljava/lang/Object;
.source "CarPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkm/mq4/side/CarPage$Tiles$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lkm/mq4/side/CarPage$Tiles$2;

.field final synthetic val$why:Ljava/lang/String;


# direct methods
.method constructor <init>(Lkm/mq4/side/CarPage$Tiles$2;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 293
    iput-object p1, p0, Lkm/mq4/side/CarPage$Tiles$2$1;->this$2:Lkm/mq4/side/CarPage$Tiles$2;

    iput-object p2, p0, Lkm/mq4/side/CarPage$Tiles$2$1;->val$why:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 295
    iget-object v0, p0, Lkm/mq4/side/CarPage$Tiles$2$1;->this$2:Lkm/mq4/side/CarPage$Tiles$2;

    iget-object v1, v0, Lkm/mq4/side/CarPage$Tiles$2;->val$x:Lkm/mq4/side/CarPage$Tile;

    iget-object v0, p0, Lkm/mq4/side/CarPage$Tiles$2$1;->this$2:Lkm/mq4/side/CarPage$Tiles$2;

    iget-object v0, v0, Lkm/mq4/side/CarPage$Tiles$2;->val$x:Lkm/mq4/side/CarPage$Tile;

    iget v0, v0, Lkm/mq4/side/CarPage$Tile;->kind:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_39

    const/4 v0, 0x0

    :goto_e
    iput v0, v1, Lkm/mq4/side/CarPage$Tile;->level:I

    .line 296
    iget-object v0, p0, Lkm/mq4/side/CarPage$Tiles$2$1;->this$2:Lkm/mq4/side/CarPage$Tiles$2;

    iget-object v0, v0, Lkm/mq4/side/CarPage$Tiles$2;->val$x:Lkm/mq4/side/CarPage$Tile;

    const-wide/16 v2, 0x0

    iput-wide v2, v0, Lkm/mq4/side/CarPage$Tile;->keepUntil:J

    .line 297
    iget-object v0, p0, Lkm/mq4/side/CarPage$Tiles$2$1;->this$2:Lkm/mq4/side/CarPage$Tiles$2;

    iget-object v0, v0, Lkm/mq4/side/CarPage$Tiles$2;->this$1:Lkm/mq4/side/CarPage$Tiles;

    iget-object v1, v0, Lkm/mq4/side/CarPage$Tiles;->this$0:Lkm/mq4/side/CarPage;

    iget-object v0, p0, Lkm/mq4/side/CarPage$Tiles$2$1;->this$2:Lkm/mq4/side/CarPage$Tiles$2;

    iget-object v0, v0, Lkm/mq4/side/CarPage$Tiles$2;->val$x:Lkm/mq4/side/CarPage$Tile;

    iget-object v0, v0, Lkm/mq4/side/CarPage$Tile;->cmd:Ljava/lang/String;

    const-string v2, "trunk"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3e

    const-string v0, "\ud2b8\ub801\ud06c\ub294 P\ub2e8\uc5d0\uc11c\ub9cc \uc6c0\uc9c1\uc5ec\uc694"

    :goto_2e
    # invokes: Lkm/mq4/side/CarPage;->say(Ljava/lang/String;)V
    invoke-static {v1, v0}, Lkm/mq4/side/CarPage;->access$800(Lkm/mq4/side/CarPage;Ljava/lang/String;)V

    .line 298
    iget-object v0, p0, Lkm/mq4/side/CarPage$Tiles$2$1;->this$2:Lkm/mq4/side/CarPage$Tiles$2;

    iget-object v0, v0, Lkm/mq4/side/CarPage$Tiles$2;->this$1:Lkm/mq4/side/CarPage$Tiles;

    invoke-virtual {v0}, Lkm/mq4/side/CarPage$Tiles;->invalidate()V

    .line 299
    return-void

    .line 295
    :cond_39
    iget-object v0, p0, Lkm/mq4/side/CarPage$Tiles$2$1;->this$2:Lkm/mq4/side/CarPage$Tiles$2;

    iget v0, v0, Lkm/mq4/side/CarPage$Tiles$2;->val$was:I

    goto :goto_e

    .line 297
    :cond_3e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lkm/mq4/side/CarPage$Tiles$2$1;->this$2:Lkm/mq4/side/CarPage$Tiles$2;

    iget-object v2, v2, Lkm/mq4/side/CarPage$Tiles$2;->val$x:Lkm/mq4/side/CarPage$Tile;

    iget-object v2, v2, Lkm/mq4/side/CarPage$Tile;->title:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ": "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lkm/mq4/side/CarPage$Tiles$2$1;->val$why:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2e
.end method

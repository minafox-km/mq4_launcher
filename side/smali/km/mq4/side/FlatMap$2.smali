.class Lkm/mq4/side/FlatMap$2;
.super Ljava/lang/Object;
.source "FlatMap.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkm/mq4/side/FlatMap;->run(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkm/mq4/side/FlatMap;


# direct methods
.method constructor <init>(Lkm/mq4/side/FlatMap;)V
    .registers 2

    .prologue
    .line 184
    iput-object p1, p0, Lkm/mq4/side/FlatMap$2;->this$0:Lkm/mq4/side/FlatMap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 186
    iget-object v0, p0, Lkm/mq4/side/FlatMap$2;->this$0:Lkm/mq4/side/FlatMap;

    # getter for: Lkm/mq4/side/FlatMap;->running:Z
    invoke-static {v0}, Lkm/mq4/side/FlatMap;->access$000(Lkm/mq4/side/FlatMap;)Z

    move-result v0

    if-nez v0, :cond_10

    iget-object v0, p0, Lkm/mq4/side/FlatMap$2;->this$0:Lkm/mq4/side/FlatMap;

    # getter for: Lkm/mq4/side/FlatMap;->pack:Lkm/mq4/side/MapPack;
    invoke-static {v0}, Lkm/mq4/side/FlatMap;->access$100(Lkm/mq4/side/FlatMap;)Lkm/mq4/side/MapPack;

    move-result-object v0

    if-nez v0, :cond_11

    .line 189
    :cond_10
    :goto_10
    return-void

    .line 187
    :cond_11
    iget-object v0, p0, Lkm/mq4/side/FlatMap$2;->this$0:Lkm/mq4/side/FlatMap;

    # getter for: Lkm/mq4/side/FlatMap;->pack:Lkm/mq4/side/MapPack;
    invoke-static {v0}, Lkm/mq4/side/FlatMap;->access$100(Lkm/mq4/side/FlatMap;)Lkm/mq4/side/MapPack;

    move-result-object v0

    invoke-virtual {v0}, Lkm/mq4/side/MapPack;->close()V

    .line 188
    iget-object v0, p0, Lkm/mq4/side/FlatMap$2;->this$0:Lkm/mq4/side/FlatMap;

    const/4 v1, 0x0

    # setter for: Lkm/mq4/side/FlatMap;->pack:Lkm/mq4/side/MapPack;
    invoke-static {v0, v1}, Lkm/mq4/side/FlatMap;->access$102(Lkm/mq4/side/FlatMap;Lkm/mq4/side/MapPack;)Lkm/mq4/side/MapPack;

    goto :goto_10
.end method

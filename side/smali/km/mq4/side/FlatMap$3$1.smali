.class Lkm/mq4/side/FlatMap$3$1;
.super Ljava/lang/Object;
.source "FlatMap.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkm/mq4/side/FlatMap$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lkm/mq4/side/FlatMap$3;


# direct methods
.method constructor <init>(Lkm/mq4/side/FlatMap$3;)V
    .registers 2

    .prologue
    .line 199
    iput-object p1, p0, Lkm/mq4/side/FlatMap$3$1;->this$1:Lkm/mq4/side/FlatMap$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 201
    iget-object v0, p0, Lkm/mq4/side/FlatMap$3$1;->this$1:Lkm/mq4/side/FlatMap$3;

    iget-object v0, v0, Lkm/mq4/side/FlatMap$3;->this$0:Lkm/mq4/side/FlatMap;

    # getter for: Lkm/mq4/side/FlatMap;->running:Z
    invoke-static {v0}, Lkm/mq4/side/FlatMap;->access$000(Lkm/mq4/side/FlatMap;)Z

    move-result v0

    if-nez v0, :cond_b

    .line 220
    :goto_a
    return-void

    .line 202
    :cond_b
    iget-object v0, p0, Lkm/mq4/side/FlatMap$3$1;->this$1:Lkm/mq4/side/FlatMap$3;

    iget-object v0, v0, Lkm/mq4/side/FlatMap$3;->this$0:Lkm/mq4/side/FlatMap;

    # getter for: Lkm/mq4/side/FlatMap;->pack:Lkm/mq4/side/MapPack;
    invoke-static {v0}, Lkm/mq4/side/FlatMap;->access$100(Lkm/mq4/side/FlatMap;)Lkm/mq4/side/MapPack;

    move-result-object v0

    if-nez v0, :cond_26

    .line 203
    invoke-static {}, Lkm/mq4/side/MapPack;->found()Ljava/io/File;

    move-result-object v1

    .line 204
    if-nez v1, :cond_37

    .line 205
    iget-object v0, p0, Lkm/mq4/side/FlatMap$3$1;->this$1:Lkm/mq4/side/FlatMap$3;

    iget-object v0, v0, Lkm/mq4/side/FlatMap$3;->this$0:Lkm/mq4/side/FlatMap;

    # invokes: Lkm/mq4/side/FlatMap;->copying()[Ljava/lang/String;
    invoke-static {}, Lkm/mq4/side/FlatMap;->access$200()[Ljava/lang/String;

    move-result-object v1

    # invokes: Lkm/mq4/side/FlatMap;->say([Ljava/lang/String;)V
    invoke-static {v0, v1}, Lkm/mq4/side/FlatMap;->access$300(Lkm/mq4/side/FlatMap;[Ljava/lang/String;)V

    .line 213
    :cond_26
    :goto_26
    iget-object v0, p0, Lkm/mq4/side/FlatMap$3$1;->this$1:Lkm/mq4/side/FlatMap$3;

    iget-object v0, v0, Lkm/mq4/side/FlatMap$3;->this$0:Lkm/mq4/side/FlatMap;

    # getter for: Lkm/mq4/side/FlatMap;->screen:Landroid/os/Handler;
    invoke-static {v0}, Lkm/mq4/side/FlatMap;->access$600(Lkm/mq4/side/FlatMap;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lkm/mq4/side/FlatMap$3$1$1;

    invoke-direct {v1, p0}, Lkm/mq4/side/FlatMap$3$1$1;-><init>(Lkm/mq4/side/FlatMap$3$1;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_a

    .line 207
    :cond_37
    :try_start_37
    iget-object v0, p0, Lkm/mq4/side/FlatMap$3$1;->this$1:Lkm/mq4/side/FlatMap$3;

    iget-object v0, v0, Lkm/mq4/side/FlatMap$3;->this$0:Lkm/mq4/side/FlatMap;

    new-instance v2, Lkm/mq4/side/MapPack;

    invoke-direct {v2, v1}, Lkm/mq4/side/MapPack;-><init>(Ljava/io/File;)V

    # setter for: Lkm/mq4/side/FlatMap;->pack:Lkm/mq4/side/MapPack;
    invoke-static {v0, v2}, Lkm/mq4/side/FlatMap;->access$102(Lkm/mq4/side/FlatMap;Lkm/mq4/side/MapPack;)Lkm/mq4/side/MapPack;
    :try_end_43
    .catch Ljava/lang/Throwable; {:try_start_37 .. :try_end_43} :catch_44

    goto :goto_26

    .line 208
    :catch_44
    move-exception v0

    .line 209
    const-string v2, "KmFlat"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ": "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 210
    iget-object v0, p0, Lkm/mq4/side/FlatMap$3$1;->this$1:Lkm/mq4/side/FlatMap$3;

    iget-object v0, v0, Lkm/mq4/side/FlatMap$3;->this$0:Lkm/mq4/side/FlatMap;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "2D \uc9c0\ub3c4 \ud30c\uc77c\uc744 \uc77d\uc9c0 \ubabb\ud588\uc5b4\uc694"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "USB\ub85c \ub2e4\uc2dc \uc124\uce58\ud574 \uc8fc\uc138\uc694"

    aput-object v3, v1, v2

    # invokes: Lkm/mq4/side/FlatMap;->say([Ljava/lang/String;)V
    invoke-static {v0, v1}, Lkm/mq4/side/FlatMap;->access$300(Lkm/mq4/side/FlatMap;[Ljava/lang/String;)V

    goto :goto_26
.end method

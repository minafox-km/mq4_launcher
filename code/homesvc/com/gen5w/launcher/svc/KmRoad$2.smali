.class Lcom/gen5w/launcher/svc/KmRoad$2;
.super Ljava/lang/Thread;
.source "KmRoad.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/svc/KmRoad;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 69
    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 74
    :try_start_0
    new-instance v1, Landroid/net/LocalServerSocket;

    const-string v0, "gen5w_launcher_live"

    invoke-direct {v1, v0}, Landroid/net/LocalServerSocket;-><init>(Ljava/lang/String;)V
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_7} :catch_3c

    .line 81
    :goto_7
    :try_start_7
    invoke-virtual {v1}, Landroid/net/LocalServerSocket;->accept()Landroid/net/LocalSocket;

    move-result-object v2

    .line 82
    # getter for: Lcom/gen5w/launcher/svc/KmRoad;->CLIENTS:Ljava/util/List;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmRoad;->access$100()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v3, 0x6

    if-lt v0, v3, :cond_24

    .line 83
    # getter for: Lcom/gen5w/launcher/svc/KmRoad;->CLIENTS:Ljava/util/List;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmRoad;->access$100()Ljava/util/List;

    move-result-object v0

    const/4 v3, 0x0

    invoke-interface {v0, v3}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gen5w/launcher/svc/KmOut;

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/KmOut;->end()V

    .line 85
    :cond_24
    new-instance v0, Lcom/gen5w/launcher/svc/KmOut;

    const-string v3, "km-road-out"

    invoke-direct {v0, v2, v3}, Lcom/gen5w/launcher/svc/KmOut;-><init>(Landroid/net/LocalSocket;Ljava/lang/String;)V

    .line 86
    # invokes: Lcom/gen5w/launcher/svc/KmRoad;->greet(Lcom/gen5w/launcher/svc/KmOut;)V
    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmRoad;->access$200(Lcom/gen5w/launcher/svc/KmOut;)V

    .line 87
    # invokes: Lcom/gen5w/launcher/svc/KmRoad;->hear(Landroid/net/LocalSocket;Lcom/gen5w/launcher/svc/KmOut;)V
    invoke-static {v2, v0}, Lcom/gen5w/launcher/svc/KmRoad;->access$300(Landroid/net/LocalSocket;Lcom/gen5w/launcher/svc/KmOut;)V

    .line 88
    # invokes: Lcom/gen5w/launcher/svc/KmRoad;->watch()V
    invoke-static {}, Lcom/gen5w/launcher/svc/KmRoad;->access$400()V
    :try_end_34
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_34} :catch_35

    goto :goto_7

    .line 89
    :catch_35
    move-exception v0

    .line 90
    const-wide/16 v2, 0x1f4

    invoke-static {v2, v3}, Landroid/os/SystemClock;->sleep(J)V

    goto :goto_7

    .line 75
    :catch_3c
    move-exception v0

    .line 76
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[road] socket: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 77
    return-void
.end method

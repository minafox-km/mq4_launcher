.class Lcom/gen5w/launcher/svc/KmScene$1;
.super Ljava/lang/Thread;
.source "KmScene.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/svc/KmScene;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 31
    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 36
    :try_start_0
    new-instance v1, Landroid/net/LocalServerSocket;

    const-string v0, "gen5w_launcher_scene"

    invoke-direct {v1, v0}, Landroid/net/LocalServerSocket;-><init>(Ljava/lang/String;)V
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_7} :catch_31

    .line 43
    :goto_7
    :try_start_7
    invoke-virtual {v1}, Landroid/net/LocalServerSocket;->accept()Landroid/net/LocalSocket;

    move-result-object v2

    .line 44
    const/16 v0, 0x3e8

    invoke-virtual {v2, v0}, Landroid/net/LocalSocket;->setSoTimeout(I)V

    .line 45
    :goto_10
    # getter for: Lcom/gen5w/launcher/svc/KmScene;->CLIENTS:Ljava/util/List;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmScene;->access$000()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v3, 0x4

    if-lt v0, v3, :cond_4b

    .line 46
    # getter for: Lcom/gen5w/launcher/svc/KmScene;->CLIENTS:Ljava/util/List;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmScene;->access$000()Ljava/util/List;

    move-result-object v0

    const/4 v3, 0x0

    invoke-interface {v0, v3}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/LocalSocket;

    invoke-static {v0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->closeSocketQuietly(Landroid/net/LocalSocket;)V
    :try_end_29
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_29} :catch_2a

    goto :goto_10

    .line 50
    :catch_2a
    move-exception v0

    .line 51
    const-wide/16 v2, 0x1f4

    invoke-static {v2, v3}, Landroid/os/SystemClock;->sleep(J)V

    goto :goto_7

    .line 37
    :catch_31
    move-exception v0

    .line 38
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[scene] socket: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 39
    return-void

    .line 48
    :cond_4b
    :try_start_4b
    # getter for: Lcom/gen5w/launcher/svc/KmScene;->CLIENTS:Ljava/util/List;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmScene;->access$000()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 49
    invoke-static {}, Lcom/gen5w/launcher/svc/KmScene;->top()Ljava/lang/String;

    move-result-object v0

    # invokes: Lcom/gen5w/launcher/svc/KmScene;->send(Landroid/net/LocalSocket;Ljava/lang/String;)V
    invoke-static {v2, v0}, Lcom/gen5w/launcher/svc/KmScene;->access$100(Landroid/net/LocalSocket;Ljava/lang/String;)V
    :try_end_59
    .catch Ljava/lang/Throwable; {:try_start_4b .. :try_end_59} :catch_2a

    goto :goto_7
.end method

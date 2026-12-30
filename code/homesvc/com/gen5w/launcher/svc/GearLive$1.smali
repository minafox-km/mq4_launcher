.class Lcom/gen5w/launcher/svc/GearLive$1;
.super Ljava/lang/Thread;
.source "GearLive.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/svc/GearLive;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 41
    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 45
    :try_start_0
    new-instance v1, Landroid/net/LocalServerSocket;

    const-string v0, "gen5w_launcher_gear"

    invoke-direct {v1, v0}, Landroid/net/LocalServerSocket;-><init>(Ljava/lang/String;)V
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_7} :catch_36

    .line 52
    :goto_7
    :try_start_7
    invoke-virtual {v1}, Landroid/net/LocalServerSocket;->accept()Landroid/net/LocalSocket;

    move-result-object v2

    .line 53
    # getter for: Lcom/gen5w/launcher/svc/GearLive;->CLIENTS:Ljava/util/List;
    invoke-static {}, Lcom/gen5w/launcher/svc/GearLive;->access$000()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v3, 0x4

    if-lt v0, v3, :cond_24

    # getter for: Lcom/gen5w/launcher/svc/GearLive;->CLIENTS:Ljava/util/List;
    invoke-static {}, Lcom/gen5w/launcher/svc/GearLive;->access$000()Ljava/util/List;

    move-result-object v0

    const/4 v3, 0x0

    invoke-interface {v0, v3}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/LocalSocket;

    invoke-static {v0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->closeSocketQuietly(Landroid/net/LocalSocket;)V

    .line 54
    :cond_24
    # getter for: Lcom/gen5w/launcher/svc/GearLive;->CLIENTS:Ljava/util/List;
    invoke-static {}, Lcom/gen5w/launcher/svc/GearLive;->access$000()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 55
    # invokes: Lcom/gen5w/launcher/svc/GearLive;->watch()V
    invoke-static {}, Lcom/gen5w/launcher/svc/GearLive;->access$100()V
    :try_end_2e
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_2e} :catch_2f

    goto :goto_7

    .line 56
    :catch_2f
    move-exception v0

    .line 57
    const-wide/16 v2, 0x1f4

    invoke-static {v2, v3}, Landroid/os/SystemClock;->sleep(J)V

    goto :goto_7

    .line 46
    :catch_36
    move-exception v0

    .line 47
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[gear] socket: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 48
    return-void
.end method

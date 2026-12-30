.class Lcom/gen5w/launcher/svc/KmPhone$1;
.super Ljava/lang/Thread;
.source "KmPhone.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/svc/KmPhone;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 45
    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .prologue
    .line 50
    :try_start_0
    new-instance v1, Landroid/net/LocalServerSocket;

    const-string v0, "gen5w_launcher_call"

    invoke-direct {v1, v0}, Landroid/net/LocalServerSocket;-><init>(Ljava/lang/String;)V
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_7} :catch_2c

    .line 57
    :goto_7
    :try_start_7
    invoke-virtual {v1}, Landroid/net/LocalServerSocket;->accept()Landroid/net/LocalSocket;

    move-result-object v2

    .line 58
    :goto_b
    # getter for: Lcom/gen5w/launcher/svc/KmPhone;->CLIENTS:Ljava/util/List;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmPhone;->access$000()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v3, 0x3

    if-lt v0, v3, :cond_46

    .line 59
    # getter for: Lcom/gen5w/launcher/svc/KmPhone;->CLIENTS:Ljava/util/List;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmPhone;->access$000()Ljava/util/List;

    move-result-object v0

    const/4 v3, 0x0

    invoke-interface {v0, v3}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gen5w/launcher/svc/KmOut;

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/KmOut;->end()V
    :try_end_24
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_24} :catch_25

    goto :goto_b

    .line 71
    :catch_25
    move-exception v0

    .line 72
    const-wide/16 v2, 0x1f4

    invoke-static {v2, v3}, Landroid/os/SystemClock;->sleep(J)V

    goto :goto_7

    .line 51
    :catch_2c
    move-exception v0

    .line 52
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[phone] socket: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 53
    return-void

    .line 61
    :cond_46
    :try_start_46
    new-instance v0, Lcom/gen5w/launcher/svc/KmOut;

    const-string v3, "km-phone-out"

    invoke-direct {v0, v2, v3}, Lcom/gen5w/launcher/svc/KmOut;-><init>(Landroid/net/LocalSocket;Ljava/lang/String;)V

    .line 62
    # getter for: Lcom/gen5w/launcher/svc/KmPhone;->CLIENTS:Ljava/util/List;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmPhone;->access$000()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 63
    new-instance v3, Lcom/gen5w/launcher/svc/KmPhone$1$1;

    const-string v4, "km-phone-client"

    invoke-direct {v3, p0, v4, v2, v0}, Lcom/gen5w/launcher/svc/KmPhone$1$1;-><init>(Lcom/gen5w/launcher/svc/KmPhone$1;Ljava/lang/String;Landroid/net/LocalSocket;Lcom/gen5w/launcher/svc/KmOut;)V

    .line 69
    const/4 v0, 0x1

    invoke-virtual {v3, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 70
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V
    :try_end_62
    .catch Ljava/lang/Throwable; {:try_start_46 .. :try_end_62} :catch_25

    goto :goto_7
.end method

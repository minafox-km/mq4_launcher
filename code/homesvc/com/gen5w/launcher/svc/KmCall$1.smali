.class Lcom/gen5w/launcher/svc/KmCall$1;
.super Ljava/lang/Thread;
.source "KmCall.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/svc/KmCall;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 36
    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 41
    :goto_0
    :try_start_0
    invoke-static {}, Lcom/gen5w/launcher/svc/KmCall;->look()J

    move-result-wide v0

    .line 42
    # getter for: Lcom/gen5w/launcher/svc/KmCall;->LOCK:Ljava/lang/Object;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmCall;->access$000()Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2
    :try_end_9
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_9} :catch_1f
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_9} :catch_21

    .line 43
    :try_start_9
    # getter for: Lcom/gen5w/launcher/svc/KmCall;->news:Z
    invoke-static {}, Lcom/gen5w/launcher/svc/KmCall;->access$100()Z

    move-result v3

    if-nez v3, :cond_16

    .line 44
    # getter for: Lcom/gen5w/launcher/svc/KmCall;->LOCK:Ljava/lang/Object;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmCall;->access$000()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3, v0, v1}, Ljava/lang/Object;->wait(J)V

    .line 46
    :cond_16
    const/4 v0, 0x0

    # setter for: Lcom/gen5w/launcher/svc/KmCall;->news:Z
    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmCall;->access$102(Z)Z

    .line 47
    monitor-exit v2

    goto :goto_0

    :catchall_1c
    move-exception v0

    monitor-exit v2
    :try_end_1e
    .catchall {:try_start_9 .. :try_end_1e} :catchall_1c

    :try_start_1e
    throw v0
    :try_end_1f
    .catch Ljava/lang/InterruptedException; {:try_start_1e .. :try_end_1f} :catch_1f
    .catch Ljava/lang/Throwable; {:try_start_1e .. :try_end_1f} :catch_21

    .line 48
    :catch_1f
    move-exception v0

    .line 49
    return-void

    .line 50
    :catch_21
    move-exception v0

    .line 51
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[call] "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 52
    const/4 v0, 0x0

    # setter for: Lcom/gen5w/launcher/svc/KmCall;->am:Ljava/lang/Object;
    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmCall;->access$202(Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    const-wide/16 v0, 0x1388

    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    goto :goto_0
.end method

.class final Lcom/gen5w/launcher/svc/KmOut;
.super Ljava/lang/Object;
.source "KmOut.java"


# static fields
.field static final MOST:I = 0xfa00


# instance fields
.field private ended:Z

.field private final line:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque",
            "<[B>;"
        }
    .end annotation
.end field

.field private final socket:Landroid/net/LocalSocket;

.field private waiting:I

.field private final writer:Ljava/lang/Thread;


# direct methods
.method constructor <init>(Landroid/net/LocalSocket;Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/svc/KmOut;->line:Ljava/util/ArrayDeque;

    .line 22
    iput-object p1, p0, Lcom/gen5w/launcher/svc/KmOut;->socket:Landroid/net/LocalSocket;

    .line 23
    new-instance v0, Lcom/gen5w/launcher/svc/KmOut$1;

    invoke-direct {v0, p0, p2}, Lcom/gen5w/launcher/svc/KmOut$1;-><init>(Lcom/gen5w/launcher/svc/KmOut;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/gen5w/launcher/svc/KmOut;->writer:Ljava/lang/Thread;

    .line 37
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmOut;->writer:Ljava/lang/Thread;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 38
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmOut;->writer:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 39
    return-void
.end method

.method static synthetic access$000(Lcom/gen5w/launcher/svc/KmOut;)Landroid/net/LocalSocket;
    .registers 2

    .prologue
    .line 12
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmOut;->socket:Landroid/net/LocalSocket;

    return-object v0
.end method

.method static synthetic access$100(Lcom/gen5w/launcher/svc/KmOut;)[B
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .prologue
    .line 12
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/KmOut;->next()[B

    move-result-object v0

    return-object v0
.end method

.method private declared-synchronized next()[B
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .prologue
    .line 42
    monitor-enter p0

    :goto_1
    :try_start_1
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmOut;->line:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_14

    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmOut;->ended:Z

    if-nez v0, :cond_14

    .line 43
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_11

    goto :goto_1

    .line 42
    :catchall_11
    move-exception v0

    monitor-exit p0

    throw v0

    .line 45
    :cond_14
    :try_start_14
    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmOut;->ended:Z

    if-eqz v0, :cond_25

    const/4 v0, 0x0

    move-object v1, v0

    .line 46
    :goto_1a
    iget v2, p0, Lcom/gen5w/launcher/svc/KmOut;->waiting:I

    if-nez v1, :cond_2f

    const/4 v0, 0x0

    :goto_1f
    sub-int v0, v2, v0

    iput v0, p0, Lcom/gen5w/launcher/svc/KmOut;->waiting:I
    :try_end_23
    .catchall {:try_start_14 .. :try_end_23} :catchall_11

    .line 47
    monitor-exit p0

    return-object v1

    .line 45
    :cond_25
    :try_start_25
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmOut;->line:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    move-object v1, v0

    goto :goto_1a

    .line 46
    :cond_2f
    array-length v0, v1
    :try_end_30
    .catchall {:try_start_25 .. :try_end_30} :catchall_11

    goto :goto_1f
.end method


# virtual methods
.method close()V
    .registers 5

    .prologue
    .line 94
    invoke-virtual {p0}, Lcom/gen5w/launcher/svc/KmOut;->end()V

    .line 96
    :try_start_3
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmOut;->writer:Ljava/lang/Thread;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v2, v3}, Ljava/lang/Thread;->join(J)V
    :try_end_a
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_a} :catch_10

    .line 100
    :goto_a
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmOut;->socket:Landroid/net/LocalSocket;

    invoke-static {v0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->closeSocketQuietly(Landroid/net/LocalSocket;)V

    .line 101
    return-void

    .line 97
    :catch_10
    move-exception v0

    goto :goto_a
.end method

.method end()V
    .registers 2

    .prologue
    .line 71
    monitor-enter p0

    .line 72
    :try_start_1
    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmOut;->ended:Z

    if-eqz v0, :cond_7

    .line 73
    monitor-exit p0

    .line 90
    :goto_6
    return-void

    .line 75
    :cond_7
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/KmOut;->ended:Z

    .line 76
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmOut;->line:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->clear()V

    .line 77
    const/4 v0, 0x0

    iput v0, p0, Lcom/gen5w/launcher/svc/KmOut;->waiting:I

    .line 78
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 79
    monitor-exit p0
    :try_end_16
    .catchall {:try_start_1 .. :try_end_16} :catchall_23

    .line 81
    :try_start_16
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmOut;->socket:Landroid/net/LocalSocket;

    invoke-virtual {v0}, Landroid/net/LocalSocket;->shutdownInput()V
    :try_end_1b
    .catch Ljava/lang/Throwable; {:try_start_16 .. :try_end_1b} :catch_26

    .line 86
    :goto_1b
    :try_start_1b
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmOut;->socket:Landroid/net/LocalSocket;

    invoke-virtual {v0}, Landroid/net/LocalSocket;->shutdownOutput()V
    :try_end_20
    .catch Ljava/lang/Throwable; {:try_start_1b .. :try_end_20} :catch_21

    goto :goto_6

    .line 87
    :catch_21
    move-exception v0

    goto :goto_6

    .line 79
    :catchall_23
    move-exception v0

    :try_start_24
    monitor-exit p0
    :try_end_25
    .catchall {:try_start_24 .. :try_end_25} :catchall_23

    throw v0

    .line 82
    :catch_26
    move-exception v0

    goto :goto_1b
.end method

.method say(Ljava/lang/String;)Z
    .registers 6

    .prologue
    const/4 v0, 0x0

    .line 52
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    .line 53
    monitor-enter p0

    .line 54
    :try_start_6
    iget-boolean v2, p0, Lcom/gen5w/launcher/svc/KmOut;->ended:Z

    if-eqz v2, :cond_c

    .line 55
    monitor-exit p0

    .line 66
    :goto_b
    return v0

    .line 57
    :cond_c
    iget v2, p0, Lcom/gen5w/launcher/svc/KmOut;->waiting:I

    array-length v3, v1

    add-int/2addr v2, v3

    const v3, 0xfa00

    if-gt v2, v3, :cond_29

    .line 58
    iget v0, p0, Lcom/gen5w/launcher/svc/KmOut;->waiting:I

    array-length v2, v1

    add-int/2addr v0, v2

    iput v0, p0, Lcom/gen5w/launcher/svc/KmOut;->waiting:I

    .line 59
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmOut;->line:Ljava/util/ArrayDeque;

    invoke-virtual {v0, v1}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 60
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 61
    const/4 v0, 0x1

    monitor-exit p0

    goto :goto_b

    .line 63
    :catchall_26
    move-exception v0

    monitor-exit p0
    :try_end_28
    .catchall {:try_start_6 .. :try_end_28} :catchall_26

    throw v0

    :cond_29
    :try_start_29
    monitor-exit p0
    :try_end_2a
    .catchall {:try_start_29 .. :try_end_2a} :catchall_26

    .line 64
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[out] "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/gen5w/launcher/svc/KmOut;->writer:Ljava/lang/Thread;

    invoke-virtual {v3}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " does not listen: let go"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 65
    invoke-virtual {p0}, Lcom/gen5w/launcher/svc/KmOut;->end()V

    goto :goto_b
.end method

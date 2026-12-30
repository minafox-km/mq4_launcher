.class final Lcom/gen5w/launcher/svc/KmPath;
.super Ljava/lang/Object;
.source "KmPath.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/svc/KmPath$Ahead;
    }
.end annotation


# static fields
.field private static final AHEAD:Lcom/gen5w/launcher/svc/KmPath$Ahead;

.field private static volatile process:Ljava/lang/Process;

.field private static thread:Ljava/lang/Thread;

.field private static volatile wantedAt:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 16
    new-instance v0, Lcom/gen5w/launcher/svc/KmPath$Ahead;

    invoke-direct {v0}, Lcom/gen5w/launcher/svc/KmPath$Ahead;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/svc/KmPath;->AHEAD:Lcom/gen5w/launcher/svc/KmPath$Ahead;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    return-void
.end method

.method static synthetic access$000()V
    .registers 0

    .prologue
    .line 15
    invoke-static {}, Lcom/gen5w/launcher/svc/KmPath;->follow()V

    return-void
.end method

.method private static follow()V
    .registers 7

    .prologue
    const/4 v6, 0x0

    .line 48
    :goto_1
    invoke-static {}, Lcom/gen5w/launcher/svc/KmPath;->over()Z

    move-result v0

    if-nez v0, :cond_8a

    .line 50
    :try_start_7
    sget-object v0, Lcom/gen5w/launcher/svc/KmPath;->AHEAD:Lcom/gen5w/launcher/svc/KmPath$Ahead;

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/KmPath$Ahead;->clear()V

    .line 52
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    const/4 v1, 0x5

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "logcat"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "-v"

    aput-object v3, v1, v2

    const/4 v2, 0x2

    const-string v3, "time"

    aput-object v3, v1, v2

    const/4 v2, 0x3

    const-string v3, "-s"

    aput-object v3, v1, v2

    const/4 v2, 0x4

    const-string v3, "ClusterService:D"

    aput-object v3, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/svc/KmPath;->process:Ljava/lang/Process;

    .line 53
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    sget-object v2, Lcom/gen5w/launcher/svc/KmPath;->process:Ljava/lang/Process;

    invoke-virtual {v2}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    const-string v3, "UTF-8"

    invoke-direct {v1, v2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    const/16 v2, 0x2000

    invoke-direct {v0, v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    .line 54
    :goto_46
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_8b

    invoke-static {}, Lcom/gen5w/launcher/svc/KmPath;->over()Z

    move-result v2

    if-nez v2, :cond_8b

    .line 55
    sget-object v2, Lcom/gen5w/launcher/svc/KmPath;->AHEAD:Lcom/gen5w/launcher/svc/KmPath$Ahead;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    invoke-virtual {v2, v1, v4, v5}, Lcom/gen5w/launcher/svc/KmPath$Ahead;->line(Ljava/lang/String;J)V
    :try_end_5b
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_5b} :catch_5c
    .catchall {:try_start_7 .. :try_end_5b} :catchall_95

    goto :goto_46

    .line 57
    :catch_5c
    move-exception v0

    .line 58
    :try_start_5d
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[path] "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_75
    .catchall {:try_start_5d .. :try_end_75} :catchall_95

    .line 60
    sget-object v0, Lcom/gen5w/launcher/svc/KmPath;->process:Ljava/lang/Process;

    .line 61
    sput-object v6, Lcom/gen5w/launcher/svc/KmPath;->process:Ljava/lang/Process;

    .line 62
    if-eqz v0, :cond_7e

    .line 63
    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V

    .line 66
    :cond_7e
    :goto_7e
    const-class v1, Lcom/gen5w/launcher/svc/KmPath;

    monitor-enter v1

    .line 67
    :try_start_81
    sget-object v0, Lcom/gen5w/launcher/svc/KmPath;->thread:Ljava/lang/Thread;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    if-eq v0, v2, :cond_a0

    .line 68
    monitor-exit v1
    :try_end_8a
    .catchall {:try_start_81 .. :try_end_8a} :catchall_a8

    .line 73
    :cond_8a
    return-void

    .line 60
    :cond_8b
    sget-object v0, Lcom/gen5w/launcher/svc/KmPath;->process:Ljava/lang/Process;

    .line 61
    sput-object v6, Lcom/gen5w/launcher/svc/KmPath;->process:Ljava/lang/Process;

    .line 62
    if-eqz v0, :cond_7e

    .line 63
    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V

    goto :goto_7e

    .line 60
    :catchall_95
    move-exception v0

    sget-object v1, Lcom/gen5w/launcher/svc/KmPath;->process:Ljava/lang/Process;

    .line 61
    sput-object v6, Lcom/gen5w/launcher/svc/KmPath;->process:Ljava/lang/Process;

    .line 62
    if-eqz v1, :cond_9f

    .line 63
    invoke-virtual {v1}, Ljava/lang/Process;->destroy()V

    .line 65
    :cond_9f
    throw v0

    .line 70
    :cond_a0
    :try_start_a0
    monitor-exit v1
    :try_end_a1
    .catchall {:try_start_a0 .. :try_end_a1} :catchall_a8

    .line 71
    const-wide/16 v0, 0xbb8

    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    goto/16 :goto_1

    .line 70
    :catchall_a8
    move-exception v0

    :try_start_a9
    monitor-exit v1
    :try_end_aa
    .catchall {:try_start_a9 .. :try_end_aa} :catchall_a8

    throw v0
.end method

.method private static declared-synchronized over()Z
    .registers 6

    .prologue
    .line 40
    const-class v1, Lcom/gen5w/launcher/svc/KmPath;

    monitor-enter v1

    :try_start_3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sget-wide v4, Lcom/gen5w/launcher/svc/KmPath;->wantedAt:J

    sub-long/2addr v2, v4

    const-wide/32 v4, 0xdbba0

    cmp-long v0, v2, v4

    if-lez v0, :cond_17

    .line 41
    const/4 v0, 0x0

    sput-object v0, Lcom/gen5w/launcher/svc/KmPath;->thread:Ljava/lang/Thread;
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_19

    .line 42
    const/4 v0, 0x1

    .line 44
    :goto_15
    monitor-exit v1

    return v0

    :cond_17
    const/4 v0, 0x0

    goto :goto_15

    .line 40
    :catchall_19
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method static told()Ljava/lang/String;
    .registers 4

    .prologue
    .line 76
    sget-object v0, Lcom/gen5w/launcher/svc/KmPath;->AHEAD:Lcom/gen5w/launcher/svc/KmPath$Ahead;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lcom/gen5w/launcher/svc/KmPath$Ahead;->told(J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static declared-synchronized want()V
    .registers 4

    .prologue
    .line 26
    const-class v1, Lcom/gen5w/launcher/svc/KmPath;

    monitor-enter v1

    :try_start_3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sput-wide v2, Lcom/gen5w/launcher/svc/KmPath;->wantedAt:J

    .line 27
    sget-object v0, Lcom/gen5w/launcher/svc/KmPath;->thread:Ljava/lang/Thread;

    if-nez v0, :cond_21

    .line 28
    new-instance v0, Lcom/gen5w/launcher/svc/KmPath$1;

    const-string v2, "km-path"

    invoke-direct {v0, v2}, Lcom/gen5w/launcher/svc/KmPath$1;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/gen5w/launcher/svc/KmPath;->thread:Ljava/lang/Thread;

    .line 34
    sget-object v0, Lcom/gen5w/launcher/svc/KmPath;->thread:Ljava/lang/Thread;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 35
    sget-object v0, Lcom/gen5w/launcher/svc/KmPath;->thread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_21
    .catchall {:try_start_3 .. :try_end_21} :catchall_23

    .line 37
    :cond_21
    monitor-exit v1

    return-void

    .line 26
    :catchall_23
    move-exception v0

    monitor-exit v1

    throw v0
.end method

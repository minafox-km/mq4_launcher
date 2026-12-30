.class final Lcom/gen5w/launcher/svc/KmWait;
.super Ljava/lang/Object;
.source "KmWait.java"


# static fields
.field static final MOST:J = 0x1d4c0L

.field static mark:Ljava/io/File;

.field private static since:J


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    .line 12
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/nemesis/queue/reboot.req"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/gen5w/launcher/svc/KmWait;->mark:Ljava/io/File;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    return-void
.end method

.method static restartComes()Z
    .registers 2

    .prologue
    .line 21
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/gen5w/launcher/svc/KmWait;->restartComes(J)Z

    move-result v0

    return v0
.end method

.method static declared-synchronized restartComes(J)Z
    .registers 8

    .prologue
    const-wide/16 v4, 0x0

    const/4 v0, 0x0

    .line 25
    const-class v1, Lcom/gen5w/launcher/svc/KmWait;

    monitor-enter v1

    :try_start_6
    sget-object v2, Lcom/gen5w/launcher/svc/KmWait;->mark:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_14

    .line 26
    const-wide/16 v2, 0x0

    sput-wide v2, Lcom/gen5w/launcher/svc/KmWait;->since:J
    :try_end_12
    .catchall {:try_start_6 .. :try_end_12} :catchall_36

    .line 33
    :cond_12
    :goto_12
    monitor-exit v1

    return v0

    .line 29
    :cond_14
    :try_start_14
    sget-wide v2, Lcom/gen5w/launcher/svc/KmWait;->since:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_29

    .line 30
    const-wide/16 v2, 0x1

    invoke-static {v2, v3, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    sput-wide v2, Lcom/gen5w/launcher/svc/KmWait;->since:J

    .line 31
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v3, "[HomeSwitcher] a restart comes: the app is put in after it"

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 33
    :cond_29
    sget-wide v2, Lcom/gen5w/launcher/svc/KmWait;->since:J
    :try_end_2b
    .catchall {:try_start_14 .. :try_end_2b} :catchall_36

    sub-long v2, p0, v2

    const-wide/32 v4, 0x1d4c0

    cmp-long v2, v2, v4

    if-gez v2, :cond_12

    const/4 v0, 0x1

    goto :goto_12

    .line 25
    :catchall_36
    move-exception v0

    monitor-exit v1

    throw v0
.end method

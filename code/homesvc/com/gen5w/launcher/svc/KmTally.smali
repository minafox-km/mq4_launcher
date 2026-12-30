.class final Lcom/gen5w/launcher/svc/KmTally;
.super Ljava/lang/Object;
.source "KmTally.java"


# static fields
.field private static final ALL:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "[J>;"
        }
    .end annotation
.end field

.field private static final LEAVES:Z

.field static final SIDE:Ljava/lang/String; = "/data/local/tmp/km-side-tally"

.field private static leftAt:J


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    .line 12
    const-class v0, Lcom/gen5w/launcher/svc/KmTally;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.mq4."

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/gen5w/launcher/svc/KmTally;->LEAVES:Z

    .line 13
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sput-wide v0, Lcom/gen5w/launcher/svc/KmTally;->leftAt:J

    .line 14
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/svc/KmTally;->ALL:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    return-void
.end method

.method static add(Ljava/lang/String;J)V
    .registers 14

    .prologue
    .line 21
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    sub-long v2, v0, p1

    .line 22
    sget-object v1, Lcom/gen5w/launcher/svc/KmTally;->ALL:Ljava/util/Map;

    monitor-enter v1

    .line 23
    :try_start_9
    sget-object v0, Lcom/gen5w/launcher/svc/KmTally;->ALL:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    .line 24
    if-nez v0, :cond_1b

    .line 25
    const/4 v0, 0x2

    new-array v0, v0, [J

    .line 26
    sget-object v4, Lcom/gen5w/launcher/svc/KmTally;->ALL:Ljava/util/Map;

    invoke-interface {v4, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 28
    :cond_1b
    const/4 v4, 0x0

    aget-wide v6, v0, v4

    const-wide/16 v8, 0x1

    add-long/2addr v6, v8

    aput-wide v6, v0, v4

    .line 29
    const/4 v4, 0x1

    aget-wide v6, v0, v4

    add-long/2addr v2, v6

    aput-wide v2, v0, v4

    .line 30
    monitor-exit v1
    :try_end_2a
    .catchall {:try_start_9 .. :try_end_2a} :catchall_36

    .line 31
    sget-boolean v0, Lcom/gen5w/launcher/svc/KmTally;->LEAVES:Z

    if-eqz v0, :cond_35

    .line 32
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/gen5w/launcher/svc/KmTally;->leave(J)V

    .line 34
    :cond_35
    return-void

    .line 30
    :catchall_36
    move-exception v0

    :try_start_37
    monitor-exit v1
    :try_end_38
    .catchall {:try_start_37 .. :try_end_38} :catchall_36

    throw v0
.end method

.method private static leave(J)V
    .registers 8

    .prologue
    .line 38
    sget-object v1, Lcom/gen5w/launcher/svc/KmTally;->ALL:Ljava/util/Map;

    monitor-enter v1

    .line 39
    :try_start_3
    sget-wide v2, Lcom/gen5w/launcher/svc/KmTally;->leftAt:J

    sub-long v2, p0, v2

    .line 40
    const-wide/32 v4, 0xea60

    cmp-long v0, v2, v4

    if-ltz v0, :cond_15

    const-wide/32 v4, 0xa1220

    cmp-long v0, p0, v4

    if-lez v0, :cond_17

    .line 41
    :cond_15
    monitor-exit v1

    .line 53
    :goto_16
    return-void

    .line 43
    :cond_17
    sput-wide p0, Lcom/gen5w/launcher/svc/KmTally;->leftAt:J

    .line 44
    monitor-exit v1
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_4f

    .line 45
    invoke-static {v2, v3}, Lcom/gen5w/launcher/svc/KmTally;->tell(J)Ljava/lang/String;

    move-result-object v0

    .line 47
    :try_start_1e
    new-instance v1, Ljava/io/FileWriter;

    const-string v2, "/data/local/tmp/km-side-tally"

    invoke-direct {v1, v2}, Ljava/io/FileWriter;-><init>(Ljava/lang/String;)V

    .line 48
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-wide/16 v4, 0x3e8

    div-long v4, p0, v4

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " s up: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V

    .line 49
    invoke-virtual {v1}, Ljava/io/FileWriter;->close()V
    :try_end_4c
    .catch Ljava/lang/Throwable; {:try_start_1e .. :try_end_4c} :catch_4d

    goto :goto_16

    .line 50
    :catch_4d
    move-exception v0

    goto :goto_16

    .line 44
    :catchall_4f
    move-exception v0

    :try_start_50
    monitor-exit v1
    :try_end_51
    .catchall {:try_start_50 .. :try_end_51} :catchall_4f

    throw v0
.end method

.method static tell(J)Ljava/lang/String;
    .registers 14

    .prologue
    const-wide/16 v10, 0x0

    .line 57
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 58
    sget-object v4, Lcom/gen5w/launcher/svc/KmTally;->ALL:Ljava/util/Map;

    monitor-enter v4

    .line 59
    :try_start_a
    sget-object v0, Lcom/gen5w/launcher/svc/KmTally;->ALL:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_14
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_89

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 60
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [J

    .line 61
    const/4 v2, 0x0

    aget-wide v6, v1, v2

    cmp-long v2, v6, v10

    if-lez v2, :cond_7a

    cmp-long v2, p0, v10

    if-lez v2, :cond_7a

    .line 62
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-nez v2, :cond_86

    const-string v2, ""

    :goto_39
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v2, 0x20

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v2, 0x0

    aget-wide v6, v1, v2

    const-wide/16 v8, 0x2710

    mul-long/2addr v6, v8

    div-long/2addr v6, p0

    invoke-static {v6, v7}, Lcom/gen5w/launcher/svc/KmTally;->tenth(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "x "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v2, 0x1

    aget-wide v6, v1, v2

    const-wide/32 v8, 0x186a0

    div-long/2addr v6, v8

    const-wide/16 v8, 0x3e8

    mul-long/2addr v6, v8

    div-long/2addr v6, p0

    .line 63
    invoke-static {v6, v7}, Lcom/gen5w/launcher/svc/KmTally;->tenth(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " ms"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 65
    :cond_7a
    const/4 v0, 0x0

    const/4 v2, 0x1

    const-wide/16 v6, 0x0

    aput-wide v6, v1, v2

    aput-wide v6, v1, v0

    goto :goto_14

    .line 67
    :catchall_83
    move-exception v0

    monitor-exit v4
    :try_end_85
    .catchall {:try_start_a .. :try_end_85} :catchall_83

    throw v0

    .line 62
    :cond_86
    :try_start_86
    const-string v2, ", "

    goto :goto_39

    .line 67
    :cond_89
    monitor-exit v4
    :try_end_8a
    .catchall {:try_start_86 .. :try_end_8a} :catchall_83

    .line 68
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static tenth(J)Ljava/lang/String;
    .registers 8

    .prologue
    const-wide/16 v4, 0xa

    .line 72
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    div-long v2, p0, v4

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    rem-long v2, p0, v4

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

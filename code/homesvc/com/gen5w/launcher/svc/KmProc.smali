.class final Lcom/gen5w/launcher/svc/KmProc;
.super Ljava/lang/Object;
.source "KmProc.java"


# static fields
.field private static final KNOWN:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field static dir:Ljava/lang/String;

.field private static listed:J

.field private static names:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    .line 13
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/svc/KmProc;->KNOWN:Ljava/util/Map;

    .line 14
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/svc/KmProc;->names:Ljava/util/Map;

    .line 15
    const-wide/high16 v0, -0x4000000000000000L    # -2.0

    sput-wide v0, Lcom/gen5w/launcher/svc/KmProc;->listed:J

    .line 16
    const-string v0, "/proc"

    sput-object v0, Lcom/gen5w/launcher/svc/KmProc;->dir:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    return-void
.end method

.method private static list()V
    .registers 8

    .prologue
    const/4 v3, 0x0

    .line 56
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/gen5w/launcher/svc/KmProc;->dir:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v4

    .line 57
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    .line 58
    if-eqz v4, :cond_58

    .line 59
    array-length v6, v4

    move v2, v3

    :goto_15
    if-ge v2, v6, :cond_58

    aget-object v7, v4, v2

    .line 60
    invoke-virtual {v7, v3}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x31

    if-lt v0, v1, :cond_50

    invoke-virtual {v7, v3}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x39

    if-gt v0, v1, :cond_50

    .line 61
    sget-object v0, Lcom/gen5w/launcher/svc/KmProc;->names:Ljava/util/Map;

    invoke-interface {v0, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 62
    if-eqz v0, :cond_39

    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmProc;->young(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_54

    :cond_39
    invoke-static {v7}, Lcom/gen5w/launcher/svc/KmProc;->name(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 64
    :goto_3d
    if-eqz v0, :cond_56

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_56

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_56

    const-string v0, "-"

    :goto_4d
    invoke-interface {v5, v7, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 59
    :cond_50
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_15

    :cond_54
    move-object v1, v0

    .line 62
    goto :goto_3d

    :cond_56
    move-object v0, v1

    .line 64
    goto :goto_4d

    .line 68
    :cond_58
    sput-object v5, Lcom/gen5w/launcher/svc/KmProc;->names:Ljava/util/Map;

    .line 69
    return-void
.end method

.method private static name(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .prologue
    .line 76
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/gen5w/launcher/svc/KmProc;->dir:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/cmdline"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmFast;->first(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static of(Ljava/lang/String;)I
    .registers 3

    .prologue
    .line 23
    const-wide/16 v0, 0x3e8

    invoke-static {p0, v0, v1}, Lcom/gen5w/launcher/svc/KmProc;->of(Ljava/lang/String;J)I

    move-result v0

    return v0
.end method

.method static declared-synchronized of(Ljava/lang/String;J)I
    .registers 12

    .prologue
    .line 28
    const-class v2, Lcom/gen5w/launcher/svc/KmProc;

    monitor-enter v2

    :try_start_3
    sget-object v0, Lcom/gen5w/launcher/svc/KmProc;->KNOWN:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 29
    if-eqz v0, :cond_35

    .line 30
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ""

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/gen5w/launcher/svc/KmProc;->name(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_30

    .line 31
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I
    :try_end_2d
    .catchall {:try_start_3 .. :try_end_2d} :catchall_a5

    move-result v0

    .line 52
    :goto_2e
    monitor-exit v2

    return v0

    .line 33
    :cond_30
    :try_start_30
    sget-object v0, Lcom/gen5w/launcher/svc/KmProc;->KNOWN:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    :cond_35
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    const-wide/32 v4, 0xf4240

    div-long/2addr v0, v4

    .line 36
    sget-wide v4, Lcom/gen5w/launcher/svc/KmProc;->listed:J

    sub-long v4, v0, v4

    cmp-long v3, v4, p1

    if-gez v3, :cond_4b

    sget-wide v4, Lcom/gen5w/launcher/svc/KmProc;->listed:J

    cmp-long v3, v0, v4

    if-gez v3, :cond_61

    .line 37
    :cond_4b
    sget-wide v4, Lcom/gen5w/launcher/svc/KmProc;->listed:J

    sub-long v4, v0, v4

    const-wide/16 v6, 0x1388

    cmp-long v3, v4, v6

    if-lez v3, :cond_5c

    .line 39
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    sput-object v3, Lcom/gen5w/launcher/svc/KmProc;->names:Ljava/util/Map;

    .line 41
    :cond_5c
    sput-wide v0, Lcom/gen5w/launcher/svc/KmProc;->listed:J

    .line 42
    invoke-static {}, Lcom/gen5w/launcher/svc/KmProc;->list()V

    .line 44
    :cond_61
    sget-object v0, Lcom/gen5w/launcher/svc/KmProc;->names:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_6b
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_a8

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 46
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6b

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/gen5w/launcher/svc/KmProc;->name(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6b

    .line 47
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 48
    sget-object v1, Lcom/gen5w/launcher/svc/KmProc;->KNOWN:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, p0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_a4
    .catchall {:try_start_30 .. :try_end_a4} :catchall_a5

    goto :goto_2e

    .line 28
    :catchall_a5
    move-exception v0

    monitor-exit v2

    throw v0

    .line 52
    :cond_a8
    const/4 v0, -0x1

    goto :goto_2e
.end method

.method private static young(Ljava/lang/String;)Z
    .registers 2

    .prologue
    .line 72
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_2e

    const-string v0, "zygote"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2e

    const-string v0, "<"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2e

    const-string v0, "app_process"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2e

    const-string v0, "/system/bin/app_process"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2e

    const-string v0, "sh"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_30

    :cond_2e
    const/4 v0, 0x1

    :goto_2f
    return v0

    :cond_30
    const/4 v0, 0x0

    goto :goto_2f
.end method

.class public final Lcom/gen5w/launcher/svc/EqLiveKeeper;
.super Ljava/lang/Object;
.source "EqLiveKeeper.java"


# static fields
.field static final CPE_MAGIC:I = 0x31455043

.field static final CTL:Ljava/io/File;

.field static final WANT:Ljava/io/File;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    .line 17
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/data/com.gen5w.launcher/files/eqlive.want"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/gen5w/launcher/svc/EqLiveKeeper;->WANT:Ljava/io/File;

    .line 18
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/eqengine/share/cp_eq.bin"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/gen5w/launcher/svc/EqLiveKeeper;->CTL:Ljava/io/File;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .prologue
    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()V
    .registers 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .prologue
    .line 16
    invoke-static {}, Lcom/gen5w/launcher/svc/EqLiveKeeper;->runLoop()V

    return-void
.end method

.method static getInt([BI)I
    .registers 4

    .prologue
    .line 94
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x3

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x18

    or-int/2addr v0, v1

    return v0
.end method

.method static keep(J)Z
    .registers 8

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 62
    :try_start_2
    sget-object v2, Lcom/gen5w/launcher/svc/EqLiveKeeper;->CTL:Ljava/io/File;

    const/16 v3, 0x1000

    invoke-static {v2, v3}, Lcom/gen5w/launcher/svc/EqLiveKeeper;->read(Ljava/io/File;I)[B

    move-result-object v2

    .line 63
    if-eqz v2, :cond_20

    array-length v3, v2

    const/16 v4, 0x18

    if-lt v3, v4, :cond_20

    array-length v3, v2

    rem-int/lit8 v3, v3, 0x4

    if-nez v3, :cond_20

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/gen5w/launcher/svc/EqLiveKeeper;->getInt([BI)I

    move-result v3

    const v4, 0x31455043

    if-eq v3, v4, :cond_22

    :cond_20
    move v0, v1

    .line 76
    :cond_21
    :goto_21
    return v0

    .line 64
    :cond_22
    const/16 v3, 0x10

    invoke-static {v2, v3}, Lcom/gen5w/launcher/svc/EqLiveKeeper;->getInt([BI)I

    move-result v3

    long-to-int v4, p0

    sub-int/2addr v3, v4

    const/16 v4, 0x5dc

    if-gt v3, v4, :cond_21

    .line 65
    const/16 v0, 0x10

    const-wide/16 v4, 0xbb8

    add-long/2addr v4, p0

    long-to-int v3, v4

    invoke-static {v2, v0, v3}, Lcom/gen5w/launcher/svc/EqLiveKeeper;->putInt([BII)V

    .line 66
    new-instance v0, Ljava/io/File;

    sget-object v3, Lcom/gen5w/launcher/svc/EqLiveKeeper;->CTL:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    const-string v4, "cp_eq.bin.eqlive"

    invoke-direct {v0, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 67
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_49
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_49} :catch_60

    .line 69
    :try_start_49
    invoke-virtual {v3, v2}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_4c
    .catchall {:try_start_49 .. :try_end_4c} :catchall_5b

    .line 71
    :try_start_4c
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    .line 73
    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Ljava/io/File;->setReadable(ZZ)Z

    .line 74
    sget-object v2, Lcom/gen5w/launcher/svc/EqLiveKeeper;->CTL:Ljava/io/File;

    invoke-virtual {v0, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    goto :goto_21

    .line 71
    :catchall_5b
    move-exception v0

    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    .line 72
    throw v0
    :try_end_60
    .catch Ljava/lang/Throwable; {:try_start_4c .. :try_end_60} :catch_60

    .line 75
    :catch_60
    move-exception v0

    move v0, v1

    .line 76
    goto :goto_21
.end method

.method public static main([Ljava/lang/String;)V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 22
    invoke-static {}, Lcom/gen5w/launcher/svc/EqLiveKeeper;->runLoop()V

    .line 23
    return-void
.end method

.method static putInt([BII)V
    .registers 5

    .prologue
    .line 98
    int-to-byte v0, p2

    aput-byte v0, p0, p1

    .line 99
    add-int/lit8 v0, p1, 0x1

    shr-int/lit8 v1, p2, 0x8

    int-to-byte v1, v1

    aput-byte v1, p0, v0

    .line 100
    add-int/lit8 v0, p1, 0x2

    shr-int/lit8 v1, p2, 0x10

    int-to-byte v1, v1

    aput-byte v1, p0, v0

    .line 101
    add-int/lit8 v0, p1, 0x3

    shr-int/lit8 v1, p2, 0x18

    int-to-byte v1, v1

    aput-byte v1, p0, v0

    .line 102
    return-void
.end method

.method static read(Ljava/io/File;I)[B
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 81
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v2

    int-to-long v4, p1

    cmp-long v0, v2, v4

    if-lez v0, :cond_12

    :cond_10
    move-object v0, v1

    .line 87
    :goto_11
    return-object v0

    .line 82
    :cond_12
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 84
    :try_start_17
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v4

    long-to-int v0, v4

    new-array v0, v0, [B

    .line 85
    const/4 v2, 0x0

    .line 86
    :goto_1f
    array-length v4, v0

    if-ge v2, v4, :cond_2c

    array-length v4, v0

    sub-int/2addr v4, v2

    invoke-virtual {v3, v0, v2, v4}, Ljava/io/FileInputStream;->read([BII)I

    move-result v4

    if-lez v4, :cond_2c

    add-int/2addr v2, v4

    goto :goto_1f

    .line 87
    :cond_2c
    array-length v4, v0
    :try_end_2d
    .catchall {:try_start_17 .. :try_end_2d} :catchall_35

    if-ne v2, v4, :cond_33

    .line 89
    :goto_2f
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V

    goto :goto_11

    :cond_33
    move-object v0, v1

    .line 87
    goto :goto_2f

    .line 89
    :catchall_35
    move-exception v0

    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V

    .line 90
    throw v0
.end method

.method static readWant()J
    .registers 4

    .prologue
    const-wide/16 v0, 0x0

    .line 53
    :try_start_2
    sget-object v2, Lcom/gen5w/launcher/svc/EqLiveKeeper;->WANT:Ljava/io/File;

    const/16 v3, 0x40

    invoke-static {v2, v3}, Lcom/gen5w/launcher/svc/EqLiveKeeper;->read(Ljava/io/File;I)[B

    move-result-object v2

    .line 54
    if-nez v2, :cond_d

    .line 56
    :goto_c
    return-wide v0

    .line 54
    :cond_d
    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v2}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    :try_end_19
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_19} :catch_1b

    move-result-wide v0

    goto :goto_c

    .line 55
    :catch_1b
    move-exception v2

    goto :goto_c
.end method

.method private static runLoop()V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .prologue
    const-wide/16 v2, 0x0

    .line 40
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "eq-live keeper started"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    move-wide v0, v2

    .line 43
    :cond_a
    :goto_a
    const-wide/16 v4, 0x1f4

    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V

    .line 44
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 45
    invoke-static {}, Lcom/gen5w/launcher/svc/EqLiveKeeper;->readWant()J

    move-result-wide v6

    .line 46
    cmp-long v8, v6, v2

    if-lez v8, :cond_a

    sub-long v6, v4, v6

    const-wide/16 v8, 0xbb8

    cmp-long v6, v6, v8

    if-gtz v6, :cond_a

    sub-long v6, v4, v0

    const-wide/16 v8, 0x3e8

    cmp-long v6, v6, v8

    if-ltz v6, :cond_a

    .line 47
    invoke-static {v4, v5}, Lcom/gen5w/launcher/svc/EqLiveKeeper;->keep(J)Z

    move-result v6

    if-eqz v6, :cond_a

    move-wide v0, v4

    goto :goto_a
.end method

.method static startBackground()V
    .registers 3

    .prologue
    .line 26
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/gen5w/launcher/svc/EqLiveKeeper$1;

    invoke-direct {v1}, Lcom/gen5w/launcher/svc/EqLiveKeeper$1;-><init>()V

    const-string v2, "home-switcher-eqlive"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 35
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 36
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 37
    return-void
.end method

.class final Lcom/gen5w/launcher/svc/KmBta;
.super Ljava/lang/Object;
.source "KmBta.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/svc/KmBta$Rule;
    }
.end annotation


# static fields
.field private static final APP:Ljava/lang/String; = "com.daudio.av.app.btaudio.ui"

.field private static final NEXT:Ljava/lang/String; = "com.android.settings.search.SearchActivity"

.field private static final RULE:Lcom/gen5w/launcher/svc/KmBta$Rule;

.field private static reverse:Lcom/gen5w/launcher/svc/GearLive$Getter;

.field private static tends:Ljava/lang/Thread;

.field private static waits:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 27
    new-instance v0, Lcom/gen5w/launcher/svc/KmBta$Rule;

    invoke-direct {v0}, Lcom/gen5w/launcher/svc/KmBta$Rule;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/svc/KmBta;->RULE:Lcom/gen5w/launcher/svc/KmBta$Rule;

    .line 180
    const-string v0, ""

    sput-object v0, Lcom/gen5w/launcher/svc/KmBta;->waits:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    return-void
.end method

.method static synthetic access$000()Lcom/gen5w/launcher/svc/KmBta$Rule;
    .registers 1

    .prologue
    .line 24
    sget-object v0, Lcom/gen5w/launcher/svc/KmBta;->RULE:Lcom/gen5w/launcher/svc/KmBta$Rule;

    return-object v0
.end method

.method static synthetic access$200(Ljava/lang/String;)V
    .registers 1

    .prologue
    .line 24
    invoke-static {p0}, Lcom/gen5w/launcher/svc/KmBta;->note(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$300()Ljava/lang/String;
    .registers 1

    .prologue
    .line 24
    invoke-static {}, Lcom/gen5w/launcher/svc/KmBta;->hinder()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$400()J
    .registers 2

    .prologue
    .line 24
    invoke-static {}, Lcom/gen5w/launcher/svc/KmBta;->until()J

    move-result-wide v0

    return-wide v0
.end method

.method static synthetic access$500()V
    .registers 0

    .prologue
    .line 24
    invoke-static {}, Lcom/gen5w/launcher/svc/KmBta;->tend()V

    return-void
.end method

.method static synthetic access$600()Ljava/lang/String;
    .registers 1

    .prologue
    .line 24
    sget-object v0, Lcom/gen5w/launcher/svc/KmBta;->waits:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$602(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .prologue
    .line 24
    sput-object p0, Lcom/gen5w/launcher/svc/KmBta;->waits:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$802(Ljava/lang/Thread;)Ljava/lang/Thread;
    .registers 1

    .prologue
    .line 24
    sput-object p0, Lcom/gen5w/launcher/svc/KmBta;->tends:Ljava/lang/Thread;

    return-object p0
.end method

.method private static four([BI)I
    .registers 4

    .prologue
    .line 437
    if-ltz p1, :cond_7

    add-int/lit8 v0, p1, 0x4

    array-length v1, p0

    if-le v0, v1, :cond_9

    :cond_7
    const/4 v0, 0x0

    :goto_8
    return v0

    :cond_9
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

    goto :goto_8
.end method

.method static help(I)Ljava/lang/String;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/16 v10, 0x12

    .line 345
    const/4 v0, 0x0

    .line 346
    const-string v1, "BTAudio"

    invoke-static {p0, v1}, Lcom/gen5w/launcher/svc/KmWifi;->parts(ILjava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move-object v1, v0

    :goto_e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    .line 347
    new-instance v3, Ljava/io/RandomAccessFile;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "/proc/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/mem"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "rw"

    invoke-direct {v3, v4, v5}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 349
    :try_start_3a
    invoke-static {v3, v0}, Lcom/gen5w/launcher/svc/KmWifi;->read(Ljava/io/RandomAccessFile;[J)[B

    move-result-object v4

    .line 350
    array-length v5, v4

    invoke-static {v4, v5}, Lcom/gen5w/launcher/svc/KmBta;->place([BI)I
    :try_end_42
    .catchall {:try_start_3a .. :try_end_42} :catchall_98

    move-result v5

    .line 351
    const/4 v6, -0x1

    if-ne v5, v6, :cond_4a

    .line 367
    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->close()V

    goto :goto_e

    .line 355
    :cond_4a
    if-gez v5, :cond_6a

    .line 356
    :try_start_4c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "another program ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_64
    .catchall {:try_start_4c .. :try_end_64} :catchall_98

    move-result-object v0

    .line 367
    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->close()V

    move-object v1, v0

    .line 357
    goto :goto_e

    .line 359
    :cond_6a
    :try_start_6a
    aget-byte v1, v4, v5

    if-ne v1, v10, :cond_74

    .line 360
    const-string v0, ""
    :try_end_70
    .catchall {:try_start_6a .. :try_end_70} :catchall_98

    .line 367
    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->close()V

    .line 370
    :goto_73
    return-object v0

    .line 362
    :cond_74
    const/4 v1, 0x0

    :try_start_75
    aget-wide v6, v0, v1

    int-to-long v8, v5

    add-long/2addr v6, v8

    invoke-virtual {v3, v6, v7}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 363
    const/16 v1, 0x12

    invoke-virtual {v3, v1}, Ljava/io/RandomAccessFile;->write(I)V

    .line 364
    const/4 v1, 0x0

    aget-wide v0, v0, v1

    int-to-long v4, v5

    add-long/2addr v0, v4

    invoke-virtual {v3, v0, v1}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 365
    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->read()I

    move-result v0

    if-ne v0, v10, :cond_95

    const-string v0, ""
    :try_end_91
    .catchall {:try_start_75 .. :try_end_91} :catchall_98

    .line 367
    :goto_91
    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->close()V

    goto :goto_73

    .line 365
    :cond_95
    :try_start_95
    const-string v0, "not taken"
    :try_end_97
    .catchall {:try_start_95 .. :try_end_97} :catchall_98

    goto :goto_91

    .line 367
    :catchall_98
    move-exception v0

    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->close()V

    .line 368
    throw v0

    :cond_9d
    move-object v0, v1

    .line 370
    goto :goto_73
.end method

.method private static declared-synchronized hinder()Ljava/lang/String;
    .registers 4

    .prologue
    .line 185
    const-class v1, Lcom/gen5w/launcher/svc/KmBta;

    monitor-enter v1

    :try_start_3
    invoke-static {}, Lcom/gen5w/launcher/svc/KmFast;->stands()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 186
    const-string v0, "CarPlay"
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_3b

    .line 195
    :goto_b
    monitor-exit v1

    return-object v0

    .line 188
    :cond_d
    :try_start_d
    invoke-static {}, Lcom/gen5w/launcher/svc/KmCall;->calling()Z

    move-result v0

    if-eqz v0, :cond_16

    .line 189
    const-string v0, "a call"

    goto :goto_b

    .line 191
    :cond_16
    sget-object v0, Lcom/gen5w/launcher/svc/KmBta;->reverse:Lcom/gen5w/launcher/svc/GearLive$Getter;

    if-nez v0, :cond_25

    .line 192
    new-instance v0, Lcom/gen5w/launcher/svc/GearLive$Getter;

    const-string v2, "com.hkmc.micom.pgs"

    const-string v3, "isReverseStatus"

    invoke-direct {v0, v2, v3}, Lcom/gen5w/launcher/svc/GearLive$Getter;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/gen5w/launcher/svc/KmBta;->reverse:Lcom/gen5w/launcher/svc/GearLive$Getter;

    .line 194
    :cond_25
    sget-object v0, Lcom/gen5w/launcher/svc/KmBta;->reverse:Lcom/gen5w/launcher/svc/GearLive$Getter;

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/GearLive$Getter;->ask()Ljava/lang/Integer;

    move-result-object v0

    .line 195
    if-nez v0, :cond_30

    const-string v0, "reverse not known"

    goto :goto_b

    :cond_30
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eqz v0, :cond_39

    const-string v0, "reverse"
    :try_end_38
    .catchall {:try_start_d .. :try_end_38} :catchall_3b

    goto :goto_b

    :cond_39
    const/4 v0, 0x0

    goto :goto_b

    .line 185
    :catchall_3b
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method static line(Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 34
    const-string v0, "nemIdle(): no CarPlay session"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 35
    sget-object v1, Lcom/gen5w/launcher/svc/KmBta;->RULE:Lcom/gen5w/launcher/svc/KmBta$Rule;

    monitor-enter v1

    .line 36
    :try_start_b
    sget-object v0, Lcom/gen5w/launcher/svc/KmBta;->RULE:Lcom/gen5w/launcher/svc/KmBta$Rule;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lcom/gen5w/launcher/svc/KmBta$Rule;->none(J)V

    .line 37
    monitor-exit v1

    .line 43
    :cond_15
    :goto_15
    return-void

    .line 37
    :catchall_16
    move-exception v0

    monitor-exit v1
    :try_end_18
    .catchall {:try_start_b .. :try_end_18} :catchall_16

    throw v0

    .line 38
    :cond_19
    const-string v0, "onModeChanged() prev "

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 39
    sget-object v1, Lcom/gen5w/launcher/svc/KmBta;->RULE:Lcom/gen5w/launcher/svc/KmBta$Rule;

    monitor-enter v1

    .line 40
    :try_start_24
    sget-object v0, Lcom/gen5w/launcher/svc/KmBta;->RULE:Lcom/gen5w/launcher/svc/KmBta$Rule;

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/KmBta$Rule;->session()V

    .line 41
    monitor-exit v1

    goto :goto_15

    :catchall_2b
    move-exception v0

    monitor-exit v1
    :try_end_2d
    .catchall {:try_start_24 .. :try_end_2d} :catchall_2b

    throw v0
.end method

.method private static note(Ljava/lang/String;)V
    .registers 7

    .prologue
    .line 441
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[bta] "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " s up: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 442
    return-void
.end method

.method static place([BI)I
    .registers 14

    .prologue
    .line 375
    const/4 v0, -0x1

    .line 376
    const/4 v1, 0x0

    :goto_2
    add-int/lit8 v2, v1, 0x70

    if-ge v2, p1, :cond_3e

    const/16 v2, 0x1000

    if-gt v1, v2, :cond_3e

    if-gez v0, :cond_3e

    .line 377
    aget-byte v2, p0, v1

    const/16 v3, 0x64

    if-ne v2, v3, :cond_3b

    add-int/lit8 v2, v1, 0x1

    aget-byte v2, p0, v2

    const/16 v3, 0x65

    if-ne v2, v3, :cond_3b

    add-int/lit8 v2, v1, 0x2

    aget-byte v2, p0, v2

    const/16 v3, 0x78

    if-ne v2, v3, :cond_3b

    add-int/lit8 v2, v1, 0x3

    aget-byte v2, p0, v2

    const/16 v3, 0xa

    if-ne v2, v3, :cond_3b

    add-int/lit8 v2, v1, 0x4

    aget-byte v2, p0, v2

    const/16 v3, 0x30

    if-ne v2, v3, :cond_3b

    add-int/lit8 v2, v1, 0x5

    aget-byte v2, p0, v2

    const/16 v3, 0x33

    if-ne v2, v3, :cond_3b

    move v0, v1

    .line 376
    :cond_3b
    add-int/lit8 v1, v1, 0x4

    goto :goto_2

    .line 381
    :cond_3e
    if-gez v0, :cond_42

    .line 382
    const/4 v0, -0x1

    .line 433
    :cond_41
    :goto_41
    return v0

    .line 384
    :cond_42
    add-int/lit8 v1, v0, 0x20

    invoke-static {p0, v1}, Lcom/gen5w/launcher/svc/KmBta;->four([BI)I

    move-result v1

    add-int/2addr v1, v0

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result v9

    .line 385
    add-int/lit8 v1, v0, 0x38

    invoke-static {p0, v1}, Lcom/gen5w/launcher/svc/KmBta;->four([BI)I

    move-result v1

    .line 386
    add-int/lit8 v2, v0, 0x3c

    invoke-static {p0, v2}, Lcom/gen5w/launcher/svc/KmBta;->four([BI)I

    move-result v2

    add-int v10, v0, v2

    .line 387
    const/4 v5, -0x1

    .line 389
    const/4 v3, 0x0

    add-int/lit8 v2, v1, -0x1

    :goto_5f
    if-gt v3, v2, :cond_136

    .line 390
    add-int v1, v3, v2

    ushr-int/lit8 v4, v1, 0x1

    .line 391
    mul-int/lit8 v1, v4, 0x4

    add-int/2addr v1, v10

    .line 392
    add-int/lit8 v6, v1, 0x4

    if-le v6, v9, :cond_6e

    .line 393
    const/4 v0, -0x2

    goto :goto_41

    .line 395
    :cond_6e
    invoke-static {p0, v1}, Lcom/gen5w/launcher/svc/KmBta;->four([BI)I

    move-result v1

    add-int/2addr v1, v0

    .line 396
    :goto_73
    if-ltz v1, :cond_7e

    if-ge v1, v9, :cond_7e

    aget-byte v6, p0, v1

    if-gez v6, :cond_7e

    .line 397
    add-int/lit8 v1, v1, 0x1

    goto :goto_73

    .line 399
    :cond_7e
    add-int/lit8 v11, v1, 0x1

    .line 400
    const/4 v1, 0x0

    .line 401
    const/4 v6, 0x0

    move v8, v6

    :goto_83
    if-nez v1, :cond_a9

    .line 402
    add-int v1, v11, v8

    if-ge v1, v9, :cond_b5

    add-int v1, v11, v8

    if-ltz v1, :cond_b5

    add-int v1, v11, v8

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    .line 403
    :goto_93
    const-string v6, "com.android.settings.search.SearchActivity"

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v8, v6, :cond_b7

    const-string v6, "com.android.settings.search.SearchActivity"

    invoke-virtual {v6, v8}, Ljava/lang/String;->charAt(I)C

    move-result v6

    move v7, v6

    .line 404
    :goto_a2
    sub-int v6, v1, v7

    .line 405
    if-nez v1, :cond_ba

    if-nez v7, :cond_ba

    move v1, v6

    .line 409
    :cond_a9
    if-nez v1, :cond_bf

    move v3, v4

    .line 419
    :goto_ac
    if-ltz v3, :cond_b3

    const v1, 0xffff

    if-le v3, v1, :cond_c9

    .line 420
    :cond_b3
    const/4 v0, -0x2

    goto :goto_41

    .line 402
    :cond_b5
    const/4 v1, 0x0

    goto :goto_93

    .line 403
    :cond_b7
    const/4 v6, 0x0

    move v7, v6

    goto :goto_a2

    .line 401
    :cond_ba
    add-int/lit8 v7, v8, 0x1

    move v8, v7

    move v1, v6

    goto :goto_83

    .line 413
    :cond_bf
    if-gez v1, :cond_c6

    .line 414
    add-int/lit8 v3, v4, 0x1

    move v1, v2

    :goto_c4
    move v2, v1

    .line 418
    goto :goto_5f

    .line 416
    :cond_c6
    add-int/lit8 v1, v4, -0x1

    goto :goto_c4

    .line 422
    :cond_c9
    const/4 v2, -0x2

    .line 424
    add-int/lit8 v1, v0, 0x70

    move v0, v2

    :goto_cd
    add-int/lit8 v2, v1, 0x10

    if-gt v2, v9, :cond_41

    .line 425
    aget-byte v2, p0, v1

    const/16 v4, 0x71

    if-ne v2, v4, :cond_133

    add-int/lit8 v2, v1, 0x1

    aget-byte v2, p0, v2

    if-nez v2, :cond_133

    add-int/lit8 v2, v1, 0x4

    aget-byte v2, p0, v2

    if-nez v2, :cond_133

    add-int/lit8 v2, v1, 0x5

    aget-byte v2, p0, v2

    if-nez v2, :cond_133

    add-int/lit8 v2, v1, 0x6

    aget-byte v2, p0, v2

    const/16 v4, 0xa

    if-eq v2, v4, :cond_f9

    add-int/lit8 v2, v1, 0x6

    aget-byte v2, p0, v2

    const/16 v4, 0x12

    if-ne v2, v4, :cond_133

    :cond_f9
    add-int/lit8 v2, v1, 0x7

    aget-byte v2, p0, v2

    if-nez v2, :cond_133

    add-int/lit8 v2, v1, 0x8

    aget-byte v2, p0, v2

    const/16 v4, 0x38

    if-ne v2, v4, :cond_133

    add-int/lit8 v2, v1, 0x9

    aget-byte v2, p0, v2

    if-nez v2, :cond_133

    add-int/lit8 v2, v1, 0xc

    aget-byte v2, p0, v2

    const/16 v4, 0x1a

    if-ne v2, v4, :cond_133

    add-int/lit8 v2, v1, 0xd

    aget-byte v2, p0, v2

    if-nez v2, :cond_133

    add-int/lit8 v2, v1, 0xe

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    add-int/lit8 v4, v1, 0xf

    aget-byte v4, p0, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x8

    or-int/2addr v2, v4

    if-ne v2, v3, :cond_133

    .line 427
    if-ltz v0, :cond_131

    .line 428
    const/4 v0, -0x3

    goto/16 :goto_41

    .line 430
    :cond_131
    add-int/lit8 v0, v1, 0x6

    .line 424
    :cond_133
    add-int/lit8 v1, v1, 0x2

    goto :goto_cd

    :cond_136
    move v3, v5

    goto/16 :goto_ac
.end method

.method static start()V
    .registers 2

    .prologue
    .line 46
    new-instance v0, Lcom/gen5w/launcher/svc/KmBta$1;

    const-string v1, "km-bta"

    invoke-direct {v0, v1}, Lcom/gen5w/launcher/svc/KmBta$1;-><init>(Ljava/lang/String;)V

    .line 134
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 135
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 136
    return-void
.end method

.method private static declared-synchronized tend()V
    .registers 3

    .prologue
    .line 151
    const-class v1, Lcom/gen5w/launcher/svc/KmBta;

    monitor-enter v1

    :try_start_3
    sget-object v0, Lcom/gen5w/launcher/svc/KmBta;->tends:Ljava/lang/Thread;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_1e

    if-eqz v0, :cond_9

    .line 178
    :goto_7
    monitor-exit v1

    return-void

    .line 154
    :cond_9
    :try_start_9
    new-instance v0, Lcom/gen5w/launcher/svc/KmBta$2;

    const-string v2, "km-bta-may"

    invoke-direct {v0, v2}, Lcom/gen5w/launcher/svc/KmBta$2;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/gen5w/launcher/svc/KmBta;->tends:Ljava/lang/Thread;

    .line 176
    sget-object v0, Lcom/gen5w/launcher/svc/KmBta;->tends:Ljava/lang/Thread;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 177
    sget-object v0, Lcom/gen5w/launcher/svc/KmBta;->tends:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_1d
    .catchall {:try_start_9 .. :try_end_1d} :catchall_1e

    goto :goto_7

    .line 151
    :catchall_1e
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method private static until()J
    .registers 4

    .prologue
    .line 139
    sget-object v1, Lcom/gen5w/launcher/svc/KmBta;->RULE:Lcom/gen5w/launcher/svc/KmBta$Rule;

    monitor-enter v1

    .line 140
    :try_start_3
    sget-object v0, Lcom/gen5w/launcher/svc/KmBta;->RULE:Lcom/gen5w/launcher/svc/KmBta$Rule;

    # getter for: Lcom/gen5w/launcher/svc/KmBta$Rule;->playUntil:J
    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmBta$Rule;->access$700(Lcom/gen5w/launcher/svc/KmBta$Rule;)J

    move-result-wide v2

    monitor-exit v1

    return-wide v2

    .line 141
    :catchall_b
    move-exception v0

    monitor-exit v1
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw v0
.end method

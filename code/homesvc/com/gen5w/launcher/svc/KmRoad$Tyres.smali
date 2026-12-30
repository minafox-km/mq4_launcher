.class final Lcom/gen5w/launcher/svc/KmRoad$Tyres;
.super Ljava/lang/Object;
.source "KmRoad.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/svc/KmRoad;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Tyres"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 399
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 400
    return-void
.end method

.method static find([BII)Ljava/lang/String;
    .registers 12

    .prologue
    const/4 v0, 0x0

    const/4 v2, 0x0

    .line 464
    sub-int v1, p2, p1

    const/16 v3, 0xe

    if-lt v1, v3, :cond_10

    aget-byte v1, p0, p1

    and-int/lit16 v1, v1, 0xff

    const/16 v3, 0xc7

    if-eq v1, v3, :cond_11

    .line 483
    :cond_10
    :goto_10
    return-object v0

    .line 467
    :cond_11
    add-int/lit8 v1, p1, 0x3

    move v5, v1

    :goto_14
    add-int/lit8 v1, v5, 0xb

    if-gt v1, p2, :cond_10

    .line 468
    add-int/lit8 v1, v5, 0x2

    aget-byte v1, p0, v1

    const/16 v3, 0x8

    if-ne v1, v3, :cond_10

    .line 471
    aget-byte v1, p0, v5

    if-nez v1, :cond_7f

    add-int/lit8 v1, v5, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    const/16 v3, 0xb4

    if-ne v1, v3, :cond_7f

    .line 472
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    move v3, v2

    move v4, v2

    .line 474
    :goto_35
    const/4 v0, 0x4

    if-ge v3, v0, :cond_75

    .line 475
    add-int/lit8 v0, v5, 0x7

    add-int/2addr v0, v3

    aget-byte v0, p0, v0

    and-int/lit16 v7, v0, 0xff

    .line 476
    const/4 v0, 0x5

    if-lt v7, v0, :cond_6d

    const/16 v0, 0x50

    if-gt v7, v0, :cond_6d

    const/4 v0, 0x1

    move v1, v0

    .line 477
    :goto_48
    or-int/2addr v4, v1

    .line 478
    if-lez v3, :cond_6f

    const-string v0, "/"

    :goto_4d
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    if-eqz v1, :cond_72

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_66
    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 474
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_35

    :cond_6d
    move v1, v2

    .line 476
    goto :goto_48

    .line 478
    :cond_6f
    const-string v0, ""

    goto :goto_4d

    :cond_72
    const-string v0, "-"

    goto :goto_66

    .line 480
    :cond_75
    if-eqz v4, :cond_7c

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_10

    :cond_7c
    const-string v0, ""

    goto :goto_10

    .line 467
    :cond_7f
    add-int/lit8 v1, v5, 0xb

    move v5, v1

    goto :goto_14
.end method

.method static read(I)Ljava/lang/String;
    .registers 14

    .prologue
    const/4 v0, 0x0

    const/4 v2, 0x0

    .line 403
    new-instance v6, Landroid/net/LocalSocket;

    invoke-direct {v6}, Landroid/net/LocalSocket;-><init>()V

    .line 404
    new-instance v1, Lcom/gen5w/launcher/svc/KmRoad$Tyres$1;

    const-string v3, "km-road-stop"

    invoke-direct {v1, v3, p0, v6}, Lcom/gen5w/launcher/svc/KmRoad$Tyres$1;-><init>(Ljava/lang/String;ILandroid/net/LocalSocket;)V

    .line 414
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 416
    :try_start_12
    new-instance v3, Landroid/net/LocalSocketAddress;

    const-string v4, "hscan_mux"

    sget-object v5, Landroid/net/LocalSocketAddress$Namespace;->ABSTRACT:Landroid/net/LocalSocketAddress$Namespace;

    invoke-direct {v3, v4, v5}, Landroid/net/LocalSocketAddress;-><init>(Ljava/lang/String;Landroid/net/LocalSocketAddress$Namespace;)V

    invoke-virtual {v6, v3}, Landroid/net/LocalSocket;->connect(Landroid/net/LocalSocketAddress;)V

    .line 417
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 418
    invoke-virtual {v6}, Landroid/net/LocalSocket;->getInputStream()Ljava/io/InputStream;

    move-result-object v7

    .line 419
    const/16 v1, 0x4000

    new-array v8, v1, [B

    .line 421
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    int-to-long v10, p0

    add-long/2addr v10, v4

    move v1, v2

    .line 422
    :cond_30
    :goto_30
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    cmp-long v3, v4, v10

    if-gez v3, :cond_ac

    array-length v3, v8

    sub-int/2addr v3, v1

    invoke-virtual {v7, v8, v1, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v3

    if-lez v3, :cond_ac

    .line 423
    add-int v9, v1, v3

    move v3, v2

    .line 425
    :goto_43
    sub-int v1, v9, v3

    const/16 v4, 0x8

    if-lt v1, v4, :cond_74

    .line 426
    aget-byte v1, v8, v3

    and-int/lit16 v1, v1, 0xff

    const/16 v4, 0xff

    if-eq v1, v4, :cond_5d

    move v5, v2

    .line 427
    :goto_52
    const/16 v1, 0xa

    if-lt v5, v1, :cond_5a

    const/16 v1, 0x1008

    if-le v5, v1, :cond_70

    .line 428
    :cond_5a
    add-int/lit8 v3, v3, 0x1

    .line 429
    goto :goto_43

    .line 426
    :cond_5d
    add-int/lit8 v1, v3, 0x6

    aget-byte v1, v8, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    add-int/lit8 v4, v3, 0x7

    aget-byte v4, v8, v4

    and-int/lit16 v4, v4, 0xff

    or-int/2addr v1, v4

    add-int/lit8 v1, v1, 0x8

    move v5, v1

    goto :goto_52

    .line 431
    :cond_70
    sub-int v1, v9, v3

    if-ge v1, v5, :cond_7f

    .line 448
    :cond_74
    sub-int v1, v9, v3

    .line 449
    const/4 v4, 0x0

    invoke-static {v8, v3, v8, v4, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 450
    array-length v3, v8

    if-ne v1, v3, :cond_30

    move v1, v2

    .line 451
    goto :goto_30

    :cond_7f
    move v1, v3

    move v4, v2

    .line 435
    :goto_81
    add-int v12, v3, v5

    if-ge v1, v12, :cond_8b

    .line 436
    aget-byte v12, v8, v1

    xor-int/2addr v4, v12

    .line 435
    add-int/lit8 v1, v1, 0x1

    goto :goto_81

    .line 438
    :cond_8b
    and-int/lit16 v1, v4, 0xff

    if-eqz v1, :cond_92

    .line 439
    add-int/lit8 v3, v3, 0x1

    .line 440
    goto :goto_43

    .line 442
    :cond_92
    add-int/lit8 v1, v3, 0x8

    add-int v4, v3, v5

    add-int/lit8 v4, v4, -0x1

    invoke-static {v8, v1, v4}, Lcom/gen5w/launcher/svc/KmRoad$Tyres;->find([BII)Ljava/lang/String;

    move-result-object v1

    .line 443
    if-eqz v1, :cond_aa

    .line 444
    invoke-virtual {v1}, Ljava/lang/String;->length()I
    :try_end_a1
    .catch Ljava/lang/Throwable; {:try_start_12 .. :try_end_a1} :catch_b0
    .catchall {:try_start_12 .. :try_end_a1} :catchall_cd

    move-result v2

    if-nez v2, :cond_a8

    .line 457
    :goto_a4
    invoke-static {v6}, Lcom/gen5w/launcher/svc/HomeSwitcher;->closeSocketQuietly(Landroid/net/LocalSocket;)V

    .line 459
    :goto_a7
    return-object v0

    :cond_a8
    move-object v0, v1

    .line 444
    goto :goto_a4

    .line 446
    :cond_aa
    add-int/2addr v3, v5

    .line 447
    goto :goto_43

    .line 457
    :cond_ac
    invoke-static {v6}, Lcom/gen5w/launcher/svc/HomeSwitcher;->closeSocketQuietly(Landroid/net/LocalSocket;)V

    goto :goto_a7

    .line 454
    :catch_b0
    move-exception v1

    .line 455
    :try_start_b1
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[road] vehicle: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_c9
    .catchall {:try_start_b1 .. :try_end_c9} :catchall_cd

    .line 457
    invoke-static {v6}, Lcom/gen5w/launcher/svc/HomeSwitcher;->closeSocketQuietly(Landroid/net/LocalSocket;)V

    goto :goto_a7

    :catchall_cd
    move-exception v0

    invoke-static {v6}, Lcom/gen5w/launcher/svc/HomeSwitcher;->closeSocketQuietly(Landroid/net/LocalSocket;)V

    .line 458
    throw v0
.end method

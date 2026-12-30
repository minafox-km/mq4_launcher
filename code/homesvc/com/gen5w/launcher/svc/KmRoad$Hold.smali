.class final Lcom/gen5w/launcher/svc/KmRoad$Hold;
.super Ljava/lang/Object;
.source "KmRoad.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/svc/KmRoad;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Hold"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/svc/KmRoad$Hold$Gaps;
    }
.end annotation


# static fields
.field private static final FAST:I = 0x5

.field private static final GAPS:Lcom/gen5w/launcher/svc/KmRoad$Hold$Gaps;

.field static volatile drive:I

.field private static driven:Z

.field private static ear:Ljava/lang/Thread;

.field private static noted:I

.field static volatile now:I

.field private static speedAt:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    const/4 v0, -0x1

    .line 492
    sput v0, Lcom/gen5w/launcher/svc/KmRoad$Hold;->now:I

    .line 494
    sput v0, Lcom/gen5w/launcher/svc/KmRoad$Hold;->drive:I

    .line 496
    sput v0, Lcom/gen5w/launcher/svc/KmRoad$Hold;->noted:I

    .line 497
    new-instance v0, Lcom/gen5w/launcher/svc/KmRoad$Hold$Gaps;

    invoke-direct {v0}, Lcom/gen5w/launcher/svc/KmRoad$Hold$Gaps;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/svc/KmRoad$Hold;->GAPS:Lcom/gen5w/launcher/svc/KmRoad$Hold$Gaps;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 503
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 504
    return-void
.end method

.method static synthetic access$1000()Z
    .registers 1

    .prologue
    .line 491
    invoke-static {}, Lcom/gen5w/launcher/svc/KmRoad$Hold;->more()Z

    move-result v0

    return v0
.end method

.method static synthetic access$1100()V
    .registers 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 491
    invoke-static {}, Lcom/gen5w/launcher/svc/KmRoad$Hold;->listen()V

    return-void
.end method

.method static synthetic access$1200(I)V
    .registers 1

    .prologue
    .line 491
    invoke-static {p0}, Lcom/gen5w/launcher/svc/KmRoad$Hold;->told(I)V

    return-void
.end method

.method static synthetic access$1300()Lcom/gen5w/launcher/svc/KmRoad$Hold$Gaps;
    .registers 1

    .prologue
    .line 491
    sget-object v0, Lcom/gen5w/launcher/svc/KmRoad$Hold;->GAPS:Lcom/gen5w/launcher/svc/KmRoad$Hold$Gaps;

    return-object v0
.end method

.method static drives(F)Z
    .registers 2

    .prologue
    .line 542
    const/high16 v0, 0x40a00000    # 5.0f

    cmpl-float v0, p0, v0

    if-lez v0, :cond_e

    const/high16 v0, 0x43c80000    # 400.0f

    cmpg-float v0, p0, v0

    if-gez v0, :cond_e

    const/4 v0, 0x1

    :goto_d
    return v0

    :cond_e
    const/4 v0, 0x0

    goto :goto_d
.end method

.method static find([BII)I
    .registers 7

    .prologue
    const/4 v0, -0x1

    .line 701
    sub-int v1, p2, p1

    const/16 v2, 0xe

    if-lt v1, v2, :cond_f

    aget-byte v1, p0, p1

    and-int/lit16 v1, v1, 0xff

    const/16 v2, 0xc7

    if-eq v1, v2, :cond_10

    .line 710
    :cond_f
    return v0

    .line 705
    :cond_10
    add-int/lit8 v1, p1, 0x3

    :goto_12
    add-int/lit8 v2, v1, 0xb

    if-gt v2, p2, :cond_f

    add-int/lit8 v2, v1, 0x2

    aget-byte v2, p0, v2

    const/16 v3, 0x8

    if-ne v2, v3, :cond_f

    .line 706
    aget-byte v2, p0, v1

    if-nez v2, :cond_30

    add-int/lit8 v2, v1, 0x1

    aget-byte v2, p0, v2

    const/16 v3, 0x54

    if-ne v2, v3, :cond_30

    .line 707
    add-int/lit8 v0, v1, 0x6

    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    .line 705
    :cond_30
    add-int/lit8 v1, v1, 0xb

    goto :goto_12
.end method

.method static declared-synchronized follow()V
    .registers 3

    .prologue
    .line 511
    const-class v1, Lcom/gen5w/launcher/svc/KmRoad$Hold;

    monitor-enter v1

    :try_start_3
    sget-object v0, Lcom/gen5w/launcher/svc/KmRoad$Hold;->ear:Ljava/lang/Thread;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_1e

    if-eqz v0, :cond_9

    .line 531
    :goto_7
    monitor-exit v1

    return-void

    .line 514
    :cond_9
    :try_start_9
    new-instance v0, Lcom/gen5w/launcher/svc/KmRoad$Hold$1;

    const-string v2, "km-road-hold"

    invoke-direct {v0, v2}, Lcom/gen5w/launcher/svc/KmRoad$Hold$1;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/gen5w/launcher/svc/KmRoad$Hold;->ear:Ljava/lang/Thread;

    .line 529
    sget-object v0, Lcom/gen5w/launcher/svc/KmRoad$Hold;->ear:Ljava/lang/Thread;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 530
    sget-object v0, Lcom/gen5w/launcher/svc/KmRoad$Hold;->ear:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_1d
    .catchall {:try_start_9 .. :try_end_1d} :catchall_1e

    goto :goto_7

    .line 511
    :catchall_1e
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method static gaps()Ljava/lang/String;
    .registers 1

    .prologue
    .line 547
    sget-object v0, Lcom/gen5w/launcher/svc/KmRoad$Hold;->GAPS:Lcom/gen5w/launcher/svc/KmRoad$Hold$Gaps;

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/KmRoad$Hold$Gaps;->tell()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static listen()V
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v4, 0x1

    const/4 v2, -0x1

    const/4 v14, 0x2

    const/4 v1, 0x0

    .line 560
    new-instance v7, Landroid/net/LocalSocket;

    invoke-direct {v7}, Landroid/net/LocalSocket;-><init>()V

    .line 562
    :try_start_9
    new-instance v0, Landroid/net/LocalSocketAddress;

    const-string v3, "hscan_mux"

    sget-object v5, Landroid/net/LocalSocketAddress$Namespace;->ABSTRACT:Landroid/net/LocalSocketAddress$Namespace;

    invoke-direct {v0, v3, v5}, Landroid/net/LocalSocketAddress;-><init>(Ljava/lang/String;Landroid/net/LocalSocketAddress$Namespace;)V

    invoke-virtual {v7, v0}, Landroid/net/LocalSocket;->connect(Landroid/net/LocalSocketAddress;)V

    .line 563
    const/16 v0, 0x1388

    invoke-virtual {v7, v0}, Landroid/net/LocalSocket;->setSoTimeout(I)V

    .line 564
    invoke-virtual {v7}, Landroid/net/LocalSocket;->getInputStream()Ljava/io/InputStream;

    move-result-object v8

    .line 565
    const v0, 0x8000

    new-array v9, v0, [B

    move v0, v1

    .line 567
    :goto_24
    # getter for: Lcom/gen5w/launcher/svc/KmRoad;->CLIENTS:Ljava/util/List;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmRoad;->access$100()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_160

    array-length v3, v9

    sub-int/2addr v3, v0

    invoke-virtual {v8, v9, v0, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v3

    if-lez v3, :cond_160

    .line 568
    add-int v10, v0, v3

    move v5, v1

    .line 570
    :goto_39
    sub-int v0, v10, v5

    const/16 v3, 0x8

    if-lt v0, v3, :cond_6a

    .line 571
    aget-byte v0, v9, v5

    and-int/lit16 v0, v0, 0xff

    const/16 v3, 0xff

    if-eq v0, v3, :cond_53

    move v6, v1

    .line 572
    :goto_48
    const/16 v0, 0xa

    if-lt v6, v0, :cond_50

    const/16 v0, 0x1008

    if-le v6, v0, :cond_66

    .line 573
    :cond_50
    add-int/lit8 v5, v5, 0x1

    .line 574
    goto :goto_39

    .line 571
    :cond_53
    add-int/lit8 v0, v5, 0x6

    aget-byte v0, v9, v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    add-int/lit8 v3, v5, 0x7

    aget-byte v3, v9, v3

    and-int/lit16 v3, v3, 0xff

    or-int/2addr v0, v3

    add-int/lit8 v0, v0, 0x8

    move v6, v0

    goto :goto_48

    .line 576
    :cond_66
    sub-int v0, v10, v5

    if-ge v0, v6, :cond_af

    .line 611
    :cond_6a
    sub-int v0, v10, v5

    .line 612
    const/4 v3, 0x0

    invoke-static {v9, v5, v9, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 613
    array-length v3, v9

    if-ne v0, v3, :cond_74

    move v0, v1

    .line 617
    :cond_74
    sget v3, Lcom/gen5w/launcher/svc/KmRoad$Hold;->now:I

    if-ne v3, v14, :cond_a3

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v10

    sget-wide v12, Lcom/gen5w/launcher/svc/KmRoad$Hold;->speedAt:J

    sub-long/2addr v10, v12

    const-wide/16 v12, 0x3e8

    cmp-long v3, v10, v12

    if-ltz v3, :cond_a3

    .line 618
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v10

    sput-wide v10, Lcom/gen5w/launcher/svc/KmRoad$Hold;->speedAt:J

    .line 619
    invoke-static {}, Lcom/gen5w/launcher/svc/KmSpeed;->now()F

    move-result v3

    invoke-static {v3}, Lcom/gen5w/launcher/svc/KmRoad$Hold;->drives(F)Z

    move-result v3

    if-eqz v3, :cond_a3

    .line 620
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v5, "[road] hold: said while driving, not shown"

    invoke-virtual {v3, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 621
    const/4 v3, 0x1

    sput-boolean v3, Lcom/gen5w/launcher/svc/KmRoad$Hold;->driven:Z

    .line 622
    const/4 v3, -0x1

    invoke-static {v3}, Lcom/gen5w/launcher/svc/KmRoad$Hold;->told(I)V

    .line 626
    :cond_a3
    const-wide/16 v10, 0x78

    invoke-static {v10, v11}, Landroid/os/SystemClock;->sleep(J)V
    :try_end_a8
    .catchall {:try_start_9 .. :try_end_a8} :catchall_aa

    goto/16 :goto_24

    .line 629
    :catchall_aa
    move-exception v0

    invoke-static {v7}, Lcom/gen5w/launcher/svc/HomeSwitcher;->closeSocketQuietly(Landroid/net/LocalSocket;)V

    .line 630
    throw v0

    .line 579
    :cond_af
    add-int/lit8 v0, v5, 0x8

    add-int v3, v5, v6

    add-int/lit8 v3, v3, -0x1

    :try_start_b5
    invoke-static {v9, v0, v3}, Lcom/gen5w/launcher/svc/KmRoad$Hold;->find([BII)I

    move-result v11

    .line 580
    add-int/lit8 v0, v5, 0x8

    add-int v3, v5, v6

    add-int/lit8 v3, v3, -0x1

    invoke-static {v9, v0, v3}, Lcom/gen5w/launcher/svc/KmRoad$Hold;->mode([BII)I

    move-result v12

    .line 581
    if-gez v11, :cond_c7

    if-ltz v12, :cond_158

    :cond_c7
    move v0, v5

    move v3, v1

    .line 583
    :goto_c9
    add-int v13, v5, v6

    if-ge v0, v13, :cond_d3

    .line 584
    aget-byte v13, v9, v0

    xor-int/2addr v3, v13

    .line 583
    add-int/lit8 v0, v0, 0x1

    goto :goto_c9

    .line 586
    :cond_d3
    and-int/lit16 v0, v3, 0xff

    if-eqz v0, :cond_db

    .line 587
    add-int/lit8 v5, v5, 0x1

    .line 588
    goto/16 :goto_39

    .line 590
    :cond_db
    if-eq v12, v14, :cond_e3

    const/4 v0, 0x3

    if-eq v12, v0, :cond_e3

    const/4 v0, 0x5

    if-ne v12, v0, :cond_10b

    .line 591
    :cond_e3
    # getter for: Lcom/gen5w/launcher/svc/KmRoad;->TELL:Ljava/lang/Object;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmRoad;->access$1400()Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3
    :try_end_e8
    .catchall {:try_start_b5 .. :try_end_e8} :catchall_aa

    .line 592
    :try_start_e8
    sget v0, Lcom/gen5w/launcher/svc/KmRoad$Hold;->drive:I

    if-eq v12, v0, :cond_10a

    .line 593
    sput v12, Lcom/gen5w/launcher/svc/KmRoad$Hold;->drive:I

    .line 594
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "D|"

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v12, "\n"

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lcom/gen5w/launcher/svc/KmRoad;->send(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmRoad;->access$1500(Ljava/lang/String;)V

    .line 596
    :cond_10a
    monitor-exit v3
    :try_end_10b
    .catchall {:try_start_e8 .. :try_end_10b} :catchall_15b

    .line 598
    :cond_10b
    if-ltz v11, :cond_158

    .line 599
    :try_start_10d
    sget v0, Lcom/gen5w/launcher/svc/KmRoad$Hold;->noted:I

    if-eq v11, v0, :cond_13a

    const/4 v0, 0x4

    if-eq v11, v0, :cond_13a

    const/16 v0, 0x20

    if-eq v11, v0, :cond_13a

    const/16 v0, 0x30

    if-eq v11, v0, :cond_13a

    .line 600
    sput v11, Lcom/gen5w/launcher/svc/KmRoad$Hold;->noted:I

    .line 601
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "[road] hold value "

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v11}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 603
    :cond_13a
    invoke-static {v11}, Lcom/gen5w/launcher/svc/KmRoad$Hold;->of(I)I

    move-result v0

    .line 604
    sget-object v3, Lcom/gen5w/launcher/svc/KmRoad$Hold;->GAPS:Lcom/gen5w/launcher/svc/KmRoad$Hold$Gaps;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    invoke-virtual {v3, v0, v12, v13}, Lcom/gen5w/launcher/svc/KmRoad$Hold$Gaps;->heard(IJ)V

    .line 605
    sget-boolean v3, Lcom/gen5w/launcher/svc/KmRoad$Hold;->driven:Z

    if-eqz v3, :cond_15e

    if-ne v0, v14, :cond_15e

    move v3, v4

    :goto_14e
    sput-boolean v3, Lcom/gen5w/launcher/svc/KmRoad$Hold;->driven:Z

    .line 606
    sget-boolean v3, Lcom/gen5w/launcher/svc/KmRoad$Hold;->driven:Z

    if-eqz v3, :cond_155

    move v0, v2

    :cond_155
    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmRoad$Hold;->told(I)V
    :try_end_158
    .catchall {:try_start_10d .. :try_end_158} :catchall_aa

    .line 609
    :cond_158
    add-int/2addr v5, v6

    .line 610
    goto/16 :goto_39

    .line 596
    :catchall_15b
    move-exception v0

    :try_start_15c
    monitor-exit v3
    :try_end_15d
    .catchall {:try_start_15c .. :try_end_15d} :catchall_15b

    :try_start_15d
    throw v0
    :try_end_15e
    .catchall {:try_start_15d .. :try_end_15e} :catchall_aa

    :cond_15e
    move v3, v1

    .line 605
    goto :goto_14e

    .line 629
    :cond_160
    invoke-static {v7}, Lcom/gen5w/launcher/svc/HomeSwitcher;->closeSocketQuietly(Landroid/net/LocalSocket;)V

    .line 631
    return-void
.end method

.method static mode([BII)I
    .registers 7

    .prologue
    const/4 v0, -0x1

    .line 638
    sub-int v1, p2, p1

    const/16 v2, 0xe

    if-lt v1, v2, :cond_f

    aget-byte v1, p0, p1

    and-int/lit16 v1, v1, 0xff

    const/16 v2, 0xc7

    if-eq v1, v2, :cond_10

    .line 647
    :cond_f
    return v0

    .line 642
    :cond_10
    add-int/lit8 v1, p1, 0x3

    :goto_12
    add-int/lit8 v2, v1, 0xb

    if-gt v2, p2, :cond_f

    add-int/lit8 v2, v1, 0x2

    aget-byte v2, p0, v2

    const/16 v3, 0x8

    if-ne v2, v3, :cond_f

    .line 643
    aget-byte v2, p0, v1

    if-nez v2, :cond_30

    add-int/lit8 v2, v1, 0x1

    aget-byte v2, p0, v2

    const/16 v3, 0x32

    if-ne v2, v3, :cond_30

    .line 644
    add-int/lit8 v0, v1, 0x8

    aget-byte v0, p0, v0

    and-int/lit8 v0, v0, 0xf

    .line 642
    :cond_30
    add-int/lit8 v1, v1, 0xb

    goto :goto_12
.end method

.method private static declared-synchronized more()Z
    .registers 2

    .prologue
    .line 534
    const-class v1, Lcom/gen5w/launcher/svc/KmRoad$Hold;

    monitor-enter v1

    :try_start_3
    # getter for: Lcom/gen5w/launcher/svc/KmRoad;->CLIENTS:Ljava/util/List;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmRoad;->access$100()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 535
    const/4 v0, 0x0

    sput-object v0, Lcom/gen5w/launcher/svc/KmRoad$Hold;->ear:Ljava/lang/Thread;
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_15

    .line 536
    const/4 v0, 0x0

    .line 538
    :goto_11
    monitor-exit v1

    return v0

    :cond_13
    const/4 v0, 0x1

    goto :goto_11

    .line 534
    :catchall_15
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method static of(I)I
    .registers 2

    .prologue
    .line 507
    const/16 v0, 0x30

    if-ne p0, v0, :cond_6

    const/4 v0, 0x1

    :goto_5
    return v0

    :cond_6
    const/16 v0, 0x20

    if-ne p0, v0, :cond_c

    const/4 v0, 0x2

    goto :goto_5

    :cond_c
    const/4 v0, 0x0

    goto :goto_5
.end method

.method private static told(I)V
    .registers 4

    .prologue
    .line 551
    # getter for: Lcom/gen5w/launcher/svc/KmRoad;->TELL:Ljava/lang/Object;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmRoad;->access$1400()Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 552
    :try_start_5
    sget v0, Lcom/gen5w/launcher/svc/KmRoad$Hold;->now:I

    if-eq p0, v0, :cond_27

    .line 553
    sput p0, Lcom/gen5w/launcher/svc/KmRoad$Hold;->now:I

    .line 554
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "A|"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lcom/gen5w/launcher/svc/KmRoad;->send(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmRoad;->access$1500(Ljava/lang/String;)V

    .line 556
    :cond_27
    monitor-exit v1

    .line 557
    return-void

    .line 556
    :catchall_29
    move-exception v0

    monitor-exit v1
    :try_end_2b
    .catchall {:try_start_5 .. :try_end_2b} :catchall_29

    throw v0
.end method

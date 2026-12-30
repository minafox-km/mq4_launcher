.class final Lcom/gen5w/launcher/svc/KmPhone$Small;
.super Ljava/lang/Object;
.source "KmPhone.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/svc/KmPhone;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Small"
.end annotation


# static fields
.field private static final AGAIN:J = 0x258L

.field static final BACK:I = 0x2

.field private static final CALL:Ljava/util/regex/Pattern;

.field static final FREE:I = 0x3

.field static final HOLD:I = 0x1

.field private static final IN:I = 0x2

.field private static final MOVING:I = 0x3

.field private static final NEW:I = 0x1

.field private static final NONE:I = 0x0

.field static final NOTHING:I = 0x0

.field private static final OUT:I = 0x4

.field private static final OWNER:Ljava/util/regex/Pattern;

.field private static final SAID:J = 0xbb8L

.field private static final SOON:J = 0xfa0L

.field private static final STEPS:J = 0x708L

.field private static final SURELY:J = 0x9c4L

.field private static final TRIES:I = 0x3

.field private static final VOICE:Ljava/util/regex/Pattern;

.field private static final WHOLE:J = 0x12cL


# instance fields
.field private againAt:J

.field private askedAt:J

.field volatile asking:Z

.field private at:J

.field private bornAt:J

.field private calling:Z

.field private coveredAt:J

.field private early:Z

.field guarded:Z

.field private kept:Ljava/lang/String;

.field private large:Z

.field private moved:Z

.field private over:Z

.field private own:Z

.field private phase:I

.field private phone:Z

.field private phoneAt:J

.field private self:Z

.field private selfAt:J

.field private set:Z

.field private setAt:J

.field private spoke:Z

.field told:Ljava/lang/String;

.field private tries:I

.field private voice:Z

.field private voiceAt:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 385
    const-string v0, "onModeChanged\\(\\) prev phoneCall : \\d cur phoneCall : (\\d)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/svc/KmPhone$Small;->CALL:Ljava/util/regex/Pattern;

    .line 386
    const-string v0, "onModeChanged\\(\\) prev pre_speech : \\d cur speech : (\\d)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/svc/KmPhone$Small;->VOICE:Ljava/util/regex/Pattern;

    .line 387
    const-string v0, "onModeChanged\\(\\) prev screen : \\d cur screen : (\\d)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/svc/KmPhone$Small;->OWNER:Ljava/util/regex/Pattern;

    return-void
.end method

.method constructor <init>()V
    .registers 2

    .prologue
    .line 384
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 415
    const/4 v0, 0x0

    iput v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->phase:I

    .line 418
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->over:Z

    .line 442
    const-string v0, "end"

    iput-object v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->told:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$200(Lcom/gen5w/launcher/svc/KmPhone$Small;)Z
    .registers 2

    .prologue
    .line 384
    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->own:Z

    return v0
.end method

.method static synthetic access$300(Lcom/gen5w/launcher/svc/KmPhone$Small;)I
    .registers 2

    .prologue
    .line 384
    iget v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->phase:I

    return v0
.end method

.method static synthetic access$400(Lcom/gen5w/launcher/svc/KmPhone$Small;)J
    .registers 3

    .prologue
    .line 384
    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->voiceAt:J

    return-wide v0
.end method

.method private leave()I
    .registers 7

    .prologue
    const-wide/16 v4, 0x0

    const/4 v1, 0x0

    .line 523
    iput v1, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->phase:I

    .line 524
    iput-boolean v1, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->asking:Z

    .line 525
    const-string v0, "end"

    iput-object v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->told:Ljava/lang/String;

    .line 526
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->kept:Ljava/lang/String;

    if-nez v0, :cond_19

    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->early:Z

    if-nez v0, :cond_19

    iget-wide v2, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->askedAt:J

    cmp-long v0, v2, v4

    if-eqz v0, :cond_27

    :cond_19
    const/4 v0, 0x1

    .line 527
    :goto_1a
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->kept:Ljava/lang/String;

    .line 528
    iput-boolean v1, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->early:Z

    .line 529
    iput-wide v4, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->askedAt:J

    iput-wide v4, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->againAt:J

    .line 530
    if-eqz v0, :cond_26

    const/4 v1, 0x3

    :cond_26
    return v1

    :cond_27
    move v0, v1

    .line 526
    goto :goto_1a
.end method

.method private said()Ljava/lang/String;
    .registers 2

    .prologue
    .line 489
    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->own:Z

    if-eqz v0, :cond_7

    const-string v0, "dial"

    :goto_6
    return-object v0

    :cond_7
    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->voice:Z

    if-eqz v0, :cond_e

    const-string v0, "talk"

    goto :goto_6

    :cond_e
    const-string v0, "ring"

    goto :goto_6
.end method


# virtual methods
.method declared-synchronized busy()Z
    .registers 7

    .prologue
    const-wide/16 v4, 0x0

    const/4 v0, 0x1

    .line 498
    monitor-enter p0

    :try_start_4
    iget v1, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->phase:I

    if-eq v1, v0, :cond_1e

    iget v1, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->phase:I

    const/4 v2, 0x3

    if-eq v1, v2, :cond_1e

    iget v1, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->phase:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_20

    iget-wide v2, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->at:J

    cmp-long v1, v2, v4

    if-nez v1, :cond_1e

    iget-wide v2, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->againAt:J
    :try_end_1a
    .catchall {:try_start_4 .. :try_end_1a} :catchall_22

    cmp-long v1, v2, v4

    if-eqz v1, :cond_20

    :cond_1e
    :goto_1e
    monitor-exit p0

    return v0

    :cond_20
    const/4 v0, 0x0

    goto :goto_1e

    :catchall_22
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized calling()Z
    .registers 2

    .prologue
    .line 511
    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->calling:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return v0

    :catchall_5
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized covers(J)Z
    .registers 8

    .prologue
    .line 494
    monitor-enter p0

    :try_start_1
    invoke-virtual {p0}, Lcom/gen5w/launcher/svc/KmPhone$Small;->shown()Z

    move-result v0

    if-nez v0, :cond_1d

    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->calling:Z

    if-nez v0, :cond_20

    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->coveredAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_20

    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->coveredAt:J
    :try_end_15
    .catchall {:try_start_1 .. :try_end_15} :catchall_22

    sub-long v0, p1, v0

    const-wide/16 v2, 0x1388

    cmp-long v0, v0, v2

    if-gez v0, :cond_20

    :cond_1d
    const/4 v0, 0x1

    :goto_1e
    monitor-exit p0

    return v0

    :cond_20
    const/4 v0, 0x0

    goto :goto_1e

    :catchall_22
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized early()Z
    .registers 3

    .prologue
    const/4 v0, 0x1

    .line 503
    monitor-enter p0

    :try_start_2
    iget-boolean v1, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->calling:Z

    if-eqz v1, :cond_1a

    iget-boolean v1, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->spoke:Z

    if-eqz v1, :cond_1a

    iget-boolean v1, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->voice:Z

    if-nez v1, :cond_1a

    iget-boolean v1, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->early:Z

    if-nez v1, :cond_1a

    iget v1, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->phase:I

    if-nez v1, :cond_1a

    iget-boolean v1, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->over:Z
    :try_end_18
    .catchall {:try_start_2 .. :try_end_18} :catchall_21

    if-nez v1, :cond_1d

    .line 504
    :cond_1a
    const/4 v0, 0x0

    .line 507
    :goto_1b
    monitor-exit p0

    return v0

    .line 506
    :cond_1d
    const/4 v1, 0x1

    :try_start_1e
    iput-boolean v1, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->early:Z
    :try_end_20
    .catchall {:try_start_1e .. :try_end_20} :catchall_21

    goto :goto_1b

    .line 503
    :catchall_21
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized large()V
    .registers 2

    .prologue
    .line 519
    monitor-enter p0

    const/4 v0, 0x1

    :try_start_2
    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->large:Z
    :try_end_4
    .catchall {:try_start_2 .. :try_end_4} :catchall_6

    .line 520
    monitor-exit p0

    return-void

    .line 519
    :catchall_6
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized line(Ljava/lang/String;)Z
    .registers 7

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 446
    monitor-enter p0

    :try_start_3
    const-string v2, "cur screen : "

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_35

    .line 447
    sget-object v2, Lcom/gen5w/launcher/svc/KmPhone$Small;->OWNER:Ljava/util/regex/Pattern;

    invoke-virtual {v2, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    .line 448
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_31

    iget-boolean v3, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->phone:Z

    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    const-string v4, "1"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eq v3, v2, :cond_31

    .line 449
    iget-boolean v2, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->phone:Z

    if-nez v2, :cond_33

    :goto_2a
    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->phone:Z

    .line 450
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->moved:Z

    .line 451
    iget-boolean v1, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->calling:Z
    :try_end_31
    .catchall {:try_start_3 .. :try_end_31} :catchall_75

    .line 481
    :cond_31
    :goto_31
    monitor-exit p0

    return v1

    :cond_33
    move v0, v1

    .line 449
    goto :goto_2a

    .line 455
    :cond_35
    :try_start_35
    const-string v2, "setDisplay surfaceHolder"

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_43

    .line 456
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->set:Z

    .line 457
    iget-boolean v1, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->calling:Z

    goto :goto_31

    .line 459
    :cond_43
    const-string v2, "start DipoActivity"

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_51

    .line 460
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->self:Z

    .line 461
    iget-boolean v1, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->calling:Z

    goto :goto_31

    .line 463
    :cond_51
    sget-object v2, Lcom/gen5w/launcher/svc/KmPhone$Small;->CALL:Ljava/util/regex/Pattern;

    invoke-virtual {v2, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    .line 464
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_78

    .line 465
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "1"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 466
    iget-boolean v3, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->calling:Z

    if-eq v2, v3, :cond_6d

    move v1, v0

    .line 467
    :cond_6d
    if-eqz v1, :cond_72

    .line 468
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->spoke:Z

    .line 470
    :cond_72
    iput-boolean v2, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->calling:Z
    :try_end_74
    .catchall {:try_start_35 .. :try_end_74} :catchall_75

    goto :goto_31

    .line 446
    :catchall_75
    move-exception v0

    monitor-exit p0

    throw v0

    .line 473
    :cond_78
    :try_start_78
    sget-object v2, Lcom/gen5w/launcher/svc/KmPhone$Small;->VOICE:Ljava/util/regex/Pattern;

    invoke-virtual {v2, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    .line 474
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_31

    .line 475
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "1"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    .line 476
    iget-boolean v2, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->voice:Z

    if-ne v3, v2, :cond_9b

    iget-boolean v2, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->calling:Z

    if-eqz v2, :cond_a9

    iget-boolean v2, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->spoke:Z

    if-nez v2, :cond_a9

    :cond_9b
    move v2, v0

    .line 477
    :goto_9c
    iput-boolean v3, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->voice:Z

    .line 478
    const/4 v3, 0x1

    iput-boolean v3, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->spoke:Z

    .line 479
    if-eqz v2, :cond_ab

    iget-boolean v2, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->calling:Z
    :try_end_a5
    .catchall {:try_start_78 .. :try_end_a5} :catchall_75

    if-eqz v2, :cond_ab

    :goto_a7
    move v1, v0

    goto :goto_31

    :cond_a9
    move v2, v1

    .line 476
    goto :goto_9c

    :cond_ab
    move v0, v1

    .line 479
    goto :goto_a7
.end method

.method declared-synchronized opened()Z
    .registers 2

    .prologue
    .line 515
    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->large:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return v0

    :catchall_5
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized shown()Z
    .registers 3

    .prologue
    .line 485
    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->told:Ljava/lang/String;

    const-string v1, "end"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_10

    move-result v0

    if-nez v0, :cond_e

    const/4 v0, 0x1

    :goto_c
    monitor-exit p0

    return v0

    :cond_e
    const/4 v0, 0x0

    goto :goto_c

    :catchall_10
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized step(JZZZZLjava/lang/String;)I
    .registers 15

    .prologue
    .line 535
    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->moved:Z

    if-eqz v0, :cond_7

    .line 536
    iput-wide p1, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->phoneAt:J

    .line 538
    :cond_7
    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->set:Z

    if-eqz v0, :cond_d

    .line 539
    iput-wide p1, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->setAt:J

    .line 541
    :cond_d
    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->self:Z

    if-eqz v0, :cond_13

    .line 542
    iput-wide p1, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->selfAt:J

    .line 544
    :cond_13
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->self:Z

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->set:Z

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->moved:Z

    .line 545
    invoke-virtual {p0}, Lcom/gen5w/launcher/svc/KmPhone$Small;->shown()Z

    move-result v0

    if-eqz v0, :cond_22

    .line 546
    iput-wide p1, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->coveredAt:J

    .line 548
    :cond_22
    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->calling:Z

    if-eqz v0, :cond_2a

    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->voice:Z

    if-nez v0, :cond_3b

    .line 549
    :cond_2a
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->voiceAt:J

    .line 553
    :cond_2e
    :goto_2e
    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->calling:Z

    if-nez v0, :cond_49

    .line 554
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->over:Z

    .line 555
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/KmPhone$Small;->leave()I
    :try_end_38
    .catchall {:try_start_1 .. :try_end_38} :catchall_46

    move-result v0

    .line 647
    :goto_39
    monitor-exit p0

    return v0

    .line 550
    :cond_3b
    :try_start_3b
    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->voiceAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_2e

    .line 551
    iput-wide p1, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->voiceAt:J
    :try_end_45
    .catchall {:try_start_3b .. :try_end_45} :catchall_46

    goto :goto_2e

    .line 535
    :catchall_46
    move-exception v0

    monitor-exit p0

    throw v0

    .line 557
    :cond_49
    :try_start_49
    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->over:Z

    if-eqz v0, :cond_6b

    .line 558
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->over:Z

    .line 559
    iput-wide p1, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->bornAt:J

    .line 560
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->againAt:J

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->askedAt:J

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->at:J

    .line 561
    const/4 v0, 0x0

    iput v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->tries:I

    .line 562
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->coveredAt:J

    .line 563
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->large:Z

    .line 564
    if-eqz p4, :cond_76

    if-eqz p5, :cond_76

    const/4 v0, 0x1

    :goto_69
    iput v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->phase:I

    .line 566
    :cond_6b
    iget v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->phase:I

    if-eqz v0, :cond_71

    if-nez p5, :cond_78

    .line 567
    :cond_71
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/KmPhone$Small;->leave()I

    move-result v0

    goto :goto_39

    .line 564
    :cond_76
    const/4 v0, 0x0

    goto :goto_69

    .line 569
    :cond_78
    iget v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->phase:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_c5

    .line 571
    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->spoke:Z

    if-eqz v0, :cond_a3

    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->voice:Z

    if-eqz v0, :cond_a3

    const/4 v0, 0x1

    :goto_86
    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->own:Z

    .line 572
    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->own:Z

    if-eqz v0, :cond_90

    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->guarded:Z

    if-eqz v0, :cond_9e

    :cond_90
    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->spoke:Z

    if-nez v0, :cond_a5

    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->bornAt:J

    sub-long v0, p1, v0

    const-wide/16 v2, 0x5dc

    cmp-long v0, v0, v2

    if-lez v0, :cond_a5

    .line 573
    :cond_9e
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/KmPhone$Small;->leave()I

    move-result v0

    goto :goto_39

    .line 571
    :cond_a3
    const/4 v0, 0x0

    goto :goto_86

    .line 575
    :cond_a5
    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->spoke:Z

    if-nez v0, :cond_ab

    .line 576
    const/4 v0, 0x0

    goto :goto_39

    .line 578
    :cond_ab
    const/4 v0, 0x2

    iput v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->phase:I

    .line 579
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->asking:Z

    .line 580
    if-nez p7, :cond_b5

    const-string p7, ""

    :cond_b5
    iput-object p7, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->kept:Ljava/lang/String;

    .line 581
    if-eqz p6, :cond_c0

    const-string v0, "end"

    :goto_bb
    iput-object v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->told:Ljava/lang/String;

    .line 582
    const/4 v0, 0x1

    goto/16 :goto_39

    .line 581
    :cond_c0
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/KmPhone$Small;->said()Ljava/lang/String;

    move-result-object v0

    goto :goto_bb

    .line 584
    :cond_c5
    if-eqz p3, :cond_d1

    .line 586
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->kept:Ljava/lang/String;

    .line 587
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->early:Z

    .line 588
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->againAt:J

    .line 590
    :cond_d1
    iget v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->phase:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1bf

    if-eqz p3, :cond_1bf

    .line 591
    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->at:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_e6

    .line 592
    iput-wide p1, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->at:J

    .line 593
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->askedAt:J

    .line 595
    :cond_e6
    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->at:J

    iget-wide v2, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->bornAt:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xfa0

    cmp-long v0, v0, v2

    if-lez v0, :cond_108

    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->selfAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_144

    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->at:J

    iget-wide v2, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->selfAt:J

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    const-wide/16 v2, 0xbb8

    cmp-long v0, v0, v2

    if-gez v0, :cond_144

    :cond_108
    const/4 v0, 0x1

    .line 596
    :goto_109
    iget-boolean v1, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->large:Z

    if-nez v1, :cond_119

    if-nez v0, :cond_146

    iget-wide v2, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->at:J

    sub-long v2, p1, v2

    const-wide/16 v4, 0x190

    cmp-long v1, v2, v4

    if-ltz v1, :cond_146

    .line 597
    :cond_119
    const/4 v0, 0x4

    iput v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->phase:I

    .line 636
    :cond_11c
    :goto_11c
    if-nez p6, :cond_123

    iget v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->phase:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_1fe

    :cond_123
    const-string v0, "end"

    :goto_125
    iput-object v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->told:Ljava/lang/String;

    .line 637
    iget v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->phase:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_204

    if-nez p3, :cond_204

    if-eqz p7, :cond_204

    if-nez p6, :cond_204

    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->kept:Ljava/lang/String;

    invoke-virtual {p7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_204

    .line 639
    iput-object p7, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->kept:Ljava/lang/String;

    .line 640
    const-wide/16 v0, 0x258

    add-long/2addr v0, p1

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->againAt:J

    .line 641
    const/4 v0, 0x1

    goto/16 :goto_39

    .line 595
    :cond_144
    const/4 v0, 0x0

    goto :goto_109

    .line 598
    :cond_146
    if-nez p6, :cond_11c

    if-eqz v0, :cond_11c

    .line 600
    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->askedAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_19c

    .line 601
    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->phone:Z

    if-eqz v0, :cond_18f

    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->phoneAt:J

    sub-long v0, p1, v0

    const-wide/16 v2, 0x12c

    cmp-long v0, v0, v2

    if-ltz v0, :cond_18f

    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->setAt:J

    iget-wide v2, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->at:J

    const-wide/16 v4, 0x258

    sub-long/2addr v2, v4

    cmp-long v0, v0, v2

    if-ltz v0, :cond_18f

    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->setAt:J

    sub-long v0, p1, v0

    const-wide/16 v2, 0x12c

    cmp-long v0, v0, v2

    if-ltz v0, :cond_18f

    const/4 v0, 0x1

    .line 602
    :goto_176
    if-nez v0, :cond_182

    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->at:J

    sub-long v0, p1, v0

    const-wide/16 v2, 0x9c4

    cmp-long v0, v0, v2

    if-ltz v0, :cond_11c

    .line 603
    :cond_182
    iget v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->tries:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->tries:I

    const/4 v1, 0x3

    if-lt v0, v1, :cond_191

    .line 604
    const/4 v0, 0x4

    iput v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->phase:I

    goto :goto_11c

    .line 601
    :cond_18f
    const/4 v0, 0x0

    goto :goto_176

    .line 606
    :cond_191
    iput-wide p1, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->askedAt:J

    .line 607
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/KmPhone$Small;->said()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->told:Ljava/lang/String;

    .line 608
    const/4 v0, 0x1

    goto/16 :goto_39

    .line 611
    :cond_19c
    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->askedAt:J

    sub-long v0, p1, v0

    const-wide/16 v2, 0x708

    cmp-long v0, v0, v2

    if-ltz v0, :cond_11c

    .line 612
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->askedAt:J

    .line 613
    if-eqz p4, :cond_1ba

    .line 614
    const/4 v0, 0x3

    iput v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->phase:I

    .line 615
    iput-wide p1, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->at:J

    .line 616
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/KmPhone$Small;->said()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->told:Ljava/lang/String;

    .line 617
    const/4 v0, 0x2

    goto/16 :goto_39

    .line 619
    :cond_1ba
    const/4 v0, 0x4

    iput v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->phase:I

    goto/16 :goto_11c

    .line 621
    :cond_1bf
    iget v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->phase:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1cc

    .line 622
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->askedAt:J

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->at:J

    goto/16 :goto_11c

    .line 623
    :cond_1cc
    iget v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->phase:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1eb

    .line 624
    if-nez p3, :cond_1dc

    .line 625
    const/4 v0, 0x2

    iput v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->phase:I

    .line 626
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->at:J

    goto/16 :goto_11c

    .line 627
    :cond_1dc
    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->at:J

    sub-long v0, p1, v0

    const-wide/16 v2, 0x7d0

    cmp-long v0, v0, v2

    if-lez v0, :cond_11c

    .line 628
    const/4 v0, 0x4

    iput v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->phase:I

    goto/16 :goto_11c

    .line 630
    :cond_1eb
    iget v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->phase:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_11c

    if-nez p3, :cond_11c

    .line 631
    const/4 v0, 0x2

    iput v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->phase:I

    .line 632
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->at:J

    .line 633
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->large:Z

    goto/16 :goto_11c

    .line 636
    :cond_1fe
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/KmPhone$Small;->said()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_125

    .line 643
    :cond_204
    iget v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->phase:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_222

    if-nez p3, :cond_222

    if-nez p6, :cond_222

    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->againAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_222

    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->againAt:J

    cmp-long v0, p1, v0

    if-ltz v0, :cond_222

    .line 644
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Small;->againAt:J
    :try_end_21f
    .catchall {:try_start_49 .. :try_end_21f} :catchall_46

    .line 645
    const/4 v0, 0x1

    goto/16 :goto_39

    .line 647
    :cond_222
    const/4 v0, 0x0

    goto/16 :goto_39
.end method

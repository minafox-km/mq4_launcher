.class final Lcom/gen5w/launcher/svc/KmRoad$Hold$Gaps;
.super Ljava/lang/Object;
.source "KmRoad.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/svc/KmRoad$Hold;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Gaps"
.end annotation


# static fields
.field private static final STEPS:I = 0x4b0


# instance fields
.field private at:J

.field private final count:[I

.field private final many:[[I

.field private final most:[J

.field private final sum:[J

.field private was:I


# direct methods
.method constructor <init>()V
    .registers 4

    .prologue
    const/4 v2, 0x3

    .line 654
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 656
    const/16 v0, 0x4b1

    filled-new-array {v2, v0}, [I

    move-result-object v0

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[I

    iput-object v0, p0, Lcom/gen5w/launcher/svc/KmRoad$Hold$Gaps;->many:[[I

    .line 657
    new-array v0, v2, [J

    iput-object v0, p0, Lcom/gen5w/launcher/svc/KmRoad$Hold$Gaps;->sum:[J

    .line 658
    new-array v0, v2, [I

    iput-object v0, p0, Lcom/gen5w/launcher/svc/KmRoad$Hold$Gaps;->count:[I

    .line 659
    new-array v0, v2, [J

    iput-object v0, p0, Lcom/gen5w/launcher/svc/KmRoad$Hold$Gaps;->most:[J

    return-void
.end method


# virtual methods
.method declared-synchronized heard(IJ)V
    .registers 12

    .prologue
    .line 664
    monitor-enter p0

    :try_start_1
    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmRoad$Hold$Gaps;->at:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_47

    .line 665
    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmRoad$Hold$Gaps;->at:J

    sub-long v0, p2, v0

    .line 666
    iget-object v2, p0, Lcom/gen5w/launcher/svc/KmRoad$Hold$Gaps;->many:[[I

    iget v3, p0, Lcom/gen5w/launcher/svc/KmRoad$Hold$Gaps;->was:I

    aget-object v2, v2, v3

    const-wide/16 v4, 0x4b0

    const-wide/16 v6, 0x64

    div-long v6, v0, v6

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int v3, v4

    aget v4, v2, v3

    add-int/lit8 v4, v4, 0x1

    aput v4, v2, v3

    .line 667
    iget-object v2, p0, Lcom/gen5w/launcher/svc/KmRoad$Hold$Gaps;->sum:[J

    iget v3, p0, Lcom/gen5w/launcher/svc/KmRoad$Hold$Gaps;->was:I

    aget-wide v4, v2, v3

    add-long/2addr v4, v0

    aput-wide v4, v2, v3

    .line 668
    iget-object v2, p0, Lcom/gen5w/launcher/svc/KmRoad$Hold$Gaps;->count:[I

    iget v3, p0, Lcom/gen5w/launcher/svc/KmRoad$Hold$Gaps;->was:I

    aget v4, v2, v3

    add-int/lit8 v4, v4, 0x1

    aput v4, v2, v3

    .line 669
    iget-object v2, p0, Lcom/gen5w/launcher/svc/KmRoad$Hold$Gaps;->most:[J

    iget v3, p0, Lcom/gen5w/launcher/svc/KmRoad$Hold$Gaps;->was:I

    iget-object v4, p0, Lcom/gen5w/launcher/svc/KmRoad$Hold$Gaps;->most:[J

    iget v5, p0, Lcom/gen5w/launcher/svc/KmRoad$Hold$Gaps;->was:I

    aget-wide v4, v4, v5

    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    aput-wide v0, v2, v3

    .line 671
    :cond_47
    iput-wide p2, p0, Lcom/gen5w/launcher/svc/KmRoad$Hold$Gaps;->at:J

    .line 672
    iput p1, p0, Lcom/gen5w/launcher/svc/KmRoad$Hold$Gaps;->was:I
    :try_end_4b
    .catchall {:try_start_1 .. :try_end_4b} :catchall_4d

    .line 673
    monitor-exit p0

    return-void

    .line 664
    :catchall_4d
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized silence()V
    .registers 3

    .prologue
    .line 677
    monitor-enter p0

    const-wide/16 v0, 0x0

    :try_start_3
    iput-wide v0, p0, Lcom/gen5w/launcher/svc/KmRoad$Hold$Gaps;->at:J
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_7

    .line 678
    monitor-exit p0

    return-void

    .line 677
    :catchall_7
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized tell()Ljava/lang/String;
    .registers 15

    .prologue
    const-wide/16 v12, 0x3e7

    const/16 v10, 0x4b0

    const/4 v3, 0x0

    .line 682
    monitor-enter p0

    :try_start_6
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move v4, v3

    .line 683
    :goto_c
    const/4 v0, 0x3

    if-ge v4, v0, :cond_af

    .line 684
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmRoad$Hold$Gaps;->count:[I

    aget v0, v0, v4

    if-nez v0, :cond_19

    .line 683
    :goto_15
    add-int/lit8 v0, v4, 0x1

    move v4, v0

    goto :goto_c

    .line 687
    :cond_19
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmRoad$Hold$Gaps;->count:[I

    aget v0, v0, v4

    int-to-long v0, v0

    mul-long/2addr v0, v12

    add-long/2addr v0, v12

    const-wide/16 v6, 0x3e8

    div-long v6, v0, v6

    .line 689
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmRoad$Hold$Gaps;->many:[[I

    aget-object v0, v0, v4

    const/4 v1, 0x0

    aget v0, v0, v1

    int-to-long v0, v0

    move v2, v3

    :goto_2d
    cmp-long v8, v0, v6

    if-gez v8, :cond_3e

    if-ge v2, v10, :cond_3e

    .line 690
    add-int/lit8 v2, v2, 0x1

    .line 689
    iget-object v8, p0, Lcom/gen5w/launcher/svc/KmRoad$Hold$Gaps;->many:[[I

    aget-object v8, v8, v4

    aget v8, v8, v2

    int-to-long v8, v8

    add-long/2addr v0, v8

    goto :goto_2d

    .line 692
    :cond_3e
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-nez v0, :cond_a0

    const-string v0, ""

    :goto_46
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-nez v4, :cond_a3

    const-string v0, "off "

    :goto_4e
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/svc/KmRoad$Hold$Gaps;->count:[I

    aget v1, v1, v4

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "x, "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/svc/KmRoad$Hold$Gaps;->sum:[J

    aget-wide v6, v1, v4

    iget-object v1, p0, Lcom/gen5w/launcher/svc/KmRoad$Hold$Gaps;->count:[I

    aget v1, v1, v4

    int-to-long v8, v1

    div-long/2addr v6, v8

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ms, 99.9% "

    .line 693
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-ne v2, v10, :cond_ac

    const-string v0, "over "

    :goto_78
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    add-int/lit8 v1, v2, 0x1

    int-to-long v6, v1

    const-wide/16 v8, 0x64

    mul-long/2addr v6, v8

    iget-object v1, p0, Lcom/gen5w/launcher/svc/KmRoad$Hold$Gaps;->most:[J

    aget-wide v8, v1, v4

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", most "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/svc/KmRoad$Hold$Gaps;->most:[J

    aget-wide v6, v1, v4

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    :try_end_9b
    .catchall {:try_start_6 .. :try_end_9b} :catchall_9d

    goto/16 :goto_15

    .line 682
    :catchall_9d
    move-exception v0

    monitor-exit p0

    throw v0

    .line 692
    :cond_a0
    :try_start_a0
    const-string v0, ", "

    goto :goto_46

    :cond_a3
    const/4 v0, 0x1

    if-ne v4, v0, :cond_a9

    const-string v0, "on "

    goto :goto_4e

    :cond_a9
    const-string v0, "holding "

    goto :goto_4e

    .line 693
    :cond_ac
    const-string v0, ""

    goto :goto_78

    .line 695
    :cond_af
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_b2
    .catchall {:try_start_a0 .. :try_end_b2} :catchall_9d

    move-result-object v0

    monitor-exit p0

    return-object v0
.end method

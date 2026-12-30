.class final Lcom/gen5w/launcher/svc/DriveStart;
.super Ljava/lang/Object;
.source "DriveStart.java"


# static fields
.field static final GO_KMH:F = 10.0f

.field private static final OFF_MS:J = 0xbb8L

.field private static final SLEEP_MS:J = 0xea60L


# instance fields
.field private id:J

.field private moved:Z

.field private offSince:J

.field private slept:J


# direct methods
.method constructor <init>()V
    .registers 3

    .prologue
    const-wide/16 v0, -0x1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-wide v0, p0, Lcom/gen5w/launcher/svc/DriveStart;->id:J

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/DriveStart;->offSince:J

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/DriveStart;->slept:J

    return-void
.end method

.method private begin(J)V
    .registers 8

    .prologue
    .line 34
    iget-wide v0, p0, Lcom/gen5w/launcher/svc/DriveStart;->id:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    div-long v2, p1, v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/DriveStart;->id:J

    .line 35
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/DriveStart;->moved:Z

    .line 36
    return-void
.end method


# virtual methods
.method declared-synchronized phase()Ljava/lang/String;
    .registers 5

    .prologue
    .line 40
    monitor-enter p0

    :try_start_1
    iget-wide v0, p0, Lcom/gen5w/launcher/svc/DriveStart;->id:J
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_29

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gez v0, :cond_c

    const/4 v0, 0x0

    :goto_a
    monitor-exit p0

    return-object v0

    :cond_c
    :try_start_c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v2, p0, Lcom/gen5w/launcher/svc/DriveStart;->id:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/DriveStart;->moved:Z

    if-eqz v0, :cond_26

    const-string v0, "_1"

    :goto_1d
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_a

    :cond_26
    const-string v0, "_0"
    :try_end_28
    .catchall {:try_start_c .. :try_end_28} :catchall_29

    goto :goto_1d

    :catchall_29
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized sample(Ljava/lang/Integer;FJJ)V
    .registers 14

    .prologue
    .line 18
    monitor-enter p0

    sub-long v0, p3, p5

    .line 19
    :try_start_3
    iget-wide v2, p0, Lcom/gen5w/launcher/svc/DriveStart;->id:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-ltz v2, :cond_16

    iget-wide v2, p0, Lcom/gen5w/launcher/svc/DriveStart;->slept:J

    sub-long v2, v0, v2

    const-wide/32 v4, 0xea60

    cmp-long v2, v2, v4

    if-lez v2, :cond_19

    :cond_16
    invoke-direct {p0, p3, p4}, Lcom/gen5w/launcher/svc/DriveStart;->begin(J)V

    .line 20
    :cond_19
    iput-wide v0, p0, Lcom/gen5w/launcher/svc/DriveStart;->slept:J

    .line 21
    invoke-static {p2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_5d

    const/high16 v0, 0x3f000000    # 0.5f

    cmpl-float v0, p2, v0

    if-lez v0, :cond_5d

    const/4 v0, 0x1

    .line 22
    :goto_28
    if-eqz p1, :cond_5f

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_5f

    .line 23
    iget-wide v2, p0, Lcom/gen5w/launcher/svc/DriveStart;->offSince:J

    const-wide/16 v4, 0x0

    cmp-long v1, v2, v4

    if-ltz v1, :cond_48

    iget-wide v2, p0, Lcom/gen5w/launcher/svc/DriveStart;->offSince:J

    sub-long v2, p3, v2

    const-wide/16 v4, 0xbb8

    cmp-long v1, v2, v4

    if-ltz v1, :cond_48

    if-nez v0, :cond_48

    invoke-direct {p0, p3, p4}, Lcom/gen5w/launcher/svc/DriveStart;->begin(J)V

    .line 24
    :cond_48
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/DriveStart;->offSince:J

    .line 30
    :cond_4c
    :goto_4c
    invoke-static {p2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_5b

    const/high16 v0, 0x41200000    # 10.0f

    cmpl-float v0, p2, v0

    if-ltz v0, :cond_5b

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/DriveStart;->moved:Z
    :try_end_5b
    .catchall {:try_start_3 .. :try_end_5b} :catchall_7d

    .line 31
    :cond_5b
    monitor-exit p0

    return-void

    .line 21
    :cond_5d
    const/4 v0, 0x0

    goto :goto_28

    .line 25
    :cond_5f
    if-eqz p1, :cond_80

    :try_start_61
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ltz v1, :cond_80

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const v2, 0xffff

    if-eq v1, v2, :cond_80

    if-nez v0, :cond_80

    .line 26
    iget-wide v0, p0, Lcom/gen5w/launcher/svc/DriveStart;->offSince:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gez v0, :cond_4c

    iput-wide p3, p0, Lcom/gen5w/launcher/svc/DriveStart;->offSince:J
    :try_end_7c
    .catchall {:try_start_61 .. :try_end_7c} :catchall_7d

    goto :goto_4c

    .line 18
    :catchall_7d
    move-exception v0

    monitor-exit p0

    throw v0

    .line 28
    :cond_80
    const-wide/16 v0, -0x1

    :try_start_82
    iput-wide v0, p0, Lcom/gen5w/launcher/svc/DriveStart;->offSince:J
    :try_end_84
    .catchall {:try_start_82 .. :try_end_84} :catchall_7d

    goto :goto_4c
.end method

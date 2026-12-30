.class final Lcom/gen5w/launcher/svc/KmPhone$Guard;
.super Ljava/lang/Object;
.source "KmPhone.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/svc/KmPhone;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Guard"
.end annotation


# static fields
.field private static final AFTER:[J

.field private static final EVERY:J = 0x2710L


# instance fields
.field private at:Ljava/lang/String;

.field private done:I

.field private last:J

.field private volatile liveAt:J

.field private sent:I

.field private since:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 161
    const/4 v0, 0x4

    new-array v0, v0, [J

    fill-array-data v0, :array_a

    sput-object v0, Lcom/gen5w/launcher/svc/KmPhone$Guard;->AFTER:[J

    return-void

    nop

    :array_a
    .array-data 8
        0x12c
        0x384
        0x708
        0xdac
    .end array-data
.end method

.method constructor <init>()V
    .registers 1

    .prologue
    .line 160
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method alive(J)V
    .registers 8

    .prologue
    .line 173
    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Guard;->liveAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_a

    .line 174
    iput-wide p1, p0, Lcom/gen5w/launcher/svc/KmPhone$Guard;->liveAt:J

    .line 176
    :cond_a
    return-void
.end method

.method declared-synchronized due(JZLcom/gen5w/launcher/svc/KmCall$Top;)Z
    .registers 14

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 184
    monitor-enter p0

    if-nez p3, :cond_2a

    :try_start_5
    iget-object v2, p0, Lcom/gen5w/launcher/svc/KmPhone$Guard;->at:Ljava/lang/String;

    if-eqz v2, :cond_2a

    if-eqz p4, :cond_2a

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget v3, p4, Lcom/gen5w/launcher/svc/KmCall$Top;->id:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p4, Lcom/gen5w/launcher/svc/KmCall$Top;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/gen5w/launcher/svc/KmPhone$Guard;->at:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_25
    .catchall {:try_start_5 .. :try_end_25} :catchall_61

    move-result v2

    if-eqz v2, :cond_2a

    .line 211
    :cond_28
    :goto_28
    monitor-exit p0

    return v0

    .line 189
    :cond_2a
    :try_start_2a
    iget-wide v2, p0, Lcom/gen5w/launcher/svc/KmPhone$Guard;->liveAt:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_5a

    iget-wide v2, p0, Lcom/gen5w/launcher/svc/KmPhone$Guard;->liveAt:J

    sub-long v2, p1, v2

    const-wide/16 v4, 0x1388

    cmp-long v2, v2, v4

    if-ltz v2, :cond_5a

    if-eqz p3, :cond_5a

    if-eqz p4, :cond_5a

    iget-object v2, p4, Lcom/gen5w/launcher/svc/KmCall$Top;->pack:Ljava/lang/String;

    const-string v3, "com.daudio.app.dipo"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5a

    iget-object v2, p4, Lcom/gen5w/launcher/svc/KmCall$Top;->pack:Ljava/lang/String;

    const-string v3, "com.android.incallui"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5a

    invoke-static {p4}, Lcom/gen5w/launcher/svc/KmCall$Rule;->camera(Lcom/gen5w/launcher/svc/KmCall$Top;)Z

    move-result v2

    if-eqz v2, :cond_64

    .line 190
    :cond_5a
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/gen5w/launcher/svc/KmPhone$Guard;->at:Ljava/lang/String;

    .line 191
    const/4 v1, 0x0

    iput v1, p0, Lcom/gen5w/launcher/svc/KmPhone$Guard;->sent:I
    :try_end_60
    .catchall {:try_start_2a .. :try_end_60} :catchall_61

    goto :goto_28

    .line 184
    :catchall_61
    move-exception v0

    monitor-exit p0

    throw v0

    .line 194
    :cond_64
    :try_start_64
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget v3, p4, Lcom/gen5w/launcher/svc/KmCall$Top;->id:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p4, Lcom/gen5w/launcher/svc/KmCall$Top;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 195
    iget-object v3, p0, Lcom/gen5w/launcher/svc/KmPhone$Guard;->at:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8b

    .line 196
    iput-object v2, p0, Lcom/gen5w/launcher/svc/KmPhone$Guard;->at:Ljava/lang/String;

    .line 197
    iput-wide p1, p0, Lcom/gen5w/launcher/svc/KmPhone$Guard;->since:J

    .line 198
    const/4 v2, 0x0

    iput v2, p0, Lcom/gen5w/launcher/svc/KmPhone$Guard;->done:I

    .line 199
    const/4 v2, 0x0

    iput v2, p0, Lcom/gen5w/launcher/svc/KmPhone$Guard;->sent:I

    :cond_8b
    move v2, v0

    .line 202
    :goto_8c
    iget v3, p0, Lcom/gen5w/launcher/svc/KmPhone$Guard;->done:I

    sget-object v4, Lcom/gen5w/launcher/svc/KmPhone$Guard;->AFTER:[J

    array-length v4, v4

    if-ge v3, v4, :cond_a9

    iget-wide v4, p0, Lcom/gen5w/launcher/svc/KmPhone$Guard;->since:J

    sub-long v4, p1, v4

    sget-object v3, Lcom/gen5w/launcher/svc/KmPhone$Guard;->AFTER:[J

    iget v6, p0, Lcom/gen5w/launcher/svc/KmPhone$Guard;->done:I

    aget-wide v6, v3, v6

    cmp-long v3, v4, v6

    if-ltz v3, :cond_a9

    .line 203
    iget v2, p0, Lcom/gen5w/launcher/svc/KmPhone$Guard;->done:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/gen5w/launcher/svc/KmPhone$Guard;->done:I

    move v2, v1

    .line 204
    goto :goto_8c

    .line 206
    :cond_a9
    if-nez v2, :cond_bc

    iget v2, p0, Lcom/gen5w/launcher/svc/KmPhone$Guard;->done:I

    sget-object v3, Lcom/gen5w/launcher/svc/KmPhone$Guard;->AFTER:[J

    array-length v3, v3

    if-ne v2, v3, :cond_28

    iget-wide v2, p0, Lcom/gen5w/launcher/svc/KmPhone$Guard;->last:J

    sub-long v2, p1, v2

    const-wide/16 v4, 0x2710

    cmp-long v2, v2, v4

    if-ltz v2, :cond_28

    .line 207
    :cond_bc
    iput-wide p1, p0, Lcom/gen5w/launcher/svc/KmPhone$Guard;->last:J

    .line 208
    iget v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Guard;->sent:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Guard;->sent:I
    :try_end_c4
    .catchall {:try_start_64 .. :try_end_c4} :catchall_61

    move v0, v1

    .line 209
    goto/16 :goto_28
.end method

.method declared-synchronized first()Z
    .registers 3

    .prologue
    const/4 v0, 0x1

    .line 215
    monitor-enter p0

    :try_start_2
    iget v1, p0, Lcom/gen5w/launcher/svc/KmPhone$Guard;->sent:I
    :try_end_4
    .catchall {:try_start_2 .. :try_end_4} :catchall_a

    if-ne v1, v0, :cond_8

    :goto_6
    monitor-exit p0

    return v0

    :cond_8
    const/4 v0, 0x0

    goto :goto_6

    :catchall_a
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized hurry()Z
    .registers 3

    .prologue
    .line 225
    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Guard;->at:Ljava/lang/String;

    if-eqz v0, :cond_f

    iget v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Guard;->done:I

    sget-object v1, Lcom/gen5w/launcher/svc/KmPhone$Guard;->AFTER:[J

    array-length v1, v1
    :try_end_a
    .catchall {:try_start_1 .. :try_end_a} :catchall_11

    if-ge v0, v1, :cond_f

    const/4 v0, 0x1

    :goto_d
    monitor-exit p0

    return v0

    :cond_f
    const/4 v0, 0x0

    goto :goto_d

    :catchall_11
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized on()Z
    .registers 2

    .prologue
    .line 180
    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Guard;->at:Ljava/lang/String;

    if-eqz v0, :cond_c

    iget v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Guard;->sent:I
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_e

    if-lez v0, :cond_c

    const/4 v0, 0x1

    :goto_a
    monitor-exit p0

    return v0

    :cond_c
    const/4 v0, 0x0

    goto :goto_a

    :catchall_e
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized said(J)Ljava/lang/String;
    .registers 8

    .prologue
    .line 220
    monitor-enter p0

    :try_start_1
    invoke-virtual {p0}, Lcom/gen5w/launcher/svc/KmPhone$Guard;->on()Z

    move-result v0

    if-eqz v0, :cond_40

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "kept "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/gen5w/launcher/svc/KmPhone$Guard;->sent:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " times, last "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v2, p0, Lcom/gen5w/launcher/svc/KmPhone$Guard;->last:J

    sub-long v2, p1, v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ms ago, this screen for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v2, p0, Lcom/gen5w/launcher/svc/KmPhone$Guard;->since:J

    sub-long v2, p1, v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ms"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_3d
    .catchall {:try_start_1 .. :try_end_3d} :catchall_4e

    move-result-object v0

    :goto_3e
    monitor-exit p0

    return-object v0

    :cond_40
    :try_start_40
    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmPhone$Guard;->liveAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_4b

    const-string v0, "not kept, no session seen"

    goto :goto_3e

    :cond_4b
    const-string v0, "not kept"
    :try_end_4d
    .catchall {:try_start_40 .. :try_end_4d} :catchall_4e

    goto :goto_3e

    :catchall_4e
    move-exception v0

    monitor-exit p0

    throw v0
.end method

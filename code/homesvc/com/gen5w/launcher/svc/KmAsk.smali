.class final Lcom/gen5w/launcher/svc/KmAsk;
.super Ljava/lang/Object;
.source "KmAsk.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/svc/KmAsk$Home;
    }
.end annotation


# static fields
.field private static final AGAIN:J = 0xbb8L

.field static final BACK:J = 0x4e20L

.field static final DONE:I = 0x2

.field static final LATER:I = 0x3

.field private static final LEFT:J = 0x2710L

.field static final NO:I = 0x4

.field static final NONE:I = 0x0

.field static final WAIT:I = 0x1


# instance fields
.field private answer:Ljava/lang/String;

.field private backGiven:Z

.field private given:Z

.field private final home:Lcom/gen5w/launcher/svc/KmAsk$Home;

.field private id:I

.field private kind:I

.field private last:I

.field private lookedAt:J

.field private opened:I

.field private openedAt:J

.field private said:Ljava/lang/String;

.field private sentAt:J


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/svc/KmAsk$Home;I)V
    .registers 4

    .prologue
    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    const-string v0, ""

    iput-object v0, p0, Lcom/gen5w/launcher/svc/KmAsk;->said:Ljava/lang/String;

    .line 55
    iput-object p1, p0, Lcom/gen5w/launcher/svc/KmAsk;->home:Lcom/gen5w/launcher/svc/KmAsk$Home;

    .line 56
    iput p2, p0, Lcom/gen5w/launcher/svc/KmAsk;->last:I

    .line 57
    return-void
.end method

.method private back()V
    .registers 5

    .prologue
    .line 176
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/KmAsk;->take()V

    .line 177
    iget v0, p0, Lcom/gen5w/launcher/svc/KmAsk;->kind:I

    if-eqz v0, :cond_33

    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmAsk;->sentAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_33

    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmAsk;->answer:Ljava/lang/String;

    if-nez v0, :cond_33

    .line 178
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmAsk;->home:Lcom/gen5w/launcher/svc/KmAsk$Home;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "N|"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/gen5w/launcher/svc/KmAsk;->id:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/gen5w/launcher/svc/KmAsk$Home;->send(Ljava/lang/String;)Z

    .line 180
    :cond_33
    return-void
.end method

.method private give(JJJ)V
    .registers 14

    .prologue
    .line 124
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmAsk;->home:Lcom/gen5w/launcher/svc/KmAsk$Home;

    invoke-interface {v0}, Lcom/gen5w/launcher/svc/KmAsk$Home;->call()Z

    move-result v0

    if-nez v0, :cond_c

    cmp-long v0, p1, p3

    if-ltz v0, :cond_10

    .line 125
    :cond_c
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/KmAsk;->take()V

    .line 130
    :goto_f
    return-void

    .line 127
    :cond_10
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/KmAsk;->given:Z

    .line 128
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmAsk;->home:Lcom/gen5w/launcher/svc/KmAsk$Home;

    const/4 v1, 0x0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget v3, p0, Lcom/gen5w/launcher/svc/KmAsk;->id:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "|"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    add-long v4, p1, p5

    invoke-static {p3, p4, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/gen5w/launcher/svc/KmAsk$Home;->leave(ZLjava/lang/String;)V

    goto :goto_f
.end method

.method private take()V
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 133
    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmAsk;->given:Z

    if-eqz v0, :cond_e

    .line 134
    iput-boolean v2, p0, Lcom/gen5w/launcher/svc/KmAsk;->given:Z

    .line 135
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmAsk;->home:Lcom/gen5w/launcher/svc/KmAsk$Home;

    const-string v1, ""

    invoke-interface {v0, v2, v1}, Lcom/gen5w/launcher/svc/KmAsk$Home;->leave(ZLjava/lang/String;)V

    .line 137
    :cond_e
    return-void
.end method

.method private takeBack()V
    .registers 4

    .prologue
    .line 140
    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmAsk;->backGiven:Z

    if-eqz v0, :cond_f

    .line 141
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/KmAsk;->backGiven:Z

    .line 142
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmAsk;->home:Lcom/gen5w/launcher/svc/KmAsk$Home;

    const/4 v1, 0x1

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Lcom/gen5w/launcher/svc/KmAsk$Home;->leave(ZLjava/lang/String;)V

    .line 144
    :cond_f
    return-void
.end method


# virtual methods
.method declared-synchronized answer(Ljava/lang/String;J)V
    .registers 10

    .prologue
    .line 148
    monitor-enter p0

    const/16 v0, 0x7c

    :try_start_3
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 149
    iget v1, p0, Lcom/gen5w/launcher/svc/KmAsk;->kind:I

    if-eqz v1, :cond_59

    iget-wide v2, p0, Lcom/gen5w/launcher/svc/KmAsk;->sentAt:J

    const-wide/16 v4, 0x0

    cmp-long v1, v2, v4

    if-lez v1, :cond_59

    iget-object v1, p0, Lcom/gen5w/launcher/svc/KmAsk;->answer:Ljava/lang/String;

    if-nez v1, :cond_59

    if-lez v0, :cond_59

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/gen5w/launcher/svc/KmAsk;->id:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_59

    .line 150
    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/svc/KmAsk;->answer:Ljava/lang/String;

    .line 151
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/KmAsk;->take()V

    .line 152
    iget v0, p0, Lcom/gen5w/launcher/svc/KmAsk;->kind:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_59

    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmAsk;->answer:Ljava/lang/String;

    const-string v1, "ok"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_59

    .line 153
    iget v0, p0, Lcom/gen5w/launcher/svc/KmAsk;->id:I

    iput v0, p0, Lcom/gen5w/launcher/svc/KmAsk;->opened:I

    .line 154
    iput-wide p2, p0, Lcom/gen5w/launcher/svc/KmAsk;->openedAt:J
    :try_end_59
    .catchall {:try_start_3 .. :try_end_59} :catchall_5b

    .line 157
    :cond_59
    monitor-exit p0

    return-void

    .line 148
    :catchall_5b
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized ask(IJJJ)I
    .registers 16

    .prologue
    .line 61
    monitor-enter p0

    :try_start_1
    iget v0, p0, Lcom/gen5w/launcher/svc/KmAsk;->kind:I

    if-eqz v0, :cond_16

    iget v0, p0, Lcom/gen5w/launcher/svc/KmAsk;->kind:I

    if-eq v0, p1, :cond_16

    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmAsk;->lookedAt:J
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_b4

    sub-long v0, p2, v0

    const-wide/16 v2, 0x2710

    cmp-long v0, v0, v2

    if-gez v0, :cond_16

    .line 62
    const/4 v0, 0x1

    .line 88
    :goto_14
    monitor-exit p0

    return v0

    .line 64
    :cond_16
    :try_start_16
    iget v0, p0, Lcom/gen5w/launcher/svc/KmAsk;->kind:I

    if-eq v0, p1, :cond_2e

    .line 65
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/KmAsk;->back()V

    .line 66
    iput p1, p0, Lcom/gen5w/launcher/svc/KmAsk;->kind:I

    .line 67
    iget v0, p0, Lcom/gen5w/launcher/svc/KmAsk;->last:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/gen5w/launcher/svc/KmAsk;->last:I

    iput v0, p0, Lcom/gen5w/launcher/svc/KmAsk;->id:I

    .line 68
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/KmAsk;->sentAt:J

    .line 69
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/gen5w/launcher/svc/KmAsk;->answer:Ljava/lang/String;

    .line 71
    :cond_2e
    iput-wide p2, p0, Lcom/gen5w/launcher/svc/KmAsk;->lookedAt:J

    .line 72
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmAsk;->answer:Ljava/lang/String;

    if-eqz v0, :cond_58

    .line 73
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/KmAsk;->take()V

    .line 74
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmAsk;->answer:Ljava/lang/String;

    iput-object v0, p0, Lcom/gen5w/launcher/svc/KmAsk;->said:Ljava/lang/String;

    .line 75
    const/4 v0, 0x0

    iput v0, p0, Lcom/gen5w/launcher/svc/KmAsk;->kind:I

    .line 76
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmAsk;->said:Ljava/lang/String;

    const-string v1, "ok"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4a

    const/4 v0, 0x2

    goto :goto_14

    :cond_4a
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmAsk;->said:Ljava/lang/String;

    const-string v1, "later"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_56

    const/4 v0, 0x3

    goto :goto_14

    :cond_56
    const/4 v0, 0x4

    goto :goto_14

    :cond_58
    move-object v1, p0

    move-wide v2, p2

    move-wide v4, p4

    move-wide v6, p6

    .line 78
    invoke-direct/range {v1 .. v7}, Lcom/gen5w/launcher/svc/KmAsk;->give(JJJ)V

    .line 79
    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmAsk;->sentAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_71

    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmAsk;->sentAt:J

    sub-long v0, p2, v0

    const-wide/16 v2, 0xbb8

    cmp-long v0, v0, v2

    if-ltz v0, :cond_a0

    .line 80
    :cond_71
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmAsk;->home:Lcom/gen5w/launcher/svc/KmAsk$Home;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "M|"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "|"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/gen5w/launcher/svc/KmAsk;->id:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/gen5w/launcher/svc/KmAsk$Home;->send(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a3

    .line 81
    iput-wide p2, p0, Lcom/gen5w/launcher/svc/KmAsk;->sentAt:J

    .line 88
    :cond_a0
    const/4 v0, 0x1

    goto/16 :goto_14

    .line 82
    :cond_a3
    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmAsk;->sentAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_a0

    .line 83
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/KmAsk;->take()V

    .line 84
    const/4 v0, 0x0

    iput v0, p0, Lcom/gen5w/launcher/svc/KmAsk;->kind:I
    :try_end_b1
    .catchall {:try_start_16 .. :try_end_b1} :catchall_b4

    .line 85
    const/4 v0, 0x0

    goto/16 :goto_14

    .line 61
    :catchall_b4
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized closed(Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 161
    monitor-enter p0

    :try_start_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/gen5w/launcher/svc/KmAsk;->opened:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    .line 162
    const/4 v0, 0x0

    iput v0, p0, Lcom/gen5w/launcher/svc/KmAsk;->opened:I

    .line 163
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/KmAsk;->takeBack()V
    :try_end_22
    .catchall {:try_start_1 .. :try_end_22} :catchall_24

    .line 165
    :cond_22
    monitor-exit p0

    return-void

    .line 161
    :catchall_24
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized drop(I)V
    .registers 3

    .prologue
    .line 169
    monitor-enter p0

    :try_start_1
    iget v0, p0, Lcom/gen5w/launcher/svc/KmAsk;->kind:I

    if-ne v0, p1, :cond_b

    .line 170
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/KmAsk;->back()V

    .line 171
    const/4 v0, 0x0

    iput v0, p0, Lcom/gen5w/launcher/svc/KmAsk;->kind:I
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_d

    .line 173
    :cond_b
    monitor-exit p0

    return-void

    .line 169
    :catchall_d
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized hush()V
    .registers 2

    .prologue
    .line 118
    monitor-enter p0

    :try_start_1
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/KmAsk;->take()V

    .line 119
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/KmAsk;->takeBack()V
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_9

    .line 120
    monitor-exit p0

    return-void

    .line 118
    :catchall_9
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized renew(IJJJ)Z
    .registers 16

    .prologue
    .line 93
    monitor-enter p0

    :try_start_1
    iget v0, p0, Lcom/gen5w/launcher/svc/KmAsk;->kind:I

    if-ne v0, p1, :cond_11

    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmAsk;->sentAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmAsk;->answer:Ljava/lang/String;
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_1d

    if-eqz v0, :cond_14

    .line 94
    :cond_11
    const/4 v0, 0x0

    .line 97
    :goto_12
    monitor-exit p0

    return v0

    :cond_14
    move-object v1, p0

    move-wide v2, p2

    move-wide v4, p4

    move-wide v6, p6

    .line 96
    :try_start_18
    invoke-direct/range {v1 .. v7}, Lcom/gen5w/launcher/svc/KmAsk;->give(JJJ)V
    :try_end_1b
    .catchall {:try_start_18 .. :try_end_1b} :catchall_1d

    .line 97
    const/4 v0, 0x1

    goto :goto_12

    .line 93
    :catchall_1d
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized renewBack(ZJJ)Z
    .registers 12

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 102
    monitor-enter p0

    :try_start_3
    iget v2, p0, Lcom/gen5w/launcher/svc/KmAsk;->opened:I

    if-eqz v2, :cond_11

    iget-wide v2, p0, Lcom/gen5w/launcher/svc/KmAsk;->openedAt:J

    sub-long v2, p2, v2

    const-wide/16 v4, 0x4e20

    cmp-long v2, v2, v4

    if-ltz v2, :cond_1a

    .line 103
    :cond_11
    const/4 v0, 0x0

    iput v0, p0, Lcom/gen5w/launcher/svc/KmAsk;->opened:I

    .line 104
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/KmAsk;->takeBack()V
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_49

    move v0, v1

    .line 113
    :goto_18
    monitor-exit p0

    return v0

    .line 107
    :cond_1a
    if-eqz p1, :cond_4c

    :try_start_1c
    iget-object v1, p0, Lcom/gen5w/launcher/svc/KmAsk;->home:Lcom/gen5w/launcher/svc/KmAsk$Home;

    invoke-interface {v1}, Lcom/gen5w/launcher/svc/KmAsk$Home;->call()Z

    move-result v1

    if-nez v1, :cond_4c

    .line 108
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/gen5w/launcher/svc/KmAsk;->backGiven:Z

    .line 109
    iget-object v1, p0, Lcom/gen5w/launcher/svc/KmAsk;->home:Lcom/gen5w/launcher/svc/KmAsk$Home;

    const/4 v2, 0x1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, p0, Lcom/gen5w/launcher/svc/KmAsk;->opened:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "|"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    add-long v4, p2, p4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Lcom/gen5w/launcher/svc/KmAsk$Home;->leave(ZLjava/lang/String;)V
    :try_end_48
    .catchall {:try_start_1c .. :try_end_48} :catchall_49

    goto :goto_18

    .line 102
    :catchall_49
    move-exception v0

    monitor-exit p0

    throw v0

    .line 111
    :cond_4c
    :try_start_4c
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/KmAsk;->takeBack()V
    :try_end_4f
    .catchall {:try_start_4c .. :try_end_4f} :catchall_49

    goto :goto_18
.end method

.method declared-synchronized said()Ljava/lang/String;
    .registers 2

    .prologue
    .line 183
    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmAsk;->said:Ljava/lang/String;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return-object v0

    :catchall_5
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.class final Lcom/gen5w/launcher/svc/KmCall$Rule;
.super Ljava/lang/Object;
.source "KmCall.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/svc/KmCall;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Rule"
.end annotation


# static fields
.field private static final LATE:J = 0xfa0L

.field private static final LEFT:J = 0x9c4L


# instance fields
.field private before:Lcom/gen5w/launcher/svc/KmCall$Top;

.field private bt:Z

.field private car:Z

.field private endAt:J

.field private last:Lcom/gen5w/launcher/svc/KmCall$Top;

.field private lastAt:J

.field private on:Z

.field private seenAt:J

.field private shown:Z


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 230
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$300(Lcom/gen5w/launcher/svc/KmCall$Rule;)Z
    .registers 2

    .prologue
    .line 230
    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmCall$Rule;->on:Z

    return v0
.end method

.method static synthetic access$400(Lcom/gen5w/launcher/svc/KmCall$Rule;)Lcom/gen5w/launcher/svc/KmCall$Top;
    .registers 2

    .prologue
    .line 230
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmCall$Rule;->before:Lcom/gen5w/launcher/svc/KmCall$Top;

    return-object v0
.end method

.method private call(Lcom/gen5w/launcher/svc/KmCall$Top;)Z
    .registers 4

    .prologue
    .line 270
    iget-object v0, p1, Lcom/gen5w/launcher/svc/KmCall$Top;->pack:Ljava/lang/String;

    const-string v1, "com.android.incallui"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14

    iget-object v0, p1, Lcom/gen5w/launcher/svc/KmCall$Top;->pack:Ljava/lang/String;

    const-string v1, "com.daudio.app.dipo"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    :cond_14
    const/4 v0, 0x1

    :goto_15
    return v0

    :cond_16
    const/4 v0, 0x0

    goto :goto_15
.end method

.method static camera(Lcom/gen5w/launcher/svc/KmCall$Top;)Z
    .registers 3

    .prologue
    .line 315
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/gen5w/launcher/svc/KmCall$Top;->pack:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/svc/KmCall$Top;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 316
    const-string v1, "camera"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_49

    const-string v1, "avm"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_49

    const-string v1, "rvm"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_49

    const-string v1, "svm"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_49

    const-string v1, "parking"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4b

    :cond_49
    const/4 v0, 0x1

    :goto_4a
    return v0

    :cond_4b
    const/4 v0, 0x0

    goto :goto_4a
.end method


# virtual methods
.method declared-synchronized busy()Z
    .registers 2

    .prologue
    .line 266
    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmCall$Rule;->on:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return v0

    :catchall_5
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized calling()Z
    .registers 2

    .prologue
    .line 262
    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmCall$Rule;->on:Z

    if-nez v0, :cond_d

    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmCall$Rule;->car:Z

    if-nez v0, :cond_d

    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmCall$Rule;->bt:Z
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_12

    if-eqz v0, :cond_10

    :cond_d
    const/4 v0, 0x1

    :goto_e
    monitor-exit p0

    return v0

    :cond_10
    const/4 v0, 0x0

    goto :goto_e

    :catchall_12
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized line(Ljava/lang/String;)Z
    .registers 6

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 244
    monitor-enter p0

    :try_start_3
    # getter for: Lcom/gen5w/launcher/svc/KmCall;->CAR:Ljava/util/regex/Pattern;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmCall;->access$500()Ljava/util/regex/Pattern;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    .line 245
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_25

    .line 246
    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "1"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 247
    iget-boolean v3, p0, Lcom/gen5w/launcher/svc/KmCall$Rule;->car:Z

    if-eq v2, v3, :cond_21

    move v0, v1

    .line 248
    :cond_21
    iput-boolean v2, p0, Lcom/gen5w/launcher/svc/KmCall$Rule;->car:Z
    :try_end_23
    .catchall {:try_start_3 .. :try_end_23} :catchall_49

    .line 258
    :cond_23
    :goto_23
    monitor-exit p0

    return v0

    .line 251
    :cond_25
    :try_start_25
    # getter for: Lcom/gen5w/launcher/svc/KmCall;->BT:Ljava/util/regex/Pattern;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmCall;->access$600()Ljava/util/regex/Pattern;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    .line 252
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_23

    .line 253
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "NO_CALLS"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4c

    move v2, v1

    .line 254
    :goto_41
    iget-boolean v3, p0, Lcom/gen5w/launcher/svc/KmCall$Rule;->bt:Z

    if-eq v2, v3, :cond_46

    move v0, v1

    .line 255
    :cond_46
    iput-boolean v2, p0, Lcom/gen5w/launcher/svc/KmCall$Rule;->bt:Z
    :try_end_48
    .catchall {:try_start_25 .. :try_end_48} :catchall_49

    goto :goto_23

    .line 244
    :catchall_49
    move-exception v0

    monitor-exit p0

    throw v0

    :cond_4c
    move v2, v0

    .line 253
    goto :goto_41
.end method

.method declared-synchronized step(JLcom/gen5w/launcher/svc/KmCall$Top;)Lcom/gen5w/launcher/svc/KmCall$Top;
    .registers 15

    .prologue
    const-wide/16 v8, 0x0

    const/4 v2, 0x1

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 275
    monitor-enter p0

    :try_start_6
    iget-boolean v3, p0, Lcom/gen5w/launcher/svc/KmCall$Rule;->car:Z

    if-nez v3, :cond_e

    iget-boolean v3, p0, Lcom/gen5w/launcher/svc/KmCall$Rule;->bt:Z
    :try_end_c
    .catchall {:try_start_6 .. :try_end_c} :catchall_1f

    if-eqz v3, :cond_12

    .line 276
    :cond_e
    :goto_e
    if-nez p3, :cond_14

    .line 311
    :cond_10
    :goto_10
    monitor-exit p0

    return-object v1

    :cond_12
    move v2, v0

    .line 275
    goto :goto_e

    .line 279
    :cond_14
    :try_start_14
    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmCall$Rule;->on:Z

    if-nez v0, :cond_35

    .line 280
    if-nez v2, :cond_22

    .line 281
    iput-object p3, p0, Lcom/gen5w/launcher/svc/KmCall$Rule;->last:Lcom/gen5w/launcher/svc/KmCall$Top;

    .line 282
    iput-wide p1, p0, Lcom/gen5w/launcher/svc/KmCall$Rule;->lastAt:J
    :try_end_1e
    .catchall {:try_start_14 .. :try_end_1e} :catchall_1f

    goto :goto_10

    .line 275
    :catchall_1f
    move-exception v0

    monitor-exit p0

    throw v0

    .line 285
    :cond_22
    const/4 v0, 0x1

    :try_start_23
    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/KmCall$Rule;->on:Z

    .line 286
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/KmCall$Rule;->shown:Z

    .line 287
    const-wide/16 v4, 0x0

    iput-wide v4, p0, Lcom/gen5w/launcher/svc/KmCall$Rule;->endAt:J

    .line 288
    invoke-direct {p0, p3}, Lcom/gen5w/launcher/svc/KmCall$Rule;->call(Lcom/gen5w/launcher/svc/KmCall$Top;)Z

    move-result v0

    if-nez v0, :cond_47

    move-object v0, p3

    :goto_33
    iput-object v0, p0, Lcom/gen5w/launcher/svc/KmCall$Rule;->before:Lcom/gen5w/launcher/svc/KmCall$Top;

    .line 290
    :cond_35
    invoke-direct {p0, p3}, Lcom/gen5w/launcher/svc/KmCall$Rule;->call(Lcom/gen5w/launcher/svc/KmCall$Top;)Z

    move-result v0

    if-eqz v0, :cond_62

    .line 291
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/KmCall$Rule;->shown:Z

    .line 292
    iput-wide p1, p0, Lcom/gen5w/launcher/svc/KmCall$Rule;->seenAt:J

    .line 296
    :cond_40
    :goto_40
    if-eqz v2, :cond_82

    .line 297
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/gen5w/launcher/svc/KmCall$Rule;->endAt:J

    goto :goto_10

    .line 288
    :cond_47
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmCall$Rule;->last:Lcom/gen5w/launcher/svc/KmCall$Top;

    if-eqz v0, :cond_60

    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmCall$Rule;->last:Lcom/gen5w/launcher/svc/KmCall$Top;

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/svc/KmCall$Rule;->call(Lcom/gen5w/launcher/svc/KmCall$Top;)Z

    move-result v0

    if-nez v0, :cond_60

    iget-wide v4, p0, Lcom/gen5w/launcher/svc/KmCall$Rule;->lastAt:J

    sub-long v4, p1, v4

    const-wide/16 v6, 0x640

    cmp-long v0, v4, v6

    if-gez v0, :cond_60

    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmCall$Rule;->last:Lcom/gen5w/launcher/svc/KmCall$Top;

    goto :goto_33

    :cond_60
    move-object v0, v1

    goto :goto_33

    .line 293
    :cond_62
    if-eqz v2, :cond_40

    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmCall$Rule;->before:Lcom/gen5w/launcher/svc/KmCall$Top;

    if-eqz v0, :cond_40

    iget v0, p3, Lcom/gen5w/launcher/svc/KmCall$Top;->id:I

    iget-object v3, p0, Lcom/gen5w/launcher/svc/KmCall$Rule;->before:Lcom/gen5w/launcher/svc/KmCall$Top;

    iget v3, v3, Lcom/gen5w/launcher/svc/KmCall$Top;->id:I

    if-eq v0, v3, :cond_40

    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmCall$Rule;->shown:Z

    if-eqz v0, :cond_7e

    iget-wide v4, p0, Lcom/gen5w/launcher/svc/KmCall$Rule;->seenAt:J

    sub-long v4, p1, v4

    const-wide/16 v6, 0x9c4

    cmp-long v0, v4, v6

    if-lez v0, :cond_40

    .line 294
    :cond_7e
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/gen5w/launcher/svc/KmCall$Rule;->before:Lcom/gen5w/launcher/svc/KmCall$Top;

    goto :goto_40

    .line 300
    :cond_82
    iget-wide v2, p0, Lcom/gen5w/launcher/svc/KmCall$Rule;->endAt:J

    cmp-long v0, v2, v8

    if-nez v0, :cond_8a

    .line 301
    iput-wide p1, p0, Lcom/gen5w/launcher/svc/KmCall$Rule;->endAt:J

    .line 303
    :cond_8a
    invoke-direct {p0, p3}, Lcom/gen5w/launcher/svc/KmCall$Rule;->call(Lcom/gen5w/launcher/svc/KmCall$Top;)Z

    move-result v0

    if-eqz v0, :cond_9e

    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmCall$Rule;->before:Lcom/gen5w/launcher/svc/KmCall$Top;

    if-eqz v0, :cond_9e

    iget-wide v2, p0, Lcom/gen5w/launcher/svc/KmCall$Rule;->endAt:J

    sub-long v2, p1, v2

    const-wide/16 v4, 0xfa0

    cmp-long v0, v2, v4

    if-ltz v0, :cond_10

    .line 306
    :cond_9e
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmCall$Rule;->before:Lcom/gen5w/launcher/svc/KmCall$Top;

    .line 307
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/gen5w/launcher/svc/KmCall$Rule;->on:Z

    .line 308
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/gen5w/launcher/svc/KmCall$Rule;->before:Lcom/gen5w/launcher/svc/KmCall$Top;

    .line 309
    iput-object p3, p0, Lcom/gen5w/launcher/svc/KmCall$Rule;->last:Lcom/gen5w/launcher/svc/KmCall$Top;

    .line 310
    iput-wide p1, p0, Lcom/gen5w/launcher/svc/KmCall$Rule;->lastAt:J

    .line 311
    if-eqz v0, :cond_d6

    iget-boolean v2, p0, Lcom/gen5w/launcher/svc/KmCall$Rule;->shown:Z

    if-eqz v2, :cond_d6

    invoke-direct {p0, p3}, Lcom/gen5w/launcher/svc/KmCall$Rule;->call(Lcom/gen5w/launcher/svc/KmCall$Top;)Z

    move-result v2

    if-nez v2, :cond_d6

    iget v2, p3, Lcom/gen5w/launcher/svc/KmCall$Top;->id:I

    iget v3, v0, Lcom/gen5w/launcher/svc/KmCall$Top;->id:I

    if-eq v2, v3, :cond_d6

    iget-object v2, p3, Lcom/gen5w/launcher/svc/KmCall$Top;->pack:Ljava/lang/String;

    iget-object v3, v0, Lcom/gen5w/launcher/svc/KmCall$Top;->pack:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_d6

    iget-wide v2, p0, Lcom/gen5w/launcher/svc/KmCall$Rule;->seenAt:J

    sub-long v2, p1, v2

    const-wide/16 v4, 0xbb8

    cmp-long v2, v2, v4

    if-gtz v2, :cond_d6

    invoke-static {p3}, Lcom/gen5w/launcher/svc/KmCall$Rule;->camera(Lcom/gen5w/launcher/svc/KmCall$Top;)Z
    :try_end_d3
    .catchall {:try_start_23 .. :try_end_d3} :catchall_1f

    move-result v2

    if-eqz v2, :cond_d7

    :cond_d6
    move-object v0, v1

    :cond_d7
    move-object v1, v0

    goto/16 :goto_10
.end method

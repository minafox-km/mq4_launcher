.class final Lcom/gen5w/launcher/svc/KmBta$Rule;
.super Ljava/lang/Object;
.source "KmBta.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/svc/KmBta;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Rule"
.end annotation


# static fields
.field private static final FALLING:J = 0x15f90L

.field static final HELP:I = 0x1

.field private static final LATE:J = 0x15f90L

.field private static final LOOK:J = 0x4e20L

.field static final NOTHING:I = 0x0

.field static final PLAY:I = 0x3

.field private static final QUICK:J = 0xfa0L

.field private static final QUICK_ALL:J = 0xea60L

.field private static final SOON:J = 0x36b0L

.field private static final STEP:I = 0x96


# instance fields
.field private asked:Z

.field private falls:I

.field private fallsAt:J

.field private gave:I

.field private heard:Z

.field private lastFall:J

.field private looked:I

.field private lookedFrom:J

.field private nextLook:J

.field private none:Z

.field private opened:Z

.field opening:Z

.field private playAt:J

.field private playUntil:J

.field private since:I

.field private spent:J


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 199
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100(Lcom/gen5w/launcher/svc/KmBta$Rule;)Z
    .registers 2

    .prologue
    .line 199
    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->none:Z

    return v0
.end method

.method static synthetic access$700(Lcom/gen5w/launcher/svc/KmBta$Rule;)J
    .registers 3

    .prologue
    .line 199
    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->playUntil:J

    return-wide v0
.end method

.method private quick(J)Z
    .registers 8

    .prologue
    .line 264
    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->spent:J

    const-wide/32 v2, 0xea60

    cmp-long v0, v0, v2

    if-gez v0, :cond_15

    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->lookedFrom:J

    sub-long v0, p1, v0

    const-wide/16 v2, 0xfa0

    cmp-long v0, v0, v2

    if-gez v0, :cond_15

    const/4 v0, 0x1

    :goto_14
    return v0

    :cond_15
    const/4 v0, 0x0

    goto :goto_14
.end method


# virtual methods
.method found()V
    .registers 3

    .prologue
    .line 260
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->spent:J

    .line 261
    return-void
.end method

.method gaveUp(I)Z
    .registers 3

    .prologue
    .line 330
    if-eqz p1, :cond_8

    iget v0, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->gave:I

    if-ne v0, p1, :cond_8

    const/4 v0, 0x1

    :goto_7
    return v0

    :cond_8
    const/4 v0, 0x0

    goto :goto_7
.end method

.method later(J)Z
    .registers 12

    .prologue
    const-wide/16 v6, 0x3e8

    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 243
    add-long v2, p1, v6

    iget-wide v4, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->playUntil:J

    cmp-long v2, v2, v4

    if-ltz v2, :cond_10

    .line 244
    invoke-virtual {p0, v0}, Lcom/gen5w/launcher/svc/KmBta$Rule;->over(Z)V

    .line 249
    :goto_f
    return v0

    .line 247
    :cond_10
    iget-boolean v2, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->opening:Z

    if-eqz v2, :cond_19

    iget-boolean v2, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->asked:Z

    if-eqz v2, :cond_19

    move v0, v1

    :cond_19
    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->asked:Z

    .line 248
    add-long v2, p1, v6

    iput-wide v2, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->playAt:J

    move v0, v1

    .line 249
    goto :goto_f
.end method

.method none(J)V
    .registers 6

    .prologue
    .line 232
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->none:Z

    .line 233
    const/4 v0, 0x0

    iput v0, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->since:I

    .line 235
    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->asked:Z

    if-nez v0, :cond_1c

    const-wide/32 v0, 0x3a980

    cmp-long v0, p1, v0

    if-gez v0, :cond_1c

    .line 236
    const-wide/16 v0, 0x36b0

    add-long/2addr v0, p1

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->playAt:J

    .line 237
    const-wide/32 v0, 0x15f90

    add-long/2addr v0, p1

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->playUntil:J

    .line 239
    :cond_1c
    return-void
.end method

.method over(Z)V
    .registers 3

    .prologue
    .line 254
    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->opened:Z

    or-int/2addr v0, p1

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->opened:Z

    .line 255
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->opening:Z

    .line 256
    return-void
.end method

.method process(JII)V
    .registers 10

    .prologue
    .line 276
    if-nez p3, :cond_3

    .line 290
    :cond_2
    :goto_2
    return-void

    .line 280
    :cond_3
    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->lastFall:J

    sub-long v0, p1, v0

    const-wide/16 v2, 0x4e20

    cmp-long v0, v0, v2

    if-lez v0, :cond_12

    .line 281
    const/4 v0, 0x0

    iput v0, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->falls:I

    .line 282
    iput-wide p1, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->fallsAt:J

    .line 284
    :cond_12
    iput-wide p1, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->lastFall:J

    .line 285
    iget v0, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->falls:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->falls:I

    .line 286
    iget v0, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->since:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->since:I

    .line 287
    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->none:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->heard:Z

    if-nez v0, :cond_2

    iget v0, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->falls:I

    const/4 v1, 0x3

    if-lt v0, v1, :cond_2

    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->fallsAt:J

    sub-long v0, p1, v0

    const-wide/32 v2, 0x15f90

    cmp-long v0, v0, v2

    if-lez v0, :cond_2

    .line 288
    invoke-virtual {p0, p1, p2}, Lcom/gen5w/launcher/svc/KmBta$Rule;->none(J)V

    goto :goto_2
.end method

.method rest(JIZ)J
    .registers 14

    .prologue
    const-wide/32 v6, 0xea60

    const-wide/16 v0, 0x96

    .line 335
    iget-boolean v2, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->none:Z

    if-eqz v2, :cond_2d

    if-nez p4, :cond_2d

    iget v2, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->gave:I

    if-eq p3, v2, :cond_2d

    if-eqz p3, :cond_1d

    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/svc/KmBta$Rule;->quick(J)Z

    move-result v2

    if-eqz v2, :cond_2d

    .line 336
    :cond_17
    iget-wide v2, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->spent:J

    add-long/2addr v2, v0

    iput-wide v2, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->spent:J

    .line 339
    :goto_1c
    return-wide v0

    .line 335
    :cond_1d
    iget-wide v2, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->spent:J

    cmp-long v2, v2, v6

    if-gez v2, :cond_2d

    iget-wide v2, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->lastFall:J

    sub-long v2, p1, v2

    const-wide/16 v4, 0x3a98

    cmp-long v2, v2, v4

    if-ltz v2, :cond_17

    .line 339
    :cond_2d
    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->playAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_49

    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->none:Z

    if-eqz v0, :cond_41

    if-nez p4, :cond_41

    if-eqz p3, :cond_41

    iget v0, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->gave:I

    if-ne p3, v0, :cond_49

    :cond_41
    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->lastFall:J

    sub-long v0, p1, v0

    cmp-long v0, v0, v6

    if-gez v0, :cond_4c

    :cond_49
    const-wide/16 v0, 0x3e8

    goto :goto_1c

    :cond_4c
    const-wide/16 v0, 0xbb8

    goto :goto_1c
.end method

.method session()V
    .registers 4

    .prologue
    const/4 v2, 0x1

    const/4 v0, 0x0

    .line 268
    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->none:Z

    .line 269
    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->opening:Z

    .line 270
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->playAt:J

    .line 271
    iput-boolean v2, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->asked:Z

    .line 272
    iput-boolean v2, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->heard:Z

    .line 273
    return-void
.end method

.method what(JIZ)I
    .registers 16

    .prologue
    const/4 v0, 0x0

    const/4 v2, 0x3

    const/4 v1, 0x1

    const-wide/16 v8, 0x0

    .line 293
    iget-boolean v3, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->none:Z

    if-nez v3, :cond_a

    .line 326
    :cond_9
    :goto_9
    return v0

    .line 296
    :cond_a
    if-eqz p3, :cond_28

    if-nez p4, :cond_28

    iget v3, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->gave:I

    if-eq p3, v3, :cond_28

    .line 297
    iget v3, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->looked:I

    if-eq p3, v3, :cond_1c

    .line 298
    iput p3, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->looked:I

    .line 299
    iput-wide p1, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->nextLook:J

    iput-wide p1, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->lookedFrom:J

    .line 301
    :cond_1c
    iget-wide v4, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->lookedFrom:J

    sub-long v4, p1, v4

    const-wide/16 v6, 0x4e20

    cmp-long v3, v4, v6

    if-ltz v3, :cond_4c

    .line 302
    iput p3, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->gave:I

    .line 308
    :cond_28
    iget-wide v4, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->playAt:J

    cmp-long v3, v4, v8

    if-lez v3, :cond_3a

    iget-wide v4, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->playUntil:J

    cmp-long v3, p1, v4

    if-ltz v3, :cond_3a

    .line 310
    iput-wide v8, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->playAt:J

    .line 311
    iput-boolean v1, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->asked:Z

    .line 312
    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->opening:Z

    .line 314
    :cond_3a
    iget-wide v4, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->playAt:J

    cmp-long v3, v4, v8

    if-lez v3, :cond_75

    iget-wide v4, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->playAt:J

    cmp-long v3, p1, v4

    if-ltz v3, :cond_75

    .line 315
    iput-wide v8, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->playAt:J

    .line 316
    iput-boolean v1, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->asked:Z

    move v0, v2

    .line 317
    goto :goto_9

    .line 303
    :cond_4c
    iget-wide v4, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->nextLook:J

    cmp-long v3, p1, v4

    if-ltz v3, :cond_28

    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/svc/KmBta$Rule;->quick(J)Z

    move-result v3

    if-nez v3, :cond_64

    iget-wide v4, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->playAt:J

    cmp-long v3, v4, v8

    if-eqz v3, :cond_64

    iget-wide v4, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->playAt:J

    cmp-long v3, p1, v4

    if-gez v3, :cond_28

    .line 304
    :cond_64
    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/svc/KmBta$Rule;->quick(J)Z

    move-result v0

    if-eqz v0, :cond_72

    const/16 v0, 0x96

    :goto_6c
    int-to-long v2, v0

    add-long/2addr v2, p1

    iput-wide v2, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->nextLook:J

    move v0, v1

    .line 305
    goto :goto_9

    .line 304
    :cond_72
    const/16 v0, 0x3e8

    goto :goto_6c

    .line 320
    :cond_75
    iget-boolean v3, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->opened:Z

    if-nez v3, :cond_9

    iget-boolean v3, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->opening:Z

    if-nez v3, :cond_9

    iget-wide v4, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->playAt:J

    cmp-long v3, v4, v8

    if-nez v3, :cond_9

    iget v3, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->since:I

    if-lt v3, v2, :cond_9

    iget v3, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->falls:I

    if-lt v3, v2, :cond_9

    iget-wide v4, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->lastFall:J

    sub-long v4, p1, v4

    const-wide/16 v6, 0x2710

    cmp-long v3, v4, v6

    if-gez v3, :cond_9

    .line 321
    iput-boolean v1, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->opened:Z

    .line 322
    iput-boolean v1, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->opening:Z

    .line 323
    const-wide/16 v0, 0x7530

    add-long/2addr v0, p1

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/KmBta$Rule;->playUntil:J

    move v0, v2

    .line 324
    goto/16 :goto_9
.end method

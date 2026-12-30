.class final Lcom/gen5w/launcher/svc/KmFast$Rule;
.super Ljava/lang/Object;
.source "KmFast.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/svc/KmFast;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Rule"
.end annotation


# static fields
.field static final ENABLE:I = 0x1

.field private static final FIRST:J = 0x1d4cL

.field static final MANAGER:I = 0x2

.field private static final SETTLE:J = 0x5dcL

.field private static final TOTAL:J = 0xea60L


# instance fields
.field act:Z

.field asked:I

.field began:Z

.field private begun:J

.field nobody:Z

.field private offAt:J

.field onAt:J

.field private told:Z


# direct methods
.method constructor <init>(Z)V
    .registers 4

    .prologue
    const-wide/16 v0, -0x1

    .line 293
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 288
    iput-wide v0, p0, Lcom/gen5w/launcher/svc/KmFast$Rule;->begun:J

    .line 289
    iput-wide v0, p0, Lcom/gen5w/launcher/svc/KmFast$Rule;->offAt:J

    .line 294
    iput-boolean p1, p0, Lcom/gen5w/launcher/svc/KmFast$Rule;->act:Z

    .line 295
    return-void
.end method


# virtual methods
.method over(J)Z
    .registers 8

    .prologue
    const-wide/16 v2, 0x0

    .line 298
    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmFast$Rule;->onAt:J

    cmp-long v0, v0, v2

    if-gtz v0, :cond_19

    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmFast$Rule;->begun:J

    cmp-long v0, v0, v2

    if-ltz v0, :cond_1b

    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmFast$Rule;->begun:J

    sub-long v0, p1, v0

    const-wide/32 v2, 0xea60

    cmp-long v0, v0, v2

    if-lez v0, :cond_1b

    :cond_19
    const/4 v0, 0x1

    :goto_1a
    return v0

    :cond_1b
    const/4 v0, 0x0

    goto :goto_1a
.end method

.method step(JIJ)I
    .registers 15

    .prologue
    const/16 v7, 0xc

    const/16 v6, 0xb

    const/4 v3, 0x1

    const/4 v2, 0x0

    const-wide/16 v4, 0x0

    .line 303
    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmFast$Rule;->begun:J

    cmp-long v0, v0, v4

    if-gez v0, :cond_10

    .line 304
    iput-wide p1, p0, Lcom/gen5w/launcher/svc/KmFast$Rule;->begun:J

    .line 306
    :cond_10
    if-eq p3, v6, :cond_14

    if-ne p3, v7, :cond_16

    .line 307
    :cond_14
    iput-boolean v3, p0, Lcom/gen5w/launcher/svc/KmFast$Rule;->began:Z

    .line 309
    :cond_16
    if-ne p3, v7, :cond_2e

    .line 310
    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmFast$Rule;->onAt:J

    cmp-long v0, v0, v4

    if-nez v0, :cond_20

    .line 311
    iput-wide p1, p0, Lcom/gen5w/launcher/svc/KmFast$Rule;->onAt:J

    .line 313
    :cond_20
    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmFast$Rule;->act:Z

    if-eqz v0, :cond_2c

    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmFast$Rule;->told:Z

    if-nez v0, :cond_2c

    .line 314
    iput-boolean v3, p0, Lcom/gen5w/launcher/svc/KmFast$Rule;->told:Z

    .line 315
    const/4 v0, 0x2

    .line 333
    :goto_2b
    return v0

    :cond_2c
    move v0, v2

    .line 317
    goto :goto_2b

    .line 320
    :cond_2e
    if-ltz p3, :cond_3a

    if-eq p3, v6, :cond_3a

    const/16 v0, 0xd

    if-eq p3, v0, :cond_3a

    cmp-long v0, p4, v4

    if-gez v0, :cond_40

    .line 321
    :cond_3a
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/KmFast$Rule;->offAt:J

    move v0, v2

    .line 322
    goto :goto_2b

    .line 324
    :cond_40
    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmFast$Rule;->offAt:J

    cmp-long v0, v0, v4

    if-gez v0, :cond_56

    .line 325
    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmFast$Rule;->began:Z

    if-nez v0, :cond_7b

    const-wide/16 v0, 0x2328

    cmp-long v0, p4, v0

    if-ltz v0, :cond_7b

    const-wide/16 v0, 0x5dc

    sub-long v0, p1, v0

    :goto_54
    iput-wide v0, p0, Lcom/gen5w/launcher/svc/KmFast$Rule;->offAt:J

    .line 327
    :cond_56
    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmFast$Rule;->act:Z

    if-eqz v0, :cond_79

    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmFast$Rule;->onAt:J

    cmp-long v0, v0, v4

    if-gtz v0, :cond_79

    iget v0, p0, Lcom/gen5w/launcher/svc/KmFast$Rule;->asked:I

    const/4 v1, 0x3

    if-ge v0, v1, :cond_79

    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmFast$Rule;->offAt:J

    sub-long v0, p1, v0

    const-wide/16 v4, 0x5dc

    cmp-long v0, v0, v4

    if-ltz v0, :cond_79

    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmFast$Rule;->began:Z

    if-nez v0, :cond_7d

    const-wide/16 v0, 0x1d4c

    cmp-long v0, p4, v0

    if-gez v0, :cond_7d

    :cond_79
    move v0, v2

    .line 328
    goto :goto_2b

    :cond_7b
    move-wide v0, p1

    .line 325
    goto :goto_54

    .line 330
    :cond_7d
    iget v0, p0, Lcom/gen5w/launcher/svc/KmFast$Rule;->asked:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/gen5w/launcher/svc/KmFast$Rule;->asked:I

    .line 332
    const-wide/16 v0, 0x1964

    add-long/2addr v0, p1

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/KmFast$Rule;->offAt:J

    move v0, v3

    .line 333
    goto :goto_2b
.end method

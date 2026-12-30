.class final Lcom/gen5w/launcher/svc/KmPlay$Rule;
.super Ljava/lang/Object;
.source "KmPlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/svc/KmPlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Rule"
.end annotation


# static fields
.field private static final LATE:J = 0xea60L

.field private static final REST:J = 0xea60L

.field private static final WAIT:J = 0xfa0L


# instance fields
.field private fresh:Z

.field last:Z

.field private playAt:J

.field private restAt:J


# direct methods
.method constructor <init>(JZ)V
    .registers 7

    .prologue
    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 80
    iput-boolean p3, p0, Lcom/gen5w/launcher/svc/KmPlay$Rule;->last:Z

    .line 81
    const-wide/32 v0, 0x3a980

    cmp-long v0, p1, v0

    if-gez v0, :cond_10

    const/4 v0, 0x1

    :goto_d
    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPlay$Rule;->fresh:Z

    .line 82
    return-void

    .line 81
    :cond_10
    const/4 v0, 0x0

    goto :goto_d
.end method


# virtual methods
.method done()V
    .registers 3

    .prologue
    .line 121
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/KmPlay$Rule;->playAt:J

    .line 122
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPlay$Rule;->fresh:Z

    .line 123
    return-void
.end method

.method sound(JI)V
    .registers 9

    .prologue
    const/4 v1, 0x1

    const-wide/16 v2, 0x0

    .line 86
    const/4 v0, 0x2

    if-ne p3, v0, :cond_10

    .line 87
    iput-boolean v1, p0, Lcom/gen5w/launcher/svc/KmPlay$Rule;->last:Z

    .line 88
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPlay$Rule;->fresh:Z

    .line 89
    iput-wide v2, p0, Lcom/gen5w/launcher/svc/KmPlay$Rule;->restAt:J

    iput-wide v2, p0, Lcom/gen5w/launcher/svc/KmPlay$Rule;->playAt:J

    .line 101
    :cond_f
    :goto_f
    return-void

    .line 90
    :cond_10
    if-ne p3, v1, :cond_36

    .line 91
    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPlay$Rule;->fresh:Z

    if-nez v0, :cond_26

    .line 92
    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmPlay$Rule;->restAt:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_23

    const-wide/32 v0, 0xea60

    add-long/2addr v0, p1

    :goto_20
    iput-wide v0, p0, Lcom/gen5w/launcher/svc/KmPlay$Rule;->restAt:J

    goto :goto_f

    :cond_23
    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmPlay$Rule;->restAt:J

    goto :goto_20

    .line 93
    :cond_26
    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPlay$Rule;->last:Z

    if-eqz v0, :cond_f

    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmPlay$Rule;->playAt:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_f

    .line 94
    const-wide/16 v0, 0xfa0

    add-long/2addr v0, p1

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/KmPlay$Rule;->playAt:J

    goto :goto_f

    .line 96
    :cond_36
    if-nez p3, :cond_f

    .line 98
    iput-boolean v1, p0, Lcom/gen5w/launcher/svc/KmPlay$Rule;->fresh:Z

    .line 99
    iput-wide v2, p0, Lcom/gen5w/launcher/svc/KmPlay$Rule;->restAt:J

    iput-wide v2, p0, Lcom/gen5w/launcher/svc/KmPlay$Rule;->playAt:J

    goto :goto_f
.end method

.method step(JZ)Z
    .registers 13

    .prologue
    const/4 v0, 0x0

    const-wide/16 v6, 0x0

    .line 105
    iget-wide v2, p0, Lcom/gen5w/launcher/svc/KmPlay$Rule;->restAt:J

    cmp-long v1, v2, v6

    if-lez v1, :cond_13

    iget-wide v2, p0, Lcom/gen5w/launcher/svc/KmPlay$Rule;->restAt:J

    cmp-long v1, p1, v2

    if-ltz v1, :cond_13

    .line 106
    iput-wide v6, p0, Lcom/gen5w/launcher/svc/KmPlay$Rule;->restAt:J

    .line 107
    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/KmPlay$Rule;->last:Z

    .line 109
    :cond_13
    iget-wide v2, p0, Lcom/gen5w/launcher/svc/KmPlay$Rule;->playAt:J

    cmp-long v1, v2, v6

    if-lez v1, :cond_26

    iget-wide v2, p0, Lcom/gen5w/launcher/svc/KmPlay$Rule;->playAt:J

    const-wide/32 v4, 0xea60

    add-long/2addr v2, v4

    cmp-long v1, p1, v2

    if-ltz v1, :cond_26

    .line 110
    invoke-virtual {p0}, Lcom/gen5w/launcher/svc/KmPlay$Rule;->done()V

    .line 112
    :cond_26
    iget-wide v2, p0, Lcom/gen5w/launcher/svc/KmPlay$Rule;->playAt:J

    cmp-long v1, v2, v6

    if-lez v1, :cond_35

    iget-wide v2, p0, Lcom/gen5w/launcher/svc/KmPlay$Rule;->playAt:J

    cmp-long v1, p1, v2

    if-ltz v1, :cond_35

    if-nez p3, :cond_35

    const/4 v0, 0x1

    :cond_35
    return v0
.end method

.method until()J
    .registers 5

    .prologue
    .line 117
    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmPlay$Rule;->playAt:J

    const-wide/32 v2, 0xea60

    add-long/2addr v0, v2

    return-wide v0
.end method

.class final Lcom/gen5w/launcher/render/KmStock$Pick;
.super Ljava/lang/Object;
.source "KmStock.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/KmStock;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Pick"
.end annotation


# static fields
.field static final NEVER:J = 0xea60L

.field static final STEADY:J = 0xbb8L


# instance fields
.field private good:Z

.field private listAt:J

.field private over:Z

.field private two:Z

.field private twoAt:J


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method begin(JZ)Z
    .registers 7

    .prologue
    .line 72
    iput-boolean p3, p0, Lcom/gen5w/launcher/render/KmStock$Pick;->two:Z

    .line 73
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gen5w/launcher/render/KmStock$Pick;->over:Z

    iput-boolean v0, p0, Lcom/gen5w/launcher/render/KmStock$Pick;->good:Z

    .line 74
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/gen5w/launcher/render/KmStock$Pick;->listAt:J

    .line 75
    iput-wide p1, p0, Lcom/gen5w/launcher/render/KmStock$Pick;->twoAt:J

    .line 76
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/KmStock$Pick;->two:Z

    return v0
.end method

.method step(JZZ)Z
    .registers 10

    .prologue
    const-wide/16 v2, 0x0

    const/4 v4, 0x1

    .line 81
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/KmStock$Pick;->two:Z

    if-eqz v0, :cond_23

    .line 82
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/KmStock$Pick;->good:Z

    or-int/2addr v0, p4

    iput-boolean v0, p0, Lcom/gen5w/launcher/render/KmStock$Pick;->good:Z

    .line 83
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/KmStock$Pick;->good:Z

    if-nez v0, :cond_20

    iget-wide v0, p0, Lcom/gen5w/launcher/render/KmStock$Pick;->twoAt:J

    sub-long v0, p1, v0

    const-wide/32 v2, 0xea60

    cmp-long v0, v0, v2

    if-ltz v0, :cond_20

    .line 84
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gen5w/launcher/render/KmStock$Pick;->two:Z

    .line 85
    iput-boolean v4, p0, Lcom/gen5w/launcher/render/KmStock$Pick;->over:Z

    .line 87
    :cond_20
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/KmStock$Pick;->two:Z

    .line 97
    :goto_22
    return v0

    .line 89
    :cond_23
    if-eqz p3, :cond_29

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/KmStock$Pick;->over:Z

    if-eqz v0, :cond_2e

    .line 90
    :cond_29
    iput-wide v2, p0, Lcom/gen5w/launcher/render/KmStock$Pick;->listAt:J

    .line 97
    :cond_2b
    :goto_2b
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/KmStock$Pick;->two:Z

    goto :goto_22

    .line 91
    :cond_2e
    iget-wide v0, p0, Lcom/gen5w/launcher/render/KmStock$Pick;->listAt:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_37

    .line 92
    iput-wide p1, p0, Lcom/gen5w/launcher/render/KmStock$Pick;->listAt:J

    goto :goto_2b

    .line 93
    :cond_37
    iget-wide v0, p0, Lcom/gen5w/launcher/render/KmStock$Pick;->listAt:J

    sub-long v0, p1, v0

    const-wide/16 v2, 0xbb8

    cmp-long v0, v0, v2

    if-ltz v0, :cond_2b

    .line 94
    iput-boolean v4, p0, Lcom/gen5w/launcher/render/KmStock$Pick;->two:Z

    .line 95
    iput-wide p1, p0, Lcom/gen5w/launcher/render/KmStock$Pick;->twoAt:J

    goto :goto_2b
.end method

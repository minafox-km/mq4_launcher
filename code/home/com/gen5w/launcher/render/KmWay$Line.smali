.class final Lcom/gen5w/launcher/render/KmWay$Line;
.super Ljava/lang/Object;
.source "KmWay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/KmWay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Line"
.end annotation


# instance fields
.field cost:D

.field stop:Z

.field sure:I

.field tip:I

.field turn:I

.field xy:[F


# direct methods
.method constructor <init>()V
    .registers 2

    .prologue
    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    const/4 v0, -0x1

    iput v0, p0, Lcom/gen5w/launcher/render/KmWay$Line;->turn:I

    return-void
.end method


# virtual methods
.method pack(Ljava/util/List;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<[F>;)V"
        }
    .end annotation

    .prologue
    const/4 v2, 0x0

    .line 59
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/gen5w/launcher/render/KmWay$Line;->xy:[F

    move v1, v2

    .line 60
    :goto_c
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_35

    .line 61
    iget-object v3, p0, Lcom/gen5w/launcher/render/KmWay$Line;->xy:[F

    mul-int/lit8 v4, v1, 0x2

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    aget v0, v0, v2

    aput v0, v3, v4

    .line 62
    iget-object v3, p0, Lcom/gen5w/launcher/render/KmWay$Line;->xy:[F

    mul-int/lit8 v0, v1, 0x2

    add-int/lit8 v4, v0, 0x1

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    const/4 v5, 0x1

    aget v0, v0, v5

    aput v0, v3, v4

    .line 60
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_c

    .line 64
    :cond_35
    return-void
.end method

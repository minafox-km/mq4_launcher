.class Lkm/mq4/side/CarFeed$1;
.super Ljava/lang/Object;
.source "CarFeed.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkm/mq4/side/CarFeed;->tell()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 68
    # getter for: Lkm/mq4/side/CarFeed;->LISTENERS:Ljava/util/List;
    invoke-static {}, Lkm/mq4/side/CarFeed;->access$000()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v1, v0

    :goto_b
    if-ltz v1, :cond_28

    # getter for: Lkm/mq4/side/CarFeed;->LISTENERS:Ljava/util/List;
    invoke-static {}, Lkm/mq4/side/CarFeed;->access$000()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_24

    # getter for: Lkm/mq4/side/CarFeed;->LISTENERS:Ljava/util/List;
    invoke-static {}, Lkm/mq4/side/CarFeed;->access$000()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkm/mq4/side/CarFeed$Listener;

    invoke-interface {v0}, Lkm/mq4/side/CarFeed$Listener;->changed()V

    :cond_24
    add-int/lit8 v0, v1, -0x1

    move v1, v0

    goto :goto_b

    .line 69
    :cond_28
    return-void
.end method

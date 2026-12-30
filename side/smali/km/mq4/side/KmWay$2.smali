.class Lkm/mq4/side/KmWay$2;
.super Ljava/lang/Object;
.source "KmWay.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkm/mq4/side/KmWay;->find(FFFIIFFF)Lkm/mq4/side/KmWay$Line;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator",
        "<",
        "Lkm/mq4/side/KmWay$Step;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lkm/mq4/side/KmWay;


# direct methods
.method constructor <init>(Lkm/mq4/side/KmWay;)V
    .registers 2

    .prologue
    .line 610
    iput-object p1, p0, Lkm/mq4/side/KmWay$2;->this$0:Lkm/mq4/side/KmWay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lkm/mq4/side/KmWay$Step;Lkm/mq4/side/KmWay$Step;)I
    .registers 7

    .prologue
    .line 613
    iget-wide v0, p1, Lkm/mq4/side/KmWay$Step;->cost:D

    iget-wide v2, p2, Lkm/mq4/side/KmWay$Step;->cost:D

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Double;->compare(DD)I

    move-result v0

    return v0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 4

    .prologue
    .line 610
    check-cast p1, Lkm/mq4/side/KmWay$Step;

    check-cast p2, Lkm/mq4/side/KmWay$Step;

    invoke-virtual {p0, p1, p2}, Lkm/mq4/side/KmWay$2;->compare(Lkm/mq4/side/KmWay$Step;Lkm/mq4/side/KmWay$Step;)I

    move-result v0

    return v0
.end method

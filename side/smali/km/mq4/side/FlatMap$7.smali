.class Lkm/mq4/side/FlatMap$7;
.super Ljava/lang/Object;
.source "FlatMap.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkm/mq4/side/FlatMap;->names(Lkm/mq4/side/FlatMap$Sheet;Ljava/util/List;DZ)V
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
        "Lkm/mq4/side/FlatMap$Name;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 424
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lkm/mq4/side/FlatMap$Name;Lkm/mq4/side/FlatMap$Name;)I
    .registers 5

    .prologue
    .line 425
    iget v0, p2, Lkm/mq4/side/FlatMap$Name;->weight:I

    iget v1, p1, Lkm/mq4/side/FlatMap$Name;->weight:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 4

    .prologue
    .line 424
    check-cast p1, Lkm/mq4/side/FlatMap$Name;

    check-cast p2, Lkm/mq4/side/FlatMap$Name;

    invoke-virtual {p0, p1, p2}, Lkm/mq4/side/FlatMap$7;->compare(Lkm/mq4/side/FlatMap$Name;Lkm/mq4/side/FlatMap$Name;)I

    move-result v0

    return v0
.end method

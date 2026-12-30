.class Lkm/mq4/side/KmWay$1;
.super Ljava/lang/Object;
.source "KmWay.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkm/mq4/side/KmWay;->follow(FFF[F[IFFI)Lkm/mq4/side/KmWay$Line;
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
    .line 455
    iput-object p1, p0, Lkm/mq4/side/KmWay$1;->this$0:Lkm/mq4/side/KmWay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lkm/mq4/side/KmWay$Step;Lkm/mq4/side/KmWay$Step;)I
    .registers 5

    .prologue
    .line 458
    iget v0, p1, Lkm/mq4/side/KmWay$Step;->length:F

    iget v1, p2, Lkm/mq4/side/KmWay$Step;->length:F

    invoke-static {v0, v1}, Ljava/lang/Float;->compare(FF)I

    move-result v0

    return v0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 4

    .prologue
    .line 455
    check-cast p1, Lkm/mq4/side/KmWay$Step;

    check-cast p2, Lkm/mq4/side/KmWay$Step;

    invoke-virtual {p0, p1, p2}, Lkm/mq4/side/KmWay$1;->compare(Lkm/mq4/side/KmWay$Step;Lkm/mq4/side/KmWay$Step;)I

    move-result v0

    return v0
.end method

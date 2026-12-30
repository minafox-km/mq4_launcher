.class Lcom/gen5w/launcher/render/KmWay$2;
.super Ljava/lang/Object;
.source "KmWay.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/KmWay;->find(FFFIIFFF)Lcom/gen5w/launcher/render/KmWay$Line;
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
        "Lcom/gen5w/launcher/render/KmWay$Step;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/render/KmWay;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/KmWay;)V
    .registers 2

    .prologue
    .line 610
    iput-object p1, p0, Lcom/gen5w/launcher/render/KmWay$2;->this$0:Lcom/gen5w/launcher/render/KmWay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/gen5w/launcher/render/KmWay$Step;Lcom/gen5w/launcher/render/KmWay$Step;)I
    .registers 7

    .prologue
    .line 613
    iget-wide v0, p1, Lcom/gen5w/launcher/render/KmWay$Step;->cost:D

    iget-wide v2, p2, Lcom/gen5w/launcher/render/KmWay$Step;->cost:D

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Double;->compare(DD)I

    move-result v0

    return v0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 4

    .prologue
    .line 610
    check-cast p1, Lcom/gen5w/launcher/render/KmWay$Step;

    check-cast p2, Lcom/gen5w/launcher/render/KmWay$Step;

    invoke-virtual {p0, p1, p2}, Lcom/gen5w/launcher/render/KmWay$2;->compare(Lcom/gen5w/launcher/render/KmWay$Step;Lcom/gen5w/launcher/render/KmWay$Step;)I

    move-result v0

    return v0
.end method

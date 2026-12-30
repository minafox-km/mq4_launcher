.class Lcom/gen5w/launcher/render/KmWay$1;
.super Ljava/lang/Object;
.source "KmWay.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/KmWay;->follow(FFF[F[IFFI)Lcom/gen5w/launcher/render/KmWay$Line;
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
    .line 455
    iput-object p1, p0, Lcom/gen5w/launcher/render/KmWay$1;->this$0:Lcom/gen5w/launcher/render/KmWay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/gen5w/launcher/render/KmWay$Step;Lcom/gen5w/launcher/render/KmWay$Step;)I
    .registers 5

    .prologue
    .line 458
    iget v0, p1, Lcom/gen5w/launcher/render/KmWay$Step;->length:F

    iget v1, p2, Lcom/gen5w/launcher/render/KmWay$Step;->length:F

    invoke-static {v0, v1}, Ljava/lang/Float;->compare(FF)I

    move-result v0

    return v0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 4

    .prologue
    .line 455
    check-cast p1, Lcom/gen5w/launcher/render/KmWay$Step;

    check-cast p2, Lcom/gen5w/launcher/render/KmWay$Step;

    invoke-virtual {p0, p1, p2}, Lcom/gen5w/launcher/render/KmWay$1;->compare(Lcom/gen5w/launcher/render/KmWay$Step;Lcom/gen5w/launcher/render/KmWay$Step;)I

    move-result v0

    return v0
.end method

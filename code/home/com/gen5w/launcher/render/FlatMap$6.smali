.class Lcom/gen5w/launcher/render/FlatMap$6;
.super Ljava/lang/Object;
.source "FlatMap.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/FlatMap;->names(Lcom/gen5w/launcher/render/FlatMap$Sheet;Ljava/util/List;DZ)V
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
        "Lcom/gen5w/launcher/render/MapPack$Place;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 417
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/gen5w/launcher/render/MapPack$Place;Lcom/gen5w/launcher/render/MapPack$Place;)I
    .registers 5

    .prologue
    .line 418
    # invokes: Lcom/gen5w/launcher/render/FlatMap;->rank(Lcom/gen5w/launcher/render/MapPack$Place;)I
    invoke-static {p2}, Lcom/gen5w/launcher/render/FlatMap;->access$1500(Lcom/gen5w/launcher/render/MapPack$Place;)I

    move-result v0

    # invokes: Lcom/gen5w/launcher/render/FlatMap;->rank(Lcom/gen5w/launcher/render/MapPack$Place;)I
    invoke-static {p1}, Lcom/gen5w/launcher/render/FlatMap;->access$1500(Lcom/gen5w/launcher/render/MapPack$Place;)I

    move-result v1

    sub-int/2addr v0, v1

    return v0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 4

    .prologue
    .line 417
    check-cast p1, Lcom/gen5w/launcher/render/MapPack$Place;

    check-cast p2, Lcom/gen5w/launcher/render/MapPack$Place;

    invoke-virtual {p0, p1, p2}, Lcom/gen5w/launcher/render/FlatMap$6;->compare(Lcom/gen5w/launcher/render/MapPack$Place;Lcom/gen5w/launcher/render/MapPack$Place;)I

    move-result v0

    return v0
.end method

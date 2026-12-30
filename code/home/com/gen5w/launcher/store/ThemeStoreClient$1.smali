.class Lcom/gen5w/launcher/store/ThemeStoreClient$1;
.super Ljava/lang/Object;
.source "ThemeStoreClient.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/store/ThemeStoreClient;->parseCatalogResponse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/store/StoreThemeListing$CatalogResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/gen5w/launcher/store/StoreThemeListing;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/store/ThemeStoreClient;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/store/ThemeStoreClient;)V
    .registers 2

    .line 144
    iput-object p1, p0, Lcom/gen5w/launcher/store/ThemeStoreClient$1;->this$0:Lcom/gen5w/launcher/store/ThemeStoreClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/gen5w/launcher/store/StoreThemeListing;Lcom/gen5w/launcher/store/StoreThemeListing;)I
    .registers 10

    .line 147
    iget-wide v0, p1, Lcom/gen5w/launcher/store/StoreThemeListing;->updatedAtMs:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_b

    iget-wide v0, p1, Lcom/gen5w/launcher/store/StoreThemeListing;->updatedAtMs:J

    goto :goto_d

    :cond_b
    iget-wide v0, p1, Lcom/gen5w/launcher/store/StoreThemeListing;->createdAtMs:J

    .line 148
    :goto_d
    iget-wide v4, p2, Lcom/gen5w/launcher/store/StoreThemeListing;->updatedAtMs:J

    cmp-long v6, v4, v2

    if-lez v6, :cond_16

    iget-wide v2, p2, Lcom/gen5w/launcher/store/StoreThemeListing;->updatedAtMs:J

    goto :goto_18

    :cond_16
    iget-wide v2, p2, Lcom/gen5w/launcher/store/StoreThemeListing;->createdAtMs:J

    :goto_18
    cmp-long v4, v0, v2

    const/4 v5, -0x1

    const/4 v6, 0x1

    if-eqz v4, :cond_24

    cmp-long p1, v2, v0

    if-lez p1, :cond_23

    const/4 v5, 0x1

    :cond_23
    return v5

    .line 152
    :cond_24
    iget-wide v0, p1, Lcom/gen5w/launcher/store/StoreThemeListing;->createdAtMs:J

    iget-wide v2, p2, Lcom/gen5w/launcher/store/StoreThemeListing;->createdAtMs:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_36

    .line 153
    iget-wide v0, p2, Lcom/gen5w/launcher/store/StoreThemeListing;->createdAtMs:J

    iget-wide p1, p1, Lcom/gen5w/launcher/store/StoreThemeListing;->createdAtMs:J

    cmp-long v2, v0, p1

    if-lez v2, :cond_35

    const/4 v5, 0x1

    :cond_35
    return v5

    .line 155
    :cond_36
    iget v0, p1, Lcom/gen5w/launcher/store/StoreThemeListing;->revision:I

    iget v1, p2, Lcom/gen5w/launcher/store/StoreThemeListing;->revision:I

    if-eq v0, v1, :cond_42

    .line 156
    iget p2, p2, Lcom/gen5w/launcher/store/StoreThemeListing;->revision:I

    iget p1, p1, Lcom/gen5w/launcher/store/StoreThemeListing;->revision:I

    sub-int/2addr p2, p1

    return p2

    .line 158
    :cond_42
    iget-object p1, p1, Lcom/gen5w/launcher/store/StoreThemeListing;->name:Ljava/lang/String;

    iget-object p2, p2, Lcom/gen5w/launcher/store/StoreThemeListing;->name:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 144
    check-cast p1, Lcom/gen5w/launcher/store/StoreThemeListing;

    check-cast p2, Lcom/gen5w/launcher/store/StoreThemeListing;

    invoke-virtual {p0, p1, p2}, Lcom/gen5w/launcher/store/ThemeStoreClient$1;->compare(Lcom/gen5w/launcher/store/StoreThemeListing;Lcom/gen5w/launcher/store/StoreThemeListing;)I

    move-result p1

    return p1
.end method

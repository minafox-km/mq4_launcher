.class public final Lcom/gen5w/launcher/store/StoreThemeListing$CatalogResult;
.super Ljava/lang/Object;
.source "StoreThemeListing.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/store/StoreThemeListing;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "CatalogResult"
.end annotation


# instance fields
.field public final categories:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final errorMessage:Ljava/lang/String;

.field public final generatedAt:Ljava/lang/String;

.field public final ok:Z

.field public final themes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/store/StoreThemeListing;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(ZLjava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/store/StoreThemeListing;",
            ">;)V"
        }
    .end annotation

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    iput-boolean p1, p0, Lcom/gen5w/launcher/store/StoreThemeListing$CatalogResult;->ok:Z

    if-nez p2, :cond_9

    const-string p2, ""

    .line 49
    :cond_9
    iput-object p2, p0, Lcom/gen5w/launcher/store/StoreThemeListing$CatalogResult;->errorMessage:Ljava/lang/String;

    if-nez p3, :cond_f

    const-string p3, ""

    .line 50
    :cond_f
    iput-object p3, p0, Lcom/gen5w/launcher/store/StoreThemeListing$CatalogResult;->generatedAt:Ljava/lang/String;

    if-nez p4, :cond_17

    .line 51
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p4

    :cond_17
    iput-object p4, p0, Lcom/gen5w/launcher/store/StoreThemeListing$CatalogResult;->categories:Ljava/util/List;

    if-nez p5, :cond_1f

    .line 52
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p5

    :cond_1f
    iput-object p5, p0, Lcom/gen5w/launcher/store/StoreThemeListing$CatalogResult;->themes:Ljava/util/List;

    return-void
.end method

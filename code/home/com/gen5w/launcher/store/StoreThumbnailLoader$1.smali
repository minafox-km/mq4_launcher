.class Lcom/gen5w/launcher/store/StoreThumbnailLoader$1;
.super Landroid/util/LruCache;
.source "StoreThumbnailLoader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/store/StoreThumbnailLoader;-><init>(Landroid/content/Context;Lcom/gen5w/launcher/store/ThemeStoreClient;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/util/LruCache<",
        "Ljava/lang/String;",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/store/StoreThumbnailLoader;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/store/StoreThumbnailLoader;I)V
    .registers 3

    .line 44
    iput-object p1, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$1;->this$0:Lcom/gen5w/launcher/store/StoreThumbnailLoader;

    invoke-direct {p0, p2}, Landroid/util/LruCache;-><init>(I)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic sizeOf(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 44
    check-cast p1, Ljava/lang/String;

    check-cast p2, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1, p2}, Lcom/gen5w/launcher/store/StoreThumbnailLoader$1;->sizeOf(Ljava/lang/String;Landroid/graphics/Bitmap;)I

    move-result p1

    return p1
.end method

.method protected sizeOf(Ljava/lang/String;Landroid/graphics/Bitmap;)I
    .registers 3

    .line 47
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getByteCount()I

    move-result p1

    div-int/lit16 p1, p1, 0x400

    const/4 p2, 0x1

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1
.end method

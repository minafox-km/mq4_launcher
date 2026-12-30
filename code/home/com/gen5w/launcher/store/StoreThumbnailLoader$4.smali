.class Lcom/gen5w/launcher/store/StoreThumbnailLoader$4;
.super Ljava/lang/Object;
.source "StoreThumbnailLoader.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/store/StoreThumbnailLoader;->trimDiskCacheIfNeeded()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Ljava/io/File;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/store/StoreThumbnailLoader;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/store/StoreThumbnailLoader;)V
    .registers 2

    .line 223
    iput-object p1, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$4;->this$0:Lcom/gen5w/launcher/store/StoreThumbnailLoader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Ljava/io/File;Ljava/io/File;)I
    .registers 5

    .line 226
    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    invoke-virtual {p2}, Ljava/io/File;->lastModified()J

    move-result-wide p1

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Long;->compare(JJ)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 223
    check-cast p1, Ljava/io/File;

    check-cast p2, Ljava/io/File;

    invoke-virtual {p0, p1, p2}, Lcom/gen5w/launcher/store/StoreThumbnailLoader$4;->compare(Ljava/io/File;Ljava/io/File;)I

    move-result p1

    return p1
.end method

.class Lcom/gen5w/launcher/store/StoreThumbnailLoader$2;
.super Ljava/lang/Object;
.source "StoreThumbnailLoader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/store/StoreThumbnailLoader;->loadRemoteThumbnail(Landroid/widget/ImageView;Ljava/lang/String;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/store/StoreThumbnailLoader;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$ref:Ljava/lang/ref/WeakReference;

.field final synthetic val$reqH:I

.field final synthetic val$reqW:I

.field final synthetic val$thumbnailUrl:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/store/StoreThumbnailLoader;Ljava/lang/String;IILjava/lang/String;Ljava/lang/ref/WeakReference;)V
    .registers 7

    .line 74
    iput-object p1, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$2;->this$0:Lcom/gen5w/launcher/store/StoreThumbnailLoader;

    iput-object p2, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$2;->val$thumbnailUrl:Ljava/lang/String;

    iput p3, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$2;->val$reqW:I

    iput p4, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$2;->val$reqH:I

    iput-object p5, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$2;->val$key:Ljava/lang/String;

    iput-object p6, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$2;->val$ref:Ljava/lang/ref/WeakReference;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 78
    :try_start_0
    iget-object v0, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$2;->this$0:Lcom/gen5w/launcher/store/StoreThumbnailLoader;

    iget-object v1, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$2;->val$thumbnailUrl:Ljava/lang/String;

    # invokes: Lcom/gen5w/launcher/store/StoreThumbnailLoader;->getDiskFile(Ljava/lang/String;)Ljava/io/File;
    invoke-static {v0, v1}, Lcom/gen5w/launcher/store/StoreThumbnailLoader;->access$000(Lcom/gen5w/launcher/store/StoreThumbnailLoader;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    .line 80
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_26

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x8

    cmp-long v6, v2, v4

    if-lez v6, :cond_26

    .line 81
    iget v1, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$2;->val$reqW:I

    iget v2, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$2;->val$reqH:I

    # invokes: Lcom/gen5w/launcher/store/StoreThumbnailLoader;->decodeSampledFile(Ljava/io/File;II)Landroid/graphics/Bitmap;
    invoke-static {v0, v1, v2}, Lcom/gen5w/launcher/store/StoreThumbnailLoader;->access$100(Ljava/io/File;II)Landroid/graphics/Bitmap;

    move-result-object v1

    if-nez v1, :cond_26

    .line 83
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    :cond_26
    if-nez v1, :cond_4c

    .line 87
    iget-object v2, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$2;->this$0:Lcom/gen5w/launcher/store/StoreThumbnailLoader;

    # getter for: Lcom/gen5w/launcher/store/StoreThumbnailLoader;->client:Lcom/gen5w/launcher/store/ThemeStoreClient;
    invoke-static {v2}, Lcom/gen5w/launcher/store/StoreThumbnailLoader;->access$200(Lcom/gen5w/launcher/store/StoreThumbnailLoader;)Lcom/gen5w/launcher/store/ThemeStoreClient;

    move-result-object v2

    iget-object v3, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$2;->val$thumbnailUrl:Ljava/lang/String;

    const/high16 v4, 0x600000

    invoke-virtual {v2, v3, v4}, Lcom/gen5w/launcher/store/ThemeStoreClient;->downloadThumbnailBytes(Ljava/lang/String;I)[B

    move-result-object v2

    if-eqz v2, :cond_4c

    .line 88
    array-length v3, v2

    const/16 v4, 0x8

    if-le v3, v4, :cond_4c

    .line 89
    iget v1, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$2;->val$reqW:I

    iget v3, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$2;->val$reqH:I

    # invokes: Lcom/gen5w/launcher/store/StoreThumbnailLoader;->decodeSampledBytes([BII)Landroid/graphics/Bitmap;
    invoke-static {v2, v1, v3}, Lcom/gen5w/launcher/store/StoreThumbnailLoader;->access$300([BII)Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_4c

    .line 91
    iget-object v3, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$2;->this$0:Lcom/gen5w/launcher/store/StoreThumbnailLoader;

    # invokes: Lcom/gen5w/launcher/store/StoreThumbnailLoader;->writeDiskSafe(Ljava/io/File;[B)V
    invoke-static {v3, v0, v2}, Lcom/gen5w/launcher/store/StoreThumbnailLoader;->access$400(Lcom/gen5w/launcher/store/StoreThumbnailLoader;Ljava/io/File;[B)V

    :cond_4c
    if-eqz v1, :cond_67

    .line 96
    iget-object v0, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$2;->this$0:Lcom/gen5w/launcher/store/StoreThumbnailLoader;

    # getter for: Lcom/gen5w/launcher/store/StoreThumbnailLoader;->memCache:Landroid/util/LruCache;
    invoke-static {v0}, Lcom/gen5w/launcher/store/StoreThumbnailLoader;->access$500(Lcom/gen5w/launcher/store/StoreThumbnailLoader;)Landroid/util/LruCache;

    move-result-object v0

    iget-object v2, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$2;->val$key:Ljava/lang/String;

    invoke-virtual {v0, v2, v1}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 98
    iget-object v0, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$2;->this$0:Lcom/gen5w/launcher/store/StoreThumbnailLoader;

    # getter for: Lcom/gen5w/launcher/store/StoreThumbnailLoader;->mainHandler:Landroid/os/Handler;
    invoke-static {v0}, Lcom/gen5w/launcher/store/StoreThumbnailLoader;->access$600(Lcom/gen5w/launcher/store/StoreThumbnailLoader;)Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lcom/gen5w/launcher/store/StoreThumbnailLoader$2$1;

    invoke-direct {v2, p0, v1}, Lcom/gen5w/launcher/store/StoreThumbnailLoader$2$1;-><init>(Lcom/gen5w/launcher/store/StoreThumbnailLoader$2;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_67
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_67} :catch_67

    :catch_67
    :cond_67
    return-void
.end method

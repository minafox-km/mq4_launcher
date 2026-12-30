.class Lcom/gen5w/launcher/store/StoreThumbnailLoader$3;
.super Ljava/lang/Object;
.source "StoreThumbnailLoader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/store/StoreThumbnailLoader;->loadLocalThumbnail(Landroid/widget/ImageView;Ljava/io/File;Ljava/io/File;[BII)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/store/StoreThumbnailLoader;

.field final synthetic val$fallbackBytes:[B

.field final synthetic val$hasBytes:Z

.field final synthetic val$hasLocal:Z

.field final synthetic val$hasZip:Z

.field final synthetic val$id:Ljava/lang/String;

.field final synthetic val$localFile:Ljava/io/File;

.field final synthetic val$ref:Ljava/lang/ref/WeakReference;

.field final synthetic val$reqH:I

.field final synthetic val$reqW:I

.field final synthetic val$zipFile:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/store/StoreThumbnailLoader;ZLjava/io/File;IIZLjava/io/File;Z[BLjava/lang/String;Ljava/lang/ref/WeakReference;)V
    .registers 12

    .line 145
    iput-object p1, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$3;->this$0:Lcom/gen5w/launcher/store/StoreThumbnailLoader;

    iput-boolean p2, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$3;->val$hasLocal:Z

    iput-object p3, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$3;->val$localFile:Ljava/io/File;

    iput p4, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$3;->val$reqW:I

    iput p5, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$3;->val$reqH:I

    iput-boolean p6, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$3;->val$hasZip:Z

    iput-object p7, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$3;->val$zipFile:Ljava/io/File;

    iput-boolean p8, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$3;->val$hasBytes:Z

    iput-object p9, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$3;->val$fallbackBytes:[B

    iput-object p10, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$3;->val$id:Ljava/lang/String;

    iput-object p11, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$3;->val$ref:Ljava/lang/ref/WeakReference;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    const/4 v0, 0x0

    .line 150
    :try_start_1
    iget-boolean v1, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$3;->val$hasLocal:Z

    if-eqz v1, :cond_10

    .line 151
    iget-object v1, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$3;->val$localFile:Ljava/io/File;

    iget v2, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$3;->val$reqW:I

    iget v3, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$3;->val$reqH:I

    # invokes: Lcom/gen5w/launcher/store/StoreThumbnailLoader;->decodeSampledFile(Ljava/io/File;II)Landroid/graphics/Bitmap;
    invoke-static {v1, v2, v3}, Lcom/gen5w/launcher/store/StoreThumbnailLoader;->access$100(Ljava/io/File;II)Landroid/graphics/Bitmap;

    move-result-object v1

    goto :goto_29

    .line 152
    :cond_10
    iget-boolean v1, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$3;->val$hasZip:Z

    if-eqz v1, :cond_2b

    .line 153
    iget-object v1, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$3;->val$zipFile:Ljava/io/File;

    const/high16 v2, 0x400000

    invoke-static {v1, v2}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->readZipThumbnailBytes(Ljava/io/File;I)[B

    move-result-object v1

    if-eqz v1, :cond_3a

    .line 154
    array-length v2, v1

    if-lez v2, :cond_3a

    .line 155
    iget v2, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$3;->val$reqW:I

    iget v3, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$3;->val$reqH:I

    # invokes: Lcom/gen5w/launcher/store/StoreThumbnailLoader;->decodeSampledBytes([BII)Landroid/graphics/Bitmap;
    invoke-static {v1, v2, v3}, Lcom/gen5w/launcher/store/StoreThumbnailLoader;->access$300([BII)Landroid/graphics/Bitmap;

    move-result-object v1

    :goto_29
    move-object v0, v1

    goto :goto_3a

    .line 157
    :cond_2b
    iget-boolean v1, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$3;->val$hasBytes:Z

    if-eqz v1, :cond_3a

    .line 158
    iget-object v1, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$3;->val$fallbackBytes:[B

    iget v2, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$3;->val$reqW:I

    iget v3, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$3;->val$reqH:I

    # invokes: Lcom/gen5w/launcher/store/StoreThumbnailLoader;->decodeSampledBytes([BII)Landroid/graphics/Bitmap;
    invoke-static {v1, v2, v3}, Lcom/gen5w/launcher/store/StoreThumbnailLoader;->access$300([BII)Landroid/graphics/Bitmap;

    move-result-object v1
    :try_end_39
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_39} :catch_3a

    goto :goto_29

    :catch_3a
    :cond_3a
    :goto_3a
    if-eqz v0, :cond_55

    .line 163
    iget-object v1, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$3;->this$0:Lcom/gen5w/launcher/store/StoreThumbnailLoader;

    # getter for: Lcom/gen5w/launcher/store/StoreThumbnailLoader;->memCache:Landroid/util/LruCache;
    invoke-static {v1}, Lcom/gen5w/launcher/store/StoreThumbnailLoader;->access$500(Lcom/gen5w/launcher/store/StoreThumbnailLoader;)Landroid/util/LruCache;

    move-result-object v1

    iget-object v2, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$3;->val$id:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 165
    iget-object v1, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$3;->this$0:Lcom/gen5w/launcher/store/StoreThumbnailLoader;

    # getter for: Lcom/gen5w/launcher/store/StoreThumbnailLoader;->mainHandler:Landroid/os/Handler;
    invoke-static {v1}, Lcom/gen5w/launcher/store/StoreThumbnailLoader;->access$600(Lcom/gen5w/launcher/store/StoreThumbnailLoader;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/gen5w/launcher/store/StoreThumbnailLoader$3$1;

    invoke-direct {v2, p0, v0}, Lcom/gen5w/launcher/store/StoreThumbnailLoader$3$1;-><init>(Lcom/gen5w/launcher/store/StoreThumbnailLoader$3;Landroid/graphics/Bitmap;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_55
    return-void
.end method

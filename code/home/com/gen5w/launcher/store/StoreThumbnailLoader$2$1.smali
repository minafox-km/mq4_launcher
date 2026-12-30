.class Lcom/gen5w/launcher/store/StoreThumbnailLoader$2$1;
.super Ljava/lang/Object;
.source "StoreThumbnailLoader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/store/StoreThumbnailLoader$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/gen5w/launcher/store/StoreThumbnailLoader$2;

.field final synthetic val$finalBmp:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/store/StoreThumbnailLoader$2;Landroid/graphics/Bitmap;)V
    .registers 3

    .line 98
    iput-object p1, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$2$1;->this$1:Lcom/gen5w/launcher/store/StoreThumbnailLoader$2;

    iput-object p2, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$2$1;->val$finalBmp:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 101
    iget-object v0, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$2$1;->this$1:Lcom/gen5w/launcher/store/StoreThumbnailLoader$2;

    iget-object v0, v0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$2;->val$ref:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    if-eqz v0, :cond_1f

    .line 102
    iget-object v1, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$2$1;->this$1:Lcom/gen5w/launcher/store/StoreThumbnailLoader$2;

    iget-object v1, v1, Lcom/gen5w/launcher/store/StoreThumbnailLoader$2;->val$key:Ljava/lang/String;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1f

    .line 103
    iget-object v1, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$2$1;->val$finalBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_1f
    return-void
.end method

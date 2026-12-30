.class Lkm/mq4/side/MediaFeed$2$1;
.super Ljava/lang/Object;
.source "MediaFeed.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkm/mq4/side/MediaFeed$2;->done(ZLjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkm/mq4/side/MediaFeed$2;

.field final synthetic val$bm:Landroid/graphics/Bitmap;

.field final synthetic val$path:Ljava/lang/String;


# direct methods
.method constructor <init>(Lkm/mq4/side/MediaFeed$2;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 252
    iput-object p1, p0, Lkm/mq4/side/MediaFeed$2$1;->this$0:Lkm/mq4/side/MediaFeed$2;

    iput-object p2, p0, Lkm/mq4/side/MediaFeed$2$1;->val$path:Ljava/lang/String;

    iput-object p3, p0, Lkm/mq4/side/MediaFeed$2$1;->val$bm:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 254
    iget-object v0, p0, Lkm/mq4/side/MediaFeed$2$1;->this$0:Lkm/mq4/side/MediaFeed$2;

    iget-object v0, v0, Lkm/mq4/side/MediaFeed$2;->val$s:Lkm/mq4/side/MediaFeed$Src;

    iget-object v1, p0, Lkm/mq4/side/MediaFeed$2$1;->val$path:Ljava/lang/String;

    iput-object v1, v0, Lkm/mq4/side/MediaFeed$Src;->artPath:Ljava/lang/String;

    .line 255
    iget-object v0, p0, Lkm/mq4/side/MediaFeed$2$1;->this$0:Lkm/mq4/side/MediaFeed$2;

    iget-object v0, v0, Lkm/mq4/side/MediaFeed$2;->val$s:Lkm/mq4/side/MediaFeed$Src;

    iget-object v1, p0, Lkm/mq4/side/MediaFeed$2$1;->val$bm:Landroid/graphics/Bitmap;

    iput-object v1, v0, Lkm/mq4/side/MediaFeed$Src;->art:Landroid/graphics/Bitmap;

    .line 256
    # invokes: Lkm/mq4/side/MediaFeed;->changed()V
    invoke-static {}, Lkm/mq4/side/MediaFeed;->access$100()V

    .line 257
    return-void
.end method

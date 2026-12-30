.class Lkm/mq4/side/MediaFeed$2;
.super Ljava/lang/Object;
.source "MediaFeed.java"

# interfaces
.implements Lkm/mq4/side/KmDaemon$Answer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkm/mq4/side/MediaFeed;->askBtArt()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$s:Lkm/mq4/side/MediaFeed$Src;


# direct methods
.method constructor <init>(Lkm/mq4/side/MediaFeed$Src;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 234
    iput-object p1, p0, Lkm/mq4/side/MediaFeed$2;->val$s:Lkm/mq4/side/MediaFeed$Src;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(ZLjava/lang/String;)V
    .registers 8

    .prologue
    const/4 v1, 0x1

    .line 236
    if-eqz p1, :cond_15

    if-eqz p2, :cond_15

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_15

    iget-object v0, p0, Lkm/mq4/side/MediaFeed$2;->val$s:Lkm/mq4/side/MediaFeed$Src;

    iget-object v0, v0, Lkm/mq4/side/MediaFeed$Src;->artPath:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 259
    :cond_15
    :goto_15
    return-void

    .line 238
    :cond_16
    const/4 v0, 0x0

    .line 240
    :try_start_17
    new-instance v2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 241
    const/4 v3, 0x1

    iput-boolean v3, v2, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 242
    invoke-static {p2, v2}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 244
    :goto_22
    iget v3, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v4, v2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    mul-int/lit8 v4, v1, 0x2

    div-int/2addr v3, v4

    const/16 v4, 0x1b8

    if-lt v3, v4, :cond_34

    mul-int/lit8 v1, v1, 0x2

    goto :goto_22

    .line 245
    :cond_34
    new-instance v2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 246
    iput v1, v2, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 247
    invoke-static {p2, v2}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_3e
    .catch Ljava/lang/Throwable; {:try_start_17 .. :try_end_3e} :catch_4e

    move-result-object v0

    .line 251
    :goto_3f
    if-eqz v0, :cond_15

    .line 252
    # getter for: Lkm/mq4/side/MediaFeed;->main:Landroid/os/Handler;
    invoke-static {}, Lkm/mq4/side/MediaFeed;->access$200()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lkm/mq4/side/MediaFeed$2$1;

    invoke-direct {v2, p0, p2, v0}, Lkm/mq4/side/MediaFeed$2$1;-><init>(Lkm/mq4/side/MediaFeed$2;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_15

    .line 248
    :catch_4e
    move-exception v1

    goto :goto_3f
.end method

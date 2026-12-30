.class Lcom/gen5w/launcher/render/AnimatedMediaLayer$2;
.super Ljava/lang/Object;
.source "AnimatedMediaLayer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/AnimatedMediaLayer;->startFrameWorker()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/render/AnimatedMediaLayer;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/AnimatedMediaLayer;)V
    .registers 2

    .line 317
    iput-object p1, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$2;->this$0:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 13

    const/4 v0, 0x3

    .line 320
    new-array v0, v0, [Landroid/graphics/Bitmap;

    const/16 v1, 0x4000

    .line 322
    new-array v1, v1, [B

    .line 324
    iget-object v2, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$2;->this$0:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    # getter for: Lcom/gen5w/launcher/render/AnimatedMediaLayer;->frameFps:I
    invoke-static {v2}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->access$400(Lcom/gen5w/launcher/render/AnimatedMediaLayer;)I

    move-result v2

    int-to-long v2, v2

    const-wide/16 v4, 0x3e8

    div-long/2addr v4, v2

    const-wide/16 v2, 0x19

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 325
    :goto_19
    iget-object v6, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$2;->this$0:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    # getter for: Lcom/gen5w/launcher/render/AnimatedMediaLayer;->workerRunning:Z
    invoke-static {v6}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->access$500(Lcom/gen5w/launcher/render/AnimatedMediaLayer;)Z

    move-result v6

    if-eqz v6, :cond_a1

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v6

    if-nez v6, :cond_a1

    .line 326
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    .line 327
    iget-object v8, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$2;->this$0:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    # getter for: Lcom/gen5w/launcher/render/AnimatedMediaLayer;->frameRefs:Ljava/util/List;
    invoke-static {v8}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->access$600(Lcom/gen5w/launcher/render/AnimatedMediaLayer;)Ljava/util/List;

    move-result-object v8

    iget-object v9, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$2;->this$0:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    # getter for: Lcom/gen5w/launcher/render/AnimatedMediaLayer;->frameRefs:Ljava/util/List;
    invoke-static {v9}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->access$600(Lcom/gen5w/launcher/render/AnimatedMediaLayer;)Ljava/util/List;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v9

    rem-int v9, v4, v9

    invoke-interface {v8, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 328
    aget-object v9, v0, v5

    .line 329
    iget-object v10, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$2;->this$0:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    # getter for: Lcom/gen5w/launcher/render/AnimatedMediaLayer;->bitmapLock:Ljava/lang/Object;
    invoke-static {v10}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->access$700(Lcom/gen5w/launcher/render/AnimatedMediaLayer;)Ljava/lang/Object;

    move-result-object v10

    monitor-enter v10

    .line 330
    :try_start_50
    iget-object v11, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$2;->this$0:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    # getter for: Lcom/gen5w/launcher/render/AnimatedMediaLayer;->frontBitmap:Landroid/graphics/Bitmap;
    invoke-static {v11}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->access$800(Lcom/gen5w/launcher/render/AnimatedMediaLayer;)Landroid/graphics/Bitmap;

    move-result-object v11

    if-ne v9, v11, :cond_59

    const/4 v9, 0x0

    .line 333
    :cond_59
    monitor-exit v10
    :try_end_5a
    .catchall {:try_start_50 .. :try_end_5a} :catchall_9e

    .line 334
    iget-object v10, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$2;->this$0:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    # invokes: Lcom/gen5w/launcher/render/AnimatedMediaLayer;->decodeFrame(Ljava/lang/String;Landroid/graphics/Bitmap;[B)Landroid/graphics/Bitmap;
    invoke-static {v10, v8, v9, v1}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->access$900(Lcom/gen5w/launcher/render/AnimatedMediaLayer;Ljava/lang/String;Landroid/graphics/Bitmap;[B)Landroid/graphics/Bitmap;

    move-result-object v8

    if-eqz v8, :cond_7e

    .line 336
    aput-object v8, v0, v5

    add-int/lit8 v5, v5, 0x1

    .line 337
    array-length v9, v0

    rem-int/2addr v5, v9

    .line 338
    iget-object v9, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$2;->this$0:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    # getter for: Lcom/gen5w/launcher/render/AnimatedMediaLayer;->bitmapLock:Ljava/lang/Object;
    invoke-static {v9}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->access$700(Lcom/gen5w/launcher/render/AnimatedMediaLayer;)Ljava/lang/Object;

    move-result-object v9

    monitor-enter v9

    .line 339
    :try_start_6f
    iget-object v10, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$2;->this$0:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    # setter for: Lcom/gen5w/launcher/render/AnimatedMediaLayer;->frontBitmap:Landroid/graphics/Bitmap;
    invoke-static {v10, v8}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->access$802(Lcom/gen5w/launcher/render/AnimatedMediaLayer;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    .line 340
    monitor-exit v9
    :try_end_75
    .catchall {:try_start_6f .. :try_end_75} :catchall_7b

    .line 341
    iget-object v8, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$2;->this$0:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    invoke-virtual {v8}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->postInvalidate()V

    goto :goto_7e

    :catchall_7b
    move-exception v0

    .line 340
    :try_start_7c
    monitor-exit v9
    :try_end_7d
    .catchall {:try_start_7c .. :try_end_7d} :catchall_7b

    throw v0

    :cond_7e
    :goto_7e
    add-int/lit8 v4, v4, 0x1

    .line 343
    iget-object v8, p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$2;->this$0:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    # getter for: Lcom/gen5w/launcher/render/AnimatedMediaLayer;->frameRefs:Ljava/util/List;
    invoke-static {v8}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->access$600(Lcom/gen5w/launcher/render/AnimatedMediaLayer;)Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    rem-int/2addr v4, v8

    .line 344
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    sub-long v10, v8, v6

    const-wide/16 v6, 0x8

    sub-long v8, v2, v10

    .line 345
    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    .line 347
    :try_start_99
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V
    :try_end_9c
    .catch Ljava/lang/InterruptedException; {:try_start_99 .. :try_end_9c} :catch_a1

    goto/16 :goto_19

    :catchall_9e
    move-exception v0

    .line 333
    :try_start_9f
    monitor-exit v10
    :try_end_a0
    .catchall {:try_start_9f .. :try_end_a0} :catchall_9e

    throw v0

    :catch_a1
    :cond_a1
    return-void
.end method

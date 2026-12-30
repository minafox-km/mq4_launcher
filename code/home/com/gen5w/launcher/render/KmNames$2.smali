.class Lcom/gen5w/launcher/render/KmNames$2;
.super Ljava/lang/Thread;
.source "KmNames.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/KmNames;->keepShape(Lcom/gen5w/launcher/render/MapCard;Ljava/util/concurrent/CountDownLatch;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$card:Lcom/gen5w/launcher/render/MapCard;

.field final synthetic val$end:Ljava/util/concurrent/CountDownLatch;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/util/concurrent/CountDownLatch;Lcom/gen5w/launcher/render/MapCard;)V
    .registers 4

    .prologue
    .line 145
    iput-object p2, p0, Lcom/gen5w/launcher/render/KmNames$2;->val$end:Ljava/util/concurrent/CountDownLatch;

    iput-object p3, p0, Lcom/gen5w/launcher/render/KmNames$2;->val$card:Lcom/gen5w/launcher/render/MapCard;

    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 149
    :goto_0
    :try_start_0
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmNames$2;->val$end:Ljava/util/concurrent/CountDownLatch;

    const-wide/16 v2, 0x5dc

    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v2, v3, v1}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0

    if-nez v0, :cond_18

    .line 150
    const-class v1, Lcom/gen5w/launcher/render/KmNames;

    monitor-enter v1
    :try_end_f
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_f} :catch_21

    .line 151
    :try_start_f
    # getter for: Lcom/gen5w/launcher/render/KmNames;->owner:Lcom/gen5w/launcher/render/MapCard;
    invoke-static {}, Lcom/gen5w/launcher/render/KmNames;->access$100()Lcom/gen5w/launcher/render/MapCard;

    move-result-object v0

    iget-object v2, p0, Lcom/gen5w/launcher/render/KmNames$2;->val$card:Lcom/gen5w/launcher/render/MapCard;

    if-eq v0, v2, :cond_19

    .line 152
    monitor-exit v1

    .line 160
    :cond_18
    :goto_18
    return-void

    .line 154
    :cond_19
    monitor-exit v1
    :try_end_1a
    .catchall {:try_start_f .. :try_end_1a} :catchall_3b

    .line 155
    :try_start_1a
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmNames$2;->val$card:Lcom/gen5w/launcher/render/MapCard;

    const/4 v1, 0x1

    # invokes: Lcom/gen5w/launcher/render/KmNames;->shape(Lcom/gen5w/launcher/render/MapCard;Z)Ljava/lang/String;
    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/KmNames;->access$200(Lcom/gen5w/launcher/render/MapCard;Z)Ljava/lang/String;
    :try_end_20
    .catch Ljava/lang/Throwable; {:try_start_1a .. :try_end_20} :catch_21

    goto :goto_0

    .line 157
    :catch_21
    move-exception v0

    .line 158
    const-string v1, "KmMap"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "names: shape: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_18

    .line 154
    :catchall_3b
    move-exception v0

    :try_start_3c
    monitor-exit v1
    :try_end_3d
    .catchall {:try_start_3c .. :try_end_3d} :catchall_3b

    :try_start_3d
    throw v0
    :try_end_3e
    .catch Ljava/lang/Throwable; {:try_start_3d .. :try_end_3e} :catch_21
.end method

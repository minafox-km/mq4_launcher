.class Lcom/gen5w/launcher/ipc/TelemetryModel$2;
.super Ljava/lang/Object;
.source "TelemetryModel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/ipc/TelemetryModel;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/ipc/TelemetryModel;

.field final synthetic val$runToken:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/ipc/TelemetryModel;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .registers 3

    .line 250
    iput-object p1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$2;->this$0:Lcom/gen5w/launcher/ipc/TelemetryModel;

    iput-object p2, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$2;->val$runToken:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 15

    .line 253
    iget-object v0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$2;->this$0:Lcom/gen5w/launcher/ipc/TelemetryModel;

    # invokes: Lcom/gen5w/launcher/ipc/TelemetryModel;->snapshotExtraKeys()Ljava/util/List;
    invoke-static {v0}, Lcom/gen5w/launcher/ipc/TelemetryModel;->access$400(Lcom/gen5w/launcher/ipc/TelemetryModel;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/ipc/SwitcherClient;->setVehicleKeysBlocking(Ljava/util/Collection;)Z

    const-wide/16 v0, -0x5dc

    const-wide/16 v2, -0x1388

    .line 256
    :goto_d
    iget-object v4, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$2;->val$runToken:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v4

    if-eqz v4, :cond_b9

    iget-object v4, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$2;->this$0:Lcom/gen5w/launcher/ipc/TelemetryModel;

    # getter for: Lcom/gen5w/launcher/ipc/TelemetryModel;->polling:Z
    invoke-static {v4}, Lcom/gen5w/launcher/ipc/TelemetryModel;->access$300(Lcom/gen5w/launcher/ipc/TelemetryModel;)Z

    move-result v4

    if-eqz v4, :cond_b9

    .line 257
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    .line 258
    iget-object v6, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$2;->this$0:Lcom/gen5w/launcher/ipc/TelemetryModel;

    # getter for: Lcom/gen5w/launcher/ipc/TelemetryModel;->needsFullSync:Z
    invoke-static {v6}, Lcom/gen5w/launcher/ipc/TelemetryModel;->access$500(Lcom/gen5w/launcher/ipc/TelemetryModel;)Z

    move-result v6

    const/4 v7, 0x0

    if-eqz v6, :cond_2f

    .line 260
    iget-object v8, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$2;->this$0:Lcom/gen5w/launcher/ipc/TelemetryModel;

    # setter for: Lcom/gen5w/launcher/ipc/TelemetryModel;->needsFullSync:Z
    invoke-static {v8, v7}, Lcom/gen5w/launcher/ipc/TelemetryModel;->access$502(Lcom/gen5w/launcher/ipc/TelemetryModel;Z)Z

    :cond_2f
    const/4 v8, 0x1

    if-nez v6, :cond_3d

    sub-long v9, v4, v0

    const-wide/16 v11, 0x5dc

    cmp-long v13, v9, v11

    if-ltz v13, :cond_3b

    goto :goto_3d

    :cond_3b
    const/4 v9, 0x0

    goto :goto_3e

    :cond_3d
    :goto_3d
    const/4 v9, 0x1

    :goto_3e
    if-nez v6, :cond_48

    sub-long v10, v4, v2

    const-wide/16 v12, 0x1388

    cmp-long v6, v10, v12

    if-ltz v6, :cond_49

    :cond_48
    const/4 v7, 0x1

    :cond_49
    if-eqz v9, :cond_4c

    move-wide v0, v4

    :cond_4c
    if-eqz v7, :cond_4f

    move-wide v2, v4

    .line 267
    :cond_4f
    iget-object v6, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$2;->this$0:Lcom/gen5w/launcher/ipc/TelemetryModel;

    iget-object v8, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$2;->val$runToken:Ljava/util/concurrent/atomic/AtomicBoolean;

    # invokes: Lcom/gen5w/launcher/ipc/TelemetryModel;->fetchTiered(ZZLjava/util/concurrent/atomic/AtomicBoolean;)Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;
    invoke-static {v6, v9, v7, v8}, Lcom/gen5w/launcher/ipc/TelemetryModel;->access$600(Lcom/gen5w/launcher/ipc/TelemetryModel;ZZLjava/util/concurrent/atomic/AtomicBoolean;)Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;

    move-result-object v6

    .line 268
    iget-object v7, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$2;->val$runToken:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v7}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v7

    if-eqz v7, :cond_b9

    iget-object v7, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$2;->this$0:Lcom/gen5w/launcher/ipc/TelemetryModel;

    # getter for: Lcom/gen5w/launcher/ipc/TelemetryModel;->polling:Z
    invoke-static {v7}, Lcom/gen5w/launcher/ipc/TelemetryModel;->access$300(Lcom/gen5w/launcher/ipc/TelemetryModel;)Z

    move-result v7

    if-nez v7, :cond_68

    goto :goto_b9

    :cond_68
    const-wide/16 v7, 0x0

    .line 271
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v9

    sub-long v11, v9, v4

    invoke-static {v7, v8, v11, v12}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    if-eqz v6, :cond_7b

    .line 273
    iget-object v7, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$2;->this$0:Lcom/gen5w/launcher/ipc/TelemetryModel;

    # invokes: Lcom/gen5w/launcher/ipc/TelemetryModel;->deliverSnapshot(Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)V
    invoke-static {v7, v6}, Lcom/gen5w/launcher/ipc/TelemetryModel;->access$700(Lcom/gen5w/launcher/ipc/TelemetryModel;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)V

    :cond_7b
    const-wide/16 v6, 0x1e

    const-wide/16 v8, 0xfa

    sub-long v10, v8, v4

    .line 275
    invoke-static {v6, v7, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    .line 276
    iget-object v6, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$2;->this$0:Lcom/gen5w/launcher/ipc/TelemetryModel;

    # getter for: Lcom/gen5w/launcher/ipc/TelemetryModel;->wakeLock:Ljava/lang/Object;
    invoke-static {v6}, Lcom/gen5w/launcher/ipc/TelemetryModel;->access$800(Lcom/gen5w/launcher/ipc/TelemetryModel;)Ljava/lang/Object;

    move-result-object v6

    monitor-enter v6

    .line 277
    :try_start_8c
    iget-object v7, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$2;->val$runToken:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v7}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v7

    if-eqz v7, :cond_b4

    iget-object v7, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$2;->this$0:Lcom/gen5w/launcher/ipc/TelemetryModel;

    # getter for: Lcom/gen5w/launcher/ipc/TelemetryModel;->polling:Z
    invoke-static {v7}, Lcom/gen5w/launcher/ipc/TelemetryModel;->access$300(Lcom/gen5w/launcher/ipc/TelemetryModel;)Z

    move-result v7

    if-nez v7, :cond_9d

    goto :goto_b4

    .line 280
    :cond_9d
    iget-object v7, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$2;->this$0:Lcom/gen5w/launcher/ipc/TelemetryModel;

    # getter for: Lcom/gen5w/launcher/ipc/TelemetryModel;->needsFullSync:Z
    invoke-static {v7}, Lcom/gen5w/launcher/ipc/TelemetryModel;->access$500(Lcom/gen5w/launcher/ipc/TelemetryModel;)Z

    move-result v7
    :try_end_a3
    .catchall {:try_start_8c .. :try_end_a3} :catchall_b6

    if-nez v7, :cond_b1

    .line 282
    :try_start_a5
    iget-object v7, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$2;->this$0:Lcom/gen5w/launcher/ipc/TelemetryModel;

    # getter for: Lcom/gen5w/launcher/ipc/TelemetryModel;->wakeLock:Ljava/lang/Object;
    invoke-static {v7}, Lcom/gen5w/launcher/ipc/TelemetryModel;->access$800(Lcom/gen5w/launcher/ipc/TelemetryModel;)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v7, v4, v5}, Ljava/lang/Object;->wait(J)V
    :try_end_ae
    .catch Ljava/lang/InterruptedException; {:try_start_a5 .. :try_end_ae} :catch_af
    .catchall {:try_start_a5 .. :try_end_ae} :catchall_b6

    goto :goto_b1

    .line 284
    :catch_af
    :try_start_af
    monitor-exit v6

    goto :goto_b9

    .line 287
    :cond_b1
    :goto_b1
    monitor-exit v6

    goto/16 :goto_d

    .line 278
    :cond_b4
    :goto_b4
    monitor-exit v6

    goto :goto_b9

    :catchall_b6
    move-exception v0

    .line 287
    monitor-exit v6
    :try_end_b8
    .catchall {:try_start_af .. :try_end_b8} :catchall_b6

    throw v0

    :cond_b9
    :goto_b9
    return-void
.end method

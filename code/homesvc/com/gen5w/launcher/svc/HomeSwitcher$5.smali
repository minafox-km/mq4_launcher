.class Lcom/gen5w/launcher/svc/HomeSwitcher$5;
.super Ljava/lang/Object;
.source "HomeSwitcher.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/svc/HomeSwitcher;->startVehiclePoller()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/svc/HomeSwitcher;)V
    .registers 2

    .prologue
    .line 1170
    iput-object p1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$5;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 15

    .prologue
    const-wide/16 v12, 0x1388

    const-wide/16 v10, 0x0

    .line 1173
    const-wide/16 v0, -0x1f4

    .line 1174
    :goto_6
    iget-object v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$5;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->running:Z
    invoke-static {v2}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$000(Lcom/gen5w/launcher/svc/HomeSwitcher;)Z

    move-result v2

    if-eqz v2, :cond_37

    .line 1175
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 1176
    iget-object v4, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$5;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->lastVehicleDemandMs:J
    invoke-static {v4}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$2100(Lcom/gen5w/launcher/svc/HomeSwitcher;)J

    move-result-wide v4

    cmp-long v4, v4, v10

    if-lez v4, :cond_27

    iget-object v4, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$5;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->lastVehicleDemandMs:J
    invoke-static {v4}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$2100(Lcom/gen5w/launcher/svc/HomeSwitcher;)J

    move-result-wide v4

    sub-long/2addr v2, v4

    cmp-long v2, v2, v12

    if-lez v2, :cond_63

    .line 1177
    :cond_27
    iget-object v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$5;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->vehiclePollLock:Ljava/lang/Object;
    invoke-static {v2}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$2200(Lcom/gen5w/launcher/svc/HomeSwitcher;)Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 1178
    :try_start_2e
    iget-object v3, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$5;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->running:Z
    invoke-static {v3}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$000(Lcom/gen5w/launcher/svc/HomeSwitcher;)Z

    move-result v3

    if-nez v3, :cond_38

    .line 1179
    monitor-exit v2

    .line 1232
    :cond_37
    :goto_37
    return-void

    .line 1181
    :cond_38
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    .line 1182
    iget-object v3, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$5;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->lastVehicleDemandMs:J
    invoke-static {v3}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$2100(Lcom/gen5w/launcher/svc/HomeSwitcher;)J

    move-result-wide v6

    cmp-long v3, v6, v10

    if-lez v3, :cond_51

    iget-object v3, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$5;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->lastVehicleDemandMs:J
    invoke-static {v3}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$2100(Lcom/gen5w/launcher/svc/HomeSwitcher;)J
    :try_end_4b
    .catchall {:try_start_2e .. :try_end_4b} :catchall_5c

    move-result-wide v6

    sub-long/2addr v4, v6

    cmp-long v3, v4, v12

    if-lez v3, :cond_62

    .line 1184
    :cond_51
    :try_start_51
    iget-object v3, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$5;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->vehiclePollLock:Ljava/lang/Object;
    invoke-static {v3}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$2200(Lcom/gen5w/launcher/svc/HomeSwitcher;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->wait()V
    :try_end_5a
    .catch Ljava/lang/InterruptedException; {:try_start_51 .. :try_end_5a} :catch_5f
    .catchall {:try_start_51 .. :try_end_5a} :catchall_5c

    .line 1188
    :try_start_5a
    monitor-exit v2

    goto :goto_6

    .line 1190
    :catchall_5c
    move-exception v0

    monitor-exit v2
    :try_end_5e
    .catchall {:try_start_5a .. :try_end_5e} :catchall_5c

    throw v0

    .line 1185
    :catch_5f
    move-exception v0

    .line 1186
    :try_start_60
    monitor-exit v2

    goto :goto_37

    .line 1190
    :cond_62
    monitor-exit v2
    :try_end_63
    .catchall {:try_start_60 .. :try_end_63} :catchall_5c

    .line 1192
    :cond_63
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    .line 1194
    :try_start_67
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    .line 1195
    iget-object v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$5;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->directCar:Lcom/gen5w/launcher/svc/DirectCarServiceBridge;
    invoke-static {v2}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$100(Lcom/gen5w/launcher/svc/HomeSwitcher;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge;

    move-result-object v2

    invoke-virtual {v2, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->pollFast(Ljava/util/Map;)V
    :try_end_75
    .catch Ljava/lang/Throwable; {:try_start_67 .. :try_end_75} :catch_f6

    .line 1196
    const/4 v2, 0x0

    .line 1197
    sub-long v6, v4, v0

    const-wide/16 v8, 0x3e8

    cmp-long v6, v6, v8

    if-ltz v6, :cond_8d

    .line 1199
    :try_start_7e
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    .line 1200
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$5;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->directCar:Lcom/gen5w/launcher/svc/DirectCarServiceBridge;
    invoke-static {v0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$100(Lcom/gen5w/launcher/svc/HomeSwitcher;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->pollExtended(Ljava/util/Map;)V
    :try_end_8c
    .catch Ljava/lang/Throwable; {:try_start_7e .. :try_end_8c} :catch_123

    move-wide v0, v4

    .line 1202
    :cond_8d
    :try_start_8d
    iget-object v6, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$5;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->liveVehicleLock:Ljava/lang/Object;
    invoke-static {v6}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$2300(Lcom/gen5w/launcher/svc/HomeSwitcher;)Ljava/lang/Object;

    move-result-object v6

    monitor-enter v6
    :try_end_94
    .catch Ljava/lang/Throwable; {:try_start_8d .. :try_end_94} :catch_f6

    .line 1203
    :try_start_94
    invoke-interface {v3}, Ljava/util/Map;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_a3

    .line 1204
    iget-object v7, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$5;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->directFastValues:Ljava/util/Map;
    invoke-static {v7}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$2400(Lcom/gen5w/launcher/svc/HomeSwitcher;)Ljava/util/Map;

    move-result-object v7

    invoke-interface {v7, v3}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 1206
    :cond_a3
    if-eqz v2, :cond_b4

    invoke-interface {v2}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_b4

    .line 1207
    iget-object v3, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$5;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->directExtValues:Ljava/util/Map;
    invoke-static {v3}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$2500(Lcom/gen5w/launcher/svc/HomeSwitcher;)Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 1209
    :cond_b4
    iget-object v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$5;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # invokes: Lcom/gen5w/launcher/svc/HomeSwitcher;->publishMergedVehicleLocked()V
    invoke-static {v2}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$2600(Lcom/gen5w/launcher/svc/HomeSwitcher;)V

    .line 1210
    monitor-exit v6
    :try_end_ba
    .catchall {:try_start_94 .. :try_end_ba} :catchall_f3

    .line 1214
    :goto_ba
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    .line 1215
    iget-object v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$5;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # setter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->lastVehiclePollMs:J
    invoke-static {v2, v6, v7}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$2702(Lcom/gen5w/launcher/svc/HomeSwitcher;J)J

    .line 1216
    iget-object v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$5;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->lastVehicleDemandMs:J
    invoke-static {v2}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$2100(Lcom/gen5w/launcher/svc/HomeSwitcher;)J

    move-result-wide v2

    sub-long v2, v6, v2

    cmp-long v2, v2, v12

    if-gtz v2, :cond_110

    .line 1217
    const-wide/16 v2, 0xfa

    .line 1219
    :goto_d1
    sub-long v4, v6, v4

    invoke-static {v10, v11, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    .line 1220
    const-wide/16 v6, 0x19

    sub-long/2addr v2, v4

    invoke-static {v6, v7, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    .line 1221
    iget-object v4, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$5;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->vehiclePollLock:Ljava/lang/Object;
    invoke-static {v4}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$2200(Lcom/gen5w/launcher/svc/HomeSwitcher;)Ljava/lang/Object;

    move-result-object v4

    monitor-enter v4

    .line 1222
    :try_start_e5
    iget-object v5, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$5;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->running:Z
    invoke-static {v5}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$000(Lcom/gen5w/launcher/svc/HomeSwitcher;)Z

    move-result v5

    if-nez v5, :cond_113

    .line 1223
    monitor-exit v4

    goto/16 :goto_37

    .line 1230
    :catchall_f0
    move-exception v0

    monitor-exit v4
    :try_end_f2
    .catchall {:try_start_e5 .. :try_end_f2} :catchall_f0

    throw v0

    .line 1210
    :catchall_f3
    move-exception v2

    :try_start_f4
    monitor-exit v6
    :try_end_f5
    .catchall {:try_start_f4 .. :try_end_f5} :catchall_f3

    :try_start_f5
    throw v2
    :try_end_f6
    .catch Ljava/lang/Throwable; {:try_start_f5 .. :try_end_f6} :catch_f6

    .line 1211
    :catch_f6
    move-exception v2

    .line 1212
    :goto_f7
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "[HomeSwitcher] direct telemetry error: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_ba

    .line 1218
    :cond_110
    const-wide/16 v2, 0x7d0

    goto :goto_d1

    .line 1226
    :cond_113
    :try_start_113
    iget-object v5, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$5;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->vehiclePollLock:Ljava/lang/Object;
    invoke-static {v5}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$2200(Lcom/gen5w/launcher/svc/HomeSwitcher;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v5, v2, v3}, Ljava/lang/Object;->wait(J)V
    :try_end_11c
    .catch Ljava/lang/InterruptedException; {:try_start_113 .. :try_end_11c} :catch_11f
    .catchall {:try_start_113 .. :try_end_11c} :catchall_f0

    .line 1230
    :try_start_11c
    monitor-exit v4

    goto/16 :goto_6

    .line 1227
    :catch_11f
    move-exception v0

    .line 1228
    monitor-exit v4
    :try_end_121
    .catchall {:try_start_11c .. :try_end_121} :catchall_f0

    goto/16 :goto_37

    .line 1211
    :catch_123
    move-exception v2

    move-wide v0, v4

    goto :goto_f7
.end method

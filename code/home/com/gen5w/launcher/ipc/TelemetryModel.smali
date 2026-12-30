.class public final Lcom/gen5w/launcher/ipc/TelemetryModel;
.super Ljava/lang/Object;
.source "TelemetryModel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/ipc/TelemetryModel$Listener;,
        Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;
    }
.end annotation


# static fields
.field private static final HEAVY_POLL_INTERVAL_MS:J = 0x1388L

.field private static final MAX_SWITCHER_TRANSIENT_MISSES:I = 0x5

.field private static final MIN_POLL_SLEEP_MS:J = 0x1eL

.field public static final POLL_INTERVAL_MS:J = 0x64L

.field private static final SLOW_POLL_INTERVAL_MS:J = 0x5dcL

.field private static final UI_HEARTBEAT_MS:J = 0x5dcL


# instance fields
.field private volatile activeRunToken:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final directClient:Lcom/gen5w/launcher/ipc/VehicleQueryClient;

.field private final extraKeys:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private lastDeliveredAtMs:J

.field private lastDeliveredConnected:Z

.field private lastDeliveredError:Ljava/lang/String;

.field private lastDeliveredValues:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private volatile latest:Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;

.field private volatile listener:Lcom/gen5w/launcher/ipc/TelemetryModel$Listener;

.field private final mainHandler:Landroid/os/Handler;

.field private final mergedValues:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private volatile needsFullSync:Z

.field private final pendingUiSnapshot:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;",
            ">;"
        }
    .end annotation
.end field

.field private volatile polling:Z

.field private final stateLock:Ljava/lang/Object;

.field private switcherConsecutiveMisses:I

.field private switcherEverSucceeded:Z

.field private final uiDeliverRunnable:Ljava/lang/Runnable;

.field private final uiPostPending:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final wakeLock:Ljava/lang/Object;

.field private worker:Ljava/lang/Thread;


# direct methods
.method public constructor <init>()V
    .registers 5

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 106
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->mainHandler:Landroid/os/Handler;

    .line 107
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->wakeLock:Ljava/lang/Object;

    .line 108
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->stateLock:Ljava/lang/Object;

    .line 109
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->extraKeys:Ljava/util/Set;

    .line 110
    new-instance v0, Lcom/gen5w/launcher/ipc/VehicleQueryClient;

    invoke-direct {v0}, Lcom/gen5w/launcher/ipc/VehicleQueryClient;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->directClient:Lcom/gen5w/launcher/ipc/VehicleQueryClient;

    .line 111
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->mergedValues:Ljava/util/Map;

    .line 112
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->pendingUiSnapshot:Ljava/util/concurrent/atomic/AtomicReference;

    .line 113
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->uiPostPending:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 115
    iput-boolean v1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->polling:Z

    const/4 v0, 0x1

    .line 117
    iput-boolean v0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->needsFullSync:Z

    .line 118
    new-instance v0, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;

    const-string v2, "not polled"

    const/4 v3, 0x0

    invoke-direct {v0, v1, v3, v2}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;-><init>(ZLjava/util/Map;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->latest:Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;

    .line 119
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->lastDeliveredValues:Ljava/util/Map;

    .line 120
    iput-boolean v1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->lastDeliveredConnected:Z

    const-string v0, ""

    .line 121
    iput-object v0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->lastDeliveredError:Ljava/lang/String;

    const-wide/16 v2, 0x0

    .line 122
    iput-wide v2, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->lastDeliveredAtMs:J

    .line 123
    iput-boolean v1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->switcherEverSucceeded:Z

    .line 124
    iput v1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->switcherConsecutiveMisses:I

    .line 127
    new-instance v0, Lcom/gen5w/launcher/ipc/TelemetryModel$1;

    invoke-direct {v0, p0}, Lcom/gen5w/launcher/ipc/TelemetryModel$1;-><init>(Lcom/gen5w/launcher/ipc/TelemetryModel;)V

    iput-object v0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->uiDeliverRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lcom/gen5w/launcher/ipc/TelemetryModel;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .registers 1

    .line 23
    iget-object p0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->uiPostPending:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static synthetic access$100(Lcom/gen5w/launcher/ipc/TelemetryModel;)Ljava/util/concurrent/atomic/AtomicReference;
    .registers 1

    .line 23
    iget-object p0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->pendingUiSnapshot:Ljava/util/concurrent/atomic/AtomicReference;

    return-object p0
.end method

.method static synthetic access$200(Lcom/gen5w/launcher/ipc/TelemetryModel;)Lcom/gen5w/launcher/ipc/TelemetryModel$Listener;
    .registers 1

    .line 23
    iget-object p0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->listener:Lcom/gen5w/launcher/ipc/TelemetryModel$Listener;

    return-object p0
.end method

.method static synthetic access$300(Lcom/gen5w/launcher/ipc/TelemetryModel;)Z
    .registers 1

    .line 23
    iget-boolean p0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->polling:Z

    return p0
.end method

.method static synthetic access$400(Lcom/gen5w/launcher/ipc/TelemetryModel;)Ljava/util/List;
    .registers 1

    .line 23
    invoke-direct {p0}, Lcom/gen5w/launcher/ipc/TelemetryModel;->snapshotExtraKeys()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$500(Lcom/gen5w/launcher/ipc/TelemetryModel;)Z
    .registers 1

    .line 23
    iget-boolean p0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->needsFullSync:Z

    return p0
.end method

.method static synthetic access$502(Lcom/gen5w/launcher/ipc/TelemetryModel;Z)Z
    .registers 2

    .line 23
    iput-boolean p1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->needsFullSync:Z

    return p1
.end method

.method static synthetic access$600(Lcom/gen5w/launcher/ipc/TelemetryModel;ZZLjava/util/concurrent/atomic/AtomicBoolean;)Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;
    .registers 4

    .line 23
    invoke-direct {p0, p1, p2, p3}, Lcom/gen5w/launcher/ipc/TelemetryModel;->fetchTiered(ZZLjava/util/concurrent/atomic/AtomicBoolean;)Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700(Lcom/gen5w/launcher/ipc/TelemetryModel;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)V
    .registers 2

    .line 23
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/ipc/TelemetryModel;->deliverSnapshot(Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)V

    return-void
.end method

.method static synthetic access$800(Lcom/gen5w/launcher/ipc/TelemetryModel;)Ljava/lang/Object;
    .registers 1

    .line 23
    iget-object p0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->wakeLock:Ljava/lang/Object;

    return-object p0
.end method

.method private declared-synchronized buildTieredKeys(Ljava/util/List;Ljava/util/List;Ljava/util/List;)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    monitor-enter p0

    .line 188
    :try_start_1
    new-instance v0, Ljava/util/LinkedHashSet;

    iget-object v1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->extraKeys:Ljava/util/Set;

    invoke-direct {v0, v1}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    const-string v1, "speed"

    .line 191
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "gear.park"

    .line 192
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "pedal.accel"

    const-string v3, "brake.pressure"

    const-string v4, "steering.angle"

    const-string v5, "moving"

    const-string v6, "wheel_heat"

    const-string v7, "defogger"

    const-string v8, "driving.restricted"

    .line 193
    filled-new-array/range {v2 .. v8}, [Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_26
    if-ge v3, v2, :cond_3c

    aget-object v4, v1, v3

    .line 197
    invoke-interface {v0, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_39

    invoke-interface {p1, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_39

    .line 198
    invoke-interface {p1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_39
    add-int/lit8 v3, v3, 0x1

    goto :goto_26

    .line 203
    :cond_3c
    new-instance v1, Ljava/util/LinkedHashSet;

    const-string v2, "hv.ready"

    const-string v3, "charging"

    const-string v4, "hv.soc"

    const-string v5, "outside_temp_f"

    const-string v6, "outside_temp"

    filled-new-array {v2, v3, v4, v5, v6}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    .line 206
    new-instance v2, Ljava/util/LinkedHashSet;

    const-string v3, "battery12v.soc"

    const-string v4, "odometer"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    .line 209
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_68
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_89

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 210
    invoke-interface {p1, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7b

    goto :goto_68

    .line 211
    :cond_7b
    invoke-static {v3}, Lcom/gen5w/launcher/ipc/TelemetryModel;->isHeavyOrVerySlowKey(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_85

    .line 212
    invoke-interface {v2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_68

    .line 214
    :cond_85
    invoke-interface {v1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_68

    .line 217
    :cond_89
    invoke-interface {p2, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 218
    invoke-interface {p3, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_8f
    .catchall {:try_start_1 .. :try_end_8f} :catchall_91

    .line 219
    monitor-exit p0

    return-void

    :catchall_91
    move-exception p1

    .line 187
    monitor-exit p0

    throw p1
.end method

.method public static canonicalKey(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 141
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v0, "hv_soc"

    .line 142
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    const-string p0, "hv.soc"

    return-object p0

    :cond_14
    const-string v0, "hv_range"

    .line 143
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_ce

    const-string v0, "hv.range_mi"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_ce

    const-string v0, "hv.range_km"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2e

    goto/16 :goto_ce

    :cond_2e
    const-string v0, "climate_temp_driver"

    .line 144
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_39

    const-string p0, "climate.driver_temp"

    return-object p0

    :cond_39
    const-string v0, "climate_temp_passenger"

    .line 145
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_44

    const-string p0, "climate.passenger_temp"

    return-object p0

    :cond_44
    const-string v0, "climate_fan"

    .line 146
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4f

    const-string p0, "climate.fan_speed"

    return-object p0

    :cond_4f
    const-string v0, "volume"

    .line 147
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5a

    const-string p0, "audio.volume"

    return-object p0

    :cond_5a
    const-string v0, "aux12v_soc"

    .line 148
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_65

    const-string p0, "battery12v.soc"

    return-object p0

    :cond_65
    const-string v0, "outside_temp_c"

    .line 149
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_70

    const-string p0, "outside_temp"

    return-object p0

    :cond_70
    const-string v0, "hv_ready"

    .line 150
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7b

    const-string p0, "hv.ready"

    return-object p0

    :cond_7b
    const-string v0, "gear_park"

    .line 151
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_86

    const-string p0, "gear.park"

    return-object p0

    :cond_86
    const-string v0, "driving_restricted"

    .line 152
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_91

    const-string p0, "driving.restricted"

    return-object p0

    :cond_91
    const-string v0, "hv.battery_temp_min_f"

    .line 153
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_cb

    const-string v0, "hv.battery_temp_min_c"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a2

    goto :goto_cb

    :cond_a2
    const-string v0, "speed_mph"

    .line 154
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c8

    const-string v0, "speed_kmh"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b3

    goto :goto_c8

    :cond_b3
    const-string v0, "odometer_mi"

    .line 155
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c5

    const-string v0, "odometer_km"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c4

    goto :goto_c5

    :cond_c4
    return-object p0

    :cond_c5
    :goto_c5
    const-string p0, "odometer"

    return-object p0

    :cond_c8
    :goto_c8
    const-string p0, "speed"

    return-object p0

    :cond_cb
    :goto_cb
    const-string p0, "hv.battery_temp_min"

    return-object p0

    :cond_ce
    :goto_ce
    const-string p0, "hv.range"

    return-object p0
.end method

.method private deliverSnapshot(Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)V
    .registers 4

    .line 296
    iput-object p1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->latest:Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;

    .line 297
    iget-object v0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->listener:Lcom/gen5w/launcher/ipc/TelemetryModel$Listener;

    if-eqz v0, :cond_1c

    .line 299
    iget-object v0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->pendingUiSnapshot:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 300
    iget-object p1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->uiPostPending:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result p1

    if-eqz p1, :cond_1c

    .line 301
    iget-object p1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->mainHandler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->uiDeliverRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1c
    return-void
.end method

.method private fetchTiered(ZZLjava/util/concurrent/atomic/AtomicBoolean;)Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;
    .registers 13

    .line 357
    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return-object v1

    .line 362
    :cond_8
    invoke-static {}, Lcom/gen5w/launcher/ipc/SwitcherClient;->fetchVehicleBlocking()Lcom/gen5w/launcher/ipc/SwitcherClient$VehicleReply;

    move-result-object v0

    .line 363
    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-nez v2, :cond_13

    return-object v1

    .line 366
    :cond_13
    iget-object v2, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->stateLock:Ljava/lang/Object;

    monitor-enter v2

    .line 367
    :try_start_16
    iget-boolean v3, v0, Lcom/gen5w/launcher/ipc/SwitcherClient$VehicleReply;->ok:Z

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v3, :cond_37

    iget-object v3, v0, Lcom/gen5w/launcher/ipc/SwitcherClient$VehicleReply;->values:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_37

    .line 368
    iput-boolean v5, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->switcherEverSucceeded:Z

    .line 369
    iput v4, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->switcherConsecutiveMisses:I

    .line 370
    iget-object p1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->mergedValues:Ljava/util/Map;

    iget-object p2, v0, Lcom/gen5w/launcher/ipc/SwitcherClient$VehicleReply;->values:Ljava/util/Map;

    invoke-static {p1, p2}, Lcom/gen5w/launcher/ipc/TelemetryModel;->mergeValidReadingsLocked(Ljava/util/Map;Ljava/util/Map;)V

    const-string p1, ""

    .line 371
    invoke-direct {p0, v5, p1}, Lcom/gen5w/launcher/ipc/TelemetryModel;->maybeBuildChangedSnapshotLocked(ZLjava/lang/String;)Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;

    move-result-object p1

    monitor-exit v2

    return-object p1

    .line 376
    :cond_37
    iget-boolean v3, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->switcherEverSucceeded:Z

    if-eqz v3, :cond_47

    iget v3, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->switcherConsecutiveMisses:I

    const/4 v6, 0x5

    if-ge v3, v6, :cond_47

    .line 377
    iget p1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->switcherConsecutiveMisses:I

    add-int/2addr p1, v5

    iput p1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->switcherConsecutiveMisses:I

    .line 378
    monitor-exit v2

    return-object v1

    .line 380
    :cond_47
    monitor-exit v2
    :try_end_48
    .catchall {:try_start_16 .. :try_end_48} :catchall_16f

    .line 383
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 384
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 385
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 386
    invoke-direct {p0, v2, v3, v6}, Lcom/gen5w/launcher/ipc/TelemetryModel;->buildTieredKeys(Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    .line 388
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 389
    iget-object v8, v0, Lcom/gen5w/launcher/ipc/SwitcherClient$VehicleReply;->error:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_71

    const-string v8, "svc="

    .line 390
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v0, Lcom/gen5w/launcher/ipc/SwitcherClient$VehicleReply;->error:Ljava/lang/String;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 393
    :cond_71
    iget-object v0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->directClient:Lcom/gen5w/launcher/ipc/VehicleQueryClient;

    invoke-virtual {v0, v2}, Lcom/gen5w/launcher/ipc/VehicleQueryClient;->query(Ljava/util/Collection;)Lcom/gen5w/launcher/ipc/VehicleQueryClient$BatchResult;

    move-result-object v0

    if-eqz p1, :cond_8c

    .line 394
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_8c

    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-eqz p1, :cond_8c

    .line 395
    iget-object p1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->directClient:Lcom/gen5w/launcher/ipc/VehicleQueryClient;

    invoke-virtual {p1, v3}, Lcom/gen5w/launcher/ipc/VehicleQueryClient;->query(Ljava/util/Collection;)Lcom/gen5w/launcher/ipc/VehicleQueryClient$BatchResult;

    move-result-object p1

    goto :goto_8d

    :cond_8c
    move-object p1, v1

    :goto_8d
    if-eqz p2, :cond_a2

    .line 397
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_a2

    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p2

    if-eqz p2, :cond_a2

    .line 398
    iget-object p2, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->directClient:Lcom/gen5w/launcher/ipc/VehicleQueryClient;

    invoke-virtual {p2, v6}, Lcom/gen5w/launcher/ipc/VehicleQueryClient;->query(Ljava/util/Collection;)Lcom/gen5w/launcher/ipc/VehicleQueryClient$BatchResult;

    move-result-object p2

    goto :goto_a3

    :cond_a2
    move-object p2, v1

    .line 401
    :goto_a3
    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p3

    if-nez p3, :cond_aa

    return-object v1

    .line 405
    :cond_aa
    iget-object p3, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->stateLock:Ljava/lang/Object;

    monitor-enter p3

    .line 406
    :try_start_ad
    iget-boolean v1, v0, Lcom/gen5w/launcher/ipc/VehicleQueryClient$BatchResult;->anySuccess:Z

    if-eqz v1, :cond_c1

    iget-object v1, v0, Lcom/gen5w/launcher/ipc/VehicleQueryClient$BatchResult;->values:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_c1

    .line 407
    iget-object v1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->mergedValues:Ljava/util/Map;

    iget-object v0, v0, Lcom/gen5w/launcher/ipc/VehicleQueryClient$BatchResult;->values:Ljava/util/Map;

    invoke-static {v1, v0}, Lcom/gen5w/launcher/ipc/TelemetryModel;->mergeValidReadingsLocked(Ljava/util/Map;Ljava/util/Map;)V

    goto :goto_de

    .line 408
    :cond_c1
    iget-object v1, v0, Lcom/gen5w/launcher/ipc/VehicleQueryClient$BatchResult;->errorNote:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_de

    .line 409
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_d4

    const-string v1, "; "

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_d4
    const-string v1, "fast "

    .line 410
    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v0, Lcom/gen5w/launcher/ipc/VehicleQueryClient$BatchResult;->errorNote:Ljava/lang/String;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_de
    :goto_de
    const/16 v0, 0x78

    if-eqz p1, :cond_119

    .line 414
    iget-boolean v1, p1, Lcom/gen5w/launcher/ipc/VehicleQueryClient$BatchResult;->anySuccess:Z

    if-eqz v1, :cond_f6

    iget-object v1, p1, Lcom/gen5w/launcher/ipc/VehicleQueryClient$BatchResult;->values:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_f6

    .line 415
    iget-object v1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->mergedValues:Ljava/util/Map;

    iget-object p1, p1, Lcom/gen5w/launcher/ipc/VehicleQueryClient$BatchResult;->values:Ljava/util/Map;

    invoke-static {v1, p1}, Lcom/gen5w/launcher/ipc/TelemetryModel;->mergeValidReadingsLocked(Ljava/util/Map;Ljava/util/Map;)V

    goto :goto_119

    .line 416
    :cond_f6
    iget-object v1, p1, Lcom/gen5w/launcher/ipc/VehicleQueryClient$BatchResult;->errorNote:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_119

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-ge v1, v0, :cond_119

    .line 417
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_10f

    const-string v1, "; "

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_10f
    const-string v1, "slow "

    .line 418
    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Lcom/gen5w/launcher/ipc/VehicleQueryClient$BatchResult;->errorNote:Ljava/lang/String;

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_119
    :goto_119
    if-eqz p2, :cond_152

    .line 423
    iget-boolean p1, p2, Lcom/gen5w/launcher/ipc/VehicleQueryClient$BatchResult;->anySuccess:Z

    if-eqz p1, :cond_12f

    iget-object p1, p2, Lcom/gen5w/launcher/ipc/VehicleQueryClient$BatchResult;->values:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_12f

    .line 424
    iget-object p1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->mergedValues:Ljava/util/Map;

    iget-object p2, p2, Lcom/gen5w/launcher/ipc/VehicleQueryClient$BatchResult;->values:Ljava/util/Map;

    invoke-static {p1, p2}, Lcom/gen5w/launcher/ipc/TelemetryModel;->mergeValidReadingsLocked(Ljava/util/Map;Ljava/util/Map;)V

    goto :goto_152

    .line 425
    :cond_12f
    iget-object p1, p2, Lcom/gen5w/launcher/ipc/VehicleQueryClient$BatchResult;->errorNote:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_152

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    if-ge p1, v0, :cond_152

    .line 426
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    if-lez p1, :cond_148

    const-string p1, "; "

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_148
    const-string p1, "heavy "

    .line 427
    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p2, Lcom/gen5w/launcher/ipc/VehicleQueryClient$BatchResult;->errorNote:Ljava/lang/String;

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 431
    :cond_152
    :goto_152
    iget-object p1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->mergedValues:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_162

    const-string p1, ""

    .line 432
    invoke-direct {p0, v5, p1}, Lcom/gen5w/launcher/ipc/TelemetryModel;->maybeBuildChangedSnapshotLocked(ZLjava/lang/String;)Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;

    move-result-object p1

    monitor-exit p3

    return-object p1

    .line 434
    :cond_162
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v4, p1}, Lcom/gen5w/launcher/ipc/TelemetryModel;->maybeBuildChangedSnapshotLocked(ZLjava/lang/String;)Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;

    move-result-object p1

    monitor-exit p3

    return-object p1

    :catchall_16c
    move-exception p1

    .line 435
    monitor-exit p3
    :try_end_16e
    .catchall {:try_start_ad .. :try_end_16e} :catchall_16c

    throw p1

    :catchall_16f
    move-exception p1

    .line 380
    :try_start_170
    monitor-exit v2
    :try_end_171
    .catchall {:try_start_170 .. :try_end_171} :catchall_16f

    throw p1
.end method

.method private static isHeavyOrVerySlowKey(Ljava/lang/String;)Z
    .registers 2

    const-string v0, "hv.battery_temp_min"

    .line 222
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    const-string v0, "hv.health"

    .line 223
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    const-string v0, "hv.conditioning"

    .line 224
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    const-string v0, "hv.conditioning_failure"

    .line 225
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    const-string v0, "odometer"

    .line 226
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    const-string v0, "battery12v."

    .line 227
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_31

    goto :goto_33

    :cond_31
    const/4 p0, 0x0

    goto :goto_34

    :cond_33
    :goto_33
    const/4 p0, 0x1

    :goto_34
    return p0
.end method

.method private maybeBuildChangedSnapshotLocked(ZLjava/lang/String;)Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;
    .registers 10

    .line 338
    iget-object v0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->mergedValues:Ljava/util/Map;

    invoke-static {v0}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->mergeInto(Ljava/util/Map;)V

    .line 339
    iget-object v0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->mergedValues:Ljava/util/Map;

    invoke-static {v0}, Lcom/gen5w/launcher/ipc/DriveModeStore;->mergeInto(Ljava/util/Map;)V

    .line 340
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 341
    iget-boolean v2, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->lastDeliveredConnected:Z

    if-ne p1, v2, :cond_26

    iget-object v2, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->lastDeliveredError:Ljava/lang/String;

    .line 342
    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_26

    iget-object v2, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->mergedValues:Ljava/util/Map;

    iget-object v3, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->lastDeliveredValues:Ljava/util/Map;

    .line 343
    invoke-interface {v2, v3}, Ljava/util/Map;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_26

    const/4 v2, 0x1

    goto :goto_27

    :cond_26
    const/4 v2, 0x0

    :goto_27
    if-eqz v2, :cond_3d

    .line 344
    iget-wide v2, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->lastDeliveredAtMs:J

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-lez v6, :cond_3d

    iget-wide v2, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->lastDeliveredAtMs:J

    sub-long v4, v0, v2

    const-wide/16 v2, 0x5dc

    cmp-long v6, v4, v2

    if-gez v6, :cond_3d

    const/4 p1, 0x0

    return-object p1

    .line 347
    :cond_3d
    new-instance v2, Ljava/util/LinkedHashMap;

    iget-object v3, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->mergedValues:Ljava/util/Map;

    invoke-direct {v2, v3}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    .line 348
    invoke-static {v2}, Lcom/gen5w/launcher/ipc/TemperatureNormalizer;->normalizeVehicleMap(Ljava/util/Map;)V

    .line 349
    iput-object v2, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->lastDeliveredValues:Ljava/util/Map;

    .line 350
    iput-boolean p1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->lastDeliveredConnected:Z

    .line 351
    iput-object p2, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->lastDeliveredError:Ljava/lang/String;

    .line 352
    iput-wide v0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->lastDeliveredAtMs:J

    .line 353
    new-instance v0, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;

    invoke-direct {v0, p1, v2, p2}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;-><init>(ZLjava/util/Map;Ljava/lang/String;)V

    return-object v0
.end method

.method private static mergeValidReadingsLocked(Ljava/util/Map;Ljava/util/Map;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_3

    return-void

    .line 329
    :cond_3
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_b
    :goto_b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_37

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 330
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_b

    .line 331
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_b

    const-string v2, "-"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b

    .line 332
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_b

    :cond_37
    return-void
.end method

.method private declared-synchronized snapshotExtraKeys()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 184
    :try_start_1
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->extraKeys:Ljava/util/Set;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_a

    monitor-exit p0

    return-object v0

    :catchall_a
    move-exception v0

    monitor-exit p0

    throw v0
.end method


# virtual methods
.method public getLatest()Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;
    .registers 2

    .line 235
    iget-object v0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->latest:Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;

    return-object v0
.end method

.method public requestImmediateRefresh()V
    .registers 3

    const/4 v0, 0x1

    .line 177
    iput-boolean v0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->needsFullSync:Z

    .line 178
    iget-object v0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->wakeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 179
    :try_start_6
    iget-object v1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->wakeLock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 180
    monitor-exit v0

    return-void

    :catchall_d
    move-exception v1

    monitor-exit v0
    :try_end_f
    .catchall {:try_start_6 .. :try_end_f} :catchall_d

    throw v1
.end method

.method public declared-synchronized setExtraKeys(Ljava/util/Collection;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    monitor-enter p0

    .line 160
    :try_start_1
    iget-object v0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->extraKeys:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    if-eqz p1, :cond_30

    .line 162
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_c
    :goto_c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_30

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 163
    invoke-static {v0}, Lcom/gen5w/launcher/ipc/TelemetryModel;->canonicalKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "gear_speed"

    .line 164
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c

    invoke-static {v0}, Lcom/gen5w/launcher/ipc/VehicleQueryClient;->isHmgApiDeclaredKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 165
    iget-object v1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->extraKeys:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_c

    .line 169
    :cond_30
    iget-object p1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->directClient:Lcom/gen5w/launcher/ipc/VehicleQueryClient;

    invoke-virtual {p1}, Lcom/gen5w/launcher/ipc/VehicleQueryClient;->clearQuarantine()V

    const/4 p1, 0x1

    .line 170
    iput-boolean p1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->needsFullSync:Z

    .line 171
    iget-boolean p1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->polling:Z

    if-eqz p1, :cond_46

    .line 172
    new-instance p1, Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->extraKeys:Ljava/util/Set;

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {p1}, Lcom/gen5w/launcher/ipc/SwitcherClient;->setVehicleKeysAsync(Ljava/util/Collection;)V
    :try_end_46
    .catchall {:try_start_1 .. :try_end_46} :catchall_48

    .line 174
    :cond_46
    monitor-exit p0

    return-void

    :catchall_48
    move-exception p1

    .line 159
    monitor-exit p0

    throw p1
.end method

.method public setListener(Lcom/gen5w/launcher/ipc/TelemetryModel$Listener;)V
    .registers 2

    .line 231
    iput-object p1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->listener:Lcom/gen5w/launcher/ipc/TelemetryModel$Listener;

    return-void
.end method

.method public declared-synchronized start()V
    .registers 5

    monitor-enter p0

    .line 239
    :try_start_1
    iget-boolean v0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->polling:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_3b

    if-eqz v0, :cond_7

    .line 240
    monitor-exit p0

    return-void

    :cond_7
    const/4 v0, 0x1

    .line 242
    :try_start_8
    iput-boolean v0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->polling:Z

    .line 243
    iput-boolean v0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->needsFullSync:Z

    .line 244
    iget-object v1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->stateLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_f
    .catchall {:try_start_8 .. :try_end_f} :catchall_3b

    const-wide/16 v2, 0x0

    .line 245
    :try_start_11
    iput-wide v2, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->lastDeliveredAtMs:J

    const/4 v2, 0x0

    .line 246
    iput v2, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->switcherConsecutiveMisses:I

    .line 247
    monitor-exit v1
    :try_end_17
    .catchall {:try_start_11 .. :try_end_17} :catchall_38

    .line 248
    :try_start_17
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 249
    iput-object v1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->activeRunToken:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 250
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/gen5w/launcher/ipc/TelemetryModel$2;

    invoke-direct {v3, p0, v1}, Lcom/gen5w/launcher/ipc/TelemetryModel$2;-><init>(Lcom/gen5w/launcher/ipc/TelemetryModel;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    const-string v1, "gen5w-telemetry"

    invoke-direct {v2, v3, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v2, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->worker:Ljava/lang/Thread;

    .line 291
    iget-object v1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->worker:Ljava/lang/Thread;

    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 292
    iget-object v0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->worker:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_36
    .catchall {:try_start_17 .. :try_end_36} :catchall_3b

    .line 293
    monitor-exit p0

    return-void

    :catchall_38
    move-exception v0

    .line 247
    :try_start_39
    monitor-exit v1
    :try_end_3a
    .catchall {:try_start_39 .. :try_end_3a} :catchall_38

    :try_start_3a
    throw v0
    :try_end_3b
    .catchall {:try_start_3a .. :try_end_3b} :catchall_3b

    :catchall_3b
    move-exception v0

    .line 238
    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized stop()V
    .registers 5

    monitor-enter p0

    const/4 v0, 0x0

    .line 307
    :try_start_2
    iput-boolean v0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->polling:Z

    .line 308
    iget-object v1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->activeRunToken:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    if-eqz v1, :cond_e

    .line 310
    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 311
    iput-object v2, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->activeRunToken:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 313
    :cond_e
    iget-object v1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->mainHandler:Landroid/os/Handler;

    iget-object v3, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->uiDeliverRunnable:Ljava/lang/Runnable;

    invoke-virtual {v1, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 314
    iget-object v1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->uiPostPending:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 315
    iget-object v0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->pendingUiSnapshot:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 316
    iget-object v0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->wakeLock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_22
    .catchall {:try_start_2 .. :try_end_22} :catchall_38

    .line 317
    :try_start_22
    iget-object v1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->wakeLock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 318
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_22 .. :try_end_28} :catchall_35

    .line 319
    :try_start_28
    iget-object v0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->worker:Ljava/lang/Thread;

    if-eqz v0, :cond_33

    .line 320
    iget-object v0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->worker:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 321
    iput-object v2, p0, Lcom/gen5w/launcher/ipc/TelemetryModel;->worker:Ljava/lang/Thread;
    :try_end_33
    .catchall {:try_start_28 .. :try_end_33} :catchall_38

    .line 323
    :cond_33
    monitor-exit p0

    return-void

    :catchall_35
    move-exception v1

    .line 318
    :try_start_36
    monitor-exit v0
    :try_end_37
    .catchall {:try_start_36 .. :try_end_37} :catchall_35

    :try_start_37
    throw v1
    :try_end_38
    .catchall {:try_start_37 .. :try_end_38} :catchall_38

    :catchall_38
    move-exception v0

    .line 306
    monitor-exit p0

    throw v0
.end method

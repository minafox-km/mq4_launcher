.class public final Lcom/gen5w/launcher/ipc/VehicleQueryClient;
.super Ljava/lang/Object;
.source "VehicleQueryClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/ipc/VehicleQueryClient$BatchResult;
    }
.end annotation


# static fields
.field public static final CALL_TIMEOUT_MS:I = 0xfa0

.field private static final CHUNK_EXECUTOR:Ljava/util/concurrent/ThreadPoolExecutor;

.field public static final CORE_KEYS:[Ljava/lang/String;

.field private static final HMG_DECLARED_KEYS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final MAX_KEYS_PER_CALL:I = 0xe

.field private static final MAX_PARALLEL_CHUNKS:I = 0x4

.field public static final REJECT_QUARANTINE_MS:J = 0xea60L


# instance fields
.field private final quarantinedUntilMonoMs:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 13

    .prologue
    const/4 v12, 0x3

    const/4 v11, 0x1

    const/4 v10, 0x0

    const/4 v3, 0x4

    const/4 v2, 0x2

    .line 31
    new-instance v1, Ljava/util/concurrent/ThreadPoolExecutor;

    const-wide/16 v4, 0x1e

    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v7, Ljava/util/concurrent/LinkedBlockingQueue;

    const/16 v0, 0x20

    invoke-direct {v7, v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    new-instance v8, Lcom/gen5w/launcher/ipc/VehicleQueryClient$1;

    invoke-direct {v8}, Lcom/gen5w/launcher/ipc/VehicleQueryClient$1;-><init>()V

    new-instance v9, Ljava/util/concurrent/ThreadPoolExecutor$CallerRunsPolicy;

    invoke-direct {v9}, Ljava/util/concurrent/ThreadPoolExecutor$CallerRunsPolicy;-><init>()V

    invoke-direct/range {v1 .. v9}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;Ljava/util/concurrent/RejectedExecutionHandler;)V

    sput-object v1, Lcom/gen5w/launcher/ipc/VehicleQueryClient;->CHUNK_EXECUTOR:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 46
    const/16 v0, 0xa

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "hv.soc"

    aput-object v1, v0, v10

    const-string v1, "battery12v.soc"

    aput-object v1, v0, v11

    const-string v1, "charging"

    aput-object v1, v0, v2

    const-string v1, "hv.ready"

    aput-object v1, v0, v12

    const-string v1, "gear.park"

    aput-object v1, v0, v3

    const/4 v1, 0x5

    const-string v4, "speed"

    aput-object v4, v0, v1

    const/4 v1, 0x6

    const-string v4, "outside_temp_f"

    aput-object v4, v0, v1

    const/4 v1, 0x7

    const-string v4, "outside_temp"

    aput-object v4, v0, v1

    const/16 v1, 0x8

    const-string v4, "driving.restricted"

    aput-object v4, v0, v1

    const/16 v1, 0x9

    const-string v4, "odometer"

    aput-object v4, v0, v1

    sput-object v0, Lcom/gen5w/launcher/ipc/VehicleQueryClient;->CORE_KEYS:[Ljava/lang/String;

    .line 52
    new-instance v0, Ljava/util/HashSet;

    const/16 v1, 0x26

    new-array v1, v1, [Ljava/lang/String;

    const-string v4, "hv.soc"

    aput-object v4, v1, v10

    const-string v4, "hv.health"

    aput-object v4, v1, v11

    const-string v4, "hv.ready"

    aput-object v4, v1, v2

    const-string v2, "hv.conditioning"

    aput-object v2, v1, v12

    const-string v2, "hv.conditioning_active"

    aput-object v2, v1, v3

    const/4 v2, 0x5

    const-string v3, "hv.conditioning_failure"

    aput-object v3, v1, v2

    const/4 v2, 0x6

    const-string v3, "hv.battery_temp_min"

    aput-object v3, v1, v2

    const/4 v2, 0x7

    const-string v3, "conditioning.state"

    aput-object v3, v1, v2

    const/16 v2, 0x8

    const-string v3, "charging"

    aput-object v3, v1, v2

    const/16 v2, 0x9

    const-string v3, "battery12v.soc"

    aput-object v3, v1, v2

    const/16 v2, 0xa

    const-string v3, "battery12v.sensor_state"

    aput-object v3, v1, v2

    const/16 v2, 0xb

    const-string v3, "battery12v.sensor_invalid"

    aput-object v3, v1, v2

    const/16 v2, 0xc

    const-string v3, "battery12v.sensor_error"

    aput-object v3, v1, v2

    const/16 v2, 0xd

    const-string v3, "battery12v.saver"

    aput-object v3, v1, v2

    const/16 v2, 0xe

    const-string v3, "outside_temp"

    aput-object v3, v1, v2

    const/16 v2, 0xf

    const-string v3, "outside_temp_f"

    aput-object v3, v1, v2

    const/16 v2, 0x10

    const-string v3, "gear.park"

    aput-object v3, v1, v2

    const/16 v2, 0x11

    const-string v3, "parking_brake"

    aput-object v3, v1, v2

    const/16 v2, 0x12

    const-string v3, "speed"

    aput-object v3, v1, v2

    const/16 v2, 0x13

    const-string v3, "moving"

    aput-object v3, v1, v2

    const/16 v2, 0x14

    const-string v3, "driving.restricted"

    aput-object v3, v1, v2

    const/16 v2, 0x15

    const-string v3, "odometer"

    aput-object v3, v1, v2

    const/16 v2, 0x16

    const-string v3, "steering.angle"

    aput-object v3, v1, v2

    const/16 v2, 0x17

    const-string v3, "pedal.accel"

    aput-object v3, v1, v2

    const/16 v2, 0x18

    const-string v3, "brake.pressure"

    aput-object v3, v1, v2

    const/16 v2, 0x19

    const-string v3, "wheel_heat"

    aput-object v3, v1, v2

    const/16 v2, 0x1a

    const-string v3, "defogger"

    aput-object v3, v1, v2

    const/16 v2, 0x1b

    const-string v3, "seat_heat.driver"

    aput-object v3, v1, v2

    const/16 v2, 0x1c

    const-string v3, "seat_heat.passenger"

    aput-object v3, v1, v2

    const/16 v2, 0x1d

    const-string v3, "seat_heat.rear_left"

    aput-object v3, v1, v2

    const/16 v2, 0x1e

    const-string v3, "seat_heat.rear_right"

    aput-object v3, v1, v2

    const/16 v2, 0x1f

    const-string v3, "seat_vent.driver"

    aput-object v3, v1, v2

    const/16 v2, 0x20

    const-string v3, "seat_vent.passenger"

    aput-object v3, v1, v2

    const/16 v2, 0x21

    const-string v3, "seat_state.driver"

    aput-object v3, v1, v2

    const/16 v2, 0x22

    const-string v3, "seat_state.passenger"

    aput-object v3, v1, v2

    const/16 v2, 0x23

    const-string v3, "seat_state.rear_left"

    aput-object v3, v1, v2

    const/16 v2, 0x24

    const-string v3, "seat_state.rear_right"

    aput-object v3, v1, v2

    const/16 v2, 0x25

    const-string v3, "guide_lines"

    aput-object v3, v1, v2

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/gen5w/launcher/ipc/VehicleQueryClient;->HMG_DECLARED_KEYS:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .prologue
    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 81
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/ipc/VehicleQueryClient;->quarantinedUntilMonoMs:Ljava/util/Map;

    return-void
.end method

.method static synthetic access$000(Lcom/gen5w/launcher/ipc/VehicleQueryClient;Ljava/util/List;Ljava/util/Map;Ljava/lang/StringBuilder;)Z
    .registers 5

    .prologue
    .line 25
    invoke-direct {p0, p1, p2, p3}, Lcom/gen5w/launcher/ipc/VehicleQueryClient;->queryChunkWithIsolation(Ljava/util/List;Ljava/util/Map;Ljava/lang/StringBuilder;)Z

    move-result v0

    return v0
.end method

.method private static chunkKeys(Ljava/util/List;I)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;I)",
            "Ljava/util/List",
            "<",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .prologue
    .line 195
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 196
    const/4 v0, 0x0

    :goto_6
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_24

    .line 197
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    add-int v3, v0, p1

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 198
    new-instance v3, Ljava/util/ArrayList;

    invoke-interface {p0, v0, v2}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v2

    invoke-direct {v3, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 196
    add-int/2addr v0, p1

    goto :goto_6

    .line 200
    :cond_24
    return-object v1
.end method

.method private static firstLine(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .prologue
    const/16 v3, 0x30

    const/4 v2, 0x0

    .line 225
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 226
    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 227
    if-ltz v1, :cond_17

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 228
    :cond_17
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-le v1, v3, :cond_21

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :cond_21
    return-object v0
.end method

.method public static isHmgApiDeclaredKey(Ljava/lang/String;)Z
    .registers 3

    .prologue
    .line 66
    if-eqz p0, :cond_10

    sget-object v0, Lcom/gen5w/launcher/ipc/VehicleQueryClient;->HMG_DECLARED_KEYS:Ljava/util/Set;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    :goto_f
    return v0

    :cond_10
    const/4 v0, 0x0

    goto :goto_f
.end method

.method public static isValidKey(Ljava/lang/String;)Z
    .registers 7

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 89
    if-nez p0, :cond_5

    .line 97
    :cond_4
    :goto_4
    return v0

    .line 90
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    .line 91
    if-eqz v4, :cond_4

    const/16 v2, 0x28

    if-gt v4, v2, :cond_4

    move v3, v0

    .line 92
    :goto_10
    if-ge v3, v4, :cond_37

    .line 93
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 94
    const/16 v5, 0x61

    if-lt v2, v5, :cond_1e

    const/16 v5, 0x7a

    if-le v2, v5, :cond_2e

    :cond_1e
    const/16 v5, 0x30

    if-lt v2, v5, :cond_26

    const/16 v5, 0x39

    if-le v2, v5, :cond_2e

    :cond_26
    const/16 v5, 0x2e

    if-eq v2, v5, :cond_2e

    const/16 v5, 0x5f

    if-ne v2, v5, :cond_35

    :cond_2e
    move v2, v1

    .line 95
    :goto_2f
    if-eqz v2, :cond_4

    .line 92
    add-int/lit8 v2, v3, 0x1

    move v3, v2

    goto :goto_10

    :cond_35
    move v2, v0

    .line 94
    goto :goto_2f

    :cond_37
    move v0, v1

    .line 97
    goto :goto_4
.end method

.method private static monoMs()J
    .registers 4

    .prologue
    .line 84
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    const-wide/32 v2, 0xf4240

    div-long/2addr v0, v2

    return-wide v0
.end method

.method public static parseVehicleLines(Ljava/lang/String;)Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 204
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 205
    invoke-static {p0, v0}, Lcom/gen5w/launcher/ipc/VehicleQueryClient;->parseVehicleLines(Ljava/lang/String;Ljava/util/Map;)V

    .line 206
    return-object v0
.end method

.method public static parseVehicleLines(Ljava/lang/String;Ljava/util/Map;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 210
    if-eqz p0, :cond_9

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 222
    :cond_9
    return-void

    .line 211
    :cond_a
    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 212
    array-length v3, v2

    move v0, v1

    :goto_12
    if-ge v0, v3, :cond_9

    aget-object v4, v2, v0

    .line 213
    const/16 v5, 0x20

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 214
    if-lez v5, :cond_47

    .line 215
    invoke-virtual {v4, v1, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 216
    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 217
    invoke-static {v6}, Lcom/gen5w/launcher/ipc/VehicleQueryClient;->isValidKey(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_47

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_47

    const-string v5, "-"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_47

    .line 218
    invoke-interface {p1, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 212
    :cond_47
    add-int/lit8 v0, v0, 0x1

    goto :goto_12
.end method

.method private quarantineKey(Ljava/lang/String;)V
    .registers 8

    .prologue
    .line 191
    iget-object v0, p0, Lcom/gen5w/launcher/ipc/VehicleQueryClient;->quarantinedUntilMonoMs:Ljava/util/Map;

    invoke-static {}, Lcom/gen5w/launcher/ipc/VehicleQueryClient;->monoMs()J

    move-result-wide v2

    const-wide/32 v4, 0xea60

    add-long/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 192
    return-void
.end method

.method private queryChunkWithIsolation(Ljava/util/List;Ljava/util/Map;Ljava/lang/StringBuilder;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/StringBuilder;",
            ")Z"
        }
    .end annotation

    .prologue
    .line 187
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public clearQuarantine()V
    .registers 2

    .prologue
    .line 101
    iget-object v0, p0, Lcom/gen5w/launcher/ipc/VehicleQueryClient;->quarantinedUntilMonoMs:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 102
    return-void
.end method

.method public hasActiveQuarantinedKeys()Z
    .registers 11

    .prologue
    const/4 v1, 0x0

    .line 105
    iget-object v0, p0, Lcom/gen5w/launcher/ipc/VehicleQueryClient;->quarantinedUntilMonoMs:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    move v0, v1

    .line 112
    :goto_a
    return v0

    .line 106
    :cond_b
    invoke-static {}, Lcom/gen5w/launcher/ipc/VehicleQueryClient;->monoMs()J

    move-result-wide v2

    .line 107
    iget-object v0, p0, Lcom/gen5w/launcher/ipc/VehicleQueryClient;->quarantinedUntilMonoMs:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_19
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_34

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    .line 108
    if-eqz v0, :cond_19

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    sub-long/2addr v6, v2

    const-wide/16 v8, 0x0

    cmp-long v0, v6, v8

    if-lez v0, :cond_19

    .line 109
    const/4 v0, 0x1

    goto :goto_a

    :cond_34
    move v0, v1

    .line 112
    goto :goto_a
.end method

.method public query(Ljava/util/Collection;)Lcom/gen5w/launcher/ipc/VehicleQueryClient$BatchResult;
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection",
            "<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/gen5w/launcher/ipc/VehicleQueryClient$BatchResult;"
        }
    .end annotation

    .prologue
    const/4 v7, 0x1

    const/4 v8, 0x0

    .line 116
    invoke-static {}, Lcom/gen5w/launcher/ipc/VehicleQueryClient;->monoMs()J

    move-result-wide v2

    .line 117
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 118
    new-instance v4, Ljava/util/LinkedHashSet;

    invoke-direct {v4}, Ljava/util/LinkedHashSet;-><init>()V

    .line 119
    if-eqz p1, :cond_52

    .line 120
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_16
    :goto_16
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_52

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 121
    if-eqz v0, :cond_16

    .line 122
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 123
    invoke-static {v6}, Lcom/gen5w/launcher/ipc/VehicleQueryClient;->isValidKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-interface {v4, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 124
    iget-object v0, p0, Lcom/gen5w/launcher/ipc/VehicleQueryClient;->quarantinedUntilMonoMs:Ljava/util/Map;

    invoke-interface {v0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    .line 125
    if-eqz v0, :cond_4e

    .line 126
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v10

    sub-long/2addr v10, v2

    const-wide/16 v12, 0x0

    cmp-long v0, v10, v12

    if-gtz v0, :cond_16

    .line 127
    iget-object v0, p0, Lcom/gen5w/launcher/ipc/VehicleQueryClient;->quarantinedUntilMonoMs:Ljava/util/Map;

    invoke-interface {v0, v6}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 129
    :cond_4e
    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_16

    .line 133
    :cond_52
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_65

    .line 134
    new-instance v0, Lcom/gen5w/launcher/ipc/VehicleQueryClient$BatchResult;

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    const-string v2, ""

    invoke-direct {v0, v1, v8, v2}, Lcom/gen5w/launcher/ipc/VehicleQueryClient$BatchResult;-><init>(Ljava/util/Map;ZLjava/lang/String;)V

    .line 183
    :goto_64
    return-object v0

    .line 137
    :cond_65
    const/16 v0, 0xe

    invoke-static {v1, v0}, Lcom/gen5w/launcher/ipc/VehicleQueryClient;->chunkKeys(Ljava/util/List;I)Ljava/util/List;

    move-result-object v10

    .line 138
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    .line 139
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 141
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v0

    if-ne v0, v7, :cond_9b

    .line 142
    invoke-interface {v10, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-direct {p0, v0, v4, v6}, Lcom/gen5w/launcher/ipc/VehicleQueryClient;->queryChunkWithIsolation(Ljava/util/List;Ljava/util/Map;Ljava/lang/StringBuilder;)Z

    move-result v0

    .line 143
    new-instance v1, Lcom/gen5w/launcher/ipc/VehicleQueryClient$BatchResult;

    if-eqz v0, :cond_99

    invoke-interface {v4}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_99

    move v0, v7

    :goto_90
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v4, v0, v2}, Lcom/gen5w/launcher/ipc/VehicleQueryClient$BatchResult;-><init>(Ljava/util/Map;ZLjava/lang/String;)V

    move-object v0, v1

    goto :goto_64

    :cond_99
    move v0, v8

    goto :goto_90

    .line 146
    :cond_9b
    new-array v5, v7, [Z

    aput-boolean v8, v5, v8

    .line 147
    new-instance v3, Ljava/lang/Object;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 148
    new-instance v11, Ljava/util/ArrayList;

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v0

    invoke-direct {v11, v0}, Ljava/util/ArrayList;-><init>(I)V

    move v9, v8

    .line 149
    :goto_ae
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v0

    if-ge v9, v0, :cond_c7

    .line 150
    invoke-interface {v10, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 151
    new-instance v0, Lcom/gen5w/launcher/ipc/VehicleQueryClient$2;

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/gen5w/launcher/ipc/VehicleQueryClient$2;-><init>(Lcom/gen5w/launcher/ipc/VehicleQueryClient;Ljava/util/List;Ljava/lang/Object;Ljava/util/Map;[ZLjava/lang/StringBuilder;)V

    invoke-interface {v11, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 149
    add-int/lit8 v0, v9, 0x1

    move v9, v0

    goto :goto_ae

    .line 173
    :cond_c7
    :try_start_c7
    sget-object v0, Lcom/gen5w/launcher/ipc/VehicleQueryClient;->CHUNK_EXECUTOR:Ljava/util/concurrent/ThreadPoolExecutor;

    const-wide/16 v2, 0x157c

    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v11, v2, v3, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->invokeAll(Ljava/util/Collection;JLjava/util/concurrent/TimeUnit;)Ljava/util/List;

    move-result-object v0

    .line 175
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_d5
    :goto_d5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_f4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/Future;

    .line 176
    invoke-interface {v0}, Ljava/util/concurrent/Future;->isDone()Z

    move-result v2

    if-nez v2, :cond_d5

    .line 177
    const/4 v2, 0x1

    invoke-interface {v0, v2}, Ljava/util/concurrent/Future;->cancel(Z)Z
    :try_end_eb
    .catch Ljava/lang/InterruptedException; {:try_start_c7 .. :try_end_eb} :catch_ec

    goto :goto_d5

    .line 180
    :catch_ec
    move-exception v0

    .line 181
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 183
    :cond_f4
    new-instance v0, Lcom/gen5w/launcher/ipc/VehicleQueryClient$BatchResult;

    aget-boolean v1, v5, v8

    if-eqz v1, :cond_109

    invoke-interface {v4}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_109

    :goto_100
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v4, v7, v1}, Lcom/gen5w/launcher/ipc/VehicleQueryClient$BatchResult;-><init>(Ljava/util/Map;ZLjava/lang/String;)V

    goto/16 :goto_64

    :cond_109
    move v7, v8

    goto :goto_100
.end method

.class public final Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;
.super Ljava/lang/Object;
.source "TelemetryModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/ipc/TelemetryModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Snapshot"
.end annotation


# static fields
.field public static final EMPTY:Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;


# instance fields
.field public final allValues:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final aux12vSoc:Ljava/lang/String;

.field public final charging:Ljava/lang/String;

.field public final connected:Z

.field public final drivingRestricted:Ljava/lang/String;

.field public final error:Ljava/lang/String;

.field public final gearPark:Ljava/lang/String;

.field public final hvReady:Ljava/lang/String;

.field public final hvSoc:Ljava/lang/String;

.field public final odometer:Ljava/lang/String;

.field public final outsideTempC:Ljava/lang/String;

.field public final outsideTempF:Ljava/lang/String;

.field public final speed:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 25
    new-instance v0, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;

    const-string v1, ""

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;-><init>(ZLjava/util/Map;Ljava/lang/String;)V

    sput-object v0, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->EMPTY:Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;

    return-void
.end method

.method constructor <init>(ZLjava/util/Map;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput-boolean p1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->connected:Z

    if-nez p2, :cond_b

    .line 43
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object p2

    :cond_b
    iput-object p2, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->allValues:Ljava/util/Map;

    .line 44
    iget-object p1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->allValues:Ljava/util/Map;

    const-string p2, "hv.soc"

    invoke-static {p1, p2}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->hvSoc:Ljava/lang/String;

    .line 45
    iget-object p1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->allValues:Ljava/util/Map;

    const-string p2, "battery12v.soc"

    invoke-static {p1, p2}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->aux12vSoc:Ljava/lang/String;

    .line 46
    iget-object p1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->allValues:Ljava/util/Map;

    const-string p2, "charging"

    invoke-static {p1, p2}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->charging:Ljava/lang/String;

    .line 47
    iget-object p1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->allValues:Ljava/util/Map;

    const-string p2, "hv.ready"

    invoke-static {p1, p2}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->hvReady:Ljava/lang/String;

    .line 48
    iget-object p1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->allValues:Ljava/util/Map;

    const-string p2, "gear.park"

    invoke-static {p1, p2}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->gearPark:Ljava/lang/String;

    .line 49
    iget-object p1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->allValues:Ljava/util/Map;

    const-string p2, "speed"

    invoke-static {p1, p2}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->speed:Ljava/lang/String;

    .line 50
    iget-object p1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->allValues:Ljava/util/Map;

    const-string p2, "outside_temp_f"

    invoke-static {p1, p2}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->outsideTempF:Ljava/lang/String;

    .line 51
    iget-object p1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->allValues:Ljava/util/Map;

    const-string p2, "outside_temp"

    invoke-static {p1, p2}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->outsideTempC:Ljava/lang/String;

    .line 52
    iget-object p1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->allValues:Ljava/util/Map;

    const-string p2, "driving.restricted"

    invoke-static {p1, p2}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->drivingRestricted:Ljava/lang/String;

    .line 53
    iget-object p1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->allValues:Ljava/util/Map;

    const-string p2, "odometer"

    invoke-static {p1, p2}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->odometer:Ljava/lang/String;

    if-nez p3, :cond_75

    const-string p3, ""

    .line 54
    :cond_75
    iput-object p3, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->error:Ljava/lang/String;

    return-void
.end method

.method private static pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 86
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-nez p0, :cond_b

    const-string p0, "--"

    return-object p0

    .line 90
    :cond_b
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 91
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1d

    const-string p1, "-"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1f

    :cond_1d
    const-string p0, "--"

    :cond_1f
    return-object p0
.end method


# virtual methods
.method public getRaw(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    if-eqz p1, :cond_14

    .line 81
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_14

    .line 82
    :cond_9
    iget-object v0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->allValues:Ljava/util/Map;

    invoke-static {p1}, Lcom/gen5w/launcher/ipc/TelemetryModel;->canonicalKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->pick(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_14
    :goto_14
    const-string p1, "--"

    return-object p1
.end method

.method public isChargingActive()Z
    .registers 3

    const-string v0, "0"

    .line 58
    iget-object v1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->charging:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_28

    const-string v0, "--"

    iget-object v1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->charging:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_28

    iget-object v0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->charging:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_28

    const-string v0, "off"

    iget-object v1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->charging:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_28

    const/4 v0, 0x1

    goto :goto_29

    :cond_28
    const/4 v0, 0x0

    :goto_29
    return v0
.end method

.method public isInPark()Z
    .registers 3

    const-string v0, "1"

    .line 62
    iget-object v1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->gearPark:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_17

    const-string v0, "true"

    iget-object v1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->gearPark:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_17

    :cond_15
    const/4 v0, 0x0

    goto :goto_18

    :cond_17
    :goto_17
    const/4 v0, 0x1

    :goto_18
    return v0
.end method

.method public isReady()Z
    .registers 3

    const-string v0, "0"

    .line 66
    iget-object v1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->hvReady:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1e

    const-string v0, "--"

    iget-object v1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->hvReady:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1e

    iget-object v0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->hvReady:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1e

    const/4 v0, 0x1

    goto :goto_1f

    :cond_1e
    const/4 v0, 0x0

    :goto_1f
    return v0
.end method

.method public parseHvSocPercent(F)F
    .registers 5

    :try_start_0
    const-string v0, "--"

    .line 71
    iget-object v1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->hvSoc:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_25

    iget-object v0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->hvSoc:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_25

    :cond_13
    const/4 v0, 0x0

    const/high16 v1, 0x42c80000    # 100.0f

    .line 74
    iget-object v2, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->hvSoc:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0
    :try_end_24
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_24} :catch_26

    return v0

    :cond_25
    :goto_25
    return p1

    :catch_26
    return p1
.end method

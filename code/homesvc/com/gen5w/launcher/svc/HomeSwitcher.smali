.class public final Lcom/gen5w/launcher/svc/HomeSwitcher;
.super Ljava/lang/Object;
.source "HomeSwitcher.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/svc/HomeSwitcher$DaemonThreadFactory;,
        Lcom/gen5w/launcher/svc/HomeSwitcher$ClientTask;
    }
.end annotation


# static fields
.field private static final BOOT_GRACE_MS:J = 0x2710L

.field private static final CAR_CMD_TIMEOUT_MS:J = 0x708L

.field private static final CUSTOM_PKG:Ljava/lang/String; = "com.gen5w.launcher"

.field private static final DEADMAN_TIMEOUT_MS:J = 0xafc8L

.field private static final EXPECTED_APP_VERSION_CODE:I = 0x27

.field private static final EXTENDED_VEHICLE_POLL_MS:J = 0x1f4L

.field private static final FAST_VEHICLE_POLL_MS:J = 0x64L

.field private static final HEALTH_CONFIRM_MS:J = 0x61a8L

.field private static final HMG_VEHICLE_POLL_MS:J = 0x4b0L

.field private static final IDLE_VEHICLE_POLL_MS:J = 0x7d0L

.field private static final LIBCORE_OS:Ljava/lang/Object;

.field private static final LIBCORE_OS_CLOSE:Ljava/lang/reflect/Method;

.field private static final LOOP_TICK_MS:J = 0x7d0L

.field private static final MAX_IPC_LINE_BYTES:I = 0x4000

.field static final SOCKET_NAME:Ljava/lang/String; = "gen5w_launcher_ctl"

.field private static final VEHICLE_DEMAND_WINDOW_MS:J = 0x1388L


# instance fields
.field private volatile apkSyncInProgress:Z

.field private apkTries:I

.field private bootAutoChecked:Z

.field private volatile bootGraceDeadlineMs:J

.field private volatile cachedVehicleJson:Lorg/json/JSONObject;

.field private volatile carCmdPool:Ljava/util/concurrent/ThreadPoolExecutor;

.field private final carCmdPoolReplacements:Ljava/util/concurrent/atomic/AtomicInteger;

.field private chooserArmed:Z

.field private chooserReady:Z

.field private chooserRetries:I

.field private coldBootStrikeRecorded:Z

.field private volatile deadmanDeadlineMs:J

.field private final digests:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final directCar:Lcom/gen5w/launcher/svc/DirectCarServiceBridge;

.field private final directExtValues:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final directFastValues:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final dropped:[J

.field private final extraVehicleKeys:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private volatile healthConfirmDeadlineMs:J

.field private final hmgCachedValues:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private hotRestartPendingBringFront:Z

.field private final inFlightCarCmds:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final ipcClientPool:Ljava/util/concurrent/ExecutorService;

.field private lastApkCheckElapsed:J

.field private volatile lastApkSyncAttemptMtime:J

.field private lastChooserRetryMs:J

.field private volatile lastError:Ljava/lang/String;

.field private volatile lastHmgErr:Ljava/lang/String;

.field private lastPreferredReassertMs:J

.field private volatile lastUsbSignal:Lcom/gen5w/launcher/svc/UsbSafetyMonitor$Signal;

.field private volatile lastVehicleDemandMs:J

.field private volatile lastVehiclePollMs:J

.field private final liveVehicleLock:Ljava/lang/Object;

.field private final mergedVehicleValues:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final modDir:Ljava/io/File;

.field private needsInitialChooserReset:Z

.field private final pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;

.field private final procWatch:Lcom/gen5w/launcher/svc/ProcessWatchHelper;

.field private volatile running:Z

.field private volatile serverSocket:Landroid/net/LocalServerSocket;

.field private startedAsColdBoot:Z

.field private state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

.field private final store:Lcom/gen5w/launcher/svc/SwitcherStateStore;

.field private final usbMon:Lcom/gen5w/launcher/svc/UsbSafetyMonitor;

.field private final vehicleClient:Lcom/gen5w/launcher/ipc/VehicleQueryClient;

.field private final vehiclePollLock:Ljava/lang/Object;


.field private loopErrors:I


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .prologue
    const/4 v0, 0x0

    .line 1403
    :try_start_1
    const-string v1, "libcore.io.Libcore"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 1404
    const-string v2, "os"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_11
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_11} :catch_2b

    move-result-object v1

    .line 1405
    if-eqz v1, :cond_26

    .line 1406
    :try_start_14
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "close"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    const-class v6, Ljava/io/FileDescriptor;

    aput-object v6, v4, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    :try_end_25
    .catch Ljava/lang/Throwable; {:try_start_14 .. :try_end_25} :catch_2e

    move-result-object v0

    .line 1410
    :cond_26
    :goto_26
    sput-object v1, Lcom/gen5w/launcher/svc/HomeSwitcher;->LIBCORE_OS:Ljava/lang/Object;

    .line 1411
    sput-object v0, Lcom/gen5w/launcher/svc/HomeSwitcher;->LIBCORE_OS_CLOSE:Ljava/lang/reflect/Method;

    .line 1412
    return-void

    .line 1408
    :catch_2b
    move-exception v1

    move-object v1, v0

    goto :goto_26

    :catch_2e
    move-exception v2

    goto :goto_26
.end method

.method private constructor <init>(Ljava/io/File;Ljava/io/File;)V
    .registers 13

    .prologue
    .line 160
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->vehiclePollLock:Ljava/lang/Object;

    .line 74
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->liveVehicleLock:Ljava/lang/Object;

    .line 75
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->extraVehicleKeys:Ljava/util/Set;

    .line 76
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->inFlightCarCmds:Ljava/util/Set;

    .line 77
    new-instance v1, Ljava/util/concurrent/ThreadPoolExecutor;

    const/4 v2, 0x2

    const/4 v3, 0x6

    const-wide/16 v4, 0x1e

    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v7, Ljava/util/concurrent/LinkedBlockingQueue;

    const/16 v0, 0x20

    invoke-direct {v7, v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    new-instance v8, Lcom/gen5w/launcher/svc/HomeSwitcher$DaemonThreadFactory;

    const-string v0, "home-switcher-client-"

    invoke-direct {v8, v0}, Lcom/gen5w/launcher/svc/HomeSwitcher$DaemonThreadFactory;-><init>(Ljava/lang/String;)V

    new-instance v9, Lcom/gen5w/launcher/svc/HomeSwitcher$1;

    invoke-direct {v9, p0}, Lcom/gen5w/launcher/svc/HomeSwitcher$1;-><init>(Lcom/gen5w/launcher/svc/HomeSwitcher;)V

    invoke-direct/range {v1 .. v9}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;Ljava/util/concurrent/RejectedExecutionHandler;)V

    iput-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->ipcClientPool:Ljava/util/concurrent/ExecutorService;

    .line 89
    invoke-static {}, Lcom/gen5w/launcher/svc/HomeSwitcher;->createCarCmdPool()Ljava/util/concurrent/ThreadPoolExecutor;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->carCmdPool:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 90
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->carCmdPoolReplacements:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 99
    new-instance v0, Lcom/gen5w/launcher/ipc/VehicleQueryClient;

    invoke-direct {v0}, Lcom/gen5w/launcher/ipc/VehicleQueryClient;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->vehicleClient:Lcom/gen5w/launcher/ipc/VehicleQueryClient;

    .line 100
    new-instance v0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;

    invoke-direct {v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->directCar:Lcom/gen5w/launcher/svc/DirectCarServiceBridge;

    .line 101
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->hmgCachedValues:Ljava/util/Map;

    .line 102
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->directFastValues:Ljava/util/Map;

    .line 103
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->directExtValues:Ljava/util/Map;

    .line 104
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->mergedVehicleValues:Ljava/util/Map;

    .line 106
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastVehicleDemandMs:J

    .line 107
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastVehiclePollMs:J

    .line 108
    const-string v0, ""

    iput-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastHmgErr:Ljava/lang/String;

    .line 111
    new-instance v0, Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    invoke-direct {v0}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    .line 112
    new-instance v0, Lcom/gen5w/launcher/svc/ProcessWatchHelper;

    invoke-direct {v0}, Lcom/gen5w/launcher/svc/ProcessWatchHelper;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->procWatch:Lcom/gen5w/launcher/svc/ProcessWatchHelper;

    .line 113
    new-instance v0, Lcom/gen5w/launcher/svc/UsbSafetyMonitor;

    invoke-direct {v0}, Lcom/gen5w/launcher/svc/UsbSafetyMonitor;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->usbMon:Lcom/gen5w/launcher/svc/UsbSafetyMonitor;

    .line 117
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->running:Z

    .line 123
    sget-object v0, Lcom/gen5w/launcher/svc/UsbSafetyMonitor$Signal;->NONE:Lcom/gen5w/launcher/svc/UsbSafetyMonitor$Signal;

    iput-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastUsbSignal:Lcom/gen5w/launcher/svc/UsbSafetyMonitor$Signal;

    .line 124
    const-string v0, ""

    iput-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastError:Ljava/lang/String;

    .line 126
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->apkSyncInProgress:Z

    .line 127
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastPreferredReassertMs:J

    .line 128
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->hotRestartPendingBringFront:Z

    .line 129
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->startedAsColdBoot:Z

    .line 130
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->coldBootStrikeRecorded:Z

    .line 131
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->chooserArmed:Z

    .line 133
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->chooserReady:Z

    .line 134
    const/4 v0, 0x0

    iput v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->chooserRetries:I

    .line 135
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastChooserRetryMs:J

    .line 136
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->needsInitialChooserReset:Z

    .line 453
    const/4 v0, 0x2

    new-array v0, v0, [J

    fill-array-data v0, :array_1a4

    iput-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->dropped:[J

    .line 1044
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastApkSyncAttemptMtime:J

    .line 1045
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastApkCheckElapsed:J

    .line 1066
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->digests:Ljava/util/Map;

    .line 161
    new-instance v0, Lcom/gen5w/launcher/svc/SwitcherStateStore;

    invoke-direct {v0, p1}, Lcom/gen5w/launcher/svc/SwitcherStateStore;-><init>(Ljava/io/File;)V

    iput-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->store:Lcom/gen5w/launcher/svc/SwitcherStateStore;

    .line 162
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->directCar:Lcom/gen5w/launcher/svc/DirectCarServiceBridge;

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->initDriveFuel(Ljava/io/File;)V

    .line 163
    iput-object p2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->modDir:Ljava/io/File;

    .line 164
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->store:Lcom/gen5w/launcher/svc/SwitcherStateStore;

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/SwitcherStateStore;->load()Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    .line 165
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iget v0, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->schemaVersion:I

    const/4 v1, 0x3

    if-ge v0, v1, :cond_128

    .line 169
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->isCustomHomePreferred()Z

    move-result v0

    .line 170
    if-eqz v0, :cond_177

    .line 171
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->homeEnabled:Z

    .line 172
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->userChoseStock:Z

    .line 173
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const/4 v1, 0x0

    iput v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->strikes:I

    .line 174
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const-string v1, ""

    iput-object v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->trippedReason:Ljava/lang/String;

    .line 175
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const-string v1, "migrated_v047_preserved_custom"

    iput-object v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->lastEvent:Ljava/lang/String;

    .line 184
    :cond_11c
    :goto_11c
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const/4 v1, 0x3

    iput v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->schemaVersion:I

    .line 185
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->store:Lcom/gen5w/launcher/svc/SwitcherStateStore;

    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/svc/SwitcherStateStore;->save(Lcom/gen5w/launcher/svc/SwitcherStateStore$State;)V

    .line 187
    :cond_128
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iget v0, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->schemaVersion:I

    const/4 v1, 0x4

    if-ge v0, v1, :cond_15d

    .line 190
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iget-boolean v0, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->userChoseStock:Z

    if-eqz v0, :cond_151

    const-string v0, "user_selected_stock_home"

    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iget-object v1, v1, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->lastEvent:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_151

    .line 191
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->userChoseStock:Z

    .line 192
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->homeEnabled:Z

    .line 193
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const-string v1, "migrated_v0416_rearm_chooser"

    iput-object v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->lastEvent:Ljava/lang/String;

    .line 195
    :cond_151
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const/4 v1, 0x4

    iput v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->schemaVersion:I

    .line 196
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->store:Lcom/gen5w/launcher/svc/SwitcherStateStore;

    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/svc/SwitcherStateStore;->save(Lcom/gen5w/launcher/svc/SwitcherStateStore$State;)V

    .line 198
    :cond_15d
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iget-boolean v0, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->homeEnabled:Z

    if-nez v0, :cond_176

    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iget-boolean v0, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->userChoseStock:Z

    if-nez v0, :cond_176

    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iget-object v0, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->trippedReason:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_176

    .line 199
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->needsInitialChooserReset:Z

    .line 201
    :cond_176
    return-void

    .line 176
    :cond_177
    const-string v0, "usb_kill_switch"

    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iget-object v1, v1, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->trippedReason:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11c

    .line 177
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->homeEnabled:Z

    .line 178
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->userChoseStock:Z

    .line 179
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const/4 v1, 0x0

    iput v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->strikes:I

    .line 180
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const-string v1, ""

    iput-object v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->trippedReason:Ljava/lang/String;

    .line 181
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const-string v1, "migrated_v047_native_chooser"

    iput-object v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->lastEvent:Ljava/lang/String;

    .line 182
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->needsInitialChooserReset:Z

    goto/16 :goto_11c

    .line 453
    nop

    :array_1a4
    .array-data 8
        -0x4000000000000000L    # -2.0
        -0x4000000000000000L    # -2.0
    .end array-data
.end method

.method static synthetic access$000(Lcom/gen5w/launcher/svc/HomeSwitcher;)Z
    .registers 2

    .prologue
    .line 57
    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->running:Z

    return v0
.end method

.method static synthetic access$002(Lcom/gen5w/launcher/svc/HomeSwitcher;Z)Z
    .registers 2

    .prologue
    .line 57
    iput-boolean p1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->running:Z

    return p1
.end method

.method static synthetic access$100(Lcom/gen5w/launcher/svc/HomeSwitcher;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge;
    .registers 2

    .prologue
    .line 57
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->directCar:Lcom/gen5w/launcher/svc/DirectCarServiceBridge;

    return-object v0
.end method

.method static synthetic access$1000(Lcom/gen5w/launcher/svc/HomeSwitcher;)Z
    .registers 2

    .prologue
    .line 57
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->isCustomHomePreferred()Z

    move-result v0

    return v0
.end method

.method static synthetic access$1100(Lcom/gen5w/launcher/svc/HomeSwitcher;)I
    .registers 2

    .prologue
    .line 57
    iget v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->apkTries:I

    return v0
.end method

.method static synthetic access$1108(Lcom/gen5w/launcher/svc/HomeSwitcher;)I
    .registers 3

    .prologue
    .line 57
    iget v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->apkTries:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->apkTries:I

    return v0
.end method

.method static synthetic access$1200(Lcom/gen5w/launcher/svc/HomeSwitcher;)Ljava/lang/String;
    .registers 2

    .prologue
    .line 57
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->packageVersion()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1300(Lcom/gen5w/launcher/svc/HomeSwitcher;)Lcom/gen5w/launcher/svc/ProcessWatchHelper;
    .registers 2

    .prologue
    .line 57
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->procWatch:Lcom/gen5w/launcher/svc/ProcessWatchHelper;

    return-object v0
.end method

.method static synthetic access$1400(Lcom/gen5w/launcher/svc/HomeSwitcher;)Z
    .registers 2

    .prologue
    .line 57
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->isAutoActivateAllowedByModSetting()Z

    move-result v0

    return v0
.end method

.method static synthetic access$1502(Lcom/gen5w/launcher/svc/HomeSwitcher;Z)Z
    .registers 2

    .prologue
    .line 57
    iput-boolean p1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->chooserArmed:Z

    return p1
.end method

.method static synthetic access$1602(Lcom/gen5w/launcher/svc/HomeSwitcher;Z)Z
    .registers 2

    .prologue
    .line 57
    iput-boolean p1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->needsInitialChooserReset:Z

    return p1
.end method

.method static synthetic access$1702(Lcom/gen5w/launcher/svc/HomeSwitcher;Z)Z
    .registers 2

    .prologue
    .line 57
    iput-boolean p1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->chooserReady:Z

    return p1
.end method

.method static synthetic access$1802(Lcom/gen5w/launcher/svc/HomeSwitcher;I)I
    .registers 2

    .prologue
    .line 57
    iput p1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->chooserRetries:I

    return p1
.end method

.method static synthetic access$1902(Lcom/gen5w/launcher/svc/HomeSwitcher;J)J
    .registers 4

    .prologue
    .line 57
    iput-wide p1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastChooserRetryMs:J

    return-wide p1
.end method

.method static synthetic access$200(Lcom/gen5w/launcher/svc/HomeSwitcher;)V
    .registers 1

    .prologue
    .line 57
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->closeSocketQuietly()V

    return-void
.end method

.method static synthetic access$2002(Lcom/gen5w/launcher/svc/HomeSwitcher;Z)Z
    .registers 2

    .prologue
    .line 57
    iput-boolean p1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->apkSyncInProgress:Z

    return p1
.end method

.method static synthetic access$2100(Lcom/gen5w/launcher/svc/HomeSwitcher;)J
    .registers 3

    .prologue
    .line 57
    iget-wide v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastVehicleDemandMs:J

    return-wide v0
.end method

.method static synthetic access$2200(Lcom/gen5w/launcher/svc/HomeSwitcher;)Ljava/lang/Object;
    .registers 2

    .prologue
    .line 57
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->vehiclePollLock:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$2300(Lcom/gen5w/launcher/svc/HomeSwitcher;)Ljava/lang/Object;
    .registers 2

    .prologue
    .line 57
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->liveVehicleLock:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$2400(Lcom/gen5w/launcher/svc/HomeSwitcher;)Ljava/util/Map;
    .registers 2

    .prologue
    .line 57
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->directFastValues:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$2500(Lcom/gen5w/launcher/svc/HomeSwitcher;)Ljava/util/Map;
    .registers 2

    .prologue
    .line 57
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->directExtValues:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$2600(Lcom/gen5w/launcher/svc/HomeSwitcher;)V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 57
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->publishMergedVehicleLocked()V

    return-void
.end method

.method static synthetic access$2702(Lcom/gen5w/launcher/svc/HomeSwitcher;J)J
    .registers 4

    .prologue
    .line 57
    iput-wide p1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastVehiclePollMs:J

    return-wide p1
.end method

.method static synthetic access$2800(Lcom/gen5w/launcher/svc/HomeSwitcher;)Landroid/net/LocalServerSocket;
    .registers 2

    .prologue
    .line 57
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->serverSocket:Landroid/net/LocalServerSocket;

    return-object v0
.end method

.method static synthetic access$2802(Lcom/gen5w/launcher/svc/HomeSwitcher;Landroid/net/LocalServerSocket;)Landroid/net/LocalServerSocket;
    .registers 2

    .prologue
    .line 57
    iput-object p1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->serverSocket:Landroid/net/LocalServerSocket;

    return-object p1
.end method

.method static synthetic access$2902(Lcom/gen5w/launcher/svc/HomeSwitcher;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .prologue
    .line 57
    iput-object p1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastError:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$300(Lcom/gen5w/launcher/svc/HomeSwitcher;)Z
    .registers 2

    .prologue
    .line 57
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->isModDisabled()Z

    move-result v0

    return v0
.end method

.method static synthetic access$3000(Lcom/gen5w/launcher/svc/HomeSwitcher;)Ljava/util/concurrent/ExecutorService;
    .registers 2

    .prologue
    .line 57
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->ipcClientPool:Ljava/util/concurrent/ExecutorService;

    return-object v0
.end method

.method static synthetic access$3100(Lcom/gen5w/launcher/svc/HomeSwitcher;Landroid/net/LocalSocket;)V
    .registers 2

    .prologue
    .line 57
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/svc/HomeSwitcher;->handleClient(Landroid/net/LocalSocket;)V

    return-void
.end method

.method static synthetic access$400(Lcom/gen5w/launcher/svc/HomeSwitcher;)Lcom/gen5w/launcher/svc/PreferredHomeHelper;
    .registers 2

    .prologue
    .line 57
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    return-object v0
.end method

.method static synthetic access$500(Lcom/gen5w/launcher/svc/HomeSwitcher;)Lcom/gen5w/launcher/svc/SwitcherStateStore$State;
    .registers 2

    .prologue
    .line 57
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    return-object v0
.end method

.method static synthetic access$600(Lcom/gen5w/launcher/svc/HomeSwitcher;)Lcom/gen5w/launcher/svc/SwitcherStateStore;
    .registers 2

    .prologue
    .line 57
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->store:Lcom/gen5w/launcher/svc/SwitcherStateStore;

    return-object v0
.end method

.method static synthetic access$700(Lcom/gen5w/launcher/svc/HomeSwitcher;)Z
    .registers 2

    .prologue
    .line 57
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->isBootCompleted()Z

    move-result v0

    return v0
.end method

.method static synthetic access$800(Lcom/gen5w/launcher/svc/HomeSwitcher;)Ljava/util/Set;
    .registers 2

    .prologue
    .line 57
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->inFlightCarCmds:Ljava/util/Set;

    return-object v0
.end method

.method static synthetic access$900(Lcom/gen5w/launcher/svc/HomeSwitcher;Ljava/io/File;)Z
    .registers 3

    .prologue
    .line 57
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/svc/HomeSwitcher;->needsApkSync(Ljava/io/File;)Z

    move-result v0

    return v0
.end method

.method private buildCarCmdJson(ZLjava/lang/String;)Lorg/json/JSONObject;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 745
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 746
    const-string v1, "ok"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 747
    const-string v1, "message"

    if-nez p2, :cond_10

    const-string p2, ""

    :cond_10
    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 748
    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->cachedVehicleJson:Lorg/json/JSONObject;

    .line 749
    if-eqz v1, :cond_2a

    const-string v2, "values"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_2a

    .line 750
    const-string v2, "values"

    const-string v3, "values"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 752
    :cond_2a
    return-object v0
.end method

.method private buildStatusJson(JZLjava/lang/String;)Lorg/json/JSONObject;
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 635
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->resolveCurrentHome()Landroid/content/ComponentName;

    move-result-object v1

    .line 636
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 637
    const-string v0, "ok"

    invoke-virtual {v2, v0, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 638
    const-string v0, "message"

    invoke-virtual {v2, v0, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 639
    const-string v3, "activeHome"

    if-nez v1, :cond_de

    const-string v0, "none"

    :goto_1b
    invoke-virtual {v2, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 640
    const-string v0, "isCustomHome"

    sget-object v3, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->CUSTOM_HOME:Landroid/content/ComponentName;

    invoke-virtual {v3, v1}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 641
    const-string v0, "homeEnabled"

    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iget-boolean v1, v1, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->homeEnabled:Z

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 642
    const-string v0, "strikes"

    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iget v1, v1, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->strikes:I

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 643
    const-string v0, "trippedReason"

    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iget-object v1, v1, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->trippedReason:Ljava/lang/String;

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 644
    const-string v0, "lastEvent"

    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iget-object v1, v1, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->lastEvent:Ljava/lang/String;

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 645
    const-string v0, "lastError"

    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastError:Ljava/lang/String;

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 646
    const-string v0, "usbSignal"

    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastUsbSignal:Lcom/gen5w/launcher/svc/UsbSafetyMonitor$Signal;

    invoke-virtual {v1}, Lcom/gen5w/launcher/svc/UsbSafetyMonitor$Signal;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 647
    const-string v0, "graceRemainingSec"

    const-wide/16 v4, 0x0

    iget-wide v6, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->bootGraceDeadlineMs:J

    sub-long/2addr v6, p1

    const-wide/16 v8, 0x3e7

    add-long/2addr v6, v8

    const-wide/16 v8, 0x3e8

    div-long/2addr v6, v8

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    invoke-virtual {v2, v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 648
    const-string v3, "deadmanRemainingSec"

    iget-wide v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->deadmanDeadlineMs:J

    const-wide/16 v4, 0x0

    cmp-long v0, v0, v4

    if-lez v0, :cond_e4

    const-wide/16 v0, 0x0

    iget-wide v4, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->deadmanDeadlineMs:J

    sub-long/2addr v4, p1

    const-wide/16 v6, 0x3e7

    add-long/2addr v4, v6

    const-wide/16 v6, 0x3e8

    div-long/2addr v4, v6

    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    :goto_8c
    invoke-virtual {v2, v3, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 649
    const-string v3, "healthConfirmRemainingSec"

    iget-wide v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->healthConfirmDeadlineMs:J

    const-wide/16 v4, 0x0

    cmp-long v0, v0, v4

    if-lez v0, :cond_e7

    const-wide/16 v0, 0x0

    iget-wide v4, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->healthConfirmDeadlineMs:J

    sub-long/2addr v4, p1

    const-wide/16 v6, 0x3e7

    add-long/2addr v4, v6

    const-wide/16 v6, 0x3e8

    div-long/2addr v4, v6

    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    :goto_a8
    invoke-virtual {v2, v3, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 650
    const-string v0, "appPid"

    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->procWatch:Lcom/gen5w/launcher/svc/ProcessWatchHelper;

    const-string v3, "com.gen5w.launcher"

    invoke-virtual {v1, v3}, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->findProcessPid(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 651
    const-string v0, "crashesIn60s"

    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->procWatch:Lcom/gen5w/launcher/svc/ProcessWatchHelper;

    invoke-virtual {v1, p1, p2}, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->getCrashCountInWindow(J)I

    move-result v1

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 652
    const-string v0, "appVersionCode"

    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    const-string v3, "com.gen5w.launcher"

    invoke-virtual {v1, v3}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->getPackageVersionCode(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 653
    const-string v0, "appVersionName"

    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    const-string v3, "com.gen5w.launcher"

    invoke-virtual {v1, v3}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->getPackageVersionName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 654
    return-object v2

    .line 639
    :cond_de
    invoke-virtual {v1}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1b

    .line 648
    :cond_e4
    const-wide/16 v0, 0x0

    goto :goto_8c

    .line 649
    :cond_e7
    const-wide/16 v0, 0x0

    goto :goto_a8
.end method

.method private buildVehicleResponse()Lorg/json/JSONObject;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 792
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 793
    iget-object v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->vehiclePollLock:Ljava/lang/Object;

    monitor-enter v2

    .line 794
    :try_start_7
    iput-wide v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastVehicleDemandMs:J

    .line 795
    iget-object v3, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->cachedVehicleJson:Lorg/json/JSONObject;

    if-eqz v3, :cond_16

    iget-wide v4, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastVehiclePollMs:J

    sub-long/2addr v0, v4

    const-wide/16 v4, 0xfa

    cmp-long v0, v0, v4

    if-lez v0, :cond_1b

    .line 796
    :cond_16
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->vehiclePollLock:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 798
    :cond_1b
    monitor-exit v2
    :try_end_1c
    .catchall {:try_start_7 .. :try_end_1c} :catchall_21

    .line 799
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->cachedVehicleJson:Lorg/json/JSONObject;

    .line 800
    if-eqz v0, :cond_24

    .line 809
    :goto_20
    return-object v0

    .line 798
    :catchall_21
    move-exception v0

    :try_start_22
    monitor-exit v2
    :try_end_23
    .catchall {:try_start_22 .. :try_end_23} :catchall_21

    throw v0

    .line 803
    :cond_24
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 804
    const-string v1, "ok"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 805
    const-string v1, "code"

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 806
    const-string v1, "error"

    const-string v2, "vehicle cache warming up"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 807
    const-string v1, "values"

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 808
    const-string v1, "updatedMs"

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    goto :goto_20
.end method

.method private closeSocketQuietly()V
    .registers 2

    .prologue
    .line 1437
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->serverSocket:Landroid/net/LocalServerSocket;

    if-eqz v0, :cond_9

    .line 1439
    :try_start_4
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->serverSocket:Landroid/net/LocalServerSocket;

    invoke-virtual {v0}, Landroid/net/LocalServerSocket;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_9} :catch_a

    .line 1443
    :cond_9
    :goto_9
    return-void

    .line 1440
    :catch_a
    move-exception v0

    goto :goto_9
.end method

.method static closeSocketQuietly(Landroid/net/LocalSocket;)V
    .registers 6

    .prologue
    .line 1420
    if-nez p0, :cond_3

    .line 1434
    :goto_2
    return-void

    .line 1424
    :cond_3
    :try_start_3
    invoke-virtual {p0}, Landroid/net/LocalSocket;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v0

    .line 1425
    if-eqz v0, :cond_24

    invoke-virtual {v0}, Ljava/io/FileDescriptor;->valid()Z

    move-result v1

    if-eqz v1, :cond_24

    sget-object v1, Lcom/gen5w/launcher/svc/HomeSwitcher;->LIBCORE_OS:Ljava/lang/Object;

    if-eqz v1, :cond_24

    sget-object v1, Lcom/gen5w/launcher/svc/HomeSwitcher;->LIBCORE_OS_CLOSE:Ljava/lang/reflect/Method;

    if-eqz v1, :cond_24

    .line 1426
    sget-object v1, Lcom/gen5w/launcher/svc/HomeSwitcher;->LIBCORE_OS_CLOSE:Ljava/lang/reflect/Method;

    sget-object v2, Lcom/gen5w/launcher/svc/HomeSwitcher;->LIBCORE_OS:Ljava/lang/Object;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_24
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_24} :catch_2a

    .line 1431
    :cond_24
    :goto_24
    :try_start_24
    invoke-virtual {p0}, Landroid/net/LocalSocket;->close()V
    :try_end_27
    .catch Ljava/lang/Throwable; {:try_start_24 .. :try_end_27} :catch_28

    goto :goto_2

    .line 1432
    :catch_28
    move-exception v0

    goto :goto_2

    .line 1428
    :catch_2a
    move-exception v0

    goto :goto_24
.end method

.method private static createCarCmdPool()Ljava/util/concurrent/ThreadPoolExecutor;
    .registers 9

    .prologue
    .line 93
    new-instance v1, Ljava/util/concurrent/ThreadPoolExecutor;

    const/4 v2, 0x1

    const/4 v3, 0x6

    const-wide/16 v4, 0x1e

    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v7, Ljava/util/concurrent/SynchronousQueue;

    invoke-direct {v7}, Ljava/util/concurrent/SynchronousQueue;-><init>()V

    new-instance v8, Lcom/gen5w/launcher/svc/HomeSwitcher$DaemonThreadFactory;

    const-string v0, "home-switcher-carcmd-"

    invoke-direct {v8, v0}, Lcom/gen5w/launcher/svc/HomeSwitcher$DaemonThreadFactory;-><init>(Ljava/lang/String;)V

    invoke-direct/range {v1 .. v8}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    return-object v1
.end method

.method private declared-synchronized digest(Ljava/io/File;)Ljava/lang/String;
    .registers 9

    .prologue
    const/4 v1, 0x0

    .line 1069
    monitor-enter p0

    :try_start_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "|"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "|"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1070
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->digests:Ljava/util/Map;

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_37
    .catchall {:try_start_2 .. :try_end_37} :catchall_92

    .line 1071
    if-eqz v0, :cond_3b

    .line 1083
    :cond_39
    :goto_39
    monitor-exit p0

    return-object v0

    .line 1074
    :cond_3b
    :try_start_3b
    const-string v0, "MD5"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 1075
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_46
    .catch Ljava/lang/Throwable; {:try_start_3b .. :try_end_46} :catch_9b
    .catchall {:try_start_3b .. :try_end_46} :catchall_8a

    .line 1076
    const/high16 v4, 0x10000

    :try_start_48
    new-array v4, v4, [B

    .line 1077
    :goto_4a
    invoke-virtual {v2, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_5e

    const/4 v6, 0x0

    invoke-virtual {v0, v4, v6, v5}, Ljava/security/MessageDigest;->update([BII)V
    :try_end_54
    .catch Ljava/lang/Throwable; {:try_start_48 .. :try_end_54} :catch_55
    .catchall {:try_start_48 .. :try_end_54} :catchall_99

    goto :goto_4a

    .line 1082
    :catch_55
    move-exception v0

    move-object v0, v2

    .line 1085
    :goto_57
    if-eqz v0, :cond_5c

    :try_start_59
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_5c
    .catch Ljava/lang/Throwable; {:try_start_59 .. :try_end_5c} :catch_95
    .catchall {:try_start_59 .. :try_end_5c} :catchall_92

    :cond_5c
    :goto_5c
    move-object v0, v1

    .line 1083
    goto :goto_39

    .line 1078
    :cond_5e
    :try_start_5e
    new-instance v4, Ljava/math/BigInteger;

    const/4 v5, 0x1

    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    invoke-direct {v4, v5, v0}, Ljava/math/BigInteger;-><init>(I[B)V

    const/16 v0, 0x10

    invoke-virtual {v4, v0}, Ljava/math/BigInteger;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1079
    iget-object v4, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->digests:Ljava/util/Map;

    invoke-interface {v4}, Ljava/util/Map;->size()I

    move-result v4

    const/16 v5, 0x8

    if-le v4, v5, :cond_7d

    iget-object v4, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->digests:Ljava/util/Map;

    invoke-interface {v4}, Ljava/util/Map;->clear()V

    .line 1080
    :cond_7d
    iget-object v4, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->digests:Ljava/util/Map;

    invoke-interface {v4, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_82
    .catch Ljava/lang/Throwable; {:try_start_5e .. :try_end_82} :catch_55
    .catchall {:try_start_5e .. :try_end_82} :catchall_99

    .line 1085
    if-eqz v2, :cond_39

    :try_start_84
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_87
    .catch Ljava/lang/Throwable; {:try_start_84 .. :try_end_87} :catch_88
    .catchall {:try_start_84 .. :try_end_87} :catchall_92

    goto :goto_39

    :catch_88
    move-exception v1

    goto :goto_39

    :catchall_8a
    move-exception v0

    move-object v2, v1

    :goto_8c
    if-eqz v2, :cond_91

    :try_start_8e
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_91
    .catch Ljava/lang/Throwable; {:try_start_8e .. :try_end_91} :catch_97
    .catchall {:try_start_8e .. :try_end_91} :catchall_92

    .line 1086
    :cond_91
    :goto_91
    :try_start_91
    throw v0
    :try_end_92
    .catchall {:try_start_91 .. :try_end_92} :catchall_92

    .line 1069
    :catchall_92
    move-exception v0

    monitor-exit p0

    throw v0

    .line 1085
    :catch_95
    move-exception v0

    goto :goto_5c

    :catch_97
    move-exception v1

    goto :goto_91

    :catchall_99
    move-exception v0

    goto :goto_8c

    .line 1082
    :catch_9b
    move-exception v0

    move-object v0, v1

    goto :goto_57
.end method

.method private dispatchCommand(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 658
    if-nez p1, :cond_11

    const-string v0, ""

    .line 659
    :goto_4
    const-string v1, "VEHICLE"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16

    .line 660
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->buildVehicleResponse()Lorg/json/JSONObject;

    move-result-object v0

    .line 674
    :goto_10
    return-object v0

    .line 658
    :cond_11
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    .line 662
    :cond_16
    const-string v1, "HMGAPI_MODS"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_23

    .line 663
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->handleListHmgApiLauncherEntries()Lorg/json/JSONObject;

    move-result-object v0

    goto :goto_10

    .line 665
    :cond_23
    const-string v1, "SET_KEYS|"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3a

    .line 666
    const-string v1, "SET_KEYS|"

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->handleSetVehicleKeysCommand(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    goto :goto_10

    .line 668
    :cond_3a
    const-string v1, "ROOT_AM|"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_47

    .line 669
    invoke-direct {p0, v0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->handleRootAmCommand(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    goto :goto_10

    .line 671
    :cond_47
    const-string v1, "CAR_CMD|"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_54

    .line 672
    invoke-direct {p0, v0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->handleCarCmdCommand(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    goto :goto_10

    .line 674
    :cond_54
    invoke-direct {p0, v0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->handleCommand(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    goto :goto_10
.end method

.method private handleCarCmdCommand(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v8, 0x1

    const/4 v7, 0x2

    const/4 v6, 0x0

    .line 678
    const-string v0, "\\|"

    const/4 v1, 0x3

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v2

    .line 679
    array-length v0, v2

    if-le v0, v8, :cond_2c

    aget-object v0, v2, v8

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    .line 680
    :goto_14
    array-length v0, v2

    if-le v0, v7, :cond_30

    aget-object v0, v2, v7

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 681
    :goto_1d
    iget-object v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->carCmdPool:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 682
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_33

    .line 683
    const-string v0, "Empty car command"

    invoke-direct {p0, v6, v0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->buildCarCmdJson(ZLjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 741
    :goto_2b
    return-object v0

    .line 679
    :cond_2c
    const-string v0, ""

    move-object v1, v0

    goto :goto_14

    .line 680
    :cond_30
    const-string v0, ""

    goto :goto_1d

    .line 685
    :cond_33
    iget-object v3, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->inFlightCarCmds:Ljava/util/Set;

    invoke-interface {v3, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_53

    .line 686
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Busy / timed out on this vehicle: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v6, v0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->buildCarCmdJson(ZLjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    goto :goto_2b

    .line 689
    :cond_53
    iget-object v3, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->liveVehicleLock:Ljava/lang/Object;

    monitor-enter v3

    .line 690
    :try_start_56
    new-instance v4, Ljava/util/LinkedHashMap;

    iget-object v5, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->mergedVehicleValues:Ljava/util/Map;

    invoke-direct {v4, v5}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    .line 691
    monitor-exit v3
    :try_end_5e
    .catchall {:try_start_56 .. :try_end_5e} :catchall_8a

    .line 692
    new-instance v3, Lcom/gen5w/launcher/svc/HomeSwitcher$3;

    invoke-direct {v3, p0, v1, v0, v4}, Lcom/gen5w/launcher/svc/HomeSwitcher$3;-><init>(Lcom/gen5w/launcher/svc/HomeSwitcher;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    .line 704
    :try_start_63
    invoke-virtual {v2, v3}, Ljava/util/concurrent/ThreadPoolExecutor;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;
    :try_end_66
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_63 .. :try_end_66} :catch_8d

    move-result-object v0

    move-object v2, v0

    .line 723
    :goto_68
    const-wide/16 v4, 0x708

    :try_start_6a
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v2, v4, v5, v0}, Ljava/util/concurrent/Future;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;
    :try_end_72
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_6a .. :try_end_72} :catch_c5
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_6a .. :try_end_72} :catch_100
    .catch Ljava/lang/InterruptedException; {:try_start_6a .. :try_end_72} :catch_133

    .line 737
    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->vehiclePollLock:Ljava/lang/Object;

    monitor-enter v1

    .line 738
    :try_start_75
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastVehicleDemandMs:J

    .line 739
    iget-object v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->vehiclePollLock:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->notifyAll()V

    .line 740
    monitor-exit v1
    :try_end_81
    .catchall {:try_start_75 .. :try_end_81} :catchall_154

    .line 741
    iget-boolean v1, v0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;->ok:Z

    iget-object v0, v0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;->message:Ljava/lang/String;

    invoke-direct {p0, v1, v0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->buildCarCmdJson(ZLjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    goto :goto_2b

    .line 691
    :catchall_8a
    move-exception v0

    :try_start_8b
    monitor-exit v3
    :try_end_8c
    .catchall {:try_start_8b .. :try_end_8c} :catchall_8a

    throw v0

    .line 705
    :catch_8d
    move-exception v0

    .line 706
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->carCmdPoolReplacements:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    if-ge v0, v7, :cond_b8

    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->carCmdPoolReplacements:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v0

    if-gt v0, v7, :cond_b8

    .line 707
    invoke-static {}, Lcom/gen5w/launcher/svc/HomeSwitcher;->createCarCmdPool()Ljava/util/concurrent/ThreadPoolExecutor;

    move-result-object v0

    .line 708
    iput-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->carCmdPool:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 710
    :try_start_a4
    invoke-virtual {v0, v3}, Ljava/util/concurrent/ThreadPoolExecutor;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;
    :try_end_a7
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_a4 .. :try_end_a7} :catch_aa

    move-result-object v0

    move-object v2, v0

    .line 715
    goto :goto_68

    .line 711
    :catch_aa
    move-exception v0

    .line 712
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->inFlightCarCmds:Ljava/util/Set;

    invoke-interface {v0, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 713
    const-string v0, "Car control workers busy; previous commands still blocked"

    invoke-direct {p0, v6, v0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->buildCarCmdJson(ZLjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    goto/16 :goto_2b

    .line 716
    :cond_b8
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->inFlightCarCmds:Ljava/util/Set;

    invoke-interface {v0, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 717
    const-string v0, "Car control workers busy; previous commands still blocked"

    invoke-direct {p0, v6, v0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->buildCarCmdJson(ZLjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    goto/16 :goto_2b

    .line 724
    :catch_c5
    move-exception v0

    .line 725
    invoke-interface {v2, v8}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 726
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[HomeSwitcher] CAR_CMD timed out after 1800ms: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 727
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Timed out (1.8s): "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " did not respond on this vehicle"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v6, v0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->buildCarCmdJson(ZLjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    goto/16 :goto_2b

    .line 728
    :catch_100
    move-exception v0

    .line 729
    invoke-virtual {v0}, Ljava/util/concurrent/ExecutionException;->getCause()Ljava/lang/Throwable;

    move-result-object v2

    .line 730
    if-nez v2, :cond_12e

    invoke-virtual {v0}, Ljava/util/concurrent/ExecutionException;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 731
    :goto_10b
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Error executing "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v6, v0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->buildCarCmdJson(ZLjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    goto/16 :goto_2b

    .line 730
    :cond_12e
    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    goto :goto_10b

    .line 732
    :catch_133
    move-exception v0

    .line 733
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 734
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Interrupted: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v6, v0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->buildCarCmdJson(ZLjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    goto/16 :goto_2b

    .line 740
    :catchall_154
    move-exception v0

    :try_start_155
    monitor-exit v1
    :try_end_156
    .catchall {:try_start_155 .. :try_end_156} :catchall_154

    throw v0
.end method

.method private handleClient(Landroid/net/LocalSocket;)V
    .registers 6

    .prologue
    const/4 v0, -0x1

    .line 1350
    :try_start_1
    invoke-virtual {p1}, Landroid/net/LocalSocket;->getPeerCredentials()Landroid/net/Credentials;

    move-result-object v1

    .line 1351
    if-nez v1, :cond_42

    move v1, v0

    .line 1352
    :goto_8
    iget-object v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    const-string v3, "com.gen5w.launcher"

    invoke-virtual {v2, v3}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->getPackageUid(Ljava/lang/String;)I

    move-result v2

    .line 1355
    if-lez v1, :cond_1c

    if-eq v1, v2, :cond_1c

    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    const-string v3, "com.mq4.sidewidget"

    invoke-virtual {v0, v3}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->getPackageUid(Ljava/lang/String;)I

    move-result v0

    .line 1356
    :cond_1c
    if-eqz v1, :cond_47

    if-ltz v2, :cond_22

    if-eq v1, v2, :cond_47

    :cond_22
    if-ltz v0, :cond_26

    if-eq v1, v0, :cond_47

    .line 1357
    :cond_26
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[HomeSwitcher] rejected unauthorized IPC peer uid="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_3e
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_3e} :catch_85
    .catchall {:try_start_1 .. :try_end_3e} :catchall_a2

    .line 1370
    invoke-static {p1}, Lcom/gen5w/launcher/svc/HomeSwitcher;->closeSocketQuietly(Landroid/net/LocalSocket;)V

    .line 1372
    :goto_41
    return-void

    .line 1351
    :cond_42
    :try_start_42
    invoke-virtual {v1}, Landroid/net/Credentials;->getUid()I

    move-result v1

    goto :goto_8

    .line 1360
    :cond_47
    const/16 v0, 0x9c4

    invoke-virtual {p1, v0}, Landroid/net/LocalSocket;->setSoTimeout(I)V

    .line 1361
    invoke-virtual {p1}, Landroid/net/LocalSocket;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 1362
    const/16 v1, 0x4000

    invoke-static {v0, v1}, Lcom/gen5w/launcher/svc/HomeSwitcher;->readBoundedUtf8Line(Ljava/io/InputStream;I)Ljava/lang/String;

    move-result-object v0

    .line 1363
    invoke-direct {p0, v0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->dispatchCommand(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 1364
    invoke-virtual {p1}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    .line 1365
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "UTF-8"

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/OutputStream;->write([B)V

    .line 1366
    invoke-virtual {v1}, Ljava/io/OutputStream;->flush()V
    :try_end_81
    .catch Ljava/lang/Throwable; {:try_start_42 .. :try_end_81} :catch_85
    .catchall {:try_start_42 .. :try_end_81} :catchall_a2

    .line 1370
    invoke-static {p1}, Lcom/gen5w/launcher/svc/HomeSwitcher;->closeSocketQuietly(Landroid/net/LocalSocket;)V

    goto :goto_41

    .line 1367
    :catch_85
    move-exception v0

    .line 1368
    :try_start_86
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[HomeSwitcher] client error: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_9e
    .catchall {:try_start_86 .. :try_end_9e} :catchall_a2

    .line 1370
    invoke-static {p1}, Lcom/gen5w/launcher/svc/HomeSwitcher;->closeSocketQuietly(Landroid/net/LocalSocket;)V

    goto :goto_41

    :catchall_a2
    move-exception v0

    invoke-static {p1}, Lcom/gen5w/launcher/svc/HomeSwitcher;->closeSocketQuietly(Landroid/net/LocalSocket;)V

    .line 1371
    throw v0
.end method

.method private declared-synchronized handleCommand(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 527
    monitor-enter p0

    if-nez p1, :cond_43

    :try_start_3
    const-string v0, ""

    .line 528
    :goto_5
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 529
    const-string v1, "PROMPT_CHOOSER"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a2

    .line 530
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->usbMon:Lcom/gen5w/launcher/svc/UsbSafetyMonitor;

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/UsbSafetyMonitor;->scan()Lcom/gen5w/launcher/svc/UsbSafetyMonitor$Signal;

    move-result-object v0

    .line 531
    sget-object v1, Lcom/gen5w/launcher/svc/UsbSafetyMonitor$Signal;->NONE:Lcom/gen5w/launcher/svc/UsbSafetyMonitor$Signal;

    if-eq v0, v1, :cond_48

    .line 532
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "USB safety file ("

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/UsbSafetyMonitor$Signal;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ") prevents activation"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastError:Ljava/lang/String;

    .line 533
    const/4 v0, 0x0

    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastError:Ljava/lang/String;

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/gen5w/launcher/svc/HomeSwitcher;->buildStatusJson(JZLjava/lang/String;)Lorg/json/JSONObject;
    :try_end_40
    .catchall {:try_start_3 .. :try_end_40} :catchall_286

    move-result-object v0

    .line 630
    :goto_41
    monitor-exit p0

    return-object v0

    .line 527
    :cond_43
    :try_start_43
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_5

    .line 535
    :cond_48
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->deadmanDeadlineMs:J

    .line 536
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->healthConfirmDeadlineMs:J

    .line 537
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->homeEnabled:Z

    .line 538
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->userChoseStock:Z

    .line 539
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const-string v1, ""

    iput-object v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->trippedReason:Ljava/lang/String;

    .line 540
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const/4 v1, 0x0

    iput v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->strikes:I

    .line 541
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const-string v1, "manual_prompt_chooser"

    iput-object v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->lastEvent:Ljava/lang/String;

    .line 542
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->store:Lcom/gen5w/launcher/svc/SwitcherStateStore;

    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/svc/SwitcherStateStore;->save(Lcom/gen5w/launcher/svc/SwitcherStateStore$State;)V

    .line 543
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->chooserArmed:Z

    .line 544
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->needsInitialChooserReset:Z

    .line 545
    const-string v0, ""

    iput-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastError:Ljava/lang/String;

    .line 546
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->promptHomeChooserNow()Z

    move-result v0

    .line 547
    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    iget-object v4, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    invoke-virtual {v4}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->resolveCurrentHome()Landroid/content/ComponentName;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->isResolverComponent(Landroid/content/ComponentName;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->chooserReady:Z

    .line 548
    const/4 v1, 0x0

    iput v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->chooserRetries:I

    .line 549
    iput-wide v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastChooserRetryMs:J

    .line 550
    const/4 v1, 0x1

    .line 551
    if-eqz v0, :cond_9f

    const-string v0, "Select your preferred Home app"

    .line 550
    :goto_9a
    invoke-direct {p0, v2, v3, v1, v0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->buildStatusJson(JZLjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    goto :goto_41

    .line 551
    :cond_9f
    const-string v0, "Cleared default Home \u2014 press the HOME button"

    goto :goto_9a

    .line 552
    :cond_a2
    const-string v1, "ACTIVATE_TEST"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_153

    .line 553
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->usbMon:Lcom/gen5w/launcher/svc/UsbSafetyMonitor;

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/UsbSafetyMonitor;->scan()Lcom/gen5w/launcher/svc/UsbSafetyMonitor$Signal;

    move-result-object v0

    .line 554
    sget-object v1, Lcom/gen5w/launcher/svc/UsbSafetyMonitor$Signal;->NONE:Lcom/gen5w/launcher/svc/UsbSafetyMonitor$Signal;

    if-eq v0, v1, :cond_dc

    .line 555
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "USB safety file ("

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/UsbSafetyMonitor$Signal;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ") prevents activation"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastError:Ljava/lang/String;

    .line 556
    const/4 v0, 0x0

    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastError:Ljava/lang/String;

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/gen5w/launcher/svc/HomeSwitcher;->buildStatusJson(JZLjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    goto/16 :goto_41

    .line 558
    :cond_dc
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    const-string v1, "com.gen5w.launcher"

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->isPackageInstalled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_f3

    .line 559
    const-string v0, "com.gen5w.launcher is not installed"

    iput-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastError:Ljava/lang/String;

    .line 560
    const/4 v0, 0x0

    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastError:Ljava/lang/String;

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/gen5w/launcher/svc/HomeSwitcher;->buildStatusJson(JZLjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    goto/16 :goto_41

    .line 562
    :cond_f3
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->chooserArmed:Z

    .line 563
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->needsInitialChooserReset:Z

    .line 564
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->userChoseStock:Z

    .line 565
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const-string v1, ""

    iput-object v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->trippedReason:Ljava/lang/String;

    .line 566
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const/4 v1, 0x0

    iput v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->strikes:I

    .line 567
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const-string v1, "deadman_test_started"

    iput-object v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->lastEvent:Ljava/lang/String;

    .line 568
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->store:Lcom/gen5w/launcher/svc/SwitcherStateStore;

    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/svc/SwitcherStateStore;->save(Lcom/gen5w/launcher/svc/SwitcherStateStore$State;)V

    .line 569
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->procWatch:Lcom/gen5w/launcher/svc/ProcessWatchHelper;

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->resetWatch()V

    .line 570
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    sget-object v1, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->CUSTOM_HOME:Landroid/content/ComponentName;

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->setPreferredHome(Landroid/content/ComponentName;)Z

    move-result v0

    if-nez v0, :cond_132

    .line 571
    const-string v0, "IPackageManager.replacePreferredActivity failed"

    iput-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastError:Ljava/lang/String;

    .line 572
    const/4 v0, 0x0

    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastError:Ljava/lang/String;

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/gen5w/launcher/svc/HomeSwitcher;->buildStatusJson(JZLjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    goto/16 :goto_41

    .line 574
    :cond_132
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->procWatch:Lcom/gen5w/launcher/svc/ProcessWatchHelper;

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->resetWatch()V

    .line 575
    const-wide/32 v0, 0xafc8

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->deadmanDeadlineMs:J

    .line 576
    iput-wide v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastPreferredReassertMs:J

    .line 577
    const-string v0, ""

    iput-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastError:Ljava/lang/String;

    .line 578
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    sget-object v1, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->CUSTOM_HOME:Landroid/content/ComponentName;

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->bringHomeToFront(Landroid/content/ComponentName;)Z

    .line 579
    const/4 v0, 0x1

    const-string v1, "Test active (45s): tap Confirm to keep"

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/gen5w/launcher/svc/HomeSwitcher;->buildStatusJson(JZLjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    goto/16 :goto_41

    .line 580
    :cond_153
    const-string v1, "CONFIRM"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1f1

    .line 581
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->usbMon:Lcom/gen5w/launcher/svc/UsbSafetyMonitor;

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/UsbSafetyMonitor;->scan()Lcom/gen5w/launcher/svc/UsbSafetyMonitor$Signal;

    move-result-object v0

    .line 582
    sget-object v1, Lcom/gen5w/launcher/svc/UsbSafetyMonitor$Signal;->NONE:Lcom/gen5w/launcher/svc/UsbSafetyMonitor$Signal;

    if-eq v0, v1, :cond_18d

    .line 583
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "USB safety file ("

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/UsbSafetyMonitor$Signal;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ") prevents activation"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastError:Ljava/lang/String;

    .line 584
    const/4 v0, 0x0

    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastError:Ljava/lang/String;

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/gen5w/launcher/svc/HomeSwitcher;->buildStatusJson(JZLjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    goto/16 :goto_41

    .line 586
    :cond_18d
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->chooserArmed:Z

    .line 587
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->needsInitialChooserReset:Z

    .line 588
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->isCustomHomePreferred()Z

    move-result v0

    if-nez v0, :cond_1bc

    .line 589
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    sget-object v1, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->CUSTOM_HOME:Landroid/content/ComponentName;

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->setPreferredHome(Landroid/content/ComponentName;)Z

    move-result v0

    if-nez v0, :cond_1b0

    .line 590
    const-string v0, "IPackageManager.replacePreferredActivity failed"

    iput-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastError:Ljava/lang/String;

    .line 591
    const/4 v0, 0x0

    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastError:Ljava/lang/String;

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/gen5w/launcher/svc/HomeSwitcher;->buildStatusJson(JZLjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    goto/16 :goto_41

    .line 593
    :cond_1b0
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->procWatch:Lcom/gen5w/launcher/svc/ProcessWatchHelper;

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->resetWatch()V

    .line 594
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    sget-object v1, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->CUSTOM_HOME:Landroid/content/ComponentName;

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->bringHomeToFront(Landroid/content/ComponentName;)Z

    .line 596
    :cond_1bc
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->deadmanDeadlineMs:J

    .line 597
    iput-wide v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastPreferredReassertMs:J

    .line 598
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->homeEnabled:Z

    .line 599
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->userChoseStock:Z

    .line 600
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const/4 v1, 0x0

    iput v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->strikes:I

    .line 601
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const-string v1, ""

    iput-object v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->trippedReason:Ljava/lang/String;

    .line 602
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const-string v1, "confirmed_default_home"

    iput-object v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->lastEvent:Ljava/lang/String;

    .line 603
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->store:Lcom/gen5w/launcher/svc/SwitcherStateStore;

    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/svc/SwitcherStateStore;->save(Lcom/gen5w/launcher/svc/SwitcherStateStore$State;)V

    .line 604
    const-string v0, ""

    iput-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastError:Ljava/lang/String;

    .line 605
    const/4 v0, 0x1

    const-string v1, "Custom HOME confirmed and saved"

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/gen5w/launcher/svc/HomeSwitcher;->buildStatusJson(JZLjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    goto/16 :goto_41

    .line 606
    :cond_1f1
    const-string v1, "REVERT"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_20f

    .line 607
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->userChoseStock:Z

    .line 608
    const-string v0, "manual_revert"

    const/4 v1, 0x1

    const-string v4, "Restored stock Ioniq 5 Launcher"

    invoke-direct {p0, v0, v1, v4}, Lcom/gen5w/launcher/svc/HomeSwitcher;->revertLocked(Ljava/lang/String;ZLjava/lang/String;)V

    .line 609
    const/4 v0, 0x1

    const-string v1, "Reverted to stock Launcher3"

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/gen5w/launcher/svc/HomeSwitcher;->buildStatusJson(JZLjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    goto/16 :goto_41

    .line 610
    :cond_20f
    const-string v1, "CLEAR_STRIKES"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_260

    .line 611
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const/4 v1, 0x0

    iput v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->strikes:I

    .line 612
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const-string v1, ""

    iput-object v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->trippedReason:Ljava/lang/String;

    .line 613
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->userChoseStock:Z

    .line 614
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const-string v1, "strikes_cleared"

    iput-object v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->lastEvent:Ljava/lang/String;

    .line 615
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->store:Lcom/gen5w/launcher/svc/SwitcherStateStore;

    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/svc/SwitcherStateStore;->save(Lcom/gen5w/launcher/svc/SwitcherStateStore$State;)V

    .line 616
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iget-boolean v0, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->homeEnabled:Z

    if-nez v0, :cond_24a

    .line 617
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->clearHomePreferredActivities()Z

    move-result v0

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->chooserReady:Z

    .line 618
    const/4 v0, 0x0

    iput v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->chooserRetries:I

    .line 619
    iput-wide v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastChooserRetryMs:J

    .line 620
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->chooserArmed:Z

    .line 622
    :cond_24a
    const-string v0, ""

    iput-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastError:Ljava/lang/String;

    .line 623
    const/4 v1, 0x1

    .line 624
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iget-boolean v0, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->homeEnabled:Z

    if-eqz v0, :cond_25d

    const-string v0, "Failsafe state cleared"

    .line 623
    :goto_257
    invoke-direct {p0, v2, v3, v1, v0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->buildStatusJson(JZLjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    goto/16 :goto_41

    .line 624
    :cond_25d
    const-string v0, "Failsafe cleared \u2014 press HOME to pick launcher"

    goto :goto_257

    .line 625
    :cond_260
    const-string v1, "LAUNCH_STOCK"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_27d

    .line 626
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    sget-object v1, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->STOCK_HOME:Landroid/content/ComponentName;

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->bringHomeToFront(Landroid/content/ComponentName;)Z

    move-result v1

    .line 627
    if-eqz v1, :cond_27a

    const-string v0, "Launched stock Launcher3"

    :goto_274
    invoke-direct {p0, v2, v3, v1, v0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->buildStatusJson(JZLjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    goto/16 :goto_41

    :cond_27a
    const-string v0, "Failed to launch Launcher3"

    goto :goto_274

    .line 630
    :cond_27d
    const/4 v0, 0x1

    const-string v1, "ok"

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/gen5w/launcher/svc/HomeSwitcher;->buildStatusJson(JZLjava/lang/String;)Lorg/json/JSONObject;
    :try_end_283
    .catchall {:try_start_43 .. :try_end_283} :catchall_286

    move-result-object v0

    goto/16 :goto_41

    .line 527
    :catchall_286
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private handleListHmgApiLauncherEntries()Lorg/json/JSONObject;
    .registers 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 857
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    .line 858
    new-instance v8, Lorg/json/JSONArray;

    invoke-direct {v8}, Lorg/json/JSONArray;-><init>()V

    .line 859
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/svc/HomeSwitcher;->modDir:Ljava/io/File;

    if-eqz v2, :cond_3c

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/svc/HomeSwitcher;->modDir:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_3c

    .line 860
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/svc/HomeSwitcher;->modDir:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    .line 862
    :goto_22
    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v9

    .line 863
    if-eqz v9, :cond_191

    .line 864
    invoke-static {v9}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 865
    array-length v10, v9

    const/4 v2, 0x0

    move v6, v2

    :goto_2e
    if-ge v6, v10, :cond_191

    aget-object v11, v9, v6

    .line 866
    invoke-virtual {v11}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_44

    .line 865
    :cond_38
    :goto_38
    add-int/lit8 v2, v6, 0x1

    move v6, v2

    goto :goto_2e

    .line 861
    :cond_3c
    new-instance v2, Ljava/io/File;

    const-string v3, "/data/hmgapi/mods"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    goto :goto_22

    .line 869
    :cond_44
    new-instance v2, Ljava/io/File;

    const-string v3, ".disabled"

    invoke-direct {v2, v11, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_38

    .line 872
    new-instance v2, Ljava/io/File;

    const-string v3, "mod.json"

    invoke-direct {v2, v11, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 873
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_38

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v4

    const-wide/32 v12, 0x80000

    cmp-long v3, v4, v12

    if-gtz v3, :cond_38

    .line 877
    const/high16 v3, 0x80000

    :try_start_6b
    invoke-static {v2, v3}, Lcom/gen5w/launcher/svc/HomeSwitcher;->readTextFileLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v2

    .line 878
    if-eqz v2, :cond_38

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_38

    .line 879
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 880
    const-string v2, "id"

    invoke-virtual {v11}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 881
    const-string v2, "provides"

    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 882
    if-nez v2, :cond_bb

    const/4 v2, 0x0

    move-object v5, v2

    .line 883
    :goto_90
    if-eqz v5, :cond_38

    .line 884
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 885
    const/4 v2, 0x0

    move v4, v2

    :goto_ab
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v4, v2, :cond_38

    .line 886
    invoke-virtual {v5, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v14

    .line 887
    if-nez v14, :cond_c3

    .line 885
    :cond_b7
    :goto_b7
    add-int/lit8 v2, v4, 0x1

    move v4, v2

    goto :goto_ab

    .line 882
    :cond_bb
    const-string v3, "launcher"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    move-object v5, v2

    goto :goto_90

    .line 888
    :cond_c3
    const-string v2, "package"

    const-string v3, ""

    invoke-virtual {v14, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v15

    .line 889
    const-string v2, "class"

    const-string v3, ""

    invoke-virtual {v14, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 890
    invoke-virtual {v15}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_b7

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_b7

    .line 891
    const-string v3, "."

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_19d

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object v3, v2

    .line 892
    :goto_101
    const-string v2, "title"

    const-string v16, ""

    move-object/from16 v0, v16

    invoke-virtual {v14, v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v16

    .line 893
    const-string v2, "icon"

    const-string v17, ""

    move-object/from16 v0, v17

    invoke-virtual {v14, v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v14

    .line 894
    const-string v2, ""

    .line 895
    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v17

    if-nez v17, :cond_165

    .line 896
    new-instance v17, Ljava/io/File;

    move-object/from16 v0, v17

    invoke-direct {v0, v11, v14}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 897
    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->isFile()Z

    move-result v14

    if-eqz v14, :cond_165

    .line 898
    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v14, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_165

    .line 899
    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->length()J

    move-result-wide v18

    const-wide/16 v20, 0x0

    cmp-long v14, v18, v20

    if-lez v14, :cond_165

    .line 900
    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->length()J

    move-result-wide v18

    const-wide/32 v20, 0x40000

    cmp-long v14, v18, v20

    if-gtz v14, :cond_165

    .line 901
    const/high16 v14, 0x40000

    move-object/from16 v0, v17

    invoke-static {v0, v14}, Lcom/gen5w/launcher/svc/HomeSwitcher;->readBytesLimited(Ljava/io/File;I)[B

    move-result-object v14

    .line 902
    if-eqz v14, :cond_165

    array-length v0, v14

    move/from16 v17, v0

    if-lez v17, :cond_165

    .line 903
    const/4 v2, 0x2

    invoke-static {v14, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v2

    .line 907
    :cond_165
    new-instance v14, Lorg/json/JSONObject;

    invoke-direct {v14}, Lorg/json/JSONObject;-><init>()V

    .line 908
    const-string v17, "mod"

    move-object/from16 v0, v17

    invoke-virtual {v14, v0, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 909
    const-string v17, "package"

    move-object/from16 v0, v17

    invoke-virtual {v14, v0, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 910
    const-string v15, "class"

    invoke-virtual {v14, v15, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 911
    const-string v3, "title"

    move-object/from16 v0, v16

    invoke-virtual {v14, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 912
    const-string v3, "iconBase64"

    invoke-virtual {v14, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 913
    invoke-virtual {v8, v14}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_18c
    .catch Ljava/lang/Throwable; {:try_start_6b .. :try_end_18c} :catch_18e

    goto/16 :goto_b7

    .line 915
    :catch_18e
    move-exception v2

    goto/16 :goto_38

    .line 919
    :cond_191
    const-string v2, "ok"

    const/4 v3, 0x1

    invoke-virtual {v7, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 920
    const-string v2, "entries"

    invoke-virtual {v7, v2, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 921
    return-object v7

    :cond_19d
    move-object v3, v2

    goto/16 :goto_101
.end method

.method private handleRootAmCommand(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 950
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 951
    const-string v0, "\\|"

    const/4 v4, -0x1

    invoke-virtual {p1, v0, v4}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v4

    .line 952
    array-length v0, v4

    const/16 v5, 0x8

    if-eq v0, v5, :cond_21

    .line 953
    const-string v0, "ok"

    invoke-virtual {v3, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 954
    const-string v0, "message"

    const-string v1, "bad ROOT_AM syntax"

    invoke-virtual {v3, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-object v0, v3

    .line 1019
    :goto_20
    return-object v0

    .line 957
    :cond_21
    aget-object v5, v4, v1

    .line 958
    const/4 v0, 0x2

    aget-object v6, v4, v0

    .line 959
    const/4 v0, 0x3

    aget-object v0, v4, v0

    .line 960
    const/4 v7, 0x4

    aget-object v7, v4, v7

    .line 961
    const/4 v8, 0x5

    aget-object v8, v4, v8

    .line 962
    const/4 v9, 0x6

    aget-object v9, v4, v9

    .line 963
    const/4 v10, 0x7

    aget-object v4, v4, v10

    .line 965
    invoke-static {v6}, Lcom/gen5w/launcher/svc/HomeSwitcher;->isSafeIdentifier(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_53

    invoke-static {v0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->isSafeIdentifier(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_53

    invoke-static {v7}, Lcom/gen5w/launcher/svc/HomeSwitcher;->isSafeIdentifier(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_53

    .line 966
    invoke-static {v8}, Lcom/gen5w/launcher/svc/HomeSwitcher;->isSafeIdentifier(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_53

    invoke-static {v4}, Lcom/gen5w/launcher/svc/HomeSwitcher;->isSafeValue(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_61

    .line 967
    :cond_53
    const-string v0, "ok"

    invoke-virtual {v3, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 968
    const-string v0, "message"

    const-string v1, "invalid token in ROOT_AM"

    invoke-virtual {v3, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-object v0, v3

    .line 969
    goto :goto_20

    .line 972
    :cond_61
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 973
    const-string v11, "/system/bin/am"

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 974
    const-string v11, "start"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_14a

    .line 975
    const-string v11, "start"

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 986
    :goto_78
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_86

    .line 987
    const-string v11, "-a"

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 988
    invoke-interface {v10, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 990
    :cond_86
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_188

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_188

    .line 991
    const-string v5, "."

    invoke-virtual {v0, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_ab

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 992
    :cond_ab
    const-string v5, "-n"

    invoke-interface {v10, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 993
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v10, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 999
    :cond_ca
    :goto_ca
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_f1

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_f1

    .line 1000
    const-string v0, "int"

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a0

    .line 1001
    const-string v0, "--ei"

    invoke-interface {v10, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1002
    invoke-interface {v10, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1003
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v10, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1015
    :cond_f1
    :goto_f1
    iget-object v4, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    invoke-interface {v10, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->runRootCommand([Ljava/lang/String;)Lcom/gen5w/launcher/svc/PreferredHomeHelper$CommandResult;

    move-result-object v4

    .line 1016
    iget v0, v4, Lcom/gen5w/launcher/svc/PreferredHomeHelper$CommandResult;->exitCode:I

    if-nez v0, :cond_1d7

    iget-object v0, v4, Lcom/gen5w/launcher/svc/PreferredHomeHelper$CommandResult;->output:Ljava/lang/String;

    const-string v5, "Error:"

    invoke-virtual {v0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1d7

    iget-object v0, v4, Lcom/gen5w/launcher/svc/PreferredHomeHelper$CommandResult;->output:Ljava/lang/String;

    const-string v5, "Exception"

    invoke-virtual {v0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1d7

    move v0, v1

    .line 1017
    :goto_11c
    const-string v1, "ok"

    invoke-virtual {v3, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1018
    const-string v0, "message"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "rc="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, v4, Lcom/gen5w/launcher/svc/PreferredHomeHelper$CommandResult;->exitCode:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v4, Lcom/gen5w/launcher/svc/PreferredHomeHelper$CommandResult;->output:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-object v0, v3

    .line 1019
    goto/16 :goto_20

    .line 976
    :cond_14a
    const-string v11, "bcast"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_159

    .line 977
    const-string v11, "broadcast"

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_78

    .line 978
    :cond_159
    const-string v11, "service"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_168

    .line 979
    const-string v11, "startservice"

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_78

    .line 981
    :cond_168
    const-string v0, "ok"

    invoke-virtual {v3, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 982
    const-string v0, "message"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "unsupported ROOT_AM mode: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-object v0, v3

    .line 983
    goto/16 :goto_20

    .line 994
    :cond_188
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_ca

    const-string v0, "bcast"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ca

    .line 995
    const-string v0, "-p"

    invoke-interface {v10, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 996
    invoke-interface {v10, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_ca

    .line 1004
    :cond_1a0
    const-string v0, "bool"

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c2

    .line 1005
    const-string v0, "--ez"

    invoke-interface {v10, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1006
    invoke-interface {v10, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1007
    const-string v0, "true"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1bf

    const-string v0, "true"

    :goto_1ba
    invoke-interface {v10, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_f1

    :cond_1bf
    const-string v0, "false"

    goto :goto_1ba

    .line 1008
    :cond_1c2
    const-string v0, "str"

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f1

    .line 1009
    const-string v0, "-e"

    invoke-interface {v10, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1010
    invoke-interface {v10, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1011
    invoke-interface {v10, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_f1

    :cond_1d7
    move v0, v2

    .line 1016
    goto/16 :goto_11c
.end method

.method private handleSetVehicleKeysCommand(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 756
    new-instance v4, Ljava/util/LinkedHashSet;

    invoke-direct {v4}, Ljava/util/LinkedHashSet;-><init>()V

    .line 758
    if-eqz p1, :cond_41

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_41

    .line 759
    const-string v0, ","

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 760
    array-length v6, v5

    move v3, v1

    move v0, v1

    :goto_1c
    if-ge v3, v6, :cond_42

    aget-object v7, v5, v3

    .line 761
    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 762
    invoke-static {v7}, Lcom/gen5w/launcher/ipc/VehicleQueryClient;->isValidKey(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_2d

    .line 760
    :cond_2a
    :goto_2a
    add-int/lit8 v3, v3, 0x1

    goto :goto_1c

    .line 765
    :cond_2d
    add-int/lit8 v0, v0, 0x1

    .line 766
    invoke-static {v7}, Lcom/gen5w/launcher/ipc/VehicleQueryClient;->isHmgApiDeclaredKey(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_2a

    invoke-interface {v4}, Ljava/util/Set;->size()I

    move-result v8

    const/16 v9, 0x40

    if-ge v8, v9, :cond_2a

    .line 767
    invoke-interface {v4, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_2a

    :cond_41
    move v0, v1

    .line 772
    :cond_42
    iget-object v3, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->vehiclePollLock:Ljava/lang/Object;

    monitor-enter v3

    .line 773
    :try_start_45
    iget-object v5, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->extraVehicleKeys:Ljava/util/Set;

    invoke-interface {v5, v4}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4e

    move v1, v2

    .line 774
    :cond_4e
    if-eqz v1, :cond_6c

    .line 775
    iget-object v5, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->extraVehicleKeys:Ljava/util/Set;

    invoke-interface {v5}, Ljava/util/Set;->clear()V

    .line 776
    iget-object v5, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->extraVehicleKeys:Ljava/util/Set;

    invoke-interface {v5, v4}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 777
    iget-object v5, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->vehicleClient:Lcom/gen5w/launcher/ipc/VehicleQueryClient;

    invoke-virtual {v5}, Lcom/gen5w/launcher/ipc/VehicleQueryClient;->clearQuarantine()V

    .line 778
    iget-wide v6, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastVehicleDemandMs:J

    const-wide/16 v8, 0x0

    cmp-long v5, v6, v8

    if-lez v5, :cond_6c

    .line 779
    iget-object v5, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->vehiclePollLock:Ljava/lang/Object;

    invoke-virtual {v5}, Ljava/lang/Object;->notifyAll()V

    .line 782
    :cond_6c
    monitor-exit v3
    :try_end_6d
    .catchall {:try_start_45 .. :try_end_6d} :catchall_8b

    .line 783
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 784
    const-string v5, "ok"

    invoke-virtual {v3, v5, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 785
    const-string v2, "changed"

    invoke-virtual {v3, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 786
    const-string v1, "count"

    invoke-virtual {v3, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 787
    const-string v0, "hmgCount"

    invoke-interface {v4}, Ljava/util/Set;->size()I

    move-result v1

    invoke-virtual {v3, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 788
    return-object v3

    .line 782
    :catchall_8b
    move-exception v0

    :try_start_8c
    monitor-exit v3
    :try_end_8d
    .catchall {:try_start_8c .. :try_end_8d} :catchall_8b

    throw v0
.end method

.method private isAutoActivateAllowedByModSetting()Z
    .registers 5

    .prologue
    const/4 v0, 0x1

    .line 1252
    :try_start_1
    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->modDir:Ljava/io/File;

    if-nez v1, :cond_6

    .line 1260
    :cond_5
    :goto_5
    return v0

    .line 1253
    :cond_6
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->modDir:Ljava/io/File;

    const-string v3, "settings.json"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1254
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 1255
    const/16 v2, 0x2000

    invoke-static {v1, v2}, Lcom/gen5w/launcher/svc/HomeSwitcher;->readTextFileLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v1

    .line 1256
    if-eqz v1, :cond_5

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5

    .line 1257
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1258
    const-string v1, "auto_activate_on_boot"

    const/4 v3, 0x1

    invoke-virtual {v2, v1, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z
    :try_end_2e
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_2e} :catch_30

    move-result v0

    goto :goto_5

    .line 1259
    :catch_30
    move-exception v1

    goto :goto_5
.end method

.method private isBootCompleted()Z
    .registers 5

    .prologue
    .line 1247
    const-string v0, "1"

    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->procWatch:Lcom/gen5w/launcher/svc/ProcessWatchHelper;

    const-string v2, "sys.boot_completed"

    const-string v3, "0"

    invoke-virtual {v1, v2, v3}, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->getProp(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private isCustomHomePreferred()Z
    .registers 3

    .prologue
    .line 1239
    sget-object v0, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->CUSTOM_HOME:Landroid/content/ComponentName;

    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    invoke-virtual {v1}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->resolveCurrentHome()Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private isModDisabled()Z
    .registers 4

    .prologue
    .line 1243
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->modDir:Ljava/io/File;

    if-eqz v0, :cond_15

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->modDir:Ljava/io/File;

    const-string v2, ".disabled"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_15

    const/4 v0, 0x1

    :goto_14
    return v0

    :cond_15
    const/4 v0, 0x0

    goto :goto_14
.end method

.method private static isSafeIdentifier(Ljava/lang/String;)Z
    .registers 6

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 1023
    if-eqz p0, :cond_c

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v3, 0xa0

    if-le v0, v3, :cond_d

    .line 1030
    :cond_c
    :goto_c
    return v1

    :cond_d
    move v0, v1

    .line 1024
    :goto_e
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v0, v3, :cond_44

    .line 1025
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 1026
    const/16 v4, 0x61

    if-lt v3, v4, :cond_20

    const/16 v4, 0x7a

    if-le v3, v4, :cond_3c

    :cond_20
    const/16 v4, 0x41

    if-lt v3, v4, :cond_28

    const/16 v4, 0x5a

    if-le v3, v4, :cond_3c

    :cond_28
    const/16 v4, 0x30

    if-lt v3, v4, :cond_30

    const/16 v4, 0x39

    if-le v3, v4, :cond_3c

    :cond_30
    const/16 v4, 0x2e

    if-eq v3, v4, :cond_3c

    const/16 v4, 0x5f

    if-eq v3, v4, :cond_3c

    const/16 v4, 0x24

    if-ne v3, v4, :cond_42

    :cond_3c
    move v3, v2

    .line 1028
    :goto_3d
    if-eqz v3, :cond_c

    .line 1024
    add-int/lit8 v0, v0, 0x1

    goto :goto_e

    :cond_42
    move v3, v1

    .line 1026
    goto :goto_3d

    :cond_44
    move v1, v2

    .line 1030
    goto :goto_c
.end method

.method private static isSafeValue(Ljava/lang/String;)Z
    .registers 6

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 1034
    if-eqz p0, :cond_c

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v3, 0x40

    if-le v0, v3, :cond_d

    .line 1041
    :cond_c
    :goto_c
    return v1

    :cond_d
    move v0, v1

    .line 1035
    :goto_e
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v0, v3, :cond_44

    .line 1036
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 1037
    const/16 v4, 0x61

    if-lt v3, v4, :cond_20

    const/16 v4, 0x7a

    if-le v3, v4, :cond_3c

    :cond_20
    const/16 v4, 0x41

    if-lt v3, v4, :cond_28

    const/16 v4, 0x5a

    if-le v3, v4, :cond_3c

    :cond_28
    const/16 v4, 0x30

    if-lt v3, v4, :cond_30

    const/16 v4, 0x39

    if-le v3, v4, :cond_3c

    :cond_30
    const/16 v4, 0x2e

    if-eq v3, v4, :cond_3c

    const/16 v4, 0x5f

    if-eq v3, v4, :cond_3c

    const/16 v4, 0x2d

    if-ne v3, v4, :cond_42

    :cond_3c
    move v3, v2

    .line 1039
    :goto_3d
    if-eqz v3, :cond_c

    .line 1035
    add-int/lit8 v0, v0, 0x1

    goto :goto_e

    :cond_42
    move v3, v1

    .line 1037
    goto :goto_3d

    :cond_44
    move v1, v2

    .line 1041
    goto :goto_c
.end method

.method private keepsClosing(J)Z
    .registers 12

    .prologue
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    const-string v1, "com.gen5w.launcher"

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->getPackageVersionCode(Ljava/lang/String;)I

    move-result v0

    if-gtz v0, :km_there

    const/4 v0, 0x0

    return v0

    :km_there
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 457
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->dropped:[J

    aget-wide v4, v0, v1

    sub-long v4, p1, v4

    const-wide/32 v6, 0x2bf20

    cmp-long v0, v4, v6

    if-gez v0, :cond_1d

    move v0, v1

    .line 458
    :goto_10
    iget-object v3, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->dropped:[J

    iget-object v4, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->dropped:[J

    aget-wide v4, v4, v2

    aput-wide v4, v3, v1

    .line 459
    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->dropped:[J

    aput-wide p1, v1, v2

    .line 460
    return v0

    :cond_1d
    move v0, v2

    .line 457
    goto :goto_10
.end method

.method public static main([Ljava/lang/String;)V
    .registers 5

    .prologue
    const/4 v2, 0x0

    .line 139
    const-string v0, "HOMELAUNCHER_DATA"

    invoke-static {v0}, Ljava/lang/System;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 140
    if-eqz v0, :cond_13

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_19

    .line 141
    :cond_13
    const-string v0, "HMGAPI_DATA"

    invoke-static {v0}, Ljava/lang/System;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 143
    :cond_19
    if-eqz v0, :cond_25

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_7d

    .line 144
    :cond_25
    const-string v0, "/data/gen5w_launcher"

    move-object v1, v0

    .line 146
    :goto_28
    if-eqz p0, :cond_76

    array-length v0, p0

    if-lez v0, :cond_76

    aget-object v0, p0, v2

    if-eqz v0, :cond_76

    aget-object v0, p0, v2

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_76

    .line 147
    aget-object v0, p0, v2

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 149
    :goto_43
    if-eqz v0, :cond_4f

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_55

    .line 150
    :cond_4f
    const-string v0, "HMGAPI_MOD_DIR"

    invoke-static {v0}, Ljava/lang/System;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 152
    :cond_55
    if-eqz v0, :cond_61

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_63

    .line 153
    :cond_61
    const-string v0, "/data/nemesis/apps/km.mq4-launcher"

    .line 155
    :cond_63
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 156
    new-instance v0, Lcom/gen5w/launcher/svc/HomeSwitcher;

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v3, v2}, Lcom/gen5w/launcher/svc/HomeSwitcher;-><init>(Ljava/io/File;Ljava/io/File;)V

    .line 157
    invoke-direct {v0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->run()V

    .line 158
    return-void

    .line 148
    :cond_76
    const-string v0, "HOMELAUNCHER_DIR"

    invoke-static {v0}, Ljava/lang/System;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_43

    :cond_7d
    move-object v1, v0

    goto :goto_28
.end method

.method private maybeActivateAfterGrace(J)V
    .registers 10

    .prologue
    const-wide/16 v4, 0x61a8

    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 464
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iget-boolean v0, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->homeEnabled:Z

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iget-boolean v0, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->userChoseStock:Z

    if-eqz v0, :cond_11

    .line 506
    :cond_10
    :goto_10
    return-void

    .line 467
    :cond_11
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->isAutoActivateAllowedByModSetting()Z

    move-result v0

    if-nez v0, :cond_1f

    .line 468
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "[HomeSwitcher] auto_activate_on_boot=false in HMG-API settings; staying on stock HOME"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_10

    .line 471
    :cond_1f
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iget-object v0, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->trippedReason:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_46

    .line 472
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[HomeSwitcher] auto-activation blocked by trippedReason="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iget-object v2, v2, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->trippedReason:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_10

    .line 475
    :cond_46
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->isCustomHomePreferred()Z

    move-result v0

    if-eqz v0, :cond_61

    .line 476
    iput-boolean v3, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->hotRestartPendingBringFront:Z

    .line 477
    iget-wide v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->healthConfirmDeadlineMs:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_10

    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iget v0, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->strikes:I

    if-lez v0, :cond_10

    .line 478
    add-long v0, p1, v4

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->healthConfirmDeadlineMs:J

    goto :goto_10

    .line 482
    :cond_61
    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->startedAsColdBoot:Z

    if-eqz v0, :cond_c6

    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->coldBootStrikeRecorded:Z

    if-nez v0, :cond_c6

    .line 483
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iget v0, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->strikes:I

    const/4 v1, 0x2

    if-lt v0, v1, :cond_78

    .line 484
    const-string v0, "boot_strikes"

    const-string v1, "Gen5W Home failsafe: reverted to stock after repeated resets"

    invoke-direct {p0, v0, v2, v1}, Lcom/gen5w/launcher/svc/HomeSwitcher;->revertLocked(Ljava/lang/String;ZLjava/lang/String;)V

    goto :goto_10

    .line 487
    :cond_78
    iput-boolean v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->coldBootStrikeRecorded:Z

    .line 488
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iget v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->strikes:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->strikes:I

    .line 489
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "boot_activating_strike_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iget v2, v2, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->strikes:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->lastEvent:Ljava/lang/String;

    .line 490
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->store:Lcom/gen5w/launcher/svc/SwitcherStateStore;

    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/svc/SwitcherStateStore;->save(Lcom/gen5w/launcher/svc/SwitcherStateStore$State;)V

    .line 496
    :cond_a4
    :goto_a4
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    sget-object v1, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->CUSTOM_HOME:Landroid/content/ComponentName;

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->setPreferredHome(Landroid/content/ComponentName;)Z

    move-result v0

    if-eqz v0, :cond_d8

    .line 497
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->procWatch:Lcom/gen5w/launcher/svc/ProcessWatchHelper;

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->resetWatch()V

    .line 498
    iput-boolean v3, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->chooserArmed:Z

    .line 499
    iput-boolean v3, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->hotRestartPendingBringFront:Z

    .line 500
    iput-wide p1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastPreferredReassertMs:J

    .line 501
    add-long v0, p1, v4

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->healthConfirmDeadlineMs:J

    .line 502
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    sget-object v1, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->CUSTOM_HOME:Landroid/content/ComponentName;

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->bringHomeToFront(Landroid/content/ComponentName;)Z

    goto/16 :goto_10

    .line 491
    :cond_c6
    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->startedAsColdBoot:Z

    if-nez v0, :cond_a4

    .line 492
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const-string v1, "hot_restart_activating"

    iput-object v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->lastEvent:Ljava/lang/String;

    .line 493
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->store:Lcom/gen5w/launcher/svc/SwitcherStateStore;

    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/svc/SwitcherStateStore;->save(Lcom/gen5w/launcher/svc/SwitcherStateStore$State;)V

    goto :goto_a4

    .line 504
    :cond_d8
    const-string v0, "replacePreferredActivity failed on boot activation"

    iput-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastError:Ljava/lang/String;

    goto/16 :goto_10
.end method

.method private needsApkSync(Ljava/io/File;)Z
    .registers 10

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 1053
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    const-string v3, "com.gen5w.launcher"

    invoke-virtual {v0, v3}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->getPackageInfo(Ljava/lang/String;)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 1054
    if-eqz v0, :cond_12

    iget v3, v0, Landroid/content/pm/PackageInfo;->versionCode:I

    const/16 v4, 0x27

    if-ge v3, v4, :cond_14

    :cond_12
    move v2, v1

    .line 1062
    :cond_13
    :goto_13
    return v2

    .line 1057
    :cond_14
    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v4

    .line 1058
    iget-wide v6, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastApkSyncAttemptMtime:J

    cmp-long v3, v4, v6

    if-eqz v3, :cond_22

    iput-wide v4, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastApkSyncAttemptMtime:J

    iput v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->apkTries:I

    .line 1059
    :cond_22
    iget v3, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->apkTries:I

    const/16 v4, 0x8

    if-ge v3, v4, :cond_13

    .line 1060
    iget-object v3, v0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-nez v3, :cond_3e

    const/4 v0, 0x0

    .line 1061
    :goto_2d
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/svc/HomeSwitcher;->digest(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    .line 1062
    if-eqz v0, :cond_4c

    if-eqz v3, :cond_4c

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4c

    move v0, v1

    :goto_3c
    move v2, v0

    goto :goto_13

    .line 1060
    :cond_3e
    new-instance v3, Ljava/io/File;

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-direct {v3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v3}, Lcom/gen5w/launcher/svc/HomeSwitcher;->digest(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    goto :goto_2d

    :cond_4c
    move v0, v2

    .line 1062
    goto :goto_3c
.end method

.method private packageVersion()Ljava/lang/String;
    .registers 7

    .prologue
    .line 1090
    const/4 v0, 0x0

    .line 1092
    :try_start_1
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    new-instance v3, Ljava/io/File;

    iget-object v4, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->modDir:Ljava/io/File;

    const-string v5, "NEMESIS.data"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_14
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_14} :catch_3a
    .catchall {:try_start_1 .. :try_end_14} :catchall_43

    .line 1093
    :cond_14
    :try_start_14
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_32

    const-string v2, "package-version="

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_14

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;
    :try_end_2b
    .catch Ljava/lang/Throwable; {:try_start_14 .. :try_end_2b} :catch_56
    .catchall {:try_start_14 .. :try_end_2b} :catchall_52

    move-result-object v0

    .line 1096
    if-eqz v1, :cond_31

    :try_start_2e
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_31
    .catch Ljava/lang/Throwable; {:try_start_2e .. :try_end_31} :catch_4c

    .line 1098
    :cond_31
    :goto_31
    return-object v0

    .line 1096
    :cond_32
    if-eqz v1, :cond_37

    :try_start_34
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_37
    .catch Ljava/lang/Throwable; {:try_start_34 .. :try_end_37} :catch_4e

    .line 1098
    :cond_37
    :goto_37
    const-string v0, ""

    goto :goto_31

    .line 1094
    :catch_3a
    move-exception v1

    .line 1096
    :goto_3b
    if-eqz v0, :cond_37

    :try_start_3d
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_40
    .catch Ljava/lang/Throwable; {:try_start_3d .. :try_end_40} :catch_41

    goto :goto_37

    :catch_41
    move-exception v0

    goto :goto_37

    :catchall_43
    move-exception v1

    move-object v2, v1

    move-object v3, v0

    :goto_46
    if-eqz v3, :cond_4b

    :try_start_48
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_4b
    .catch Ljava/lang/Throwable; {:try_start_48 .. :try_end_4b} :catch_50

    .line 1097
    :cond_4b
    :goto_4b
    throw v2

    .line 1096
    :catch_4c
    move-exception v1

    goto :goto_31

    :catch_4e
    move-exception v0

    goto :goto_37

    :catch_50
    move-exception v0

    goto :goto_4b

    :catchall_52
    move-exception v0

    move-object v2, v0

    move-object v3, v1

    goto :goto_46

    .line 1094
    :catch_56
    move-exception v0

    move-object v0, v1

    goto :goto_3b
.end method

.method private publishMergedVehicleLocked()V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v3, 0x0

    .line 813
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->mergedVehicleValues:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 814
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->hmgCachedValues:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_10
    :goto_10
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 815
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 816
    if-eqz v1, :cond_10

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_10

    const-string v4, "-"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_10

    .line 817
    iget-object v4, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->mergedVehicleValues:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {v4, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_10

    .line 820
    :cond_3e
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->directExtValues:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_48
    :goto_48
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9e

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 821
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 822
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 823
    if-eqz v0, :cond_48

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_48

    const-string v2, "-"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_48

    .line 826
    const-string v2, "hv.soc"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_80

    const-string v2, "odometer"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_98

    .line 827
    :cond_80
    iget-object v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->mergedVehicleValues:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 828
    if-eqz v2, :cond_98

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_98

    const-string v5, "-"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_48

    .line 832
    :cond_98
    iget-object v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->mergedVehicleValues:Ljava/util/Map;

    invoke-interface {v2, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_48

    .line 834
    :cond_9e
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->directFastValues:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_a8
    :goto_a8
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_d6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 835
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 836
    if-eqz v1, :cond_a8

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_a8

    const-string v4, "-"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_a8

    .line 837
    iget-object v4, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->mergedVehicleValues:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {v4, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_a8

    .line 840
    :cond_d6
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->mergedVehicleValues:Ljava/util/Map;

    invoke-static {v0}, Lcom/gen5w/launcher/ipc/TemperatureNormalizer;->normalizeVehicleMap(Ljava/util/Map;)V

    .line 842
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 843
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->mergedVehicleValues:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_ea
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_104

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 844
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v2, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_ea

    .line 846
    :cond_104
    invoke-virtual {v2}, Lorg/json/JSONObject;->length()I

    move-result v0

    if-lez v0, :cond_136

    const/4 v0, 0x1

    .line 847
    :goto_10b
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 848
    const-string v4, "ok"

    invoke-virtual {v1, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 849
    const-string v4, "code"

    if-eqz v0, :cond_138

    :goto_119
    invoke-virtual {v1, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 850
    const-string v3, "error"

    if-eqz v0, :cond_13a

    const-string v0, ""

    :goto_122
    invoke-virtual {v1, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 851
    const-string v0, "values"

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 852
    const-string v0, "updatedMs"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 853
    iput-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->cachedVehicleJson:Lorg/json/JSONObject;

    .line 854
    return-void

    :cond_136
    move v0, v3

    .line 846
    goto :goto_10b

    .line 849
    :cond_138
    const/4 v3, -0x1

    goto :goto_119

    .line 850
    :cond_13a
    const-string v0, "waiting for vehicle data"

    goto :goto_122
.end method

.method private static readBoundedUtf8Line(Ljava/io/InputStream;I)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 1375
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    const/16 v0, 0x80

    invoke-direct {v1, v0}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 1377
    const/4 v0, 0x0

    .line 1378
    :cond_8
    :goto_8
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_14

    .line 1379
    const/4 v0, 0x1

    .line 1380
    const/16 v3, 0xa

    if-ne v2, v3, :cond_1e

    .line 1391
    :cond_14
    if-nez v0, :cond_4b

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v0

    if-nez v0, :cond_4b

    .line 1392
    const/4 v0, 0x0

    .line 1394
    :goto_1d
    return-object v0

    .line 1383
    :cond_1e
    const/16 v3, 0xd

    if-eq v2, v3, :cond_8

    .line 1386
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v3

    if-lt v3, p1, :cond_47

    .line 1387
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "IPC request line exceeded "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " bytes"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1389
    :cond_47
    invoke-virtual {v1, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_8

    .line 1394
    :cond_4b
    new-instance v0, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    const-string v2, "UTF-8"

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    goto :goto_1d
.end method

.method private static readBytesLimited(Ljava/io/File;I)[B
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v0, 0x0

    .line 930
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 932
    :try_start_6
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 933
    const/16 v3, 0x1000

    new-array v3, v3, [B

    .line 936
    :goto_f
    invoke-virtual {v1, v3}, Ljava/io/FileInputStream;->read([B)I
    :try_end_12
    .catchall {:try_start_6 .. :try_end_12} :catchall_22

    move-result v4

    if-ltz v4, :cond_27

    .line 937
    add-int/2addr v0, v4

    .line 938
    if-le v0, p1, :cond_1d

    .line 939
    const/4 v0, 0x0

    .line 945
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    .line 943
    :goto_1c
    return-object v0

    .line 941
    :cond_1d
    const/4 v5, 0x0

    :try_start_1e
    invoke-virtual {v2, v3, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_21
    .catchall {:try_start_1e .. :try_end_21} :catchall_22

    goto :goto_f

    .line 945
    :catchall_22
    move-exception v0

    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    .line 946
    throw v0

    .line 943
    :cond_27
    :try_start_27
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    :try_end_2a
    .catchall {:try_start_27 .. :try_end_2a} :catchall_22

    move-result-object v0

    .line 945
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    goto :goto_1c
.end method

.method private static readTextFileLimited(Ljava/io/File;I)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 925
    invoke-static {p0, p1}, Lcom/gen5w/launcher/svc/HomeSwitcher;->readBytesLimited(Ljava/io/File;I)[B

    move-result-object v1

    .line 926
    if-nez v1, :cond_8

    const/4 v0, 0x0

    :goto_7
    return-object v0

    :cond_8
    new-instance v0, Ljava/lang/String;

    const-string v2, "UTF-8"

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    goto :goto_7
.end method

.method private registerShutdownHook()V
    .registers 4

    .prologue
    .line 273
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    new-instance v1, Lcom/gen5w/launcher/svc/HomeSwitcher$2;

    const-string v2, "home-switcher-shutdown"

    invoke-direct {v1, p0, v2}, Lcom/gen5w/launcher/svc/HomeSwitcher$2;-><init>(Lcom/gen5w/launcher/svc/HomeSwitcher;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/Runtime;->addShutdownHook(Ljava/lang/Thread;)V

    .line 301
    return-void
.end method

.method private revertLocked(Ljava/lang/String;ZLjava/lang/String;)V
    .registers 8

    .prologue
    const-wide/16 v2, 0x0

    const/4 v1, 0x0

    .line 509
    iput-wide v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->deadmanDeadlineMs:J

    .line 510
    iput-wide v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->healthConfirmDeadlineMs:J

    .line 511
    iput-boolean v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->chooserArmed:Z

    .line 512
    iput-boolean v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->needsInitialChooserReset:Z

    .line 513
    if-eqz p2, :cond_15

    .line 514
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iput-boolean v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->homeEnabled:Z

    .line 515
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iput v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->strikes:I

    .line 517
    :cond_15
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iput-object p1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->trippedReason:Ljava/lang/String;

    .line 518
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "reverted:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->lastEvent:Ljava/lang/String;

    .line 519
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->store:Lcom/gen5w/launcher/svc/SwitcherStateStore;

    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/svc/SwitcherStateStore;->save(Lcom/gen5w/launcher/svc/SwitcherStateStore$State;)V

    .line 520
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    sget-object v1, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->STOCK_HOME:Landroid/content/ComponentName;

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->setPreferredHome(Landroid/content/ComponentName;)Z

    .line 521
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    sget-object v1, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->STOCK_HOME:Landroid/content/ComponentName;

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->bringHomeToFront(Landroid/content/ComponentName;)Z

    .line 522
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    invoke-virtual {v0, p3}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->showToast(Ljava/lang/String;)V

    .line 523
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[HomeSwitcher] reverted to stock HOME: reason="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 524
    return-void
.end method

.method private run()V
    .registers 9

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 204
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    .line 205
    const-wide/32 v4, 0x15f90

    cmp-long v0, v6, v4

    if-gez v0, :cond_fe

    move v0, v1

    .line 206
    :goto_e
    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->startedAsColdBoot:Z

    .line 207
    if-eqz v0, :cond_101

    const-wide/16 v4, 0x2710

    :goto_14
    add-long/2addr v4, v6

    iput-wide v4, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->bootGraceDeadlineMs:J

    .line 208
    if-nez v0, :cond_105

    :goto_19
    iput-boolean v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->hotRestartPendingBringFront:Z

    .line 210
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "started (isColdBoot="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " elapsed="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "ms); homeEnabled="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iget-boolean v2, v2, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->homeEnabled:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " userChoseStock="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iget-boolean v2, v2, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->userChoseStock:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " strikes="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iget v2, v2, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->strikes:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " tripped="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iget-object v2, v2, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->trippedReason:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 213
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[HomeSwitcher] "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 218
    if-eqz v0, :cond_ad

    .line 219
    monitor-enter p0

    .line 220
    :try_start_8b
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->isCustomHomePreferred()Z

    move-result v0

    .line 221
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->isAutoActivateAllowedByModSetting()Z

    move-result v1

    if-nez v1, :cond_108

    .line 222
    if-eqz v0, :cond_ac

    .line 223
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "[HomeSwitcher] auto_activate_on_boot=false in HMG-API settings; restoring STOCK_HOME"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 224
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    sget-object v1, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->STOCK_HOME:Landroid/content/ComponentName;

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->setPreferredHome(Landroid/content/ComponentName;)Z

    .line 225
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    sget-object v1, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->STOCK_HOME:Landroid/content/ComponentName;

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->bringHomeToFront(Landroid/content/ComponentName;)Z

    .line 239
    :cond_ac
    :goto_ac
    monitor-exit p0
    :try_end_ad
    .catchall {:try_start_8b .. :try_end_ad} :catchall_131

    .line 242
    :cond_ad
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->registerShutdownHook()V

    .line 243
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->startIpcServer()V

    .line 244
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->syncModApkIfNeededAsync()V

    .line 245
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->startVehiclePoller()V

    .line 246
    invoke-static {}, Lcom/gen5w/launcher/svc/EqLiveKeeper;->startBackground()V

    const-string v0, "com.gen5w.launcher"

    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmKeep;->back(Ljava/lang/String;)Z

    .line 249
    :goto_bc
    :try_start_bc
    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->running:Z

    if-eqz v0, :cond_172

    .line 250
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 251
    invoke-direct {p0, v2, v3}, Lcom/gen5w/launcher/svc/HomeSwitcher;->tick(J)V

    .line 252
    iget-wide v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastVehiclePollMs:J

    sub-long v0, v2, v0

    const-wide/16 v4, 0x708

    cmp-long v0, v0, v4

    if-ltz v0, :cond_d6

    .line 253
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->directCar:Lcom/gen5w/launcher/svc/DirectCarServiceBridge;

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->pollDriveFuelBackground()V

    .line 255
    :cond_d6
    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->apkSyncInProgress:Z

    if-nez v0, :cond_f3

    iget-wide v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastApkCheckElapsed:J

    sub-long v4, v2, v0

    iget v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->apkTries:I

    if-lez v0, :cond_16d

    iget v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->apkTries:I

    const/16 v1, 0x8

    if-ge v0, v1, :cond_16d

    const-wide/16 v0, 0x3a98

    :goto_ea
    cmp-long v0, v4, v0

    if-lez v0, :cond_f3

    .line 256
    iput-wide v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastApkCheckElapsed:J

    .line 257
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->syncModApkIfNeededAsync()V

    .line 259
    :cond_f3
    const-wide/16 v0, 0x7d0

    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_f8
    .catch Ljava/lang/InterruptedException; {:try_start_bc .. :try_end_f8} :catch_f9
    .catch Ljava/lang/Throwable; {:try_start_bc .. :try_end_f8} :catch_176
    .catchall {:try_start_bc .. :try_end_f8} :catchall_19f

    goto :goto_bc

    .line 261
    :catch_f9
    move-exception v0

    .line 268
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->closeSocketQuietly()V

    .line 270
    :goto_fd
    return-void

    :cond_fe
    move v0, v2

    .line 205
    goto/16 :goto_e

    .line 207
    :cond_101
    const-wide/16 v4, 0x9c4

    goto/16 :goto_14

    :cond_105
    move v1, v2

    .line 208
    goto/16 :goto_19

    .line 227
    :cond_108
    if-nez v0, :cond_120

    :try_start_10a
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iget-boolean v0, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->homeEnabled:Z

    if-eqz v0, :cond_ac

    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iget-boolean v0, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->userChoseStock:Z

    if-nez v0, :cond_ac

    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iget-object v0, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->trippedReason:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_ac

    .line 228
    :cond_120
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iget v0, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->strikes:I

    const/4 v1, 0x2

    if-lt v0, v1, :cond_134

    .line 229
    const-string v0, "boot_strikes"

    const/4 v1, 0x1

    const-string v2, "Gen5W Home failsafe: reverted to stock after repeated resets"

    invoke-direct {p0, v0, v1, v2}, Lcom/gen5w/launcher/svc/HomeSwitcher;->revertLocked(Ljava/lang/String;ZLjava/lang/String;)V

    goto/16 :goto_ac

    .line 239
    :catchall_131
    move-exception v0

    monitor-exit p0
    :try_end_133
    .catchall {:try_start_10a .. :try_end_133} :catchall_131

    throw v0

    .line 231
    :cond_134
    const/4 v0, 0x1

    :try_start_135
    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->coldBootStrikeRecorded:Z

    .line 232
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iget v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->strikes:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->strikes:I

    .line 233
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "cold_boot_strike_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iget v2, v2, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->strikes:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->lastEvent:Ljava/lang/String;

    .line 234
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->store:Lcom/gen5w/launcher/svc/SwitcherStateStore;

    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/svc/SwitcherStateStore;->save(Lcom/gen5w/launcher/svc/SwitcherStateStore$State;)V

    .line 235
    const-wide/16 v0, 0x61a8

    add-long/2addr v0, v6

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->healthConfirmDeadlineMs:J

    .line 236
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->procWatch:Lcom/gen5w/launcher/svc/ProcessWatchHelper;

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->resetWatch()V
    :try_end_16b
    .catchall {:try_start_135 .. :try_end_16b} :catchall_131

    goto/16 :goto_ac

    .line 255
    :cond_16d
    const-wide/32 v0, 0xea60

    goto/16 :goto_ea

    .line 268
    :cond_172
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->closeSocketQuietly()V

    goto :goto_fd

    .line 263
    :catch_176
    move-exception v0

    .line 264
    :try_start_177
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastError:Ljava/lang/String;

    .line 265
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[HomeSwitcher] loop error: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 266
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintStream;)V
    :try_end_19a
    .catchall {:try_start_177 .. :try_end_19a} :catchall_19f

    iget v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->loopErrors:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->loopErrors:I

    const/4 v2, 0x5

    if-ge v1, v2, :km_over

    const-wide/16 v2, 0x7d0

    invoke-static {v2, v3}, Landroid/os/SystemClock;->sleep(J)V

    goto/16 :goto_bc

    :km_over
    .line 268
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->closeSocketQuietly()V

    goto/16 :goto_fd

    :catchall_19f
    move-exception v0

    invoke-direct {p0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->closeSocketQuietly()V

    .line 269
    throw v0
.end method

.method private startIpcServer()V
    .registers 4

    .prologue
    .line 1265
    invoke-static {}, Lcom/gen5w/launcher/svc/KmFast;->start()V

    invoke-static {}, Lcom/gen5w/launcher/svc/KmMark;->start()V

    invoke-static {}, Lcom/gen5w/launcher/svc/KmBta;->start()V

    invoke-static {}, Lcom/gen5w/launcher/svc/KmPanDo;->start()V

    invoke-static {}, Lcom/gen5w/launcher/svc/KmBusy;->start()V

    invoke-static {}, Lcom/gen5w/launcher/svc/GearLive;->start()V

    invoke-static {}, Lcom/gen5w/launcher/svc/KmRoad;->start()V

    invoke-static {}, Lcom/gen5w/launcher/svc/KmCall;->start()V

    .line 1266
    invoke-static {}, Lcom/gen5w/launcher/svc/MapCopy;->start()V

    .line 1267
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/gen5w/launcher/svc/HomeSwitcher$6;

    invoke-direct {v1, p0}, Lcom/gen5w/launcher/svc/HomeSwitcher$6;-><init>(Lcom/gen5w/launcher/svc/HomeSwitcher;)V

    const-string v2, "home-switcher-ipc"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1311
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 1312
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1313
    return-void
.end method

.method private startVehiclePoller()V
    .registers 4

    .prologue
    .line 1170
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/gen5w/launcher/svc/HomeSwitcher$5;

    invoke-direct {v1, p0}, Lcom/gen5w/launcher/svc/HomeSwitcher$5;-><init>(Lcom/gen5w/launcher/svc/HomeSwitcher;)V

    const-string v2, "home-switcher-telemetry"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1234
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 1235
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1236
    return-void
.end method

.method private syncModApkIfNeededAsync()V
    .registers 5

    .prologue
    const/4 v3, 0x1

    .line 1102
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->modDir:Ljava/io/File;

    if-nez v0, :cond_6

    .line 1167
    :cond_5
    :goto_5
    return-void

    .line 1105
    :cond_6
    invoke-static {}, Lcom/gen5w/launcher/svc/KmWait;->restartComes()Z

    move-result v0

    if-nez v0, :cond_5

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->modDir:Ljava/io/File;

    const-string v2, "app/Gen5WLauncher.apk"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1106
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 1109
    invoke-direct {p0, v0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->needsApkSync(Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 1112
    iput-boolean v3, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->apkSyncInProgress:Z

    .line 1113
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/gen5w/launcher/svc/HomeSwitcher$4;

    invoke-direct {v2, p0, v0}, Lcom/gen5w/launcher/svc/HomeSwitcher$4;-><init>(Lcom/gen5w/launcher/svc/HomeSwitcher;Ljava/io/File;)V

    const-string v0, "home-switcher-apksync"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1165
    invoke-virtual {v1, v3}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 1166
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    goto :goto_5
.end method

.method private declared-synchronized tick(J)V
    .registers 12

    .prologue
    const-wide/16 v6, 0x0

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 304
    monitor-enter p0

    :try_start_5
    iget-object v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->usbMon:Lcom/gen5w/launcher/svc/UsbSafetyMonitor;

    invoke-virtual {v2}, Lcom/gen5w/launcher/svc/UsbSafetyMonitor;->scan()Lcom/gen5w/launcher/svc/UsbSafetyMonitor$Signal;

    move-result-object v2

    .line 305
    iput-object v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastUsbSignal:Lcom/gen5w/launcher/svc/UsbSafetyMonitor$Signal;

    .line 306
    sget-object v3, Lcom/gen5w/launcher/svc/UsbSafetyMonitor$Signal;->REVERT:Lcom/gen5w/launcher/svc/UsbSafetyMonitor$Signal;

    if-ne v2, v3, :cond_2a

    .line 307
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->isCustomHomePreferred()Z

    move-result v0

    if-nez v0, :cond_1d

    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iget-boolean v0, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->homeEnabled:Z

    if-eqz v0, :cond_25

    .line 308
    :cond_1d
    const-string v0, "usb_kill_switch"

    const/4 v1, 0x1

    const-string v2, "Gen5W Launcher reverted by USB kill-switch"

    invoke-direct {p0, v0, v1, v2}, Lcom/gen5w/launcher/svc/HomeSwitcher;->revertLocked(Ljava/lang/String;ZLjava/lang/String;)V

    .line 310
    :cond_25
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->bootAutoChecked:Z
    :try_end_28
    .catchall {:try_start_5 .. :try_end_28} :catchall_40

    .line 451
    :cond_28
    :goto_28
    monitor-exit p0

    return-void

    .line 313
    :cond_2a
    :try_start_2a
    sget-object v3, Lcom/gen5w/launcher/svc/UsbSafetyMonitor$Signal;->SAFE_MODE:Lcom/gen5w/launcher/svc/UsbSafetyMonitor$Signal;

    if-ne v2, v3, :cond_43

    .line 314
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->isCustomHomePreferred()Z

    move-result v0

    if-eqz v0, :cond_3c

    .line 315
    const-string v0, "usb_safe_mode"

    const/4 v1, 0x0

    const-string v2, "Gen5W Launcher safe mode: stock HOME active"

    invoke-direct {p0, v0, v1, v2}, Lcom/gen5w/launcher/svc/HomeSwitcher;->revertLocked(Ljava/lang/String;ZLjava/lang/String;)V

    .line 317
    :cond_3c
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->bootAutoChecked:Z
    :try_end_3f
    .catchall {:try_start_2a .. :try_end_3f} :catchall_40

    goto :goto_28

    .line 304
    :catchall_40
    move-exception v0

    monitor-exit p0

    throw v0

    .line 320
    :cond_43
    :try_start_43
    const-string v3, "usb_safe_mode"

    iget-object v4, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iget-object v4, v4, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->trippedReason:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_59

    sget-object v3, Lcom/gen5w/launcher/svc/UsbSafetyMonitor$Signal;->NONE:Lcom/gen5w/launcher/svc/UsbSafetyMonitor$Signal;

    if-ne v2, v3, :cond_59

    .line 321
    iget-object v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const-string v3, ""

    iput-object v3, v2, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->trippedReason:Ljava/lang/String;

    .line 324
    :cond_59
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->isModDisabled()Z

    move-result v2

    if-eqz v2, :cond_6e

    .line 325
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->isCustomHomePreferred()Z

    move-result v0

    if-eqz v0, :cond_28

    .line 326
    const-string v0, "mod_disabled"

    const/4 v1, 0x1

    const-string v2, "Gen5W Launcher mod disabled: stock HOME restored"

    invoke-direct {p0, v0, v1, v2}, Lcom/gen5w/launcher/svc/HomeSwitcher;->revertLocked(Ljava/lang/String;ZLjava/lang/String;)V

    goto :goto_28

    .line 332
    :cond_6e
    iget-wide v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->deadmanDeadlineMs:J

    cmp-long v2, v2, v6

    if-lez v2, :cond_83

    iget-wide v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->deadmanDeadlineMs:J

    cmp-long v2, p1, v2

    if-ltz v2, :cond_83

    .line 333
    const-string v0, "deadman_timeout"

    const/4 v1, 0x1

    const-string v2, "Gen5W Home timed out without confirmation; restored stock Home"

    invoke-direct {p0, v0, v1, v2}, Lcom/gen5w/launcher/svc/HomeSwitcher;->revertLocked(Ljava/lang/String;ZLjava/lang/String;)V

    goto :goto_28

    .line 339
    :cond_83
    iget-boolean v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->apkSyncInProgress:Z

    if-nez v2, :cond_28

    .line 344
    iget-boolean v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->needsInitialChooserReset:Z

    if-eqz v2, :cond_b3

    .line 345
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->needsInitialChooserReset:Z

    .line 346
    iget-object v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    invoke-virtual {v2}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->resolveCurrentHome()Landroid/content/ComponentName;

    move-result-object v2

    .line 347
    sget-object v3, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->CUSTOM_HOME:Landroid/content/ComponentName;

    invoke-virtual {v3, v2}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_177

    .line 348
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->homeEnabled:Z

    .line 349
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->userChoseStock:Z

    .line 350
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const-string v1, "detected_existing_custom_home"

    iput-object v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->lastEvent:Ljava/lang/String;

    .line 351
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->store:Lcom/gen5w/launcher/svc/SwitcherStateStore;

    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/svc/SwitcherStateStore;->save(Lcom/gen5w/launcher/svc/SwitcherStateStore$State;)V

    .line 362
    :cond_b3
    :goto_b3
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->resolveCurrentHome()Landroid/content/ComponentName;

    move-result-object v0

    .line 363
    sget-object v1, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->CUSTOM_HOME:Landroid/content/ComponentName;

    invoke-virtual {v1, v0}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    iget-wide v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->deadmanDeadlineMs:J

    cmp-long v1, v2, v6

    if-nez v1, :cond_1b1

    .line 364
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->chooserArmed:Z

    .line 365
    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iget-boolean v1, v1, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->homeEnabled:Z

    if-eqz v1, :cond_e0

    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iget-boolean v1, v1, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->userChoseStock:Z

    if-nez v1, :cond_e0

    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iget-object v1, v1, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->trippedReason:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_10e

    .line 366
    :cond_e0
    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const/4 v2, 0x1

    iput-boolean v2, v1, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->homeEnabled:Z

    .line 367
    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const/4 v2, 0x0

    iput-boolean v2, v1, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->userChoseStock:Z

    .line 368
    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const/4 v2, 0x0

    iput v2, v1, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->strikes:I

    .line 369
    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const-string v2, ""

    iput-object v2, v1, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->trippedReason:Ljava/lang/String;

    .line 370
    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const-string v2, "user_selected_custom_home"

    iput-object v2, v1, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->lastEvent:Ljava/lang/String;

    .line 371
    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->store:Lcom/gen5w/launcher/svc/SwitcherStateStore;

    iget-object v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    invoke-virtual {v1, v2}, Lcom/gen5w/launcher/svc/SwitcherStateStore;->save(Lcom/gen5w/launcher/svc/SwitcherStateStore$State;)V

    .line 372
    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->procWatch:Lcom/gen5w/launcher/svc/ProcessWatchHelper;

    invoke-virtual {v1}, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->resetWatch()V

    .line 373
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v2, "[HomeSwitcher] User selected Gen5W Home as default launcher; persisted homeEnabled=true"

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 397
    :cond_10e
    :goto_10e
    iget-boolean v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->bootAutoChecked:Z

    if-nez v1, :cond_124

    iget-wide v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->bootGraceDeadlineMs:J

    cmp-long v1, p1, v2

    if-ltz v1, :cond_124

    .line 398
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->bootAutoChecked:Z

    .line 399
    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/svc/HomeSwitcher;->maybeActivateAfterGrace(J)V

    .line 400
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->resolveCurrentHome()Landroid/content/ComponentName;

    move-result-object v0

    .line 406
    :cond_124
    iget-boolean v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->bootAutoChecked:Z

    if-eqz v1, :cond_27f

    iget-wide v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->deadmanDeadlineMs:J

    cmp-long v1, v2, v6

    if-nez v1, :cond_27f

    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iget-boolean v1, v1, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->homeEnabled:Z

    if-eqz v1, :cond_27f

    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iget-boolean v1, v1, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->userChoseStock:Z

    if-nez v1, :cond_27f

    iget-boolean v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->chooserArmed:Z

    if-nez v1, :cond_27f

    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iget-object v1, v1, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->trippedReason:Ljava/lang/String;

    .line 411
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_27f

    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iget v1, v1, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->strikes:I

    const/4 v2, 0x2

    if-ge v1, v2, :cond_27f

    iget-wide v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastPreferredReassertMs:J

    sub-long v2, p1, v2

    const-wide/16 v4, 0x1770

    cmp-long v1, v2, v4

    if-ltz v1, :cond_27f

    sget-object v1, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->CUSTOM_HOME:Landroid/content/ComponentName;

    .line 414
    invoke-virtual {v1, v0}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_27f

    .line 415
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->isAutoActivateAllowedByModSetting()Z

    move-result v1

    if-eqz v1, :cond_27f

    .line 418
    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/svc/HomeSwitcher;->keepsClosing(J)Z

    move-result v1

    if-eqz v1, :cond_251

    .line 419
    const-string v0, "keeps_closing"

    const/4 v1, 0x1

    const-string v2, "MQ4 \ud648\ub7f0\ucc98\uac00 \uc790\uafb8 \uaebc\uc838\uc11c \uc21c\uc815 \ud648\uc73c\ub85c \ub3cc\uc544\uc654\uc5b4\uc694"

    invoke-direct {p0, v0, v1, v2}, Lcom/gen5w/launcher/svc/HomeSwitcher;->revertLocked(Ljava/lang/String;ZLjava/lang/String;)V

    goto/16 :goto_28

    .line 352
    :cond_177
    iget-object v3, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iget-boolean v3, v3, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->homeEnabled:Z

    if-nez v3, :cond_b3

    iget-object v3, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iget-boolean v3, v3, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->userChoseStock:Z

    if-nez v3, :cond_b3

    iget-object v3, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iget-object v3, v3, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->trippedReason:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_b3

    .line 353
    iget-object v3, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    invoke-virtual {v3, v2}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->isResolverComponent(Landroid/content/ComponentName;)Z

    move-result v2

    if-nez v2, :cond_19d

    iget-object v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    invoke-virtual {v2}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->clearHomePreferredActivities()Z

    move-result v2

    if-eqz v2, :cond_19e

    :cond_19d
    move v0, v1

    :cond_19e
    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->chooserReady:Z

    .line 354
    const/4 v0, 0x0

    iput v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->chooserRetries:I

    .line 355
    iput-wide p1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastChooserRetryMs:J

    .line 356
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->chooserArmed:Z

    .line 357
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "[HomeSwitcher] Native Android Home Chooser armed; next physical HOME press will prompt user"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto/16 :goto_b3

    .line 375
    :cond_1b1
    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iget-boolean v1, v1, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->homeEnabled:Z

    if-nez v1, :cond_1c7

    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    invoke-virtual {v1, v0}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->isResolverComponent(Landroid/content/ComponentName;)Z

    move-result v1

    if-eqz v1, :cond_1c7

    .line 376
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->chooserArmed:Z

    .line 377
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->chooserReady:Z

    goto/16 :goto_10e

    .line 378
    :cond_1c7
    iget-boolean v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->chooserArmed:Z

    if-eqz v1, :cond_21e

    iget-boolean v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->chooserReady:Z

    if-nez v1, :cond_21e

    sget-object v1, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->STOCK_HOME:Landroid/content/ComponentName;

    invoke-virtual {v1, v0}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_21e

    .line 381
    iget v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->chooserRetries:I

    const/4 v2, 0x6

    if-ge v1, v2, :cond_10e

    iget-wide v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastChooserRetryMs:J

    sub-long v2, p1, v2

    const-wide/16 v4, 0x2710

    cmp-long v1, v2, v4

    if-ltz v1, :cond_10e

    .line 382
    iget v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->chooserRetries:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->chooserRetries:I

    .line 383
    iput-wide p1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastChooserRetryMs:J

    .line 384
    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    invoke-virtual {v1}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->clearHomePreferredActivities()Z

    move-result v1

    iput-boolean v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->chooserReady:Z

    .line 385
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[HomeSwitcher] chooser re-arm attempt "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->chooserRetries:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " ready="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->chooserReady:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto/16 :goto_10e

    .line 387
    :cond_21e
    iget-boolean v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->chooserArmed:Z

    if-eqz v1, :cond_10e

    iget-boolean v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->chooserReady:Z

    if-eqz v1, :cond_10e

    sget-object v1, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->STOCK_HOME:Landroid/content/ComponentName;

    invoke-virtual {v1, v0}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10e

    .line 388
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->chooserArmed:Z

    .line 389
    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const/4 v2, 0x1

    iput-boolean v2, v1, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->userChoseStock:Z

    .line 390
    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const/4 v2, 0x0

    iput-boolean v2, v1, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->homeEnabled:Z

    .line 391
    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const-string v2, "user_selected_stock_home"

    iput-object v2, v1, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->lastEvent:Ljava/lang/String;

    .line 392
    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->store:Lcom/gen5w/launcher/svc/SwitcherStateStore;

    iget-object v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    invoke-virtual {v1, v2}, Lcom/gen5w/launcher/svc/SwitcherStateStore;->save(Lcom/gen5w/launcher/svc/SwitcherStateStore$State;)V

    .line 393
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v2, "[HomeSwitcher] User selected Stock Launcher in Android chooser; respecting choice"

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto/16 :goto_10e

    .line 422
    :cond_251
    iput-wide p1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->lastPreferredReassertMs:J

    .line 423
    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    sget-object v2, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->CUSTOM_HOME:Landroid/content/ComponentName;

    invoke-virtual {v1, v2}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->setPreferredHome(Landroid/content/ComponentName;)Z

    move-result v1

    if-eqz v1, :cond_27f

    .line 424
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->procWatch:Lcom/gen5w/launcher/svc/ProcessWatchHelper;

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->resetWatch()V

    .line 425
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const-string v1, "reasserted_custom_home"

    iput-object v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->lastEvent:Ljava/lang/String;

    .line 426
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->store:Lcom/gen5w/launcher/svc/SwitcherStateStore;

    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/svc/SwitcherStateStore;->save(Lcom/gen5w/launcher/svc/SwitcherStateStore$State;)V

    .line 427
    sget-object v0, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->CUSTOM_HOME:Landroid/content/ComponentName;

    .line 428
    iget-boolean v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->hotRestartPendingBringFront:Z

    if-eqz v1, :cond_27f

    .line 429
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->hotRestartPendingBringFront:Z

    .line 430
    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    sget-object v2, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->CUSTOM_HOME:Landroid/content/ComponentName;

    invoke-virtual {v1, v2}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->bringHomeToFront(Landroid/content/ComponentName;)Z

    .line 436
    :cond_27f
    iget-wide v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->healthConfirmDeadlineMs:J

    cmp-long v1, v2, v6

    if-lez v1, :cond_2b6

    iget-wide v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->healthConfirmDeadlineMs:J

    cmp-long v1, p1, v2

    if-ltz v1, :cond_2b6

    .line 437
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->healthConfirmDeadlineMs:J

    .line 438
    sget-object v1, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->CUSTOM_HOME:Landroid/content/ComponentName;

    invoke-virtual {v1, v0}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2b6

    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    iget v1, v1, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->strikes:I

    if-lez v1, :cond_2b6

    .line 439
    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const/4 v2, 0x0

    iput v2, v1, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->strikes:I

    .line 440
    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    const-string v2, "boot_health_verified"

    iput-object v2, v1, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->lastEvent:Ljava/lang/String;

    .line 441
    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->store:Lcom/gen5w/launcher/svc/SwitcherStateStore;

    iget-object v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    invoke-virtual {v1, v2}, Lcom/gen5w/launcher/svc/SwitcherStateStore;->save(Lcom/gen5w/launcher/svc/SwitcherStateStore$State;)V

    .line 442
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v2, "[HomeSwitcher] custom HOME healthy after grace verification; strikes reset to 0"

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 447
    :cond_2b6
    sget-object v1, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->CUSTOM_HOME:Landroid/content/ComponentName;

    invoke-virtual {v1, v0}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 448
    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher;->procWatch:Lcom/gen5w/launcher/svc/ProcessWatchHelper;

    invoke-virtual {v1, p1, p2, v0}, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->sampleAndCheckCrashLoop(JZ)Z

    move-result v0

    if-eqz v0, :cond_28

    .line 449
    const-string v0, "watchdog_crashes"

    const/4 v1, 0x1

    const-string v2, "Gen5W Home crashed repeatedly; restored stock Home"

    invoke-direct {p0, v0, v1, v2}, Lcom/gen5w/launcher/svc/HomeSwitcher;->revertLocked(Ljava/lang/String;ZLjava/lang/String;)V
    :try_end_2cc
    .catchall {:try_start_43 .. :try_end_2cc} :catchall_40

    goto/16 :goto_28
.end method

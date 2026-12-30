.class final Lcom/gen5w/launcher/svc/DirectCarServiceBridge;
.super Ljava/lang/Object;
.source "DirectCarServiceBridge.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;,
        Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;
    }
.end annotation


# static fields
.field private static final CLS_DATC_STATUS:Ljava/lang/String; = "com.hkmc.datc.DatcStatus"

.field private static final FB_BCM_ON_BATT_COND:I = 0x2d

.field private static final FB_BCM_ON_CDM_CHANGED:I = 0x30

.field private static final FB_BCM_ON_DIGITAL_KEY:I = 0x25

.field private static final FB_BCM_ON_DOOR_ALL:I = 0x2

.field private static final FB_BCM_ON_DOOR_LOCK:I = 0x3

.field private static final FB_BCM_ON_GEAR_INFO:I = 0x13

.field private static final FB_BCM_ON_MODEM_INFO:I = 0x27

.field private static final FB_BCM_ON_PARK_BRAKE:I = 0xe

.field private static final FB_BCM_ON_REMOTE_HEAT:I = 0x14

.field private static final FB_BCM_ON_SEAT_HEAT:I = 0x8

.field private static final FB_BCM_ON_SEAT_VENT:I = 0x9

.field private static final FB_BCM_ON_SUNROOF_OPEN:I = 0x2f

.field private static final FB_BCM_ON_WINDOW_OPEN:I = 0x1e

.field private static final HEV_MODE_NAMES:[Ljava/lang/String;

.field private static final HEV_MODE_TEXT_KO:[Ljava/lang/String;

.field private static final HEV_STATUS_POLL_MS:J = 0x3e8L

.field private static final IFACE_AUDIO:Ljava/lang/String; = "com.hkmc.media.IMicomAudioService"

.field private static final IFACE_BCM:Ljava/lang/String; = "com.hkmc.bcm.IBCMService"

.field private static final IFACE_BCM_LISTENER:Ljava/lang/String; = "com.hkmc.bcm.IBCMListener"

.field private static final IFACE_DATC:Ljava/lang/String; = "com.hkmc.datc.IDATCService"

.field private static final IFACE_DATC_LISTENER:Ljava/lang/String; = "com.hkmc.datc.IDATCListener"

.field private static final IFACE_HEV:Ljava/lang/String; = "com.hkmc.hev.IHEVService"

.field private static final IFACE_HSCAN:Ljava/lang/String; = "com.hkmc.telematics.hscan.tm_interface.ITM_HSCANService"

.field private static final IFACE_PGS:Ljava/lang/String; = "com.hkmc.pgs.IPgsService"

.field private static final IFACE_SYSTEM:Ljava/lang/String; = "com.hkmc.micom.ISystemService"

.field private static final IFACE_USM:Ljava/lang/String; = "com.hkmc.usm.IUSMService"

.field private static final IFACE_VR:Ljava/lang/String; = "com.hkmc.vr.IVRService"

.field private static final JAR_HSCAN:Ljava/lang/String; = "/system/framework/com.hkmc.ext.hcan.jar"

.field private static final KEYCODE_HKMC_SEEK_DOWN:I = 0xe2

.field private static final KEYCODE_HKMC_SEEK_UP:I = 0xe1

.field private static final MAX_AUDIO_LEVEL:I = 0x2d

.field private static final MAX_OUT_ARRAY_BYTES:I = 0x10000

.field private static final MISSING_TX:I = -0x2

.field private static final RPM_WANT:Ljava/io/File;

.field private static final SVC_AUDIO:Ljava/lang/String; = "com.hkmc.micom.audiosetup"

.field private static final SVC_BCM:Ljava/lang/String; = "com.hkmc.micom.bcm"

.field private static final SVC_DATC:Ljava/lang/String; = "com.hkmc.micom.datc"

.field private static final SVC_HEV:Ljava/lang/String; = "com.hkmc.micom.hev"

.field private static final SVC_HSCAN:Ljava/lang/String; = "tm_hscan_service"

.field private static final SVC_PGS:Ljava/lang/String; = "com.hkmc.pgs"

.field private static final SVC_SYSTEM:Ljava/lang/String; = "com.hkmc.micom.system"

.field private static final SVC_USM:Ljava/lang/String; = "com.hkmc.micom.usm"

.field private static final SVC_VR:Ljava/lang/String; = "com.hkmc.vr"

.field private static final VENT_LOG:Ljava/io/File;

.field private static final VENT_WAY:Ljava/io/File;

.field private static final VENT_WAYS:[[I

.field private static final VENT_WINDOWS:[Ljava/lang/String;


# instance fields
.field private volatile bcmBattCond:I

.field private volatile bcmCdmState:I

.field private volatile bcmDefogger:I

.field private volatile bcmHoodOpen:I

.field private bcmListenerBinder:Landroid/os/IBinder;

.field private bcmListenerToken:Landroid/os/IBinder;

.field private volatile bcmLockState:I

.field private volatile bcmOpenFl:I

.field private volatile bcmOpenFr:I

.field private volatile bcmOpenRl:I

.field private volatile bcmOpenRr:I

.field private volatile bcmParkBrake:I

.field private volatile bcmSeatHeatAst:I

.field private volatile bcmSeatHeatDrv:I

.field private volatile bcmSeatHeatRl:I

.field private volatile bcmSeatHeatRr:I

.field private volatile bcmSeatVentAst:I

.field private volatile bcmSeatVentDrv:I

.field private volatile bcmSunroofOpen:I

.field private volatile bcmTrunkOpen:I

.field private volatile bcmUnlockFl:I

.field private volatile bcmUnlockFr:I

.field private volatile bcmUnlockRl:I

.field private volatile bcmUnlockRr:I

.field private volatile bcmWdwFl:I

.field private volatile bcmWdwFr:I

.field private volatile bcmWdwRl:I

.field private volatile bcmWdwRr:I

.field private volatile bcmWheelHeat:I

.field private final binderCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Landroid/os/IBinder;",
            ">;"
        }
    .end annotation
.end field

.field private volatile cachedHevEvRdyFlag:Ljava/lang/Integer;

.field private final cachedHevFlags:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private volatile datcAmbientStateC:I

.field private volatile datcAmbientStateF:I

.field private datcListenerBinder:Landroid/os/IBinder;

.field private datcListenerToken:Landroid/os/IBinder;

.field private volatile datcOutsideC10:I

.field private volatile datcOutsideF10:I

.field private volatile datcStatusCreator:Ljava/lang/Object;

.field private volatile datcStatusTempUnit:I

.field private volatile driveFuelTracker:Lcom/gen5w/launcher/svc/DriveFuelTracker;

.field private final driveStart:Lcom/gen5w/launcher/svc/DriveStart;

.field private hscanLoader:Ljava/lang/ClassLoader;

.field private volatile lastAudioStream:I

.field private volatile lastHeaterKw:F

.field private final lastHevStatus:Ljava/util/Map;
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

.field private lastHevStatusPollMs:J

.field private volatile lastKnownCelsius:Ljava/lang/Boolean;

.field private volatile lastKnownFanStep:I

.field private volatile lastKnownHeatState:I

.field private volatile lastRearAutoState:Z

.field private lastVentMs:J

.field private volatile lastVrSignalsEnableMs:J

.field private volatile mAmbientC:Ljava/lang/reflect/Method;

.field private volatile mAmbientF:Ljava/lang/reflect/Method;

.field private volatile mAmbientStateC:Ljava/lang/reflect/Method;

.field private volatile mAmbientStateF:Ljava/lang/reflect/Method;

.field private volatile mDatcStatusTempUnit:Ljava/lang/reflect/Method;

.field private mGetService:Ljava/lang/reflect/Method;

.field private registeredBcmService:Landroid/os/IBinder;

.field private registeredDatcService:Landroid/os/IBinder;

.field private rpmGetter:Ljava/lang/reflect/Method;

.field private rpmRetryAtMs:J

.field private rpmService:Ljava/lang/Object;

.field private rpmSignalType:I

.field private rpmWantCached:Z

.field private rpmWantCheckedMs:J

.field private volatile txBcmBattCond:I

.field private volatile txBcmCdm:I

.field private volatile txBcmDigitalKey:I

.field private volatile txBcmDoorAll:I

.field private volatile txBcmDoorLock:I

.field private volatile txBcmGearInfo:I

.field private volatile txBcmModemInfo:I

.field private volatile txBcmParkBrake:I

.field private volatile txBcmRemoteHeat:I

.field private volatile txBcmSeatHeat:I

.field private volatile txBcmSeatVent:I

.field private volatile txBcmSunroof:I

.field private volatile txBcmWindowAct:I

.field private volatile txBcmWindowDetail:I

.field private volatile txBcmWindowOpen:I

.field private final txCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;",
            ">;"
        }
    .end annotation
.end field

.field private volatile txDatcStatus:I

.field private final venting:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private volatile wdwAct:[I

.field private volatile wdwDetail:[I


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .prologue
    const/4 v7, 0x4

    const/4 v6, 0x3

    const/4 v5, 0x1

    const/4 v4, 0x0

    const/4 v3, 0x2

    .line 1244
    new-array v0, v7, [Ljava/lang/String;

    const-string v1, "set_DrvWDW_Cmd_AVN"

    aput-object v1, v0, v4

    const-string v1, "set_AstWDW_Cmd_AVN"

    aput-object v1, v0, v5

    const-string v1, "set_RLWDW_Cmd_AVN"

    aput-object v1, v0, v3

    const-string v1, "set_RRWDW_Cmd_AVN"

    aput-object v1, v0, v6

    sput-object v0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->VENT_WINDOWS:[Ljava/lang/String;

    .line 1246
    new-array v0, v6, [[I

    new-array v1, v3, [I

    fill-array-data v1, :array_d0

    aput-object v1, v0, v4

    new-array v1, v3, [I

    fill-array-data v1, :array_d8

    aput-object v1, v0, v5

    new-array v1, v3, [I

    fill-array-data v1, :array_e0

    aput-object v1, v0, v3

    sput-object v0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->VENT_WAYS:[[I

    .line 1247
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/local/tmp/km-vent-way2"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->VENT_WAY:Ljava/io/File;

    new-instance v0, Ljava/io/File;

    const-string v1, "/data/local/tmp/km-vent.txt"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->VENT_LOG:Ljava/io/File;

    .line 1807
    const/16 v0, 0xc

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "idle"

    aput-object v1, v0, v4

    const-string v1, "idle"

    aput-object v1, v0, v5

    const-string v1, "ev"

    aput-object v1, v0, v3

    const-string v1, "hybrid"

    aput-object v1, v0, v6

    const-string v1, "engine"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "regen"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "regen"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "engine"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "regen"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "regen"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "regen"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "regen"

    aput-object v2, v0, v1

    sput-object v0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->HEV_MODE_NAMES:[Ljava/lang/String;

    .line 1811
    const/16 v0, 0xc

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "\ub300\uae30 (READY)"

    aput-object v1, v0, v4

    const-string v1, "\ub300\uae30 (READY)"

    aput-object v1, v0, v5

    const-string v1, "EV \uc8fc\ud589 \uc911"

    aput-object v1, v0, v3

    const-string v1, "\ud558\uc774\ube0c\ub9ac\ub4dc \uc8fc\ud589 \uc911"

    aput-object v1, v0, v6

    const-string v1, "\uc5d4\uc9c4 \uc8fc\ud589 \uc911"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "\ucda9\uc804 \uc911 (\ud68c\uc0dd \uc81c\ub3d9)"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "\ucda9\uc804 \uc911 (\ud68c\uc0dd \uc81c\ub3d9)"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "\uc5d4\uc9c4 \uc8fc\ud589 \uc911"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "\ucda9\uc804 \uc911 (\ud68c\uc0dd \uc81c\ub3d9)"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "\ucda9\uc804 \uc911 (\ud68c\uc0dd \uc81c\ub3d9)"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "\ucda9\uc804 \uc911 (\ud68c\uc0dd \uc81c\ub3d9)"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "\ucda9\uc804 \uc911 (\ud68c\uc0dd \uc81c\ub3d9)"

    aput-object v2, v0, v1

    sput-object v0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->HEV_MODE_TEXT_KO:[Ljava/lang/String;

    .line 1910
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/data/com.gen5w.launcher/files/rpm.want"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->RPM_WANT:Ljava/io/File;

    return-void

    .line 1246
    :array_d0
    .array-data 4
        0x0
        0x3
    .end array-data

    :array_d8
    .array-data 4
        0x1
        0x2
    .end array-data

    :array_e0
    .array-data 4
        0x1
        0x3
    .end array-data
.end method

.method constructor <init>()V
    .registers 7

    .prologue
    const/4 v1, 0x3

    const/4 v5, -0x2

    const/high16 v4, -0x80000000

    const/4 v3, 0x0

    const/4 v2, -0x1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 100
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->binderCache:Ljava/util/Map;

    .line 101
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txCache:Ljava/util/Map;

    .line 105
    iput v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->lastKnownFanStep:I

    .line 106
    iput v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->lastAudioStream:I

    .line 107
    iput v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->lastKnownHeatState:I

    .line 108
    const/4 v0, 0x0

    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->lastHeaterKw:F

    .line 109
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->lastKnownCelsius:Ljava/lang/Boolean;

    .line 110
    iput-boolean v3, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->lastRearAutoState:Z

    .line 111
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->cachedHevEvRdyFlag:Ljava/lang/Integer;

    .line 116
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->lastHevStatusPollMs:J

    .line 117
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->lastHevStatus:Ljava/util/Map;

    .line 118
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->cachedHevFlags:Ljava/util/Map;

    .line 119
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->lastVrSignalsEnableMs:J

    .line 128
    iput v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txDatcStatus:I

    .line 135
    iput v4, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->datcOutsideF10:I

    .line 136
    iput v4, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->datcOutsideC10:I

    .line 137
    iput v3, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->datcAmbientStateC:I

    .line 138
    iput v3, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->datcAmbientStateF:I

    .line 139
    iput v3, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->datcStatusTempUnit:I

    .line 141
    iput v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmDoorAll:I

    .line 142
    iput v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmDoorLock:I

    .line 143
    iput v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmSeatHeat:I

    .line 144
    iput v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmSeatVent:I

    .line 145
    iput v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmParkBrake:I

    .line 146
    iput v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmGearInfo:I

    .line 147
    iput v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmRemoteHeat:I

    .line 148
    iput v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmWindowOpen:I

    .line 149
    iput v5, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmWindowDetail:I

    iput v5, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmWindowAct:I

    .line 150
    iput v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmDigitalKey:I

    .line 151
    iput v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmModemInfo:I

    .line 152
    iput v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmBattCond:I

    .line 153
    iput v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmSunroof:I

    .line 154
    iput v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmCdm:I

    .line 155
    iput v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmCdmState:I

    .line 157
    iput v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmUnlockFl:I

    .line 158
    iput v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmUnlockFr:I

    .line 159
    iput v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmUnlockRl:I

    .line 160
    iput v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmUnlockRr:I

    .line 161
    iput v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmOpenFl:I

    .line 162
    iput v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmOpenFr:I

    .line 163
    iput v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmOpenRl:I

    .line 164
    iput v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmOpenRr:I

    .line 165
    iput v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmTrunkOpen:I

    .line 166
    iput v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmHoodOpen:I

    .line 167
    iput v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmLockState:I

    .line 168
    iput v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmWheelHeat:I

    .line 169
    iput v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmDefogger:I

    .line 170
    iput v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmSeatHeatDrv:I

    .line 171
    iput v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmSeatHeatAst:I

    .line 172
    iput v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmSeatHeatRl:I

    .line 173
    iput v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmSeatHeatRr:I

    .line 174
    iput v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmSeatVentDrv:I

    .line 175
    iput v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmSeatVentAst:I

    .line 176
    iput v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmParkBrake:I

    .line 177
    iput v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmBattCond:I

    .line 178
    iput v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmSunroofOpen:I

    .line 179
    iput v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmWdwFl:I

    .line 180
    iput v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmWdwFr:I

    .line 181
    iput v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmWdwRl:I

    .line 182
    iput v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmWdwRr:I

    .line 186
    new-instance v0, Lcom/gen5w/launcher/svc/DriveStart;

    invoke-direct {v0}, Lcom/gen5w/launcher/svc/DriveStart;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->driveStart:Lcom/gen5w/launcher/svc/DriveStart;

    .line 187
    const-wide/16 v0, -0x2710

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->lastVentMs:J

    .line 1248
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->venting:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 1249
    const/4 v0, 0x4

    new-array v0, v0, [I

    fill-array-data v0, :array_c4

    iput-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->wdwDetail:[I

    const/4 v0, 0x4

    new-array v0, v0, [I

    fill-array-data v0, :array_d0

    iput-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->wdwAct:[I

    .line 1915
    iput v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->rpmSignalType:I

    return-void

    .line 1249
    nop

    :array_c4
    .array-data 4
        -0x1
        -0x1
        -0x1
        -0x1
    .end array-data

    :array_d0
    .array-data 4
        -0x1
        -0x1
        -0x1
        -0x1
    .end array-data
.end method

.method static synthetic access$000(Lcom/gen5w/launcher/svc/DirectCarServiceBridge;)V
    .registers 1

    .prologue
    .line 29
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->ventNow()V

    return-void
.end method

.method static synthetic access$100(Ljava/lang/String;)V
    .registers 1

    .prologue
    .line 29
    invoke-static {p0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->ventNote(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1000(Lcom/gen5w/launcher/svc/DirectCarServiceBridge;)Ljava/lang/reflect/Method;
    .registers 2

    .prologue
    .line 29
    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->mAmbientF:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method static synthetic access$1100(Lcom/gen5w/launcher/svc/DirectCarServiceBridge;)Ljava/lang/reflect/Method;
    .registers 2

    .prologue
    .line 29
    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->mAmbientC:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method static synthetic access$1200(Lcom/gen5w/launcher/svc/DirectCarServiceBridge;)Ljava/lang/reflect/Method;
    .registers 2

    .prologue
    .line 29
    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->mAmbientStateC:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method static synthetic access$1300(Lcom/gen5w/launcher/svc/DirectCarServiceBridge;)Ljava/lang/reflect/Method;
    .registers 2

    .prologue
    .line 29
    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->mAmbientStateF:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method static synthetic access$1400(Lcom/gen5w/launcher/svc/DirectCarServiceBridge;)Ljava/lang/reflect/Method;
    .registers 2

    .prologue
    .line 29
    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->mDatcStatusTempUnit:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method static synthetic access$1502(Lcom/gen5w/launcher/svc/DirectCarServiceBridge;I)I
    .registers 2

    .prologue
    .line 29
    iput p1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->datcStatusTempUnit:I

    return p1
.end method

.method static synthetic access$1602(Lcom/gen5w/launcher/svc/DirectCarServiceBridge;I)I
    .registers 2

    .prologue
    .line 29
    iput p1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->datcAmbientStateC:I

    return p1
.end method

.method static synthetic access$1702(Lcom/gen5w/launcher/svc/DirectCarServiceBridge;I)I
    .registers 2

    .prologue
    .line 29
    iput p1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->datcAmbientStateF:I

    return p1
.end method

.method static synthetic access$1802(Lcom/gen5w/launcher/svc/DirectCarServiceBridge;I)I
    .registers 2

    .prologue
    .line 29
    iput p1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->datcOutsideF10:I

    return p1
.end method

.method static synthetic access$1902(Lcom/gen5w/launcher/svc/DirectCarServiceBridge;I)I
    .registers 2

    .prologue
    .line 29
    iput p1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->datcOutsideC10:I

    return p1
.end method

.method static synthetic access$200(Lcom/gen5w/launcher/svc/DirectCarServiceBridge;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .registers 2

    .prologue
    .line 29
    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->venting:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object v0
.end method

.method static synthetic access$300(Lcom/gen5w/launcher/svc/DirectCarServiceBridge;)I
    .registers 2

    .prologue
    .line 29
    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmDigitalKey:I

    return v0
.end method

.method static synthetic access$400(Lcom/gen5w/launcher/svc/DirectCarServiceBridge;)I
    .registers 2

    .prologue
    .line 29
    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmModemInfo:I

    return v0
.end method

.method static synthetic access$500(Lcom/gen5w/launcher/svc/DirectCarServiceBridge;I)Z
    .registers 3

    .prologue
    .line 29
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->isHandledBcmCode(I)Z

    move-result v0

    return v0
.end method

.method static synthetic access$600(Lcom/gen5w/launcher/svc/DirectCarServiceBridge;ILandroid/os/Parcel;)V
    .registers 3

    .prologue
    .line 29
    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->handleBcmCallback(ILandroid/os/Parcel;)V

    return-void
.end method

.method static synthetic access$700(Landroid/os/Parcel;Landroid/os/Parcel;)V
    .registers 2

    .prologue
    .line 29
    invoke-static {p0, p1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->answerSafeReply(Landroid/os/Parcel;Landroid/os/Parcel;)V

    return-void
.end method

.method static synthetic access$800(Lcom/gen5w/launcher/svc/DirectCarServiceBridge;)I
    .registers 2

    .prologue
    .line 29
    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txDatcStatus:I

    return v0
.end method

.method static synthetic access$900(Lcom/gen5w/launcher/svc/DirectCarServiceBridge;)Ljava/lang/Object;
    .registers 2

    .prologue
    .line 29
    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->datcStatusCreator:Ljava/lang/Object;

    return-object v0
.end method

.method private adjustZoneTemp(ZZLjava/util/Map;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZZ",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;"
        }
    .end annotation

    .prologue
    const/high16 v5, 0x42000000    # 32.0f

    const/high16 v4, 0x41880000    # 17.0f

    const/high16 v8, 0x40000000    # 2.0f

    const/4 v3, 0x0

    const/4 v2, 0x1

    .line 1443
    invoke-direct {p0, p3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->isCelsius(Ljava/util/Map;)Z

    move-result v7

    .line 1444
    if-eqz p1, :cond_71

    const-string v0, "climate.driver_temp"

    :goto_10
    invoke-interface {p3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 1445
    if-eqz p1, :cond_74

    const/16 v1, 0x32

    move v6, v1

    :goto_1b
    if-eqz p2, :cond_78

    move v1, v2

    :goto_1e
    invoke-direct {p0, v6, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcSetFront(II)Z

    move-result v6

    .line 1446
    if-eqz v7, :cond_97

    .line 1447
    const-string v1, "LO"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7a

    move v1, v4

    .line 1449
    :goto_2d
    if-eqz p2, :cond_8c

    const/high16 v0, 0x3f000000    # 0.5f

    :goto_31
    add-float/2addr v0, v1

    mul-float/2addr v0, v8

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v8

    invoke-static {v5, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v4, v0}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 1450
    if-nez v6, :cond_49

    invoke-direct {p0, p1, v2, v4}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->applyTempExact(ZZF)Z

    move-result v0

    if-eqz v0, :cond_8f

    .line 1451
    :cond_49
    :goto_49
    new-instance v1, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    if-eqz v2, :cond_94

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p1, :cond_91

    const-string v0, "Driver Temp -> "

    :goto_56
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v4}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->formatHalf(F)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\u00b0C"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_6c
    invoke-direct {v1, v2, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    move-object v0, v1

    .line 1457
    :goto_70
    return-object v0

    .line 1444
    :cond_71
    const-string v0, "climate.passenger_temp"

    goto :goto_10

    .line 1445
    :cond_74
    const/16 v1, 0x31

    move v6, v1

    goto :goto_1b

    :cond_78
    const/4 v1, 0x2

    goto :goto_1e

    .line 1448
    :cond_7a
    const-string v1, "HI"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_84

    move v1, v5

    goto :goto_2d

    :cond_84
    const/high16 v1, 0x41b00000    # 22.0f

    invoke-static {v0, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->parseFloatSafe(Ljava/lang/String;F)F

    move-result v0

    move v1, v0

    goto :goto_2d

    .line 1449
    :cond_8c
    const/high16 v0, -0x41000000    # -0.5f

    goto :goto_31

    :cond_8f
    move v2, v3

    .line 1450
    goto :goto_49

    .line 1451
    :cond_91
    const-string v0, "Pass Temp -> "

    goto :goto_56

    :cond_94
    const-string v0, "DATC unavailable"

    goto :goto_6c

    .line 1453
    :cond_97
    const-string v1, "LO"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_e0

    const/16 v0, 0x3e

    move v1, v0

    .line 1455
    :goto_a2
    const/16 v4, 0x3e

    const/16 v5, 0x5a

    if-eqz p2, :cond_f8

    move v0, v2

    :goto_a9
    add-int/2addr v0, v1

    invoke-static {v5, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v4, v0}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 1456
    if-nez v6, :cond_bb

    int-to-float v0, v4

    invoke-direct {p0, p1, v3, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->applyTempExact(ZZF)Z

    move-result v0

    if-eqz v0, :cond_bc

    :cond_bb
    move v3, v2

    .line 1457
    :cond_bc
    new-instance v1, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    if-eqz v3, :cond_fd

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p1, :cond_fa

    const-string v0, "Driver Temp -> "

    :goto_c9
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\u00b0F"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_db
    invoke-direct {v1, v3, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    move-object v0, v1

    goto :goto_70

    .line 1454
    :cond_e0
    const-string v1, "HI"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_ec

    const/16 v0, 0x5a

    move v1, v0

    goto :goto_a2

    :cond_ec
    const/high16 v1, 0x42900000    # 72.0f

    invoke-static {v0, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->parseFloatSafe(Ljava/lang/String;F)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    move v1, v0

    goto :goto_a2

    .line 1455
    :cond_f8
    const/4 v0, -0x1

    goto :goto_a9

    .line 1457
    :cond_fa
    const-string v0, "Pass Temp -> "

    goto :goto_c9

    :cond_fd
    const-string v0, "DATC unavailable"

    goto :goto_db
.end method

.method static all([II)Z
    .registers 6

    .prologue
    const/4 v0, 0x0

    .line 1345
    array-length v2, p0

    move v1, v0

    :goto_3
    if-ge v1, v2, :cond_d

    aget v3, p0, v1

    if-eq v3, p1, :cond_a

    :goto_9
    return v0

    :cond_a
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_d
    const/4 v0, 0x1

    goto :goto_9
.end method

.method private static answerSafeReply(Landroid/os/Parcel;Landroid/os/Parcel;)V
    .registers 4

    .prologue
    .line 1731
    invoke-virtual {p1}, Landroid/os/Parcel;->writeNoException()V

    .line 1732
    invoke-virtual {p0}, Landroid/os/Parcel;->dataSize()I

    move-result v0

    .line 1733
    const/4 v1, 0x4

    if-ge v0, v1, :cond_b

    .line 1739
    :cond_a
    :goto_a
    return-void

    .line 1734
    :cond_b
    add-int/lit8 v0, v0, -0x4

    invoke-virtual {p0, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 1735
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1736
    if-ltz v0, :cond_a

    const/high16 v1, 0x10000

    if-gt v0, v1, :cond_a

    .line 1737
    new-array v0, v0, [B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    goto :goto_a
.end method

.method static any([II)Z
    .registers 6

    .prologue
    const/4 v0, 0x0

    .line 1346
    array-length v2, p0

    move v1, v0

    :goto_3
    if-ge v1, v2, :cond_a

    aget v3, p0, v1

    if-ne v3, p1, :cond_b

    const/4 v0, 0x1

    :cond_a
    return v0

    :cond_b
    add-int/lit8 v1, v1, 0x1

    goto :goto_3
.end method

.method private applyTempExact(ZZF)Z
    .registers 12

    .prologue
    const/4 v7, 0x6

    const/4 v2, 0x0

    const/4 v6, 0x2

    const/high16 v5, 0x40000000    # 2.0f

    const/4 v1, 0x1

    .line 1426
    if-eqz p2, :cond_4d

    .line 1427
    const/high16 v0, 0x41880000    # 17.0f

    const/high16 v3, 0x42000000    # 32.0f

    mul-float v4, p3, v5

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 1428
    const/16 v0, 0x24

    mul-float v4, v3, v5

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    add-int/lit8 v4, v4, -0x1c

    invoke-static {v0, v4}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v7, v0}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 1429
    if-eqz p1, :cond_39

    const/16 v0, 0x1c

    :goto_32
    invoke-direct {p0, v0, v4}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcSetFront(II)Z

    move-result v0

    if-eqz v0, :cond_3c

    .line 1439
    :cond_38
    :goto_38
    return v1

    .line 1429
    :cond_39
    const/16 v0, 0x1d

    goto :goto_32

    .line 1432
    :cond_3c
    if-eqz p1, :cond_4b

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-direct {p0, v6, v0, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcSetVr(III)Z

    move-result v0

    if-eqz v0, :cond_4b

    move v0, v1

    :goto_49
    move v1, v0

    goto :goto_38

    :cond_4b
    move v0, v2

    goto :goto_49

    .line 1434
    :cond_4d
    const/16 v0, 0x3e

    const/16 v3, 0x5a

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 1435
    const/16 v0, 0x22

    add-int/lit8 v4, v3, -0x38

    invoke-static {v0, v4}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v7, v0}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 1436
    if-eqz p1, :cond_7d

    const/16 v0, 0x1e

    :goto_6d
    invoke-direct {p0, v0, v4}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcSetFront(II)Z

    move-result v0

    if-nez v0, :cond_38

    .line 1439
    if-eqz p1, :cond_7b

    invoke-direct {p0, v6, v3, v6}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcSetVr(III)Z

    move-result v0

    if-nez v0, :cond_38

    :cond_7b
    move v1, v2

    goto :goto_38

    .line 1436
    :cond_7d
    const/16 v0, 0x1f

    goto :goto_6d
.end method

.method private applyZoneTempValue(ZLjava/lang/String;Ljava/util/Map;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/lang/String;",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;"
        }
    .end annotation

    .prologue
    const/high16 v5, 0x42200000    # 40.0f

    const/high16 v4, 0x40000000    # 2.0f

    const/high16 v1, 0x42000000    # 32.0f

    .line 1404
    if-nez p2, :cond_46

    const-string v0, ""

    .line 1405
    :goto_a
    invoke-direct {p0, p3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->isCelsius(Ljava/util/Map;)Z

    move-result v3

    .line 1406
    const-string v2, "LO"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1e

    const-string v2, "LOW"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5a

    .line 1407
    :cond_1e
    if-eqz v3, :cond_51

    const/high16 v0, 0x41880000    # 17.0f

    :goto_22
    invoke-direct {p0, p1, v3, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->applyTempExact(ZZF)Z

    move-result v2

    .line 1408
    new-instance v1, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    if-eqz v2, :cond_57

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p1, :cond_54

    const-string v0, "Driver"

    :goto_33
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " Temp -> LO"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_41
    invoke-direct {v1, v2, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    move-object v0, v1

    .line 1422
    :goto_45
    return-object v0

    .line 1404
    :cond_46
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    goto :goto_a

    .line 1407
    :cond_51
    const/high16 v0, 0x42780000    # 62.0f

    goto :goto_22

    .line 1408
    :cond_54
    const-string v0, "Pass"

    goto :goto_33

    :cond_57
    const-string v0, "DATC unavailable"

    goto :goto_41

    .line 1410
    :cond_5a
    const-string v2, "HI"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6a

    const-string v2, "HIGH"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9a

    .line 1411
    :cond_6a
    if-eqz v3, :cond_91

    move v0, v1

    :goto_6d
    invoke-direct {p0, p1, v3, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->applyTempExact(ZZF)Z

    move-result v2

    .line 1412
    new-instance v1, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    if-eqz v2, :cond_97

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p1, :cond_94

    const-string v0, "Driver"

    :goto_7e
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " Temp -> HI"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_8c
    invoke-direct {v1, v2, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    move-object v0, v1

    goto :goto_45

    .line 1411
    :cond_91
    const/high16 v0, 0x42b40000    # 90.0f

    goto :goto_6d

    .line 1412
    :cond_94
    const-string v0, "Pass"

    goto :goto_7e

    :cond_97
    const-string v0, "DATC unavailable"

    goto :goto_8c

    .line 1414
    :cond_9a
    if-eqz v3, :cond_f2

    const/high16 v2, 0x41b00000    # 22.0f

    :goto_9e
    invoke-static {v0, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->parseFloatSafe(Ljava/lang/String;F)F

    move-result v0

    .line 1415
    if-eqz v3, :cond_f5

    cmpl-float v2, v0, v5

    if-lez v2, :cond_f5

    .line 1416
    sub-float/2addr v0, v1

    const/high16 v1, 0x40a00000    # 5.0f

    mul-float/2addr v0, v1

    const/high16 v1, 0x41100000    # 9.0f

    div-float/2addr v0, v1

    mul-float/2addr v0, v4

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v4

    .line 1420
    :cond_b6
    :goto_b6
    invoke-direct {p0, p1, v3, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->applyTempExact(ZZF)Z

    move-result v4

    .line 1421
    if-eqz v3, :cond_106

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->formatHalf(F)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u00b0C"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1422
    :goto_d3
    new-instance v2, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    if-eqz v4, :cond_121

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p1, :cond_11e

    const-string v1, "Driver Temp -> "

    :goto_e0
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_ec
    invoke-direct {v2, v4, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    move-object v0, v2

    goto/16 :goto_45

    .line 1414
    :cond_f2
    const/high16 v2, 0x42900000    # 72.0f

    goto :goto_9e

    .line 1417
    :cond_f5
    if-nez v3, :cond_b6

    cmpg-float v2, v0, v5

    if-gtz v2, :cond_b6

    .line 1418
    const v2, 0x3fe66666    # 1.8f

    mul-float/2addr v0, v2

    add-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v0, v0

    goto :goto_b6

    .line 1421
    :cond_106
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u00b0F"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_d3

    .line 1422
    :cond_11e
    const-string v1, "Pass Temp -> "

    goto :goto_e0

    :cond_121
    const-string v0, "DATC unavailable"

    goto :goto_ec
.end method

.method private callBoolWrite1(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z
    .registers 12

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 2400
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v3

    .line 2401
    new-array v2, v0, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v4, v2, v1

    invoke-direct {p0, p2, p3, v1, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->resolveTx(Ljava/lang/String;Ljava/lang/String;Z[Ljava/lang/Class;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;

    move-result-object v4

    .line 2402
    if-eqz v3, :cond_14

    if-nez v4, :cond_16

    :cond_14
    move v0, v1

    .line 2415
    :goto_15
    return v0

    .line 2405
    :cond_16
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v5

    .line 2406
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v6

    .line 2408
    :try_start_1e
    invoke-virtual {v5, p2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2409
    if-eqz p4, :cond_37

    move v2, v0

    :goto_24
    invoke-virtual {v5, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 2410
    iget v2, v4, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;->code:I

    const/4 v4, 0x0

    invoke-interface {v3, v2, v5, v6, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 2411
    invoke-virtual {v6}, Landroid/os/Parcel;->readException()V
    :try_end_30
    .catch Ljava/lang/Throwable; {:try_start_1e .. :try_end_30} :catch_39
    .catchall {:try_start_1e .. :try_end_30} :catchall_45

    .line 2417
    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    .line 2418
    invoke-virtual {v6}, Landroid/os/Parcel;->recycle()V

    goto :goto_15

    :cond_37
    move v2, v1

    .line 2409
    goto :goto_24

    .line 2413
    :catch_39
    move-exception v0

    .line 2414
    :try_start_3a
    invoke-direct {p0, p1, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->invalidateBinderIfDead(Ljava/lang/String;Landroid/os/IBinder;)V
    :try_end_3d
    .catchall {:try_start_3a .. :try_end_3d} :catchall_45

    .line 2417
    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    .line 2418
    invoke-virtual {v6}, Landroid/os/Parcel;->recycle()V

    move v0, v1

    .line 2415
    goto :goto_15

    .line 2417
    :catchall_45
    move-exception v0

    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    .line 2418
    invoke-virtual {v6}, Landroid/os/Parcel;->recycle()V

    .line 2419
    throw v0
.end method

.method private callByteWrite1(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;B)Z
    .registers 12

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 2350
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v2

    .line 2351
    new-array v3, v0, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    aput-object v4, v3, v1

    invoke-direct {p0, p2, p3, v1, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->resolveTx(Ljava/lang/String;Ljava/lang/String;Z[Ljava/lang/Class;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;

    move-result-object v3

    .line 2352
    if-eqz v2, :cond_14

    if-nez v3, :cond_16

    :cond_14
    move v0, v1

    .line 2365
    :goto_15
    return v0

    .line 2355
    :cond_16
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v4

    .line 2356
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v5

    .line 2358
    :try_start_1e
    invoke-virtual {v4, p2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2359
    invoke-virtual {v4, p4}, Landroid/os/Parcel;->writeByte(B)V

    .line 2360
    iget v3, v3, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;->code:I

    const/4 v6, 0x0

    invoke-interface {v2, v3, v4, v5, v6}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 2361
    invoke-virtual {v5}, Landroid/os/Parcel;->readException()V
    :try_end_2d
    .catch Ljava/lang/Throwable; {:try_start_1e .. :try_end_2d} :catch_34
    .catchall {:try_start_1e .. :try_end_2d} :catchall_40

    .line 2367
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    .line 2368
    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    goto :goto_15

    .line 2363
    :catch_34
    move-exception v0

    .line 2364
    :try_start_35
    invoke-direct {p0, p1, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->invalidateBinderIfDead(Ljava/lang/String;Landroid/os/IBinder;)V
    :try_end_38
    .catchall {:try_start_35 .. :try_end_38} :catchall_40

    .line 2367
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    .line 2368
    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    move v0, v1

    .line 2365
    goto :goto_15

    .line 2367
    :catchall_40
    move-exception v0

    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    .line 2368
    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    .line 2369
    throw v0
.end method

.method private callDatcSetFront(II)Z
    .registers 10

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 2256
    const-string v2, "com.hkmc.micom.datc"

    invoke-direct {p0, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v2

    .line 2257
    const-string v3, "com.hkmc.datc.IDATCService"

    const-string v4, "setFrontClimateControl"

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v1

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v0

    invoke-direct {p0, v3, v4, v1, v5}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->resolveTx(Ljava/lang/String;Ljava/lang/String;Z[Ljava/lang/Class;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;

    move-result-object v3

    .line 2258
    if-eqz v2, :cond_1f

    if-nez v3, :cond_21

    :cond_1f
    move v0, v1

    .line 2272
    :goto_20
    return v0

    .line 2261
    :cond_21
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v4

    .line 2262
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v5

    .line 2264
    :try_start_29
    const-string v6, "com.hkmc.datc.IDATCService"

    invoke-virtual {v4, v6}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2265
    invoke-virtual {v4, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 2266
    invoke-virtual {v4, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 2267
    iget v3, v3, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;->code:I

    const/4 v6, 0x0

    invoke-interface {v2, v3, v4, v5, v6}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 2268
    invoke-virtual {v5}, Landroid/os/Parcel;->readException()V
    :try_end_3d
    .catch Ljava/lang/Throwable; {:try_start_29 .. :try_end_3d} :catch_44
    .catchall {:try_start_29 .. :try_end_3d} :catchall_52

    .line 2274
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    .line 2275
    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    goto :goto_20

    .line 2270
    :catch_44
    move-exception v0

    .line 2271
    :try_start_45
    const-string v0, "com.hkmc.micom.datc"

    invoke-direct {p0, v0, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->invalidateBinderIfDead(Ljava/lang/String;Landroid/os/IBinder;)V
    :try_end_4a
    .catchall {:try_start_45 .. :try_end_4a} :catchall_52

    .line 2274
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    .line 2275
    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    move v0, v1

    .line 2272
    goto :goto_20

    .line 2274
    :catchall_52
    move-exception v0

    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    .line 2275
    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    .line 2276
    throw v0
.end method

.method private callDatcSetVr(III)Z
    .registers 12

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 2231
    const-string v2, "com.hkmc.micom.datc"

    invoke-direct {p0, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v2

    .line 2232
    const-string v3, "com.hkmc.datc.IDATCService"

    const-string v4, "setVRClimateStatus"

    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v1

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v0

    const/4 v6, 0x2

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v5, v6

    invoke-direct {p0, v3, v4, v1, v5}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->resolveTx(Ljava/lang/String;Ljava/lang/String;Z[Ljava/lang/Class;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;

    move-result-object v3

    .line 2233
    if-eqz v2, :cond_24

    if-nez v3, :cond_26

    :cond_24
    move v0, v1

    .line 2248
    :goto_25
    return v0

    .line 2236
    :cond_26
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v4

    .line 2237
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v5

    .line 2239
    :try_start_2e
    const-string v6, "com.hkmc.datc.IDATCService"

    invoke-virtual {v4, v6}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2240
    invoke-virtual {v4, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 2241
    invoke-virtual {v4, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 2242
    invoke-virtual {v4, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 2243
    iget v3, v3, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;->code:I

    const/4 v6, 0x0

    invoke-interface {v2, v3, v4, v5, v6}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 2244
    invoke-virtual {v5}, Landroid/os/Parcel;->readException()V
    :try_end_45
    .catch Ljava/lang/Throwable; {:try_start_2e .. :try_end_45} :catch_4c
    .catchall {:try_start_2e .. :try_end_45} :catchall_5a

    .line 2250
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    .line 2251
    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    goto :goto_25

    .line 2246
    :catch_4c
    move-exception v0

    .line 2247
    :try_start_4d
    const-string v0, "com.hkmc.micom.datc"

    invoke-direct {p0, v0, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->invalidateBinderIfDead(Ljava/lang/String;Landroid/os/IBinder;)V
    :try_end_52
    .catchall {:try_start_4d .. :try_end_52} :catchall_5a

    .line 2250
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    .line 2251
    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    move v0, v1

    .line 2248
    goto :goto_25

    .line 2250
    :catchall_5a
    move-exception v0

    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    .line 2251
    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    .line 2252
    throw v0
.end method

.method private callDatcStatus(I)Ljava/lang/Float;
    .registers 9

    .prologue
    const/4 v0, 0x0

    const/4 v6, 0x0

    .line 2210
    const-string v1, "com.hkmc.micom.datc"

    invoke-direct {p0, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    .line 2211
    const-string v2, "com.hkmc.datc.IDATCService"

    const-string v3, "getVRClimateStatus"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v6

    invoke-direct {p0, v2, v3, v6, v4}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->resolveTx(Ljava/lang/String;Ljava/lang/String;Z[Ljava/lang/Class;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;

    move-result-object v2

    .line 2212
    if-eqz v1, :cond_1b

    if-nez v2, :cond_1c

    .line 2223
    :cond_1b
    :goto_1b
    return-object v0

    .line 2213
    :cond_1c
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v3

    .line 2214
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v4

    .line 2216
    :try_start_24
    const-string v5, "com.hkmc.datc.IDATCService"

    invoke-virtual {v3, v5}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2217
    invoke-virtual {v3, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 2218
    iget v2, v2, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;->code:I

    const/4 v5, 0x0

    invoke-interface {v1, v2, v3, v4, v5}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 2219
    invoke-virtual {v4}, Landroid/os/Parcel;->readException()V

    .line 2220
    invoke-virtual {v4}, Landroid/os/Parcel;->readFloat()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    :try_end_3c
    .catch Ljava/lang/Throwable; {:try_start_24 .. :try_end_3c} :catch_44
    .catchall {:try_start_24 .. :try_end_3c} :catchall_51

    move-result-object v0

    .line 2225
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 2226
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    goto :goto_1b

    .line 2221
    :catch_44
    move-exception v2

    .line 2222
    :try_start_45
    const-string v2, "com.hkmc.micom.datc"

    invoke-direct {p0, v2, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->invalidateBinderIfDead(Ljava/lang/String;Landroid/os/IBinder;)V
    :try_end_4a
    .catchall {:try_start_45 .. :try_end_4a} :catchall_51

    .line 2225
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 2226
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    goto :goto_1b

    .line 2225
    :catchall_51
    move-exception v0

    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 2226
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    .line 2227
    throw v0
.end method

.method private callFloatArgByte(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;BZ)Ljava/lang/Float;
    .registers 13

    .prologue
    const/4 v0, 0x0

    const/4 v4, 0x0

    .line 2186
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    .line 2187
    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    sget-object v3, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    aput-object v3, v2, v4

    invoke-direct {p0, p2, p3, p5, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->resolveTx(Ljava/lang/String;Ljava/lang/String;Z[Ljava/lang/Class;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;

    move-result-object v2

    .line 2188
    if-eqz v1, :cond_15

    if-nez v2, :cond_16

    .line 2202
    :cond_15
    :goto_15
    return-object v0

    .line 2189
    :cond_16
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v3

    .line 2190
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v4

    .line 2192
    :try_start_1e
    invoke-virtual {v3, p2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2193
    invoke-virtual {v3, p4}, Landroid/os/Parcel;->writeByte(B)V

    .line 2194
    iget v5, v2, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;->code:I

    const/4 v6, 0x0

    invoke-interface {v1, v5, v3, v4, v6}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 2195
    invoke-virtual {v4}, Landroid/os/Parcel;->readException()V

    .line 2196
    iget-object v2, v2, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;->returnType:Ljava/lang/Class;

    sget-object v5, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    if-ne v2, v5, :cond_42

    .line 2197
    invoke-virtual {v4}, Landroid/os/Parcel;->readFloat()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    :try_end_3a
    .catch Ljava/lang/Throwable; {:try_start_1e .. :try_end_3a} :catch_52
    .catchall {:try_start_1e .. :try_end_3a} :catchall_5d

    move-result-object v0

    .line 2204
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 2205
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    goto :goto_15

    .line 2199
    :cond_42
    :try_start_42
    invoke-virtual {v4}, Landroid/os/Parcel;->readInt()I

    move-result v2

    int-to-float v2, v2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    :try_end_4a
    .catch Ljava/lang/Throwable; {:try_start_42 .. :try_end_4a} :catch_52
    .catchall {:try_start_42 .. :try_end_4a} :catchall_5d

    move-result-object v0

    .line 2204
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 2205
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    goto :goto_15

    .line 2200
    :catch_52
    move-exception v2

    .line 2201
    :try_start_53
    invoke-direct {p0, p1, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->invalidateBinderIfDead(Ljava/lang/String;Landroid/os/IBinder;)V
    :try_end_56
    .catchall {:try_start_53 .. :try_end_56} :catchall_5d

    .line 2204
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 2205
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    goto :goto_15

    .line 2204
    :catchall_5d
    move-exception v0

    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 2205
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    .line 2206
    throw v0
.end method

.method private callIntArgByte(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;BZ)Ljava/lang/Integer;
    .registers 12

    .prologue
    const/4 v0, 0x0

    const/4 v4, 0x0

    .line 2165
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    .line 2166
    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    sget-object v3, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    aput-object v3, v2, v4

    invoke-direct {p0, p2, p3, p5, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->resolveTx(Ljava/lang/String;Ljava/lang/String;Z[Ljava/lang/Class;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;

    move-result-object v2

    .line 2167
    if-eqz v1, :cond_15

    if-nez v2, :cond_16

    .line 2178
    :cond_15
    :goto_15
    return-object v0

    .line 2168
    :cond_16
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v3

    .line 2169
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v4

    .line 2171
    :try_start_1e
    invoke-virtual {v3, p2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2172
    invoke-virtual {v3, p4}, Landroid/os/Parcel;->writeByte(B)V

    .line 2173
    iget v2, v2, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;->code:I

    const/4 v5, 0x0

    invoke-interface {v1, v2, v3, v4, v5}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 2174
    invoke-virtual {v4}, Landroid/os/Parcel;->readException()V

    .line 2175
    invoke-virtual {v4}, Landroid/os/Parcel;->readInt()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    :try_end_34
    .catch Ljava/lang/Throwable; {:try_start_1e .. :try_end_34} :catch_3c
    .catchall {:try_start_1e .. :try_end_34} :catchall_47

    move-result-object v0

    .line 2180
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 2181
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    goto :goto_15

    .line 2176
    :catch_3c
    move-exception v2

    .line 2177
    :try_start_3d
    invoke-direct {p0, p1, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->invalidateBinderIfDead(Ljava/lang/String;Landroid/os/IBinder;)V
    :try_end_40
    .catchall {:try_start_3d .. :try_end_40} :catchall_47

    .line 2180
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 2181
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    goto :goto_15

    .line 2180
    :catchall_47
    move-exception v0

    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 2181
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    .line 2182
    throw v0
.end method

.method private callIntArgInt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)Ljava/lang/Integer;
    .registers 12

    .prologue
    const/4 v0, 0x0

    const/4 v4, 0x0

    .line 2118
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    .line 2119
    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v3, v2, v4

    invoke-direct {p0, p2, p3, p5, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->resolveTx(Ljava/lang/String;Ljava/lang/String;Z[Ljava/lang/Class;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;

    move-result-object v2

    .line 2120
    if-eqz v1, :cond_15

    if-nez v2, :cond_16

    .line 2131
    :cond_15
    :goto_15
    return-object v0

    .line 2121
    :cond_16
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v3

    .line 2122
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v4

    .line 2124
    :try_start_1e
    invoke-virtual {v3, p2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2125
    invoke-virtual {v3, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 2126
    iget v2, v2, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;->code:I

    const/4 v5, 0x0

    invoke-interface {v1, v2, v3, v4, v5}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 2127
    invoke-virtual {v4}, Landroid/os/Parcel;->readException()V

    .line 2128
    invoke-virtual {v4}, Landroid/os/Parcel;->readInt()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    :try_end_34
    .catch Ljava/lang/Throwable; {:try_start_1e .. :try_end_34} :catch_3c
    .catchall {:try_start_1e .. :try_end_34} :catchall_47

    move-result-object v0

    .line 2133
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 2134
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    goto :goto_15

    .line 2129
    :catch_3c
    move-exception v2

    .line 2130
    :try_start_3d
    invoke-direct {p0, p1, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->invalidateBinderIfDead(Ljava/lang/String;Landroid/os/IBinder;)V
    :try_end_40
    .catchall {:try_start_3d .. :try_end_40} :catchall_47

    .line 2133
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 2134
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    goto :goto_15

    .line 2133
    :catchall_47
    move-exception v0

    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 2134
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    .line 2135
    throw v0
.end method

.method private callIntNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Integer;
    .registers 11

    .prologue
    const/4 v0, 0x0

    const/4 v2, 0x0

    .line 2098
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    .line 2099
    new-array v2, v2, [Ljava/lang/Class;

    invoke-direct {p0, p2, p3, p4, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->resolveTx(Ljava/lang/String;Ljava/lang/String;Z[Ljava/lang/Class;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;

    move-result-object v2

    .line 2100
    if-eqz v1, :cond_10

    if-nez v2, :cond_11

    .line 2110
    :cond_10
    :goto_10
    return-object v0

    .line 2101
    :cond_11
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v3

    .line 2102
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v4

    .line 2104
    :try_start_19
    invoke-virtual {v3, p2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2105
    iget v2, v2, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;->code:I

    const/4 v5, 0x0

    invoke-interface {v1, v2, v3, v4, v5}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 2106
    invoke-virtual {v4}, Landroid/os/Parcel;->readException()V

    .line 2107
    invoke-virtual {v4}, Landroid/os/Parcel;->readInt()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    :try_end_2c
    .catch Ljava/lang/Throwable; {:try_start_19 .. :try_end_2c} :catch_34
    .catchall {:try_start_19 .. :try_end_2c} :catchall_3f

    move-result-object v0

    .line 2112
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 2113
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    goto :goto_10

    .line 2108
    :catch_34
    move-exception v2

    .line 2109
    :try_start_35
    invoke-direct {p0, p1, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->invalidateBinderIfDead(Ljava/lang/String;Landroid/os/IBinder;)V
    :try_end_38
    .catchall {:try_start_35 .. :try_end_38} :catchall_3f

    .line 2112
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 2113
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    goto :goto_10

    .line 2112
    :catchall_3f
    move-exception v0

    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 2113
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    .line 2114
    throw v0
.end method

.method private callIntWrite1(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z
    .registers 12

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 2327
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v2

    .line 2328
    new-array v3, v0, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v3, v1

    invoke-direct {p0, p2, p3, v1, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->resolveTx(Ljava/lang/String;Ljava/lang/String;Z[Ljava/lang/Class;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;

    move-result-object v3

    .line 2329
    if-eqz v2, :cond_14

    if-nez v3, :cond_16

    :cond_14
    move v0, v1

    .line 2342
    :goto_15
    return v0

    .line 2332
    :cond_16
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v4

    .line 2333
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v5

    .line 2335
    :try_start_1e
    invoke-virtual {v4, p2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2336
    invoke-virtual {v4, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 2337
    iget v3, v3, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;->code:I

    const/4 v6, 0x0

    invoke-interface {v2, v3, v4, v5, v6}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 2338
    invoke-virtual {v5}, Landroid/os/Parcel;->readException()V
    :try_end_2d
    .catch Ljava/lang/Throwable; {:try_start_1e .. :try_end_2d} :catch_34
    .catchall {:try_start_1e .. :try_end_2d} :catchall_40

    .line 2344
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    .line 2345
    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    goto :goto_15

    .line 2340
    :catch_34
    move-exception v0

    .line 2341
    :try_start_35
    invoke-direct {p0, p1, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->invalidateBinderIfDead(Ljava/lang/String;Landroid/os/IBinder;)V
    :try_end_38
    .catchall {:try_start_35 .. :try_end_38} :catchall_40

    .line 2344
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    .line 2345
    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    move v0, v1

    .line 2342
    goto :goto_15

    .line 2344
    :catchall_40
    move-exception v0

    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    .line 2345
    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    .line 2346
    throw v0
.end method

.method private callIntWrite5(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIII)Z
    .registers 16

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 2373
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v2

    .line 2374
    const/4 v3, 0x5

    new-array v3, v3, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v3, v1

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v3, v0

    const/4 v4, 0x2

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v3, v4

    const/4 v4, 0x3

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v3, v4

    const/4 v4, 0x4

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v3, v4

    invoke-direct {p0, p2, p3, v1, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->resolveTx(Ljava/lang/String;Ljava/lang/String;Z[Ljava/lang/Class;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;

    move-result-object v3

    .line 2375
    if-eqz v2, :cond_28

    if-nez v3, :cond_2a

    :cond_28
    move v0, v1

    .line 2392
    :goto_29
    return v0

    .line 2378
    :cond_2a
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v4

    .line 2379
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v5

    .line 2381
    :try_start_32
    invoke-virtual {v4, p2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2382
    invoke-virtual {v4, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 2383
    invoke-virtual {v4, p5}, Landroid/os/Parcel;->writeInt(I)V

    .line 2384
    invoke-virtual {v4, p6}, Landroid/os/Parcel;->writeInt(I)V

    .line 2385
    invoke-virtual {v4, p7}, Landroid/os/Parcel;->writeInt(I)V

    .line 2386
    invoke-virtual {v4, p8}, Landroid/os/Parcel;->writeInt(I)V

    .line 2387
    iget v3, v3, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;->code:I

    const/4 v6, 0x0

    invoke-interface {v2, v3, v4, v5, v6}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 2388
    invoke-virtual {v5}, Landroid/os/Parcel;->readException()V
    :try_end_4d
    .catch Ljava/lang/Throwable; {:try_start_32 .. :try_end_4d} :catch_54
    .catchall {:try_start_32 .. :try_end_4d} :catchall_60

    .line 2394
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    .line 2395
    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    goto :goto_29

    .line 2390
    :catch_54
    move-exception v0

    .line 2391
    :try_start_55
    invoke-direct {p0, p1, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->invalidateBinderIfDead(Ljava/lang/String;Landroid/os/IBinder;)V
    :try_end_58
    .catchall {:try_start_55 .. :try_end_58} :catchall_60

    .line 2394
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    .line 2395
    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    move v0, v1

    .line 2392
    goto :goto_29

    .line 2394
    :catchall_60
    move-exception v0

    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    .line 2395
    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    .line 2396
    throw v0
.end method

.method private callNumericNoArgAsFloat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Float;
    .registers 13

    .prologue
    const/4 v0, 0x0

    const/4 v2, 0x0

    .line 2139
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    .line 2140
    new-array v2, v2, [Ljava/lang/Class;

    invoke-direct {p0, p2, p3, p4, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->resolveTx(Ljava/lang/String;Ljava/lang/String;Z[Ljava/lang/Class;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;

    move-result-object v2

    .line 2141
    if-eqz v1, :cond_10

    if-nez v2, :cond_11

    .line 2157
    :cond_10
    :goto_10
    return-object v0

    .line 2142
    :cond_11
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v3

    .line 2143
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v4

    .line 2145
    :try_start_19
    invoke-virtual {v3, p2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2146
    iget v5, v2, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;->code:I

    const/4 v6, 0x0

    invoke-interface {v1, v5, v3, v4, v6}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 2147
    invoke-virtual {v4}, Landroid/os/Parcel;->readException()V

    .line 2148
    iget-object v5, v2, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;->returnType:Ljava/lang/Class;

    sget-object v6, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    if-ne v5, v6, :cond_3a

    .line 2149
    invoke-virtual {v4}, Landroid/os/Parcel;->readFloat()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    :try_end_32
    .catch Ljava/lang/Throwable; {:try_start_19 .. :try_end_32} :catch_60
    .catchall {:try_start_19 .. :try_end_32} :catchall_6b

    move-result-object v0

    .line 2159
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 2160
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    goto :goto_10

    .line 2151
    :cond_3a
    :try_start_3a
    iget-object v2, v2, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;->returnType:Ljava/lang/Class;

    sget-object v5, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    if-ne v2, v5, :cond_50

    .line 2152
    invoke-virtual {v4}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v6

    double-to-float v2, v6

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    :try_end_48
    .catch Ljava/lang/Throwable; {:try_start_3a .. :try_end_48} :catch_60
    .catchall {:try_start_3a .. :try_end_48} :catchall_6b

    move-result-object v0

    .line 2159
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 2160
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    goto :goto_10

    .line 2154
    :cond_50
    :try_start_50
    invoke-virtual {v4}, Landroid/os/Parcel;->readInt()I

    move-result v2

    int-to-float v2, v2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    :try_end_58
    .catch Ljava/lang/Throwable; {:try_start_50 .. :try_end_58} :catch_60
    .catchall {:try_start_50 .. :try_end_58} :catchall_6b

    move-result-object v0

    .line 2159
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 2160
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    goto :goto_10

    .line 2155
    :catch_60
    move-exception v2

    .line 2156
    :try_start_61
    invoke-direct {p0, p1, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->invalidateBinderIfDead(Ljava/lang/String;Landroid/os/IBinder;)V
    :try_end_64
    .catchall {:try_start_61 .. :try_end_64} :catchall_6b

    .line 2159
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 2160
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    goto :goto_10

    .line 2159
    :catchall_6b
    move-exception v0

    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 2160
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    .line 2161
    throw v0
.end method

.method private callVoidNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 10

    .prologue
    const/4 v0, 0x0

    .line 2423
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    .line 2424
    new-array v2, v0, [Ljava/lang/Class;

    invoke-direct {p0, p2, p3, v0, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->resolveTx(Ljava/lang/String;Ljava/lang/String;Z[Ljava/lang/Class;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;

    move-result-object v2

    .line 2425
    if-eqz v1, :cond_f

    if-nez v2, :cond_10

    .line 2437
    :cond_f
    :goto_f
    return v0

    .line 2428
    :cond_10
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v3

    .line 2429
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v4

    .line 2431
    :try_start_18
    invoke-virtual {v3, p2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2432
    iget v2, v2, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;->code:I

    const/4 v5, 0x0

    invoke-interface {v1, v2, v3, v4, v5}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 2433
    invoke-virtual {v4}, Landroid/os/Parcel;->readException()V
    :try_end_24
    .catch Ljava/lang/Throwable; {:try_start_18 .. :try_end_24} :catch_2c
    .catchall {:try_start_18 .. :try_end_24} :catchall_37

    .line 2434
    const/4 v0, 0x1

    .line 2439
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 2440
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    goto :goto_f

    .line 2435
    :catch_2c
    move-exception v2

    .line 2436
    :try_start_2d
    invoke-direct {p0, p1, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->invalidateBinderIfDead(Ljava/lang/String;Landroid/os/IBinder;)V
    :try_end_30
    .catchall {:try_start_2d .. :try_end_30} :catchall_37

    .line 2439
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 2440
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    goto :goto_f

    .line 2439
    :catchall_37
    move-exception v0

    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 2440
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    .line 2441
    throw v0
.end method

.method private callVolumeGet(I)Ljava/lang/Integer;
    .registers 10

    .prologue
    const/4 v0, 0x0

    const/4 v7, 0x0

    .line 2280
    const-string v1, "com.hkmc.micom.audiosetup"

    invoke-direct {p0, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    .line 2281
    const-string v2, "com.hkmc.media.IMicomAudioService"

    const-string v3, "getVolume"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v7

    const/4 v5, 0x1

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v4, v5

    invoke-direct {p0, v2, v3, v7, v4}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->resolveTx(Ljava/lang/String;Ljava/lang/String;Z[Ljava/lang/Class;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;

    move-result-object v2

    .line 2282
    if-eqz v1, :cond_20

    if-nez v2, :cond_21

    .line 2294
    :cond_20
    :goto_20
    return-object v0

    .line 2283
    :cond_21
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v3

    .line 2284
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v4

    .line 2286
    :try_start_29
    const-string v5, "com.hkmc.media.IMicomAudioService"

    invoke-virtual {v3, v5}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2287
    invoke-virtual {v3, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 2288
    const/4 v5, 0x0

    invoke-virtual {v3, v5}, Landroid/os/Parcel;->writeInt(I)V

    .line 2289
    iget v2, v2, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;->code:I

    const/4 v5, 0x0

    invoke-interface {v1, v2, v3, v4, v5}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 2290
    invoke-virtual {v4}, Landroid/os/Parcel;->readException()V

    .line 2291
    invoke-virtual {v4}, Landroid/os/Parcel;->readInt()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    :try_end_45
    .catch Ljava/lang/Throwable; {:try_start_29 .. :try_end_45} :catch_4d
    .catchall {:try_start_29 .. :try_end_45} :catchall_5a

    move-result-object v0

    .line 2296
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 2297
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    goto :goto_20

    .line 2292
    :catch_4d
    move-exception v2

    .line 2293
    :try_start_4e
    const-string v2, "com.hkmc.micom.audiosetup"

    invoke-direct {p0, v2, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->invalidateBinderIfDead(Ljava/lang/String;Landroid/os/IBinder;)V
    :try_end_53
    .catchall {:try_start_4e .. :try_end_53} :catchall_5a

    .line 2296
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 2297
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    goto :goto_20

    .line 2296
    :catchall_5a
    move-exception v0

    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 2297
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    .line 2298
    throw v0
.end method

.method private callVolumeSet(II)Z
    .registers 11

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 2302
    const-string v2, "com.hkmc.micom.audiosetup"

    invoke-direct {p0, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v2

    .line 2303
    const-string v3, "com.hkmc.media.IMicomAudioService"

    const-string v4, "setVolume"

    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v1

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v0

    const/4 v6, 0x2

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v5, v6

    invoke-direct {p0, v3, v4, v1, v5}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->resolveTx(Ljava/lang/String;Ljava/lang/String;Z[Ljava/lang/Class;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;

    move-result-object v3

    .line 2304
    if-eqz v2, :cond_24

    if-nez v3, :cond_26

    :cond_24
    move v0, v1

    .line 2319
    :goto_25
    return v0

    .line 2307
    :cond_26
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v4

    .line 2308
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v5

    .line 2310
    :try_start_2e
    const-string v6, "com.hkmc.media.IMicomAudioService"

    invoke-virtual {v4, v6}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 2311
    invoke-virtual {v4, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 2312
    invoke-virtual {v4, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 2313
    const/4 v6, 0x0

    invoke-virtual {v4, v6}, Landroid/os/Parcel;->writeInt(I)V

    .line 2314
    iget v3, v3, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;->code:I

    const/4 v6, 0x0

    invoke-interface {v2, v3, v4, v5, v6}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 2315
    invoke-virtual {v5}, Landroid/os/Parcel;->readException()V
    :try_end_46
    .catch Ljava/lang/Throwable; {:try_start_2e .. :try_end_46} :catch_4d
    .catchall {:try_start_2e .. :try_end_46} :catchall_5b

    .line 2321
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    .line 2322
    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    goto :goto_25

    .line 2317
    :catch_4d
    move-exception v0

    .line 2318
    :try_start_4e
    const-string v0, "com.hkmc.micom.audiosetup"

    invoke-direct {p0, v0, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->invalidateBinderIfDead(Ljava/lang/String;Landroid/os/IBinder;)V
    :try_end_53
    .catchall {:try_start_4e .. :try_end_53} :catchall_5b

    .line 2321
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    .line 2322
    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    move v0, v1

    .line 2319
    goto :goto_25

    .line 2321
    :catchall_5b
    move-exception v0

    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    .line 2322
    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    .line 2323
    throw v0
.end method

.method private connectRpm()V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v9, 0x0

    const/4 v8, 0x0

    const/4 v7, 0x1

    .line 1966
    const-string v0, "tm_hscan_service"

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 1967
    if-nez v0, :cond_13

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "no tm_hscan_service"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1968
    :cond_13
    const-string v1, "com.hkmc.telematics.hscan.tm_interface.ITM_HSCANService"

    invoke-interface {v0}, Landroid/os/IBinder;->getInterfaceDescriptor()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_27

    .line 1969
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "hscan descriptor mismatch"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1971
    :cond_27
    invoke-direct {p0, v7}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->getInterfaceLoader(Z)Ljava/lang/ClassLoader;

    move-result-object v1

    .line 1972
    const-string v2, "com.hkmc.telematics.hscan.tm_interface.TM_HSCANAdapter$CAN_SIGNAL_TYPE"

    invoke-static {v2, v7, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    .line 1973
    const-string v3, "CAN_GET_RPM"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/reflect/Field;->getByte(Ljava/lang/Object;)B

    move-result v2

    .line 1974
    const/4 v3, 0x3

    if-eq v2, v3, :cond_46

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "CAN_GET_RPM != 3"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1975
    :cond_46
    const-string v3, "com.hkmc.telematics.hscan.tm_interface.ITM_HSCANService$Stub"

    invoke-static {v3, v7, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    const-string v4, "asInterface"

    new-array v5, v7, [Ljava/lang/Class;

    const-class v6, Landroid/os/IBinder;

    aput-object v6, v5, v8

    .line 1976
    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v7, [Ljava/lang/Object;

    aput-object v0, v4, v8

    invoke-virtual {v3, v9, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1977
    const-string v3, "com.hkmc.telematics.hscan.tm_interface.ITM_HSCANService"

    invoke-static {v3, v7, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    const-string v3, "setCanSignalValue"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v8

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v7

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 1978
    invoke-virtual {v1}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v3

    sget-object v4, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    if-eq v3, v4, :cond_87

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "unexpected return type"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1979
    :cond_87
    iput v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->rpmSignalType:I

    .line 1980
    iput-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->rpmService:Ljava/lang/Object;

    .line 1981
    iput-object v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->rpmGetter:Ljava/lang/reflect/Method;

    .line 1982
    return-void
.end method

.method private static cycleSeatStep(I)I
    .registers 2

    .prologue
    .line 1507
    if-gtz p0, :cond_4

    const/4 v0, 0x3

    .line 1508
    :goto_3
    return v0

    :cond_4
    add-int/lit8 v0, p0, -0x1

    goto :goto_3
.end method

.method private static decodeSeatState(Ljava/util/Map;Ljava/lang/String;Ljava/lang/Integer;ZZ)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            "ZZ)V"
        }
    .end annotation

    .prologue
    const/4 v5, 0x6

    const/4 v0, 0x2

    const/4 v3, -0x1

    const/4 v2, 0x0

    .line 2505
    if-eqz p2, :cond_14

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-lez v1, :cond_14

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/16 v4, 0xf

    if-ne v1, v4, :cond_15

    .line 2524
    :cond_14
    :goto_14
    return-void

    .line 2508
    :cond_15
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v1, v0, :cond_58

    move v1, v2

    move v4, v2

    .line 2518
    :goto_1d
    if-ltz v4, :cond_39

    .line 2519
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "seat_heat."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2521
    :cond_39
    if-eqz p3, :cond_14

    if-ltz v1, :cond_14

    .line 2522
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "seat_vent."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_14

    .line 2511
    :cond_58
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v4, 0x3

    if-lt v1, v4, :cond_6f

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v4, 0x5

    if-gt v1, v4, :cond_6f

    .line 2513
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    add-int/lit8 v0, v0, -0x2

    move v1, v0

    move v4, v2

    goto :goto_1d

    .line 2514
    :cond_6f
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-lt v1, v5, :cond_90

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/16 v4, 0x8

    if-gt v1, v4, :cond_90

    .line 2515
    if-eqz p4, :cond_89

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v1, v5, :cond_86

    const/4 v0, 0x1

    :cond_86
    :goto_86
    move v1, v2

    move v4, v0

    .line 2516
    goto :goto_1d

    .line 2515
    :cond_89
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    add-int/lit8 v0, v0, -0x5

    goto :goto_86

    :cond_90
    move v1, v3

    move v4, v3

    goto :goto_1d
.end method

.method private declared-synchronized ensureBcmListenerRegistered()V
    .registers 6

    .prologue
    .line 1548
    monitor-enter p0

    :try_start_1
    const-string v0, "com.hkmc.micom.bcm"

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    .line 1549
    if-eqz v1, :cond_f

    invoke-interface {v1}, Landroid/os/IBinder;->isBinderAlive()Z

    move-result v0

    if-nez v0, :cond_14

    .line 1550
    :cond_f
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->registeredBcmService:Landroid/os/IBinder;
    :try_end_12
    .catchall {:try_start_1 .. :try_end_12} :catchall_135

    .line 1630
    :cond_12
    :goto_12
    monitor-exit p0

    return-void

    .line 1553
    :cond_14
    :try_start_14
    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->registeredBcmService:Landroid/os/IBinder;

    if-ne v0, v1, :cond_1c

    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmListenerBinder:Landroid/os/IBinder;
    :try_end_1a
    .catchall {:try_start_14 .. :try_end_1a} :catchall_135

    if-nez v0, :cond_12

    .line 1557
    :cond_1c
    :try_start_1c
    const-string v0, "com.hkmc.bcm.IBCMListener"

    const-string v2, "onDoorAllStateChanged"

    const/4 v3, 0x2

    invoke-direct {p0, v0, v2, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->resolveListenerTx(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmDoorAll:I

    .line 1558
    const-string v0, "com.hkmc.bcm.IBCMListener"

    const-string v2, "onDoorLockStateChanged"

    const/4 v3, 0x3

    invoke-direct {p0, v0, v2, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->resolveListenerTx(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmDoorLock:I

    .line 1559
    const-string v0, "com.hkmc.bcm.IBCMListener"

    const-string v2, "onSeatHeaterStatusChanged"

    const/16 v3, 0x8

    invoke-direct {p0, v0, v2, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->resolveListenerTx(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmSeatHeat:I

    .line 1560
    const-string v0, "com.hkmc.bcm.IBCMListener"

    const-string v2, "onSeatVentilationStatusChanged"

    const/16 v3, 0x9

    invoke-direct {p0, v0, v2, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->resolveListenerTx(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmSeatVent:I

    .line 1561
    const-string v0, "com.hkmc.bcm.IBCMListener"

    const-string v2, "onParkBrakeStatusChanged"

    const/16 v3, 0xe

    invoke-direct {p0, v0, v2, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->resolveListenerTx(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmParkBrake:I

    .line 1562
    const-string v0, "com.hkmc.bcm.IBCMListener"

    const-string v2, "onGearStatusInfoChanged"

    const/16 v3, 0x13

    invoke-direct {p0, v0, v2, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->resolveListenerTx(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmGearInfo:I

    .line 1563
    const-string v0, "com.hkmc.bcm.IBCMListener"

    const-string v2, "onRemoteTeleHeatingStatusChanged"

    const/16 v3, 0x14

    invoke-direct {p0, v0, v2, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->resolveListenerTx(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmRemoteHeat:I

    .line 1564
    const-string v0, "com.hkmc.bcm.IBCMListener"

    const-string v2, "onWindowOpenStateChanged"

    const/16 v3, 0x1e

    invoke-direct {p0, v0, v2, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->resolveListenerTx(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmWindowOpen:I

    .line 1565
    const-string v0, "com.hkmc.bcm.IBCMListener"

    const-string v2, "onWindowDetailOpenStateChanged"

    const/4 v3, -0x2

    invoke-direct {p0, v0, v2, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->resolveListenerTx(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmWindowDetail:I

    .line 1566
    const-string v0, "com.hkmc.bcm.IBCMListener"

    const-string v2, "onWindowActStateChanged"

    const/4 v3, -0x2

    invoke-direct {p0, v0, v2, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->resolveListenerTx(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmWindowAct:I

    .line 1567
    const-string v0, "com.hkmc.bcm.IBCMListener"

    const-string v2, "onDigitalKeyDataChanged"

    const/16 v3, 0x25

    invoke-direct {p0, v0, v2, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->resolveListenerTx(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmDigitalKey:I

    .line 1568
    const-string v0, "com.hkmc.bcm.IBCMListener"

    const-string v2, "onModemInfoChanged"

    const/16 v3, 0x27

    invoke-direct {p0, v0, v2, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->resolveListenerTx(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmModemInfo:I

    .line 1569
    const-string v0, "com.hkmc.bcm.IBCMListener"

    const-string v2, "onBatteryPreconditioning"

    const/16 v3, 0x2d

    invoke-direct {p0, v0, v2, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->resolveListenerTx(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmBattCond:I

    .line 1570
    const-string v0, "com.hkmc.bcm.IBCMListener"

    const-string v2, "onsunroofOpen"

    const/16 v3, 0x2f

    invoke-direct {p0, v0, v2, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->resolveListenerTx(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmSunroof:I

    .line 1571
    const-string v0, "com.hkmc.bcm.IBCMListener"

    const-string v2, "onCDMChanged"

    const/16 v3, 0x30

    invoke-direct {p0, v0, v2, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->resolveListenerTx(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmCdm:I

    .line 1573
    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmListenerToken:Landroid/os/IBinder;

    if-nez v0, :cond_d7

    .line 1574
    new-instance v0, Landroid/os/Binder;

    invoke-direct {v0}, Landroid/os/Binder;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmListenerToken:Landroid/os/IBinder;

    .line 1576
    :cond_d7
    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmListenerBinder:Landroid/os/IBinder;

    if-nez v0, :cond_e2

    .line 1577
    new-instance v0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$2;

    invoke-direct {v0, p0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$2;-><init>(Lcom/gen5w/launcher/svc/DirectCarServiceBridge;)V

    iput-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmListenerBinder:Landroid/os/IBinder;

    .line 1611
    :cond_e2
    const-string v0, "com.hkmc.bcm.IBCMService"

    const-string v2, "registerBCMListener"

    invoke-direct {p0, v0, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->resolveTxByName(Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;

    move-result-object v0

    .line 1612
    if-eqz v0, :cond_12b

    iget v0, v0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;->code:I

    .line 1613
    :goto_ee
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    .line 1614
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    :try_end_f5
    .catch Ljava/lang/Throwable; {:try_start_1c .. :try_end_f5} :catch_128
    .catchall {:try_start_1c .. :try_end_f5} :catchall_135

    move-result-object v3

    .line 1616
    :try_start_f6
    const-string v4, "com.hkmc.bcm.IBCMService"

    invoke-virtual {v2, v4}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1617
    iget-object v4, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmListenerBinder:Landroid/os/IBinder;

    invoke-virtual {v2, v4}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 1618
    iget-object v4, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmListenerToken:Landroid/os/IBinder;

    invoke-virtual {v2, v4}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 1619
    const/4 v4, 0x0

    invoke-interface {v1, v0, v2, v3, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 1620
    invoke-virtual {v3}, Landroid/os/Parcel;->readException()V

    .line 1621
    iput-object v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->registeredBcmService:Landroid/os/IBinder;
    :try_end_10e
    .catchall {:try_start_f6 .. :try_end_10e} :catchall_12d

    .line 1623
    :try_start_10e
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 1624
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 1626
    const-string v0, "com.hkmc.micom.bcm"

    const-string v1, "com.hkmc.bcm.IBCMService"

    const-string v2, "getDoorLockStatus"

    invoke-direct {p0, v0, v1, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callVoidNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    .line 1627
    const-string v0, "com.hkmc.micom.bcm"

    const-string v1, "com.hkmc.bcm.IBCMService"

    const-string v2, "getHoodStatusInfo"

    invoke-direct {p0, v0, v1, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callVoidNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    goto/16 :goto_12

    .line 1628
    :catch_128
    move-exception v0

    goto/16 :goto_12

    .line 1612
    :cond_12b
    const/4 v0, 0x1

    goto :goto_ee

    .line 1623
    :catchall_12d
    move-exception v0

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 1624
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 1625
    throw v0
    :try_end_135
    .catch Ljava/lang/Throwable; {:try_start_10e .. :try_end_135} :catch_128
    .catchall {:try_start_10e .. :try_end_135} :catchall_135

    .line 1548
    :catchall_135
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private declared-synchronized ensureDatcListenerRegistered()V
    .registers 6

    .prologue
    .line 1633
    monitor-enter p0

    :try_start_1
    const-string v0, "com.hkmc.micom.datc"

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 1634
    if-eqz v0, :cond_f

    invoke-interface {v0}, Landroid/os/IBinder;->isBinderAlive()Z

    move-result v1

    if-nez v1, :cond_14

    .line 1635
    :cond_f
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->registeredDatcService:Landroid/os/IBinder;
    :try_end_12
    .catchall {:try_start_1 .. :try_end_12} :catchall_d0

    .line 1728
    :cond_12
    :goto_12
    monitor-exit p0

    return-void

    .line 1638
    :cond_14
    :try_start_14
    iget-object v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->registeredDatcService:Landroid/os/IBinder;

    if-ne v1, v0, :cond_1c

    iget-object v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->datcListenerBinder:Landroid/os/IBinder;
    :try_end_1a
    .catchall {:try_start_14 .. :try_end_1a} :catchall_d0

    if-nez v1, :cond_12

    .line 1642
    :cond_1c
    const/4 v1, 0x0

    :try_start_1d
    invoke-direct {p0, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->getInterfaceLoader(Z)Ljava/lang/ClassLoader;

    move-result-object v1

    .line 1643
    iget-object v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->datcStatusCreator:Ljava/lang/Object;

    if-nez v2, :cond_70

    .line 1644
    const-string v2, "com.hkmc.datc.DatcStatus"

    const/4 v3, 0x0

    invoke-static {v2, v3, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 1645
    const-string v2, "CREATOR"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 1646
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->datcStatusCreator:Ljava/lang/Object;

    .line 1647
    const-string v2, "getAmbientTempF"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    iput-object v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->mAmbientF:Ljava/lang/reflect/Method;

    .line 1648
    const-string v2, "getAmbientTempC"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    iput-object v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->mAmbientC:Ljava/lang/reflect/Method;

    .line 1649
    const-string v2, "getAmbientTempStateC"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    iput-object v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->mAmbientStateC:Ljava/lang/reflect/Method;
    :try_end_5a
    .catch Ljava/lang/Throwable; {:try_start_1d .. :try_end_5a} :catch_c5
    .catchall {:try_start_1d .. :try_end_5a} :catchall_d0

    .line 1651
    :try_start_5a
    const-string v2, "getAmbientTempStateF"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    iput-object v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->mAmbientStateF:Ljava/lang/reflect/Method;
    :try_end_65
    .catch Ljava/lang/Throwable; {:try_start_5a .. :try_end_65} :catch_d5
    .catchall {:try_start_5a .. :try_end_65} :catchall_d0

    .line 1655
    :goto_65
    :try_start_65
    const-string v2, "getTempUnit"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->mDatcStatusTempUnit:Ljava/lang/reflect/Method;
    :try_end_70
    .catch Ljava/lang/Throwable; {:try_start_65 .. :try_end_70} :catch_d3
    .catchall {:try_start_65 .. :try_end_70} :catchall_d0

    .line 1659
    :cond_70
    :goto_70
    :try_start_70
    const-string v1, "com.hkmc.datc.IDATCListener"

    const-string v2, "onDatcStatus"

    const/4 v3, 0x1

    invoke-direct {p0, v1, v2, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->resolveListenerTx(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txDatcStatus:I

    .line 1660
    iget-object v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->datcListenerToken:Landroid/os/IBinder;

    if-nez v1, :cond_86

    .line 1661
    new-instance v1, Landroid/os/Binder;

    invoke-direct {v1}, Landroid/os/Binder;-><init>()V

    iput-object v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->datcListenerToken:Landroid/os/IBinder;

    .line 1663
    :cond_86
    iget-object v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->datcListenerBinder:Landroid/os/IBinder;

    if-nez v1, :cond_91

    .line 1664
    new-instance v1, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$3;

    invoke-direct {v1, p0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$3;-><init>(Lcom/gen5w/launcher/svc/DirectCarServiceBridge;)V

    iput-object v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->datcListenerBinder:Landroid/os/IBinder;

    .line 1711
    :cond_91
    const-string v1, "com.hkmc.datc.IDATCService"

    const-string v2, "registerDATCListener"

    invoke-direct {p0, v1, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->resolveTxByName(Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;

    move-result-object v1

    .line 1712
    if-eqz v1, :cond_12

    .line 1713
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    .line 1714
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    :try_end_a2
    .catch Ljava/lang/Throwable; {:try_start_70 .. :try_end_a2} :catch_c5
    .catchall {:try_start_70 .. :try_end_a2} :catchall_d0

    move-result-object v3

    .line 1716
    :try_start_a3
    const-string v4, "com.hkmc.datc.IDATCService"

    invoke-virtual {v2, v4}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 1717
    iget-object v4, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->datcListenerBinder:Landroid/os/IBinder;

    invoke-virtual {v2, v4}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 1718
    iget-object v4, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->datcListenerToken:Landroid/os/IBinder;

    invoke-virtual {v2, v4}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 1719
    iget v1, v1, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;->code:I

    const/4 v4, 0x0

    invoke-interface {v0, v1, v2, v3, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 1720
    invoke-virtual {v3}, Landroid/os/Parcel;->readException()V

    .line 1721
    iput-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->registeredDatcService:Landroid/os/IBinder;
    :try_end_bd
    .catchall {:try_start_a3 .. :try_end_bd} :catchall_c8

    .line 1723
    :try_start_bd
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 1724
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    goto/16 :goto_12

    .line 1726
    :catch_c5
    move-exception v0

    goto/16 :goto_12

    .line 1723
    :catchall_c8
    move-exception v0

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 1724
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 1725
    throw v0
    :try_end_d0
    .catch Ljava/lang/Throwable; {:try_start_bd .. :try_end_d0} :catch_c5
    .catchall {:try_start_bd .. :try_end_d0} :catchall_d0

    .line 1633
    :catchall_d0
    move-exception v0

    monitor-exit p0

    throw v0

    .line 1656
    :catch_d3
    move-exception v1

    goto :goto_70

    .line 1652
    :catch_d5
    move-exception v2

    goto :goto_65
.end method

.method private declared-synchronized ensureVrSignalsEnabled()V
    .registers 9

    .prologue
    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 1207
    monitor-enter p0

    :try_start_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 1208
    iget-wide v4, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->lastVrSignalsEnableMs:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0xfa0

    cmp-long v2, v2, v4

    if-lez v2, :cond_6d

    move v3, v1

    .line 1209
    :goto_11
    const-string v2, "com.hkmc.vr"

    const-string v4, "com.hkmc.vr.IVRService"

    const-string v5, "All_Window_Req"

    const/4 v6, 0x1

    invoke-direct {p0, v2, v4, v5, v6}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntWrite1(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v2

    .line 1210
    const-string v4, "com.hkmc.vr"

    const-string v5, "com.hkmc.vr.IVRService"

    const-string v6, "All_Sunroof_Req"

    const/4 v7, 0x1

    invoke-direct {p0, v4, v5, v6, v7}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntWrite1(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v4

    if-nez v4, :cond_2b

    if-eqz v2, :cond_6f

    :cond_2b
    move v2, v1

    .line 1211
    :goto_2c
    const-string v4, "com.hkmc.vr"

    const-string v5, "com.hkmc.vr.IVRService"

    const-string v6, "All_PTGCNTL_Req"

    const/4 v7, 0x1

    invoke-direct {p0, v4, v5, v6, v7}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntWrite1(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v4

    if-nez v4, :cond_3b

    if-eqz v2, :cond_71

    :cond_3b
    move v2, v1

    .line 1212
    :goto_3c
    const-string v4, "com.hkmc.vr"

    const-string v5, "com.hkmc.vr.IVRService"

    const-string v6, "All_TrunkTl_Req"

    const/4 v7, 0x1

    invoke-direct {p0, v4, v5, v6, v7}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntWrite1(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v4

    if-nez v4, :cond_4b

    if-eqz v2, :cond_73

    :cond_4b
    move v2, v1

    .line 1213
    :goto_4c
    const-string v4, "com.hkmc.vr"

    const-string v5, "com.hkmc.vr.IVRService"

    const-string v6, "set_TxSignal_Exist_Req"

    const/4 v7, 0x1

    invoke-direct {p0, v4, v5, v6, v7}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntWrite1(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v4

    if-nez v4, :cond_5b

    if-eqz v2, :cond_5c

    :cond_5b
    move v0, v1

    .line 1214
    :cond_5c
    if-eqz v0, :cond_6b

    .line 1215
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->lastVrSignalsEnableMs:J

    .line 1216
    if-eqz v3, :cond_6b

    .line 1217
    const-wide/16 v0, 0x32

    invoke-static {v0, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->sleepQuietly(J)V
    :try_end_6b
    .catchall {:try_start_3 .. :try_end_6b} :catchall_75

    .line 1220
    :cond_6b
    monitor-exit p0

    return-void

    :cond_6d
    move v3, v0

    .line 1208
    goto :goto_11

    :cond_6f
    move v2, v0

    .line 1210
    goto :goto_2c

    :cond_71
    move v2, v0

    .line 1211
    goto :goto_3c

    :cond_73
    move v2, v0

    .line 1212
    goto :goto_4c

    .line 1207
    :catchall_75
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private executeCommandInternal(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;"
        }
    .end annotation

    .prologue
    .line 753
    const-string v0, "door_lock"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    const-string v0, "door_unlock"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    const-string v0, "door_lock_toggle"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_68

    .line 754
    :cond_18
    const-string v0, "door_lock"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_36

    const-string v0, "door_lock_toggle"

    .line 755
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5e

    const-string v0, "1"

    const-string v1, "door.lock_state"

    invoke-interface {p3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5e

    :cond_36
    const/4 v0, 0x1

    .line 756
    :goto_37
    const-string v1, "com.hkmc.micom.bcm"

    const-string v2, "com.hkmc.bcm.IBCMService"

    const-string v3, "lockDoor"

    invoke-direct {p0, v1, v2, v3, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callBoolWrite1(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    .line 757
    if-eqz v2, :cond_51

    .line 758
    if-eqz v0, :cond_60

    const/4 v1, 0x0

    :goto_46
    iput v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmLockState:I

    .line 759
    const-string v1, "com.hkmc.micom.bcm"

    const-string v3, "com.hkmc.bcm.IBCMService"

    const-string v4, "getDoorLockStatus"

    invoke-direct {p0, v1, v3, v4}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callVoidNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    .line 761
    :cond_51
    new-instance v1, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    if-eqz v2, :cond_65

    if-eqz v0, :cond_62

    const-string v0, "Doors LOCKED"

    :goto_59
    invoke-direct {v1, v2, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    move-object v0, v1

    .line 1173
    :goto_5d
    return-object v0

    .line 755
    :cond_5e
    const/4 v0, 0x0

    goto :goto_37

    .line 758
    :cond_60
    const/4 v1, 0x1

    goto :goto_46

    .line 761
    :cond_62
    const-string v0, "Doors UNLOCKED"

    goto :goto_59

    :cond_65
    const-string v0, "BCM lockDoor unavailable"

    goto :goto_59

    .line 763
    :cond_68
    const-string v0, "door_open_all"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_78

    const-string v0, "door_close_all"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b7

    .line 764
    :cond_78
    const-string v0, "door_open_all"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 765
    const-string v0, "0"

    const-string v1, "gear.park"

    invoke-interface {p3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_95

    .line 766
    new-instance v0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    const/4 v1, 0x0

    const-string v2, "Refused: Car must be in PARK for power doors"

    invoke-direct {v0, v1, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    goto :goto_5d

    .line 768
    :cond_95
    const-string v1, "com.hkmc.micom.usm"

    const-string v3, "com.hkmc.usm.IUSMService"

    const-string v4, "setDoor_AllPowerDoorOpen"

    if-eqz v2, :cond_af

    const/4 v0, 0x1

    :goto_9e
    invoke-direct {p0, v1, v3, v4, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntWrite1(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v3

    .line 769
    new-instance v1, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    if-eqz v3, :cond_b4

    if-eqz v2, :cond_b1

    const-string v0, "Power Doors Opening"

    :goto_aa
    invoke-direct {v1, v3, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    move-object v0, v1

    goto :goto_5d

    .line 768
    :cond_af
    const/4 v0, 0x2

    goto :goto_9e

    .line 769
    :cond_b1
    const-string v0, "Power Doors Closing"

    goto :goto_aa

    :cond_b4
    const-string v0, "USM Power Doors unavailable"

    goto :goto_aa

    .line 773
    :cond_b7
    const-string v0, "trunk_open"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_cf

    const-string v0, "trunk_close"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_cf

    const-string v0, "trunk_toggle"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_178

    .line 774
    :cond_cf
    const-string v0, "1"

    const-string v1, "trunk.open"

    invoke-interface {p3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e2

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmTrunkOpen:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_111

    :cond_e2
    const/4 v0, 0x1

    .line 775
    :goto_e3
    const-string v1, "trunk_open"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f5

    const-string v1, "trunk_toggle"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_113

    if-nez v0, :cond_113

    :cond_f5
    const/4 v0, 0x1

    move v1, v0

    .line 776
    :goto_f7
    if-nez v1, :cond_116

    const-string v0, "0"

    const-string v2, "gear.park"

    invoke-interface {p3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_116

    .line 777
    new-instance v0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    const/4 v1, 0x0

    const-string v2, "Refused: Put car in PARK for Trunk/Hatch"

    invoke-direct {v0, v1, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    goto/16 :goto_5d

    .line 774
    :cond_111
    const/4 v0, 0x0

    goto :goto_e3

    .line 775
    :cond_113
    const/4 v0, 0x0

    move v1, v0

    goto :goto_f7

    .line 779
    :cond_116
    if-eqz v1, :cond_130

    const-string v0, "0"

    const-string v2, "gear.park"

    invoke-interface {p3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_130

    .line 780
    new-instance v0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    const/4 v1, 0x0

    const-string v2, "Refused: Car must be in PARK to open Trunk"

    invoke-direct {v0, v1, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    goto/16 :goto_5d

    .line 782
    :cond_130
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->ensureVrSignalsEnabled()V

    .line 784
    const-string v2, "com.hkmc.vr"

    const-string v3, "com.hkmc.vr.IVRService"

    const-string v4, "set_PTGCNTL_Cmd_AVN"

    if-eqz v1, :cond_16c

    const/4 v0, 0x1

    :goto_13c
    invoke-direct {p0, v2, v3, v4, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntWrite1(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v0

    .line 785
    if-nez v0, :cond_14f

    .line 786
    const-string v2, "com.hkmc.vr"

    const-string v3, "com.hkmc.vr.IVRService"

    const-string v4, "set_TrunkTlgt_Cmd_AVN"

    if-eqz v1, :cond_16e

    const/4 v0, 0x1

    :goto_14b
    invoke-direct {p0, v2, v3, v4, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntWrite1(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v0

    .line 788
    :cond_14f
    if-nez v0, :cond_15e

    .line 789
    const-string v2, "com.hkmc.micom.usm"

    const-string v3, "com.hkmc.usm.IUSMService"

    const-string v4, "setDoor_PowerTrunk"

    if-eqz v1, :cond_170

    const/4 v0, 0x1

    :goto_15a
    invoke-direct {p0, v2, v3, v4, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntWrite1(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v0

    .line 791
    :cond_15e
    new-instance v2, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    if-eqz v0, :cond_175

    .line 792
    if-eqz v1, :cond_172

    const-string v1, "Trunk / Hatch OPEN requested"

    .line 793
    :goto_166
    invoke-direct {v2, v0, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    move-object v0, v2

    .line 791
    goto/16 :goto_5d

    .line 784
    :cond_16c
    const/4 v0, 0x0

    goto :goto_13c

    .line 786
    :cond_16e
    const/4 v0, 0x2

    goto :goto_14b

    .line 789
    :cond_170
    const/4 v0, 0x0

    goto :goto_15a

    .line 792
    :cond_172
    const-string v1, "Trunk / Hatch CLOSE requested"

    goto :goto_166

    .line 793
    :cond_175
    const-string v1, "Trunk / PTG command unavailable"

    goto :goto_166

    .line 795
    :cond_178
    const-string v0, "trunk_height_set"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b9

    .line 796
    const/4 v0, 0x0

    const/4 v1, 0x4

    const/4 v2, 0x4

    invoke-static {p2, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->parseIntSafe(Ljava/lang/String;I)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 797
    const-string v1, "com.hkmc.micom.usm"

    const-string v2, "com.hkmc.usm.IUSMService"

    const-string v3, "setDoor_TrunkOpeningHeight"

    invoke-direct {p0, v1, v2, v3, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntWrite1(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v2

    .line 798
    new-instance v1, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    if-eqz v2, :cond_1b6

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Trunk Height -> Level "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1b0
    invoke-direct {v1, v2, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    move-object v0, v1

    goto/16 :goto_5d

    :cond_1b6
    const-string v0, "USM Trunk Height unavailable"

    goto :goto_1b0

    .line 800
    :cond_1b9
    const-string v0, "trunk_speed_set"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_202

    .line 801
    const/4 v0, 0x0

    const/4 v1, 0x2

    const/4 v2, 0x1

    invoke-static {p2, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->parseIntSafe(Ljava/lang/String;I)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 802
    const-string v1, "com.hkmc.micom.usm"

    const-string v2, "com.hkmc.usm.IUSMService"

    const-string v3, "setDoor_PowerTrunkSpeed"

    invoke-direct {p0, v1, v2, v3, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntWrite1(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v2

    .line 803
    new-instance v1, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    if-eqz v2, :cond_1ff

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Trunk Speed -> "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/4 v4, 0x1

    if-ne v0, v4, :cond_1fc

    const-string v0, "Normal"

    :goto_1ee
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1f6
    invoke-direct {v1, v2, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    move-object v0, v1

    goto/16 :goto_5d

    :cond_1fc
    const-string v0, "Fast"

    goto :goto_1ee

    :cond_1ff
    const-string v0, "USM Speed unavailable"

    goto :goto_1f6

    .line 813
    :cond_202
    const-string v0, "window_all_open"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_214

    .line 814
    const/4 v0, 0x4

    const/4 v1, 0x6

    const-string v2, "All Windows Full DOWN"

    invoke-direct {p0, v0, v1, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->setAllWindows(IILjava/lang/String;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    move-result-object v0

    goto/16 :goto_5d

    .line 816
    :cond_214
    const-string v0, "window_all_close"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_226

    .line 817
    const/4 v0, 0x1

    const/4 v1, 0x5

    const-string v2, "All Windows Full UP"

    invoke-direct {p0, v0, v1, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->setAllWindows(IILjava/lang/String;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    move-result-object v0

    goto/16 :goto_5d

    .line 819
    :cond_226
    const-string v0, "window_all_half"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_238

    .line 820
    const/4 v0, 0x0

    const/4 v1, 0x4

    const-string v2, "All Windows 50% Half-Open"

    invoke-direct {p0, v0, v1, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->setAllWindows(IILjava/lang/String;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    move-result-object v0

    goto/16 :goto_5d

    .line 822
    :cond_238
    const-string v0, "window_all_vent"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_246

    .line 823
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->vent()Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    move-result-object v0

    goto/16 :goto_5d

    .line 825
    :cond_246
    const-string v0, "window_fl_open"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_25e

    const-string v1, "set_DrvWDW_Cmd_AVN"

    const/4 v2, 0x6

    const/4 v3, 0x6

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v7, "Driver Window Full DOWN"

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->setSingleWindow(Ljava/lang/String;IIIIILjava/lang/String;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    move-result-object v0

    goto/16 :goto_5d

    .line 826
    :cond_25e
    const-string v0, "window_fl_close"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_276

    const-string v1, "set_DrvWDW_Cmd_AVN"

    const/4 v2, 0x5

    const/4 v3, 0x5

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v7, "Driver Window Full UP"

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->setSingleWindow(Ljava/lang/String;IIIIILjava/lang/String;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    move-result-object v0

    goto/16 :goto_5d

    .line 827
    :cond_276
    const-string v0, "window_fl_half"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_28e

    const-string v1, "set_DrvWDW_Cmd_AVN"

    const/4 v2, 0x4

    const/4 v3, 0x4

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v7, "Driver Window 50%"

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->setSingleWindow(Ljava/lang/String;IIIIILjava/lang/String;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    move-result-object v0

    goto/16 :goto_5d

    .line 828
    :cond_28e
    const-string v0, "window_fl_vent"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a6

    const-string v1, "set_DrvWDW_Cmd_AVN"

    const/4 v2, 0x3

    const/4 v3, 0x3

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v7, "Driver Window Vent 25%"

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->setSingleWindow(Ljava/lang/String;IIIIILjava/lang/String;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    move-result-object v0

    goto/16 :goto_5d

    .line 829
    :cond_2a6
    const-string v0, "window_fl_inch_up"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2be

    const-string v1, "set_DrvWDW_Cmd_AVN"

    const/4 v2, 0x1

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v7, "Driver Window Inch UP"

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->setSingleWindow(Ljava/lang/String;IIIIILjava/lang/String;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    move-result-object v0

    goto/16 :goto_5d

    .line 830
    :cond_2be
    const-string v0, "window_fl_inch_down"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2d6

    const-string v1, "set_DrvWDW_Cmd_AVN"

    const/4 v2, 0x2

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v7, "Driver Window Inch DOWN"

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->setSingleWindow(Ljava/lang/String;IIIIILjava/lang/String;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    move-result-object v0

    goto/16 :goto_5d

    .line 832
    :cond_2d6
    const-string v0, "window_fr_open"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2ee

    const-string v1, "set_AstWDW_Cmd_AVN"

    const/4 v2, 0x6

    const/4 v3, 0x0

    const/4 v4, 0x6

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v7, "Pass Window Full DOWN"

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->setSingleWindow(Ljava/lang/String;IIIIILjava/lang/String;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    move-result-object v0

    goto/16 :goto_5d

    .line 833
    :cond_2ee
    const-string v0, "window_fr_close"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_306

    const-string v1, "set_AstWDW_Cmd_AVN"

    const/4 v2, 0x5

    const/4 v3, 0x0

    const/4 v4, 0x5

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v7, "Pass Window Full UP"

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->setSingleWindow(Ljava/lang/String;IIIIILjava/lang/String;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    move-result-object v0

    goto/16 :goto_5d

    .line 834
    :cond_306
    const-string v0, "window_fr_half"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31e

    const-string v1, "set_AstWDW_Cmd_AVN"

    const/4 v2, 0x4

    const/4 v3, 0x0

    const/4 v4, 0x4

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v7, "Pass Window 50%"

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->setSingleWindow(Ljava/lang/String;IIIIILjava/lang/String;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    move-result-object v0

    goto/16 :goto_5d

    .line 835
    :cond_31e
    const-string v0, "window_fr_vent"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_336

    const-string v1, "set_AstWDW_Cmd_AVN"

    const/4 v2, 0x3

    const/4 v3, 0x0

    const/4 v4, 0x3

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v7, "Pass Window Vent 25%"

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->setSingleWindow(Ljava/lang/String;IIIIILjava/lang/String;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    move-result-object v0

    goto/16 :goto_5d

    .line 836
    :cond_336
    const-string v0, "window_fr_inch_up"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_34e

    const-string v1, "set_AstWDW_Cmd_AVN"

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v7, "Pass Window Inch UP"

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->setSingleWindow(Ljava/lang/String;IIIIILjava/lang/String;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    move-result-object v0

    goto/16 :goto_5d

    .line 837
    :cond_34e
    const-string v0, "window_fr_inch_down"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_366

    const-string v1, "set_AstWDW_Cmd_AVN"

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v7, "Pass Window Inch DOWN"

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->setSingleWindow(Ljava/lang/String;IIIIILjava/lang/String;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    move-result-object v0

    goto/16 :goto_5d

    .line 839
    :cond_366
    const-string v0, "window_rl_open"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_37e

    const-string v1, "set_RLWDW_Cmd_AVN"

    const/4 v2, 0x6

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x6

    const/4 v6, 0x0

    const-string v7, "Rear-L Window Full DOWN"

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->setSingleWindow(Ljava/lang/String;IIIIILjava/lang/String;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    move-result-object v0

    goto/16 :goto_5d

    .line 840
    :cond_37e
    const-string v0, "window_rl_close"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_396

    const-string v1, "set_RLWDW_Cmd_AVN"

    const/4 v2, 0x5

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x5

    const/4 v6, 0x0

    const-string v7, "Rear-L Window Full UP"

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->setSingleWindow(Ljava/lang/String;IIIIILjava/lang/String;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    move-result-object v0

    goto/16 :goto_5d

    .line 841
    :cond_396
    const-string v0, "window_rl_half"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3ae

    const-string v1, "set_RLWDW_Cmd_AVN"

    const/4 v2, 0x4

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x4

    const/4 v6, 0x0

    const-string v7, "Rear-L Window 50%"

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->setSingleWindow(Ljava/lang/String;IIIIILjava/lang/String;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    move-result-object v0

    goto/16 :goto_5d

    .line 842
    :cond_3ae
    const-string v0, "window_rl_vent"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3c6

    const-string v1, "set_RLWDW_Cmd_AVN"

    const/4 v2, 0x3

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x3

    const/4 v6, 0x0

    const-string v7, "Rear-L Window Vent 25%"

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->setSingleWindow(Ljava/lang/String;IIIIILjava/lang/String;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    move-result-object v0

    goto/16 :goto_5d

    .line 843
    :cond_3c6
    const-string v0, "window_rl_inch_up"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3de

    const-string v1, "set_RLWDW_Cmd_AVN"

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    const-string v7, "Rear-L Window Inch UP"

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->setSingleWindow(Ljava/lang/String;IIIIILjava/lang/String;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    move-result-object v0

    goto/16 :goto_5d

    .line 844
    :cond_3de
    const-string v0, "window_rl_inch_down"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3f6

    const-string v1, "set_RLWDW_Cmd_AVN"

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x0

    const-string v7, "Rear-L Window Inch DOWN"

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->setSingleWindow(Ljava/lang/String;IIIIILjava/lang/String;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    move-result-object v0

    goto/16 :goto_5d

    .line 846
    :cond_3f6
    const-string v0, "window_rr_open"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_40e

    const-string v1, "set_RRWDW_Cmd_AVN"

    const/4 v2, 0x6

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x6

    const-string v7, "Rear-R Window Full DOWN"

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->setSingleWindow(Ljava/lang/String;IIIIILjava/lang/String;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    move-result-object v0

    goto/16 :goto_5d

    .line 847
    :cond_40e
    const-string v0, "window_rr_close"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_426

    const-string v1, "set_RRWDW_Cmd_AVN"

    const/4 v2, 0x5

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x5

    const-string v7, "Rear-R Window Full UP"

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->setSingleWindow(Ljava/lang/String;IIIIILjava/lang/String;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    move-result-object v0

    goto/16 :goto_5d

    .line 848
    :cond_426
    const-string v0, "window_rr_half"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_43e

    const-string v1, "set_RRWDW_Cmd_AVN"

    const/4 v2, 0x4

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x4

    const-string v7, "Rear-R Window 50%"

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->setSingleWindow(Ljava/lang/String;IIIIILjava/lang/String;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    move-result-object v0

    goto/16 :goto_5d

    .line 849
    :cond_43e
    const-string v0, "window_rr_vent"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_456

    const-string v1, "set_RRWDW_Cmd_AVN"

    const/4 v2, 0x3

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x3

    const-string v7, "Rear-R Window Vent 25%"

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->setSingleWindow(Ljava/lang/String;IIIIILjava/lang/String;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    move-result-object v0

    goto/16 :goto_5d

    .line 850
    :cond_456
    const-string v0, "window_rr_inch_up"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_46e

    const-string v1, "set_RRWDW_Cmd_AVN"

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    const-string v7, "Rear-R Window Inch UP"

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->setSingleWindow(Ljava/lang/String;IIIIILjava/lang/String;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    move-result-object v0

    goto/16 :goto_5d

    .line 851
    :cond_46e
    const-string v0, "window_rr_inch_down"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_486

    const-string v1, "set_RRWDW_Cmd_AVN"

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x2

    const-string v7, "Rear-R Window Inch DOWN"

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->setSingleWindow(Ljava/lang/String;IIIIILjava/lang/String;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    move-result-object v0

    goto/16 :goto_5d

    .line 853
    :cond_486
    const-string v0, "sunroof_open"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_496

    const-string v0, "sunroof_close"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_50b

    .line 854
    :cond_496
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->ensureVrSignalsEnabled()V

    .line 855
    const-string v0, "com.hkmc.vr"

    const-string v1, "com.hkmc.vr.IVRService"

    const-string v2, "get_VR_Sunroof_Option"

    const/4 v3, 0x0

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object v2

    .line 857
    const-string v0, "sunroof_open"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4fd

    const/4 v0, 0x1

    .line 858
    :goto_4ad
    const-string v1, "com.hkmc.vr"

    const-string v3, "com.hkmc.vr.IVRService"

    const-string v4, "set_Glass_Cmd_AVN"

    invoke-direct {p0, v1, v3, v4, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntWrite1(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v1

    .line 859
    const-string v3, "com.hkmc.vr"

    const-string v4, "com.hkmc.vr.IVRService"

    const-string v5, "set_Sunroof_Cmd_AVN"

    invoke-direct {p0, v3, v4, v5, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntWrite1(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v3

    .line 860
    if-nez v1, :cond_4c5

    if-eqz v3, :cond_4ff

    :cond_4c5
    const/4 v1, 0x1

    move v3, v1

    .line 861
    :goto_4c7
    if-eqz v2, :cond_502

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-nez v1, :cond_502

    .line 862
    const-string v1, " (MICOM SunroofOpt=0; Vision Roof has fixed glass)"

    .line 864
    :goto_4d1
    new-instance v2, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    if-eqz v3, :cond_508

    .line 865
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Sunroof "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/4 v5, 0x1

    if-ne v0, v5, :cond_505

    const-string v0, "OPEN"

    :goto_4e5
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " sent"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 866
    :goto_4f7
    invoke-direct {v2, v3, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    move-object v0, v2

    .line 864
    goto/16 :goto_5d

    .line 857
    :cond_4fd
    const/4 v0, 0x2

    goto :goto_4ad

    .line 860
    :cond_4ff
    const/4 v1, 0x0

    move v3, v1

    goto :goto_4c7

    .line 863
    :cond_502
    const-string v1, ""

    goto :goto_4d1

    .line 865
    :cond_505
    const-string v0, "CLOSE"

    goto :goto_4e5

    .line 866
    :cond_508
    const-string v0, "Sunroof command unavailable"

    goto :goto_4f7

    .line 868
    :cond_50b
    const-string v0, "sunshade_open"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_51b

    const-string v0, "sunshade_close"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_57d

    .line 869
    :cond_51b
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->ensureVrSignalsEnabled()V

    .line 870
    const-string v0, "com.hkmc.vr"

    const-string v1, "com.hkmc.vr.IVRService"

    const-string v2, "get_VR_Sunroof_Option"

    const/4 v3, 0x0

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object v1

    .line 872
    const-string v0, "sunshade_open"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_572

    const/4 v0, 0x1

    .line 873
    :goto_532
    const-string v2, "com.hkmc.vr"

    const-string v3, "com.hkmc.vr.IVRService"

    const-string v4, "set_Blind_Cmd_AVN"

    invoke-direct {p0, v2, v3, v4, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntWrite1(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v3

    .line 874
    if-eqz v1, :cond_574

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-nez v1, :cond_574

    .line 875
    const-string v1, " (MICOM SunroofOpt=0; Vision Roof shade may be switch-only)"

    .line 877
    :goto_546
    new-instance v2, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    if-eqz v3, :cond_57a

    .line 878
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Sunshade "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/4 v5, 0x1

    if-ne v0, v5, :cond_577

    const-string v0, "OPEN"

    :goto_55a
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " sent"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 879
    :goto_56c
    invoke-direct {v2, v3, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    move-object v0, v2

    .line 877
    goto/16 :goto_5d

    .line 872
    :cond_572
    const/4 v0, 0x2

    goto :goto_532

    .line 876
    :cond_574
    const-string v1, ""

    goto :goto_546

    .line 878
    :cond_577
    const-string v0, "CLOSE"

    goto :goto_55a

    .line 879
    :cond_57a
    const-string v0, "Sunshade command unavailable"

    goto :goto_56c

    .line 884
    :cond_57d
    const-string v0, "climate_auto_power_toggle"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_62a

    .line 885
    const-string v0, "1"

    const-string v1, "climate.on"

    invoke-interface {p3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5b7

    .line 886
    const/16 v0, 0x33

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcSetFront(II)Z

    move-result v0

    if-nez v0, :cond_5a5

    const/4 v0, 0x5

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcSetVr(III)Z

    move-result v0

    if-eqz v0, :cond_5b2

    :cond_5a5
    const/4 v0, 0x1

    .line 887
    :goto_5a6
    new-instance v2, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    if-eqz v0, :cond_5b4

    const-string v1, "Climate OFF"

    :goto_5ac
    invoke-direct {v2, v0, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    move-object v0, v2

    goto/16 :goto_5d

    .line 886
    :cond_5b2
    const/4 v0, 0x0

    goto :goto_5a6

    .line 887
    :cond_5b4
    const-string v1, "DATC unavailable"

    goto :goto_5ac

    .line 889
    :cond_5b7
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5f3

    const/4 v0, 0x1

    .line 890
    :goto_5be
    const/16 v1, 0x8

    const/4 v2, 0x0

    invoke-direct {p0, v1, v0, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcSetVr(III)Z

    move-result v1

    if-nez v1, :cond_5cf

    const/16 v1, 0x8

    invoke-direct {p0, v1, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcSetFront(II)Z

    move-result v1

    if-eqz v1, :cond_603

    :cond_5cf
    const/4 v1, 0x1

    .line 891
    :goto_5d0
    if-nez v1, :cond_608

    .line 892
    const/4 v0, 0x1

    const/16 v1, 0x8

    iget v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->lastKnownFanStep:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    .line 893
    const/4 v1, 0x5

    const/4 v2, 0x0

    invoke-direct {p0, v1, v0, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcSetVr(III)Z

    move-result v2

    .line 894
    new-instance v1, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    if-eqz v2, :cond_605

    const-string v0, "Climate ON (AUTO unavailable)"

    :goto_5ed
    invoke-direct {v1, v2, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    move-object v0, v1

    goto/16 :goto_5d

    .line 889
    :cond_5f3
    const/4 v0, 0x1

    const/4 v1, 0x3

    const/4 v2, 0x1

    invoke-static {p2, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->parseIntSafe(Ljava/lang/String;I)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_5be

    .line 890
    :cond_603
    const/4 v1, 0x0

    goto :goto_5d0

    .line 894
    :cond_605
    const-string v0, "DATC unavailable"

    goto :goto_5ed

    .line 896
    :cond_608
    new-instance v1, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    const/4 v2, 0x1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Climate AUTO ON (Lvl "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ")"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    move-object v0, v1

    goto/16 :goto_5d

    .line 898
    :cond_62a
    const-string v0, "climate_toggle"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_642

    const-string v0, "climate_on"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_642

    const-string v0, "climate_off"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6aa

    .line 899
    :cond_642
    const-string v0, "climate_off"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_660

    const-string v0, "climate_toggle"

    .line 900
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_688

    const-string v0, "1"

    const-string v1, "climate.on"

    invoke-interface {p3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_688

    :cond_660
    const/4 v0, 0x1

    move v1, v0

    .line 901
    :goto_662
    if-eqz v1, :cond_68b

    const/4 v0, 0x0

    .line 902
    :goto_665
    if-eqz v1, :cond_69d

    .line 903
    const/16 v0, 0x33

    const/4 v2, 0x0

    invoke-direct {p0, v0, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcSetFront(II)Z

    move-result v0

    if-nez v0, :cond_679

    const/4 v0, 0x5

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct {p0, v0, v2, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcSetVr(III)Z

    move-result v0

    if-eqz v0, :cond_69b

    :cond_679
    const/4 v0, 0x1

    .line 905
    :goto_67a
    new-instance v2, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    if-eqz v0, :cond_6a7

    if-eqz v1, :cond_6a4

    const-string v1, "Climate OFF"

    :goto_682
    invoke-direct {v2, v0, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    move-object v0, v2

    goto/16 :goto_5d

    .line 900
    :cond_688
    const/4 v0, 0x0

    move v1, v0

    goto :goto_662

    .line 901
    :cond_68b
    const/4 v0, 0x1

    const/16 v2, 0x8

    iget v3, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->lastKnownFanStep:I

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_665

    .line 903
    :cond_69b
    const/4 v0, 0x0

    goto :goto_67a

    .line 904
    :cond_69d
    const/4 v2, 0x5

    const/4 v3, 0x0

    invoke-direct {p0, v2, v0, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcSetVr(III)Z

    move-result v0

    goto :goto_67a

    .line 905
    :cond_6a4
    const-string v1, "Climate ON"

    goto :goto_682

    :cond_6a7
    const-string v1, "DATC unavailable"

    goto :goto_682

    .line 907
    :cond_6aa
    const-string v0, "climate_auto_toggle"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6ca

    const-string v0, "climate_auto_on"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6ca

    const-string v0, "climate_auto_off"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6ca

    const-string v0, "climate_auto_set"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_746

    .line 908
    :cond_6ca
    const-string v0, "climate_auto_off"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6f3

    const/4 v0, 0x0

    .line 912
    :goto_6d3
    const/16 v1, 0x8

    const/4 v2, 0x0

    invoke-direct {p0, v1, v0, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcSetVr(III)Z

    move-result v1

    if-nez v1, :cond_6e4

    const/16 v1, 0x8

    invoke-direct {p0, v1, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcSetFront(II)Z

    move-result v1

    if-eqz v1, :cond_727

    :cond_6e4
    const/4 v1, 0x1

    .line 913
    :goto_6e5
    new-instance v2, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    if-eqz v1, :cond_743

    if-nez v0, :cond_729

    const-string v0, "Climate AUTO OFF"

    :goto_6ed
    invoke-direct {v2, v1, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    move-object v0, v2

    goto/16 :goto_5d

    .line 909
    :cond_6f3
    const-string v0, "climate_auto_on"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6fd

    const/4 v0, 0x1

    goto :goto_6d3

    .line 910
    :cond_6fd
    const-string v0, "climate_auto_set"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_715

    const/4 v0, 0x0

    const/4 v1, 0x3

    const/4 v2, 0x1

    invoke-static {p2, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->parseIntSafe(Ljava/lang/String;I)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_6d3

    .line 911
    :cond_715
    const-string v0, "1"

    const-string v1, "climate.auto"

    invoke-interface {p3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_725

    const/4 v0, 0x0

    goto :goto_6d3

    :cond_725
    const/4 v0, 0x1

    goto :goto_6d3

    .line 912
    :cond_727
    const/4 v1, 0x0

    goto :goto_6e5

    .line 913
    :cond_729
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Climate AUTO ON (Lvl "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ")"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_6ed

    :cond_743
    const-string v0, "DATC unavailable"

    goto :goto_6ed

    .line 915
    :cond_746
    const-string v0, "climate_ac_toggle"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_75e

    const-string v0, "climate_ac_on"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_75e

    const-string v0, "climate_ac_off"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7c6

    .line 916
    :cond_75e
    const-string v0, "climate_ac_on"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_77c

    const-string v0, "climate_ac_toggle"

    .line 917
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7b7

    const-string v0, "1"

    const-string v1, "climate.ac"

    invoke-interface {p3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7b7

    :cond_77c
    const/4 v0, 0x1

    move v1, v0

    .line 918
    :goto_77e
    const/16 v2, 0x9

    if-eqz v1, :cond_7ba

    const/4 v0, 0x1

    :goto_783
    const/4 v3, 0x0

    invoke-direct {p0, v2, v0, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcSetVr(III)Z

    move-result v0

    if-nez v0, :cond_795

    const/16 v2, 0x9

    if-eqz v1, :cond_7bc

    const/4 v0, 0x1

    :goto_78f
    invoke-direct {p0, v2, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcSetFront(II)Z

    move-result v0

    if-eqz v0, :cond_7be

    :cond_795
    const/4 v0, 0x1

    .line 919
    :goto_796
    new-instance v2, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    if-eqz v0, :cond_7c3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "A/C "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-eqz v1, :cond_7c0

    const-string v1, "ON"

    :goto_7a9
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_7b1
    invoke-direct {v2, v0, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    move-object v0, v2

    goto/16 :goto_5d

    .line 917
    :cond_7b7
    const/4 v0, 0x0

    move v1, v0

    goto :goto_77e

    .line 918
    :cond_7ba
    const/4 v0, 0x0

    goto :goto_783

    :cond_7bc
    const/4 v0, 0x0

    goto :goto_78f

    :cond_7be
    const/4 v0, 0x0

    goto :goto_796

    .line 919
    :cond_7c0
    const-string v1, "OFF"

    goto :goto_7a9

    :cond_7c3
    const-string v1, "DATC unavailable"

    goto :goto_7b1

    .line 921
    :cond_7c6
    const-string v0, "climate_heat_toggle"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7de

    const-string v0, "climate_heat_on"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7de

    const-string v0, "climate_heat_off"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_846

    .line 922
    :cond_7de
    const-string v0, "1"

    const-string v1, "climate.heat"

    invoke-interface {p3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7f1

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->lastKnownHeatState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_837

    :cond_7f1
    const/4 v0, 0x1

    .line 923
    :goto_7f2
    const-string v1, "climate_heat_on"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_804

    const-string v1, "climate_heat_toggle"

    .line 924
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_839

    if-nez v0, :cond_839

    :cond_804
    const/4 v0, 0x1

    move v2, v0

    .line 925
    :goto_806
    const/16 v1, 0x30

    if-eqz v2, :cond_83c

    const/4 v0, 0x1

    :goto_80b
    invoke-direct {p0, v1, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcSetFront(II)Z

    move-result v3

    .line 926
    if-eqz v3, :cond_816

    if-eqz v2, :cond_83e

    const/4 v0, 0x1

    :goto_814
    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->lastKnownHeatState:I

    .line 927
    :cond_816
    new-instance v1, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    if-eqz v3, :cond_843

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Cabin HEAT "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-eqz v2, :cond_840

    const-string v0, "ON"

    :goto_829
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_831
    invoke-direct {v1, v3, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    move-object v0, v1

    goto/16 :goto_5d

    .line 922
    :cond_837
    const/4 v0, 0x0

    goto :goto_7f2

    .line 924
    :cond_839
    const/4 v0, 0x0

    move v2, v0

    goto :goto_806

    .line 925
    :cond_83c
    const/4 v0, 0x0

    goto :goto_80b

    .line 926
    :cond_83e
    const/4 v0, 0x0

    goto :goto_814

    .line 927
    :cond_840
    const-string v0, "OFF"

    goto :goto_829

    :cond_843
    const-string v0, "DATC Heat unavailable"

    goto :goto_831

    .line 929
    :cond_846
    const-string v0, "climate_max_ac"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_893

    .line 930
    invoke-direct {p0, p3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->isCelsius(Ljava/util/Map;)Z

    move-result v1

    .line 931
    const/16 v0, 0x9

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-direct {p0, v0, v2, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcSetVr(III)Z

    move-result v2

    .line 932
    const/16 v0, 0xb

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-direct {p0, v0, v3, v4}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcSetVr(III)Z

    .line 933
    const/4 v0, 0x6

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-direct {p0, v0, v3, v4}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcSetVr(III)Z

    .line 934
    const/4 v0, 0x5

    const/16 v3, 0x9

    const/4 v4, 0x0

    invoke-direct {p0, v0, v3, v4}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcSetVr(III)Z

    .line 935
    const/4 v3, 0x1

    if-eqz v1, :cond_88a

    const-string v0, "17"

    :goto_873
    invoke-direct {p0, v3, v0, p3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->applyZoneTempValue(ZLjava/lang/String;Ljava/util/Map;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    .line 936
    const/4 v3, 0x0

    if-eqz v1, :cond_88d

    const-string v0, "17"

    :goto_87b
    invoke-direct {p0, v3, v0, p3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->applyZoneTempValue(ZLjava/lang/String;Ljava/util/Map;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    .line 937
    new-instance v1, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    if-eqz v2, :cond_890

    const-string v0, "MAX A/C Applied (LO + Max Fan)"

    :goto_884
    invoke-direct {v1, v2, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    move-object v0, v1

    goto/16 :goto_5d

    .line 935
    :cond_88a
    const-string v0, "62"

    goto :goto_873

    .line 936
    :cond_88d
    const-string v0, "62"

    goto :goto_87b

    .line 937
    :cond_890
    const-string v0, "DATC unavailable"

    goto :goto_884

    .line 939
    :cond_893
    const-string v0, "climate_max_defrost"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8d2

    .line 940
    invoke-direct {p0, p3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->isCelsius(Ljava/util/Map;)Z

    move-result v0

    .line 941
    const/16 v1, 0xa

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-direct {p0, v1, v2, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcSetVr(III)Z

    move-result v2

    .line 942
    const-string v1, "com.hkmc.vr"

    const-string v3, "com.hkmc.vr.IVRService"

    const-string v4, "set_RrDefogger_Cmd_AVN"

    const/4 v5, 0x1

    invoke-direct {p0, v1, v3, v4, v5}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntWrite1(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z

    .line 943
    const/4 v1, 0x5

    const/16 v3, 0x9

    const/4 v4, 0x0

    invoke-direct {p0, v1, v3, v4}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcSetVr(III)Z

    .line 944
    const/4 v1, 0x1

    if-eqz v0, :cond_8cc

    const-string v0, "30"

    :goto_8bd
    invoke-direct {p0, v1, v0, p3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->applyZoneTempValue(ZLjava/lang/String;Ljava/util/Map;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    .line 945
    new-instance v1, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    if-eqz v2, :cond_8cf

    const-string v0, "MAX Defrost Applied (Front + Rear)"

    :goto_8c6
    invoke-direct {v1, v2, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    move-object v0, v1

    goto/16 :goto_5d

    .line 944
    :cond_8cc
    const-string v0, "86"

    goto :goto_8bd

    .line 945
    :cond_8cf
    const-string v0, "DATC unavailable"

    goto :goto_8c6

    .line 947
    :cond_8d2
    const-string v0, "climate_recirc_toggle"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8ea

    const-string v0, "climate_recirc_on"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8ea

    const-string v0, "climate_fresh_air"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_92d

    .line 948
    :cond_8ea
    const-string v0, "climate_recirc_on"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_908

    const-string v0, "climate_recirc_toggle"

    .line 949
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_922

    const-string v0, "1"

    const-string v1, "climate.recirc"

    invoke-interface {p3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_922

    :cond_908
    const/4 v0, 0x1

    move v2, v0

    .line 950
    :goto_90a
    const/16 v1, 0xb

    if-eqz v2, :cond_925

    const/4 v0, 0x1

    :goto_90f
    const/4 v3, 0x0

    invoke-direct {p0, v1, v0, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcSetVr(III)Z

    move-result v3

    .line 951
    new-instance v1, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    if-eqz v3, :cond_92a

    if-eqz v2, :cond_927

    const-string v0, "Recirculate Air"

    :goto_91c
    invoke-direct {v1, v3, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    move-object v0, v1

    goto/16 :goto_5d

    .line 949
    :cond_922
    const/4 v0, 0x0

    move v2, v0

    goto :goto_90a

    .line 950
    :cond_925
    const/4 v0, 0x2

    goto :goto_90f

    .line 951
    :cond_927
    const-string v0, "Fresh Air Intake"

    goto :goto_91c

    :cond_92a
    const-string v0, "DATC unavailable"

    goto :goto_91c

    .line 953
    :cond_92d
    const-string v0, "climate_sync_toggle"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_945

    const-string v0, "climate_sync_on"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_945

    const-string v0, "climate_sync_off"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9ad

    .line 954
    :cond_945
    const-string v0, "climate_sync_on"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_963

    const-string v0, "climate_sync_toggle"

    .line 955
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_99e

    const-string v0, "1"

    const-string v1, "climate.sync"

    invoke-interface {p3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_99e

    :cond_963
    const/4 v0, 0x1

    move v1, v0

    .line 957
    :goto_965
    const/16 v2, 0x16

    if-eqz v1, :cond_9a1

    const/4 v0, 0x1

    :goto_96a
    const/4 v3, 0x0

    invoke-direct {p0, v2, v0, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcSetVr(III)Z

    move-result v0

    if-nez v0, :cond_97c

    const/16 v2, 0x16

    if-eqz v1, :cond_9a3

    const/4 v0, 0x1

    :goto_976
    invoke-direct {p0, v2, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcSetFront(II)Z

    move-result v0

    if-eqz v0, :cond_9a5

    :cond_97c
    const/4 v0, 0x1

    .line 958
    :goto_97d
    new-instance v2, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    if-eqz v0, :cond_9aa

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Dual-Zone SYNC "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-eqz v1, :cond_9a7

    const-string v1, "ON"

    :goto_990
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_998
    invoke-direct {v2, v0, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    move-object v0, v2

    goto/16 :goto_5d

    .line 955
    :cond_99e
    const/4 v0, 0x0

    move v1, v0

    goto :goto_965

    .line 957
    :cond_9a1
    const/4 v0, 0x2

    goto :goto_96a

    :cond_9a3
    const/4 v0, 0x2

    goto :goto_976

    :cond_9a5
    const/4 v0, 0x0

    goto :goto_97d

    .line 958
    :cond_9a7
    const-string v1, "OFF"

    goto :goto_990

    :cond_9aa
    const-string v1, "DATC unavailable"

    goto :goto_998

    .line 960
    :cond_9ad
    const-string v0, "climate_driver_only_toggle"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9c5

    const-string v0, "climate_driver_only_on"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9c5

    const-string v0, "climate_driver_only_off"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a1a

    .line 961
    :cond_9c5
    const-string v0, "climate_driver_only_on"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9e3

    const-string v0, "climate_driver_only_toggle"

    .line 962
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a0f

    const-string v0, "1"

    const-string v1, "climate.driver_only"

    invoke-interface {p3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a0f

    :cond_9e3
    const/4 v0, 0x1

    move v2, v0

    .line 963
    :goto_9e5
    const/16 v1, 0x18

    if-eqz v2, :cond_a12

    const/4 v0, 0x1

    :goto_9ea
    invoke-direct {p0, v1, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcSetFront(II)Z

    move-result v3

    .line 964
    new-instance v1, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    if-eqz v3, :cond_a17

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Driver Only "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-eqz v2, :cond_a14

    const-string v0, "ON"

    :goto_a01
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_a09
    invoke-direct {v1, v3, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    move-object v0, v1

    goto/16 :goto_5d

    .line 962
    :cond_a0f
    const/4 v0, 0x0

    move v2, v0

    goto :goto_9e5

    .line 963
    :cond_a12
    const/4 v0, 0x0

    goto :goto_9ea

    .line 964
    :cond_a14
    const-string v0, "OFF"

    goto :goto_a01

    :cond_a17
    const-string v0, "DATC unavailable"

    goto :goto_a09

    .line 966
    :cond_a1a
    const-string v0, "climate_front_defrost_toggle"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a32

    const-string v0, "climate_front_defrost_on"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a32

    const-string v0, "climate_front_defrost_off"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a88

    .line 967
    :cond_a32
    const-string v0, "climate_front_defrost_on"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a50

    const-string v0, "climate_front_defrost_toggle"

    .line 968
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a7d

    const-string v0, "1"

    const-string v1, "climate.front_defrost"

    invoke-interface {p3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a7d

    :cond_a50
    const/4 v0, 0x1

    move v2, v0

    .line 969
    :goto_a52
    const/16 v1, 0xa

    if-eqz v2, :cond_a80

    const/4 v0, 0x1

    :goto_a57
    const/4 v3, 0x0

    invoke-direct {p0, v1, v0, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcSetVr(III)Z

    move-result v3

    .line 970
    new-instance v1, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    if-eqz v3, :cond_a85

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Front Defrost "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-eqz v2, :cond_a82

    const-string v0, "ON"

    :goto_a6f
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_a77
    invoke-direct {v1, v3, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    move-object v0, v1

    goto/16 :goto_5d

    .line 968
    :cond_a7d
    const/4 v0, 0x0

    move v2, v0

    goto :goto_a52

    .line 969
    :cond_a80
    const/4 v0, 0x0

    goto :goto_a57

    .line 970
    :cond_a82
    const-string v0, "OFF"

    goto :goto_a6f

    :cond_a85
    const-string v0, "DATC unavailable"

    goto :goto_a77

    .line 972
    :cond_a88
    const-string v0, "climate_vent_cycle"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a98

    const-string v0, "climate_vent_set"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_afd

    .line 974
    :cond_a98
    const-string v0, "climate_vent_set"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ad5

    .line 975
    invoke-static {p2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->parseVentArg(Ljava/lang/String;)I

    move-result v0

    .line 980
    :goto_aa4
    const/4 v1, 0x6

    const/4 v2, 0x0

    invoke-direct {p0, v1, v0, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcSetVr(III)Z

    move-result v1

    if-nez v1, :cond_ab3

    const/4 v1, 0x6

    invoke-direct {p0, v1, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcSetFront(II)Z

    move-result v1

    if-eqz v1, :cond_af8

    :cond_ab3
    const/4 v1, 0x1

    .line 981
    :goto_ab4
    new-instance v2, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    if-eqz v1, :cond_afa

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Vent -> "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->ventModeName(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_acf
    invoke-direct {v2, v1, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    move-object v0, v2

    goto/16 :goto_5d

    .line 977
    :cond_ad5
    const-string v0, "climate.vent_mode"

    invoke-interface {p3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->parseIntSafe(Ljava/lang/String;I)I

    move-result v0

    .line 978
    const/4 v1, 0x1

    if-ne v0, v1, :cond_ae7

    const/4 v0, 0x2

    goto :goto_aa4

    :cond_ae7
    const/4 v1, 0x2

    if-ne v0, v1, :cond_aec

    const/4 v0, 0x3

    goto :goto_aa4

    :cond_aec
    const/4 v1, 0x3

    if-ne v0, v1, :cond_af1

    const/4 v0, 0x4

    goto :goto_aa4

    :cond_af1
    const/4 v1, 0x4

    if-ne v0, v1, :cond_af6

    const/4 v0, 0x5

    goto :goto_aa4

    :cond_af6
    const/4 v0, 0x1

    goto :goto_aa4

    .line 980
    :cond_af8
    const/4 v1, 0x0

    goto :goto_ab4

    .line 981
    :cond_afa
    const-string v0, "DATC unavailable"

    goto :goto_acf

    .line 983
    :cond_afd
    const-string v0, "climate_fan_up"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b15

    const-string v0, "climate_fan_down"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b15

    const-string v0, "climate_fan_set"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ba4

    .line 984
    :cond_b15
    const-string v0, "climate.fan_speed"

    invoke-interface {p3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->lastKnownFanStep:I

    invoke-static {v0, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->parseIntSafe(Ljava/lang/String;I)I

    move-result v0

    .line 986
    const-string v1, "climate_fan_set"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b62

    .line 987
    const/4 v1, 0x0

    const/16 v2, 0x8

    invoke-static {p2, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->parseIntSafe(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    move v1, v0

    .line 993
    :goto_b3b
    if-lez v1, :cond_b3f

    .line 994
    iput v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->lastKnownFanStep:I

    .line 996
    :cond_b3f
    if-nez v1, :cond_b84

    .line 997
    const/4 v0, 0x5

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct {p0, v0, v2, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcSetVr(III)Z

    move-result v0

    if-nez v0, :cond_b53

    const/16 v0, 0x33

    const/4 v2, 0x0

    invoke-direct {p0, v0, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcSetFront(II)Z

    move-result v0

    if-eqz v0, :cond_b82

    :cond_b53
    const/4 v0, 0x1

    .line 999
    :goto_b54
    new-instance v2, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    if-eqz v0, :cond_ba1

    if-nez v1, :cond_b8d

    const-string v1, "Climate Fan OFF"

    :goto_b5c
    invoke-direct {v2, v0, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    move-object v0, v2

    goto/16 :goto_5d

    .line 988
    :cond_b62
    const-string v1, "climate_fan_up"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b79

    .line 989
    const/16 v1, 0x8

    const/4 v2, 0x1

    add-int/lit8 v0, v0, 0x1

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    move v1, v0

    goto :goto_b3b

    .line 991
    :cond_b79
    const/4 v1, 0x0

    add-int/lit8 v0, v0, -0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    move v1, v0

    goto :goto_b3b

    .line 997
    :cond_b82
    const/4 v0, 0x0

    goto :goto_b54

    .line 998
    :cond_b84
    const/4 v0, 0x5

    add-int/lit8 v2, v1, 0x1

    const/4 v3, 0x0

    invoke-direct {p0, v0, v2, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcSetVr(III)Z

    move-result v0

    goto :goto_b54

    .line 999
    :cond_b8d
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Fan Speed -> "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_b5c

    :cond_ba1
    const-string v1, "DATC unavailable"

    goto :goto_b5c

    .line 1001
    :cond_ba4
    const-string v0, "climate_set_temp"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_bb7

    .line 1002
    const/4 v0, 0x1

    invoke-direct {p0, v0, p2, p3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->applyZoneTempValue(ZLjava/lang/String;Ljava/util/Map;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    move-result-object v0

    .line 1003
    const/4 v1, 0x0

    invoke-direct {p0, v1, p2, p3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->applyZoneTempValue(ZLjava/lang/String;Ljava/util/Map;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    goto/16 :goto_5d

    .line 1006
    :cond_bb7
    const-string v0, "climate_driver_temp_set"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_bc6

    .line 1007
    const/4 v0, 0x1

    invoke-direct {p0, v0, p2, p3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->applyZoneTempValue(ZLjava/lang/String;Ljava/util/Map;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    move-result-object v0

    goto/16 :goto_5d

    .line 1009
    :cond_bc6
    const-string v0, "climate_passenger_temp_set"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_bd5

    .line 1010
    const/4 v0, 0x0

    invoke-direct {p0, v0, p2, p3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->applyZoneTempValue(ZLjava/lang/String;Ljava/util/Map;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    move-result-object v0

    goto/16 :goto_5d

    .line 1012
    :cond_bd5
    const-string v0, "climate_driver_temp_up"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_be5

    const-string v0, "climate_driver_temp_down"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_bf2

    .line 1013
    :cond_be5
    const/4 v0, 0x1

    const-string v1, "climate_driver_temp_up"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    invoke-direct {p0, v0, v1, p3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->adjustZoneTemp(ZZLjava/util/Map;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    move-result-object v0

    goto/16 :goto_5d

    .line 1015
    :cond_bf2
    const-string v0, "climate_passenger_temp_up"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c02

    const-string v0, "climate_passenger_temp_down"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c0f

    .line 1016
    :cond_c02
    const/4 v0, 0x0

    const-string v1, "climate_passenger_temp_up"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    invoke-direct {p0, v0, v1, p3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->adjustZoneTemp(ZZLjava/util/Map;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    move-result-object v0

    goto/16 :goto_5d

    .line 1018
    :cond_c0f
    const-string v0, "climate_smart_vent_toggle"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c59

    .line 1019
    const-string v0, "1"

    const-string v1, "climate.smart_vent"

    invoke-interface {p3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c51

    const/4 v0, 0x1

    .line 1020
    :goto_c26
    const-string v1, "com.hkmc.micom.datc"

    const-string v2, "com.hkmc.datc.IDATCService"

    const-string v3, "setSmartVentilation"

    invoke-direct {p0, v1, v2, v3, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callBoolWrite1(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    .line 1021
    new-instance v1, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    if-eqz v2, :cond_c56

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Smart Vent "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-eqz v0, :cond_c53

    const-string v0, "ON"

    :goto_c43
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_c4b
    invoke-direct {v1, v2, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    move-object v0, v1

    goto/16 :goto_5d

    .line 1019
    :cond_c51
    const/4 v0, 0x0

    goto :goto_c26

    .line 1021
    :cond_c53
    const-string v0, "OFF"

    goto :goto_c43

    :cond_c56
    const-string v0, "DATC SmartVent unavailable"

    goto :goto_c4b

    .line 1023
    :cond_c59
    const-string v0, "climate_auto_defog_toggle"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ca3

    .line 1024
    const-string v0, "1"

    const-string v1, "climate.auto_defog"

    invoke-interface {p3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c9b

    const/4 v0, 0x1

    .line 1025
    :goto_c70
    const-string v1, "com.hkmc.micom.datc"

    const-string v2, "com.hkmc.datc.IDATCService"

    const-string v3, "setAutoDefogSystem"

    invoke-direct {p0, v1, v2, v3, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callBoolWrite1(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    .line 1026
    new-instance v1, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    if-eqz v2, :cond_ca0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Auto Defog "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-eqz v0, :cond_c9d

    const-string v0, "ON"

    :goto_c8d
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_c95
    invoke-direct {v1, v2, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    move-object v0, v1

    goto/16 :goto_5d

    .line 1024
    :cond_c9b
    const/4 v0, 0x0

    goto :goto_c70

    .line 1026
    :cond_c9d
    const-string v0, "OFF"

    goto :goto_c8d

    :cond_ca0
    const-string v0, "DATC AutoDefog unavailable"

    goto :goto_c95

    .line 1028
    :cond_ca3
    const-string v0, "climate_after_blow_toggle"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ced

    .line 1029
    const-string v0, "1"

    const-string v1, "climate.after_blow"

    invoke-interface {p3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_ce5

    const/4 v0, 0x1

    .line 1030
    :goto_cba
    const-string v1, "com.hkmc.micom.datc"

    const-string v2, "com.hkmc.datc.IDATCService"

    const-string v3, "setAfterBlow"

    invoke-direct {p0, v1, v2, v3, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callBoolWrite1(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    .line 1031
    new-instance v1, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    if-eqz v2, :cond_cea

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "After-Blow "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-eqz v0, :cond_ce7

    const-string v0, "ON"

    :goto_cd7
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_cdf
    invoke-direct {v1, v2, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    move-object v0, v1

    goto/16 :goto_5d

    .line 1029
    :cond_ce5
    const/4 v0, 0x0

    goto :goto_cba

    .line 1031
    :cond_ce7
    const-string v0, "OFF"

    goto :goto_cd7

    :cond_cea
    const-string v0, "DATC AfterBlow unavailable"

    goto :goto_cdf

    .line 1033
    :cond_ced
    const-string v0, "climate_air_clean_toggle"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d37

    .line 1034
    const-string v0, "1"

    const-string v1, "climate.air_clean"

    invoke-interface {p3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {p2, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->resolveToggleArg(Ljava/lang/String;Z)Z

    move-result v2

    .line 1035
    const/4 v1, 0x7

    if-eqz v2, :cond_d2f

    const/4 v0, 0x1

    :goto_d09
    const/4 v3, 0x0

    invoke-direct {p0, v1, v0, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcSetVr(III)Z

    move-result v3

    .line 1036
    new-instance v1, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    if-eqz v3, :cond_d34

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Air Cleaning "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-eqz v2, :cond_d31

    const-string v0, "ON"

    :goto_d21
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_d29
    invoke-direct {v1, v3, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    move-object v0, v1

    goto/16 :goto_5d

    .line 1035
    :cond_d2f
    const/4 v0, 0x0

    goto :goto_d09

    .line 1036
    :cond_d31
    const-string v0, "OFF"

    goto :goto_d21

    :cond_d34
    const-string v0, "DATC AirClean unavailable"

    goto :goto_d29

    .line 1038
    :cond_d37
    const-string v0, "rear_climate_toggle"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d4f

    const-string v0, "rear_climate_on"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d4f

    const-string v0, "rear_climate_off"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_da1

    .line 1039
    :cond_d4f
    const-string v0, "rear_climate_on"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d6d

    const-string v0, "rear_climate_toggle"

    .line 1040
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d99

    const-string v0, "1"

    const-string v1, "climate.rear_on"

    invoke-interface {p3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d99

    :cond_d6d
    const/4 v0, 0x1

    .line 1041
    :goto_d6e
    const-string v1, "com.hkmc.micom.datc"

    const-string v2, "com.hkmc.datc.IDATCService"

    const-string v3, "setRearOnOff"

    invoke-direct {p0, v1, v2, v3, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callBoolWrite1(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    .line 1042
    new-instance v1, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    if-eqz v2, :cond_d9e

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Rear Climate "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-eqz v0, :cond_d9b

    const-string v0, "ON"

    :goto_d8b
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_d93
    invoke-direct {v1, v2, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    move-object v0, v1

    goto/16 :goto_5d

    .line 1040
    :cond_d99
    const/4 v0, 0x0

    goto :goto_d6e

    .line 1042
    :cond_d9b
    const-string v0, "OFF"

    goto :goto_d8b

    :cond_d9e
    const-string v0, "DATC Rear unavailable"

    goto :goto_d93

    .line 1044
    :cond_da1
    const-string v0, "rear_climate_auto_toggle"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_de4

    .line 1045
    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->lastRearAutoState:Z

    invoke-static {p2, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->resolveToggleArg(Ljava/lang/String;Z)Z

    move-result v0

    .line 1046
    const-string v1, "com.hkmc.micom.datc"

    const-string v2, "com.hkmc.datc.IDATCService"

    const-string v3, "setRearAutoDisp"

    invoke-direct {p0, v1, v2, v3, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callBoolWrite1(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    .line 1047
    if-eqz v2, :cond_dbd

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->lastRearAutoState:Z

    .line 1048
    :cond_dbd
    new-instance v1, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    if-eqz v2, :cond_de1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Rear Climate AUTO "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-eqz v0, :cond_dde

    const-string v0, "ON"

    :goto_dd0
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_dd8
    invoke-direct {v1, v2, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    move-object v0, v1

    goto/16 :goto_5d

    :cond_dde
    const-string v0, "OFF"

    goto :goto_dd0

    :cond_de1
    const-string v0, "DATC Rear unavailable"

    goto :goto_dd8

    .line 1050
    :cond_de4
    const-string v0, "rear_climate_lock_toggle"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e2d

    .line 1051
    const-string v0, "1"

    const-string v1, "climate.rear_lock"

    invoke-interface {p3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {p2, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->resolveToggleArg(Ljava/lang/String;Z)Z

    move-result v0

    .line 1052
    const-string v1, "com.hkmc.micom.datc"

    const-string v2, "com.hkmc.datc.IDATCService"

    const-string v3, "setRearLockStatus"

    invoke-direct {p0, v1, v2, v3, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callBoolWrite1(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    .line 1053
    new-instance v1, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    if-eqz v2, :cond_e2a

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Rear Controls Lock "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-eqz v0, :cond_e27

    const-string v0, "ON"

    :goto_e19
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_e21
    invoke-direct {v1, v2, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    move-object v0, v1

    goto/16 :goto_5d

    :cond_e27
    const-string v0, "OFF"

    goto :goto_e19

    :cond_e2a
    const-string v0, "DATC Rear Lock unavailable"

    goto :goto_e21

    .line 1055
    :cond_e2d
    const-string v0, "rear_climate_temp_up"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e3d

    const-string v0, "rear_climate_temp_down"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e7a

    .line 1056
    :cond_e3d
    const-string v0, "rear_climate_temp_up"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 1057
    const-string v1, "com.hkmc.micom.datc"

    const-string v3, "com.hkmc.datc.IDATCService"

    const-string v4, "setRearTempUpDn"

    if-eqz v2, :cond_e72

    const/4 v0, 0x1

    :goto_e4c
    int-to-byte v0, v0

    invoke-direct {p0, v1, v3, v4, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callByteWrite1(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;B)Z

    move-result v3

    .line 1058
    new-instance v1, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    if-eqz v3, :cond_e77

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Rear Temp "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-eqz v2, :cond_e74

    const-string v0, "+"

    :goto_e64
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_e6c
    invoke-direct {v1, v3, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    move-object v0, v1

    goto/16 :goto_5d

    .line 1057
    :cond_e72
    const/4 v0, 0x2

    goto :goto_e4c

    .line 1058
    :cond_e74
    const-string v0, "-"

    goto :goto_e64

    :cond_e77
    const-string v0, "DATC Rear Temp unavailable"

    goto :goto_e6c

    .line 1060
    :cond_e7a
    const-string v0, "rear_climate_fan_up"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e8a

    const-string v0, "rear_climate_fan_down"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ec7

    .line 1061
    :cond_e8a
    const-string v0, "rear_climate_fan_up"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 1062
    const-string v1, "com.hkmc.micom.datc"

    const-string v3, "com.hkmc.datc.IDATCService"

    const-string v4, "setRearBlowerUpDn"

    if-eqz v2, :cond_ebf

    const/4 v0, 0x1

    :goto_e99
    int-to-byte v0, v0

    invoke-direct {p0, v1, v3, v4, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callByteWrite1(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;B)Z

    move-result v3

    .line 1063
    new-instance v1, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    if-eqz v3, :cond_ec4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Rear Fan "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-eqz v2, :cond_ec1

    const-string v0, "+"

    :goto_eb1
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_eb9
    invoke-direct {v1, v3, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    move-object v0, v1

    goto/16 :goto_5d

    .line 1062
    :cond_ebf
    const/4 v0, 0x2

    goto :goto_e99

    .line 1063
    :cond_ec1
    const-string v0, "-"

    goto :goto_eb1

    :cond_ec4
    const-string v0, "DATC Rear Fan unavailable"

    goto :goto_eb9

    .line 1067
    :cond_ec7
    const-string v0, "rear_defrost_toggle"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f16

    .line 1068
    const-string v0, "1"

    const-string v1, "defogger"

    invoke-interface {p3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 1069
    if-eqz v0, :cond_f0e

    const/4 v0, 0x0

    .line 1070
    :goto_ede
    const-string v1, "com.hkmc.vr"

    const-string v2, "com.hkmc.vr.IVRService"

    const-string v3, "set_RrDefogger_Cmd_AVN"

    invoke-direct {p0, v1, v2, v3, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntWrite1(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v2

    .line 1071
    if-eqz v2, :cond_eec

    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmDefogger:I

    .line 1072
    :cond_eec
    new-instance v1, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    if-eqz v2, :cond_f13

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Rear Defrost "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/4 v4, 0x1

    if-ne v0, v4, :cond_f10

    const-string v0, "ON"

    :goto_f00
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_f08
    invoke-direct {v1, v2, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    move-object v0, v1

    goto/16 :goto_5d

    .line 1069
    :cond_f0e
    const/4 v0, 0x1

    goto :goto_ede

    .line 1072
    :cond_f10
    const-string v0, "OFF"

    goto :goto_f00

    :cond_f13
    const-string v0, "VRService unavailable"

    goto :goto_f08

    .line 1074
    :cond_f16
    const-string v0, "wheel_heat_toggle"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_fb3

    .line 1075
    const-string v0, "1"

    const-string v1, "wheel_heat"

    invoke-interface {p3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 1076
    const-string v1, "wheel_heat"

    const/4 v0, 0x1

    new-array v3, v0, [Ljava/lang/String;

    const/4 v4, 0x0

    if-eqz v2, :cond_f69

    const-string v0, "off"

    :goto_f34
    aput-object v0, v3, v4

    invoke-direct {p0, v1, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->tryHmgCommandChecked(Ljava/lang/String;[Ljava/lang/String;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    move-result-object v1

    .line 1077
    if-eqz v1, :cond_f74

    .line 1078
    iget-boolean v0, v1, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;->ok:Z

    if-eqz v0, :cond_f45

    if-eqz v2, :cond_f6c

    const/4 v0, 0x0

    :goto_f43
    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmWheelHeat:I

    .line 1079
    :cond_f45
    iget-boolean v0, v1, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;->ok:Z

    if-eqz v0, :cond_f71

    new-instance v1, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    const/4 v3, 0x1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Steering Wheel Heat "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-eqz v2, :cond_f6e

    const-string v0, "OFF"

    :goto_f5b
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v3, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    move-object v0, v1

    goto/16 :goto_5d

    .line 1076
    :cond_f69
    const-string v0, "on"

    goto :goto_f34

    .line 1078
    :cond_f6c
    const/4 v0, 0x1

    goto :goto_f43

    .line 1079
    :cond_f6e
    const-string v0, "ON"

    goto :goto_f5b

    :cond_f71
    move-object v0, v1

    goto/16 :goto_5d

    .line 1081
    :cond_f74
    const-string v1, "com.hkmc.vr"

    const-string v3, "com.hkmc.vr.IVRService"

    const-string v4, "set_StrgWhlHeated_Cmd_AVN"

    if-eqz v2, :cond_fa9

    const/4 v0, 0x0

    :goto_f7d
    invoke-direct {p0, v1, v3, v4, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntWrite1(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v3

    .line 1082
    if-eqz v3, :cond_f88

    if-eqz v2, :cond_fab

    const/4 v0, 0x0

    :goto_f86
    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmWheelHeat:I

    .line 1083
    :cond_f88
    new-instance v1, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    if-eqz v3, :cond_fb0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Steering Wheel Heat "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-eqz v2, :cond_fad

    const-string v0, "OFF"

    :goto_f9b
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_fa3
    invoke-direct {v1, v3, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    move-object v0, v1

    goto/16 :goto_5d

    .line 1081
    :cond_fa9
    const/4 v0, 0x1

    goto :goto_f7d

    .line 1082
    :cond_fab
    const/4 v0, 0x1

    goto :goto_f86

    .line 1083
    :cond_fad
    const-string v0, "ON"

    goto :goto_f9b

    :cond_fb0
    const-string v0, "Wheel heat command failed"

    goto :goto_fa3

    .line 1085
    :cond_fb3
    const-string v0, "seat_heat_driver_cycle"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_fc3

    const-string v0, "seat_heat_passenger_cycle"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1009

    .line 1086
    :cond_fc3
    const-string v0, "seat_heat_driver_cycle"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 1087
    if-eqz v2, :cond_ff1

    const-string v0, "driver"

    :goto_fcd
    invoke-direct {p0, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->isSeatTwoStep(Ljava/lang/String;)Z

    move-result v3

    .line 1088
    if-eqz v2, :cond_ff4

    const-string v0, "seat_heat.driver"

    :goto_fd5
    invoke-interface {p3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->parseIntSafe(Ljava/lang/String;I)I

    move-result v0

    .line 1089
    if-eqz v3, :cond_1000

    if-gtz v0, :cond_ff7

    const/4 v0, 0x2

    move v1, v0

    .line 1090
    :goto_fe6
    if-eqz v2, :cond_1006

    const-string v0, "driver"

    :goto_fea
    const/4 v2, 0x1

    invoke-direct {p0, v0, v2, v1, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->setSeatClimate(Ljava/lang/String;ZIZ)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    move-result-object v0

    goto/16 :goto_5d

    .line 1087
    :cond_ff1
    const-string v0, "passenger"

    goto :goto_fcd

    .line 1088
    :cond_ff4
    const-string v0, "seat_heat.passenger"

    goto :goto_fd5

    .line 1089
    :cond_ff7
    const/4 v1, 0x2

    if-ne v0, v1, :cond_ffd

    const/4 v0, 0x1

    move v1, v0

    goto :goto_fe6

    :cond_ffd
    const/4 v0, 0x0

    move v1, v0

    goto :goto_fe6

    :cond_1000
    invoke-static {v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->cycleSeatStep(I)I

    move-result v0

    move v1, v0

    goto :goto_fe6

    .line 1090
    :cond_1006
    const-string v0, "passenger"

    goto :goto_fea

    .line 1092
    :cond_1009
    const-string v0, "seat_heat_driver_set"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1019

    const-string v0, "seat_heat_passenger_set"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1040

    .line 1093
    :cond_1019
    const-string v0, "seat_heat_driver_set"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 1094
    if-eqz v0, :cond_103d

    const-string v0, "driver"

    .line 1095
    :goto_1023
    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x3

    const/4 v4, 0x0

    invoke-static {p2, v4}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->parseIntSafe(Ljava/lang/String;I)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->isSeatTwoStep(Ljava/lang/String;)Z

    move-result v3

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->setSeatClimate(Ljava/lang/String;ZIZ)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    move-result-object v0

    goto/16 :goto_5d

    .line 1094
    :cond_103d
    const-string v0, "passenger"

    goto :goto_1023

    .line 1097
    :cond_1040
    const-string v0, "seat_vent_driver_cycle"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1050

    const-string v0, "seat_vent_passenger_cycle"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_107b

    .line 1098
    :cond_1050
    const-string v0, "seat_vent_driver_cycle"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 1099
    if-eqz v1, :cond_1075

    const-string v0, "seat_vent.driver"

    :goto_105a
    invoke-interface {p3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->parseIntSafe(Ljava/lang/String;I)I

    move-result v2

    .line 1100
    if-eqz v1, :cond_1078

    const-string v0, "driver"

    :goto_1069
    const/4 v1, 0x0

    invoke-static {v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->cycleSeatStep(I)I

    move-result v2

    const/4 v3, 0x0

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->setSeatClimate(Ljava/lang/String;ZIZ)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    move-result-object v0

    goto/16 :goto_5d

    .line 1099
    :cond_1075
    const-string v0, "seat_vent.passenger"

    goto :goto_105a

    .line 1100
    :cond_1078
    const-string v0, "passenger"

    goto :goto_1069

    .line 1102
    :cond_107b
    const-string v0, "seat_vent_driver_set"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_108b

    const-string v0, "seat_vent_passenger_set"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10af

    .line 1103
    :cond_108b
    const-string v0, "seat_vent_driver_set"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 1104
    if-eqz v0, :cond_10ac

    const-string v0, "driver"

    :goto_1095
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x3

    const/4 v4, 0x0

    invoke-static {p2, v4}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->parseIntSafe(Ljava/lang/String;I)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/4 v3, 0x0

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->setSeatClimate(Ljava/lang/String;ZIZ)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    move-result-object v0

    goto/16 :goto_5d

    :cond_10ac
    const-string v0, "passenger"

    goto :goto_1095

    .line 1107
    :cond_10af
    const-string v0, "seat_heat_rl_set"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10bf

    const-string v0, "seat_heat_rr_set"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10e6

    .line 1108
    :cond_10bf
    const-string v0, "seat_heat_rl_set"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10e3

    const-string v0, "rear_left"

    .line 1109
    :goto_10c9
    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x3

    const/4 v4, 0x0

    invoke-static {p2, v4}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->parseIntSafe(Ljava/lang/String;I)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->isSeatTwoStep(Ljava/lang/String;)Z

    move-result v3

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->setSeatClimate(Ljava/lang/String;ZIZ)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    move-result-object v0

    goto/16 :goto_5d

    .line 1108
    :cond_10e3
    const-string v0, "rear_right"

    goto :goto_10c9

    .line 1111
    :cond_10e6
    const-string v0, "seat_heat_rl_cycle"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10f6

    const-string v0, "seat_heat_rr_cycle"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1133

    .line 1112
    :cond_10f6
    const-string v0, "seat_heat_rl_cycle"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 1113
    if-eqz v2, :cond_1120

    const-string v0, "rear_left"

    move-object v1, v0

    .line 1114
    :goto_1101
    invoke-direct {p0, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->isSeatTwoStep(Ljava/lang/String;)Z

    move-result v3

    .line 1115
    if-eqz v2, :cond_1124

    const-string v0, "seat_heat.rear_left"

    :goto_1109
    invoke-interface {p3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->parseIntSafe(Ljava/lang/String;I)I

    move-result v0

    .line 1116
    if-eqz v3, :cond_112e

    if-gtz v0, :cond_1127

    const/4 v0, 0x2

    .line 1117
    :goto_1119
    const/4 v2, 0x1

    invoke-direct {p0, v1, v2, v0, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->setSeatClimate(Ljava/lang/String;ZIZ)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    move-result-object v0

    goto/16 :goto_5d

    .line 1113
    :cond_1120
    const-string v0, "rear_right"

    move-object v1, v0

    goto :goto_1101

    .line 1115
    :cond_1124
    const-string v0, "seat_heat.rear_right"

    goto :goto_1109

    .line 1116
    :cond_1127
    const/4 v2, 0x2

    if-lt v0, v2, :cond_112c

    const/4 v0, 0x1

    goto :goto_1119

    :cond_112c
    const/4 v0, 0x0

    goto :goto_1119

    :cond_112e
    invoke-static {v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->cycleSeatStep(I)I

    move-result v0

    goto :goto_1119

    .line 1122
    :cond_1133
    const-string v0, "media_next"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_114b

    const-string v0, "media_prev"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_114b

    const-string v0, "media_play_pause"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_118d

    .line 1123
    :cond_114b
    const-string v0, "media_next"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_117c

    const/16 v0, 0xe1

    .line 1125
    :goto_1155
    invoke-direct {p0, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->injectKeyTap(I)Z

    move-result v2

    .line 1126
    new-instance v1, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    if-eqz v2, :cond_118a

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Media key "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " sent"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1176
    invoke-direct {v1, v2, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    move-object v0, v1

    goto/16 :goto_5d

    .line 1124
    :cond_117c
    const-string v0, "media_prev"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1187

    const/16 v0, 0xe2

    goto :goto_1155

    :cond_1187
    const/16 v0, 0x55

    goto :goto_1155

    .line 1126
    :cond_118a
    const-string v0, "Media key injection failed"

    goto :goto_1176

    .line 1130
    :cond_118d
    const-string v0, "volume_up"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_119d

    const-string v0, "volume_down"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1225

    .line 1131
    :cond_119d
    const-string v0, "volume_up"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    .line 1132
    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->lastAudioStream:I

    .line 1133
    const-string v1, "com.hkmc.micom.audiosetup"

    const-string v2, "com.hkmc.media.IMicomAudioService"

    const-string v4, "getCurStreamType"

    const/4 v5, 0x0

    invoke-direct {p0, v1, v2, v4, v5}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object v1

    .line 1134
    if-eqz v1, :cond_11ce

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ltz v2, :cond_11ce

    .line 1135
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-direct {p0, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callVolumeGet(I)Ljava/lang/Integer;

    move-result-object v2

    .line 1136
    if-eqz v2, :cond_11ce

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ltz v2, :cond_11ce

    .line 1137
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 1138
    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->lastAudioStream:I

    :cond_11ce
    move v1, v0

    .line 1141
    invoke-direct {p0, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callVolumeGet(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1142
    if-eqz v0, :cond_1210

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ltz v2, :cond_1210

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    move v2, v0

    .line 1143
    :goto_11e0
    const/4 v4, 0x0

    const/16 v5, 0x2d

    if-eqz v3, :cond_1220

    const/4 v0, 0x1

    :goto_11e6
    add-int/2addr v0, v2

    invoke-static {v5, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v4, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 1144
    invoke-direct {p0, v1, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callVolumeSet(II)Z

    move-result v2

    .line 1145
    new-instance v1, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    if-eqz v2, :cond_1222

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Volume -> "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_120a
    invoke-direct {v1, v2, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    move-object v0, v1

    goto/16 :goto_5d

    .line 1142
    :cond_1210
    const-string v0, "audio.volume"

    invoke-interface {p3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/16 v2, 0xa

    invoke-static {v0, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->parseIntSafe(Ljava/lang/String;I)I

    move-result v0

    move v2, v0

    goto :goto_11e0

    .line 1143
    :cond_1220
    const/4 v0, -0x1

    goto :goto_11e6

    .line 1145
    :cond_1222
    const-string v0, "MicomAudioService unavailable"

    goto :goto_120a

    .line 1147
    :cond_1225
    const-string v0, "volume_mute_toggle"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1273

    .line 1148
    const-string v0, "com.hkmc.micom.audiosetup"

    const-string v1, "com.hkmc.media.IMicomAudioService"

    const-string v2, "getUserMuteState"

    const/4 v3, 0x0

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object v0

    .line 1149
    if-eqz v0, :cond_125d

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eqz v0, :cond_125b

    const/4 v0, 0x1

    .line 1150
    :goto_1241
    const-string v2, "com.hkmc.micom.audiosetup"

    const-string v3, "com.hkmc.media.IMicomAudioService"

    if-eqz v0, :cond_126a

    const-string v1, "unMuteAV"

    :goto_1249
    invoke-direct {p0, v2, v3, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callVoidNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    .line 1151
    new-instance v1, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    if-eqz v2, :cond_1270

    if-eqz v0, :cond_126d

    const-string v0, "Audio Unmuted"

    :goto_1255
    invoke-direct {v1, v2, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    move-object v0, v1

    goto/16 :goto_5d

    .line 1149
    :cond_125b
    const/4 v0, 0x0

    goto :goto_1241

    :cond_125d
    const-string v0, "1"

    const-string v1, "audio.muted"

    invoke-interface {p3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    goto :goto_1241

    .line 1150
    :cond_126a
    const-string v1, "muteAV"

    goto :goto_1249

    .line 1151
    :cond_126d
    const-string v0, "Audio Muted"

    goto :goto_1255

    :cond_1270
    const-string v0, "MicomAudioService unavailable"

    goto :goto_1255

    .line 1153
    :cond_1273
    const-string v0, "precondition_toggle"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12cc

    .line 1154
    const-string v0, "1"

    const-string v1, "hv.conditioning_active"

    invoke-interface {p3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12a9

    const-string v1, "active"

    const-string v0, "conditioning.state"

    .line 1155
    invoke-interface {p3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_12a9

    const-string v1, "waiting"

    const-string v0, "conditioning.state"

    .line 1156
    invoke-interface {p3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12bd

    :cond_12a9
    const/4 v0, 0x1

    .line 1157
    :goto_12aa
    invoke-direct {p0, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->tryLaunchpadService(Z)Z

    move-result v1

    if-eqz v1, :cond_12c2

    .line 1158
    new-instance v1, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    const/4 v2, 0x1

    if-eqz v0, :cond_12bf

    const-string v0, "Preconditioning stop sent"

    :goto_12b7
    invoke-direct {v1, v2, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    move-object v0, v1

    goto/16 :goto_5d

    .line 1156
    :cond_12bd
    const/4 v0, 0x0

    goto :goto_12aa

    .line 1158
    :cond_12bf
    const-string v0, "Preconditioning start sent"

    goto :goto_12b7

    .line 1160
    :cond_12c2
    new-instance v0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    const/4 v1, 0x0

    const-string v2, "Preconditioning service unavailable"

    invoke-direct {v0, v1, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    goto/16 :goto_5d

    .line 1162
    :cond_12cc
    const-string v0, "charge_door_open"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12e4

    const-string v0, "charge_door_close"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12e4

    const-string v0, "charge_door_toggle"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1366

    .line 1163
    :cond_12e4
    const-string v0, "1"

    const-string v1, "charge_door.open"

    invoke-interface {p3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12f7

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmCdmState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1323

    :cond_12f7
    const/4 v0, 0x1

    .line 1164
    :goto_12f8
    const-string v1, "charge_door_open"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_130a

    const-string v1, "charge_door_toggle"

    .line 1165
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1325

    if-nez v0, :cond_1325

    :cond_130a
    const/4 v0, 0x1

    .line 1166
    :goto_130b
    const-string v1, "0"

    const-string v2, "gear.park"

    invoke-interface {p3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1327

    .line 1167
    new-instance v0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    const/4 v1, 0x0

    const-string v2, "Refused: Car must be in PARK"

    invoke-direct {v0, v1, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    goto/16 :goto_5d

    .line 1163
    :cond_1323
    const/4 v0, 0x0

    goto :goto_12f8

    .line 1165
    :cond_1325
    const/4 v0, 0x0

    goto :goto_130b

    .line 1169
    :cond_1327
    const-string v2, "com.hkmc.micom.bcm"

    const-string v3, "com.hkmc.bcm.IBCMService"

    const-string v4, "requestChargeLockDoor"

    if-nez v0, :cond_135c

    const/4 v1, 0x1

    :goto_1330
    invoke-direct {p0, v2, v3, v4, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callBoolWrite1(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    .line 1170
    if-eqz v2, :cond_133b

    if-eqz v0, :cond_135e

    const/4 v1, 0x1

    :goto_1339
    iput v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmCdmState:I

    .line 1171
    :cond_133b
    new-instance v1, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    if-eqz v2, :cond_1363

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Charge door "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-eqz v0, :cond_1360

    const-string v0, "open requested"

    :goto_134e
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1356
    invoke-direct {v1, v2, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    move-object v0, v1

    goto/16 :goto_5d

    .line 1169
    :cond_135c
    const/4 v1, 0x0

    goto :goto_1330

    .line 1170
    :cond_135e
    const/4 v1, 0x2

    goto :goto_1339

    .line 1171
    :cond_1360
    const-string v0, "close requested"

    goto :goto_134e

    :cond_1363
    const-string v0, "BCM charge door unavailable"

    goto :goto_1356

    .line 1173
    :cond_1366
    new-instance v0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    const/4 v1, 0x0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unknown car command: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    goto/16 :goto_5d
.end method

.method private static formatCompactFloat(F)Ljava/lang/String;
    .registers 6

    .prologue
    const/4 v4, 0x0

    .line 2549
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v0, v0

    sub-float v0, p0, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3d4ccccd    # 0.05f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1c

    .line 2550
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    .line 2553
    :cond_1b
    :goto_1b
    return-object v0

    .line 2552
    :cond_1c
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v1, "%.1f"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    aput-object v3, v2, v4

    invoke-static {v0, v1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 2553
    const-string v1, ".0"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x2

    invoke-virtual {v0, v4, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_1b
.end method

.method private static formatHalf(F)Ljava/lang/String;
    .registers 6

    .prologue
    const/high16 v1, 0x40000000    # 2.0f

    .line 2557
    mul-float v0, p0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v1

    .line 2558
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v1

    int-to-float v1, v1

    sub-float v1, v0, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v2, 0x3d4ccccd    # 0.05f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_25

    .line 2559
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    .line 2561
    :goto_24
    return-object v0

    :cond_25
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v2, "%.1f"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    aput-object v0, v3, v4

    invoke-static {v1, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_24
.end method

.method private declared-synchronized getBinder(Ljava/lang/String;)Landroid/os/IBinder;
    .registers 8

    .prologue
    const/4 v1, 0x0

    .line 1985
    monitor-enter p0

    :try_start_2
    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->binderCache:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/IBinder;

    .line 1986
    if-eqz v0, :cond_14

    invoke-interface {v0}, Landroid/os/IBinder;->isBinderAlive()Z
    :try_end_f
    .catchall {:try_start_2 .. :try_end_f} :catchall_4a

    move-result v2

    if-eqz v2, :cond_14

    .line 2002
    :goto_12
    monitor-exit p0

    return-object v0

    .line 1990
    :cond_14
    :try_start_14
    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->mGetService:Ljava/lang/reflect/Method;

    if-nez v0, :cond_2e

    .line 1991
    const-string v0, "android.os.ServiceManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 1992
    const-string v2, "getService"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    const/4 v4, 0x0

    const-class v5, Ljava/lang/String;

    aput-object v5, v3, v4

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->mGetService:Ljava/lang/reflect/Method;

    .line 1994
    :cond_2e
    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->mGetService:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1995
    instance-of v2, v0, Landroid/os/IBinder;

    if-eqz v2, :cond_48

    .line 1996
    check-cast v0, Landroid/os/IBinder;

    .line 1997
    iget-object v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->binderCache:Ljava/util/Map;

    invoke-interface {v2, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_46
    .catch Ljava/lang/Throwable; {:try_start_14 .. :try_end_46} :catch_47
    .catchall {:try_start_14 .. :try_end_46} :catchall_4a

    goto :goto_12

    .line 2000
    :catch_47
    move-exception v0

    :cond_48
    move-object v0, v1

    .line 2002
    goto :goto_12

    .line 1985
    :catchall_4a
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private declared-synchronized getInterfaceLoader(Z)Ljava/lang/ClassLoader;
    .registers 5

    .prologue
    .line 2006
    monitor-enter p0

    if-nez p1, :cond_b

    .line 2007
    :try_start_3
    const-class v0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;
    :try_end_8
    .catchall {:try_start_3 .. :try_end_8} :catchall_3d

    move-result-object v0

    .line 2027
    :cond_9
    :goto_9
    monitor-exit p0

    return-object v0

    .line 2009
    :cond_b
    :try_start_b
    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->hscanLoader:Ljava/lang/ClassLoader;

    if-eqz v0, :cond_12

    .line 2010
    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->hscanLoader:Ljava/lang/ClassLoader;

    goto :goto_9

    .line 2012
    :cond_12
    const-class v0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;
    :try_end_17
    .catchall {:try_start_b .. :try_end_17} :catchall_3d

    move-result-object v0

    .line 2014
    :try_start_18
    const-string v1, "com.hkmc.telematics.hscan.tm_interface.ITM_HSCANService"

    const/4 v2, 0x0

    invoke-static {v1, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    .line 2015
    iput-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->hscanLoader:Ljava/lang/ClassLoader;

    .line 2016
    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->hscanLoader:Ljava/lang/ClassLoader;
    :try_end_22
    .catch Ljava/lang/Throwable; {:try_start_18 .. :try_end_22} :catch_23
    .catchall {:try_start_18 .. :try_end_22} :catchall_3d

    goto :goto_9

    .line 2017
    :catch_23
    move-exception v1

    .line 2020
    :try_start_24
    new-instance v1, Ljava/io/File;

    const-string v2, "/system/framework/com.hkmc.ext.hcan.jar"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2021
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_9

    .line 2022
    new-instance v1, Ldalvik/system/PathClassLoader;

    const-string v2, "/system/framework/com.hkmc.ext.hcan.jar"

    invoke-direct {v1, v2, v0}, Ldalvik/system/PathClassLoader;-><init>(Ljava/lang/String;Ljava/lang/ClassLoader;)V

    iput-object v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->hscanLoader:Ljava/lang/ClassLoader;

    .line 2023
    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->hscanLoader:Ljava/lang/ClassLoader;
    :try_end_3c
    .catch Ljava/lang/Throwable; {:try_start_24 .. :try_end_3c} :catch_40
    .catchall {:try_start_24 .. :try_end_3c} :catchall_3d

    goto :goto_9

    .line 2006
    :catchall_3d
    move-exception v0

    monitor-exit p0

    throw v0

    .line 2025
    :catch_40
    move-exception v1

    goto :goto_9
.end method

.method private handleBcmCallback(ILandroid/os/Parcel;)V
    .registers 9

    .prologue
    const/4 v1, 0x4

    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 1749
    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmDoorAll:I

    if-ne p1, v0, :cond_46

    .line 1750
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmUnlockFl:I

    .line 1751
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmUnlockFr:I

    .line 1752
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmUnlockRl:I

    .line 1753
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmUnlockRr:I

    .line 1754
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmOpenFl:I

    .line 1755
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmOpenFr:I

    .line 1756
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmOpenRl:I

    .line 1757
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmOpenRr:I

    .line 1758
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmTrunkOpen:I

    .line 1759
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmHoodOpen:I

    .line 1791
    :cond_45
    :goto_45
    return-void

    .line 1760
    :cond_46
    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmDoorLock:I

    if-ne p1, v0, :cond_51

    .line 1761
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmLockState:I

    goto :goto_45

    .line 1762
    :cond_51
    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmSeatHeat:I

    if-ne p1, v0, :cond_6e

    .line 1763
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmSeatHeatDrv:I

    .line 1764
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmSeatHeatAst:I

    .line 1765
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmSeatHeatRl:I

    .line 1766
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmSeatHeatRr:I

    goto :goto_45

    .line 1767
    :cond_6e
    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmSeatVent:I

    if-ne p1, v0, :cond_7f

    .line 1768
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmSeatVentDrv:I

    .line 1769
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmSeatVentAst:I

    goto :goto_45

    .line 1770
    :cond_7f
    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmParkBrake:I

    if-ne p1, v0, :cond_8a

    .line 1771
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmParkBrake:I

    goto :goto_45

    .line 1772
    :cond_8a
    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmRemoteHeat:I

    if-ne p1, v0, :cond_9b

    .line 1773
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmWheelHeat:I

    .line 1774
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmDefogger:I

    goto :goto_45

    .line 1775
    :cond_9b
    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmWindowDetail:I

    if-ne p1, v0, :cond_bc

    .line 1776
    new-array v0, v1, [I

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    aput v1, v0, v2

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    aput v1, v0, v3

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    aput v1, v0, v4

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    aput v1, v0, v5

    iput-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->wdwDetail:[I

    goto :goto_45

    .line 1777
    :cond_bc
    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmWindowAct:I

    if-ne p1, v0, :cond_de

    .line 1778
    new-array v0, v1, [I

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    aput v1, v0, v2

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    aput v1, v0, v3

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    aput v1, v0, v4

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    aput v1, v0, v5

    iput-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->wdwAct:[I

    goto/16 :goto_45

    .line 1779
    :cond_de
    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmWindowOpen:I

    if-ne p1, v0, :cond_fc

    .line 1780
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmWdwFl:I

    .line 1781
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmWdwFr:I

    .line 1782
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmWdwRl:I

    .line 1783
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmWdwRr:I

    goto/16 :goto_45

    .line 1784
    :cond_fc
    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmBattCond:I

    if-ne p1, v0, :cond_108

    .line 1785
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmBattCond:I

    goto/16 :goto_45

    .line 1786
    :cond_108
    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmSunroof:I

    if-ne p1, v0, :cond_114

    .line 1787
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmSunroofOpen:I

    goto/16 :goto_45

    .line 1788
    :cond_114
    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmCdm:I

    if-ne p1, v0, :cond_45

    .line 1789
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmCdmState:I

    goto/16 :goto_45
.end method

.method private injectKeyTap(I)Z
    .registers 23

    .prologue
    .line 1183
    :try_start_0
    const-string v2, "android.hardware.input.InputManager"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 1184
    const-string v3, "getInstance"

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/Object;

    invoke-virtual {v3, v4, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v20

    .line 1185
    const-string v3, "injectInputEvent"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    const-class v6, Landroid/view/InputEvent;

    aput-object v6, v4, v5

    const/4 v5, 0x1

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v4, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 1186
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 1187
    new-instance v3, Landroid/view/KeyEvent;

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, -0x1

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v15, 0x101

    move-wide v6, v4

    move/from16 v9, p1

    invoke-direct/range {v3 .. v15}, Landroid/view/KeyEvent;-><init>(JJIIIIIIII)V

    .line 1189
    new-instance v7, Landroid/view/KeyEvent;

    const-wide/16 v8, 0x32

    add-long v10, v4, v8

    const/4 v12, 0x1

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, -0x1

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x101

    move-wide v8, v4

    move/from16 v13, p1

    invoke-direct/range {v7 .. v19}, Landroid/view/KeyEvent;-><init>(JJIIIIIIII)V

    .line 1191
    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v3, v4, v5

    const/4 v3, 0x1

    const/4 v5, 0x0

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v3

    move-object/from16 v0, v20

    invoke-virtual {v2, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 1192
    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v7, v4, v5

    const/4 v5, 0x1

    const/4 v6, 0x0

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v5

    move-object/from16 v0, v20

    invoke-virtual {v2, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 1193
    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v4, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_90

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v3, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z
    :try_end_8a
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_8a} :catch_8f

    move-result v2

    if-eqz v2, :cond_90

    .line 1194
    const/4 v2, 0x1

    .line 1202
    :goto_8e
    return v2

    .line 1196
    :catch_8f
    move-exception v2

    .line 1199
    :cond_90
    :try_start_90
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v2

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    const-string v5, "input"

    aput-object v5, v3, v4

    const/4 v4, 0x1

    const-string v5, "keyevent"

    aput-object v5, v3, v4

    const/4 v4, 0x2

    invoke-static/range {p1 .. p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v2

    .line 1200
    invoke-virtual {v2}, Ljava/lang/Process;->waitFor()I
    :try_end_af
    .catch Ljava/lang/Throwable; {:try_start_90 .. :try_end_af} :catch_b6

    move-result v2

    if-nez v2, :cond_b4

    const/4 v2, 0x1

    goto :goto_8e

    :cond_b4
    const/4 v2, 0x0

    goto :goto_8e

    .line 1201
    :catch_b6
    move-exception v2

    .line 1202
    const/4 v2, 0x0

    goto :goto_8e
.end method

.method private declared-synchronized invalidateBinderIfDead(Ljava/lang/String;Landroid/os/IBinder;)V
    .registers 5

    .prologue
    .line 2445
    monitor-enter p0

    if-eqz p2, :cond_9

    :try_start_3
    invoke-interface {p2}, Landroid/os/IBinder;->isBinderAlive()Z

    move-result v0

    if-nez v0, :cond_19

    .line 2446
    :cond_9
    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->binderCache:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2447
    const-string v0, "com.hkmc.micom.bcm"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 2448
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->registeredBcmService:Landroid/os/IBinder;
    :try_end_19
    .catchall {:try_start_3 .. :try_end_19} :catchall_27

    .line 2455
    :cond_19
    :goto_19
    monitor-exit p0

    return-void

    .line 2449
    :cond_1b
    :try_start_1b
    const-string v0, "com.hkmc.micom.datc"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 2450
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->registeredDatcService:Landroid/os/IBinder;
    :try_end_26
    .catchall {:try_start_1b .. :try_end_26} :catchall_27

    goto :goto_19

    .line 2445
    :catchall_27
    move-exception v0

    monitor-exit p0

    throw v0

    .line 2451
    :cond_2a
    :try_start_2a
    const-string v0, "com.hkmc.vr"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 2452
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->lastVrSignalsEnableMs:J
    :try_end_36
    .catchall {:try_start_2a .. :try_end_36} :catchall_27

    goto :goto_19
.end method

.method private isCelsius(Ljava/util/Map;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 1388
    if-nez p1, :cond_e

    const/4 v0, 0x0

    .line 1389
    :goto_5
    const-string v3, "C"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_17

    .line 1391
    :goto_d
    return v1

    .line 1388
    :cond_e
    const-string v0, "climate.temp_unit"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_5

    .line 1390
    :cond_17
    const-string v3, "F"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    move v1, v2

    goto :goto_d

    .line 1391
    :cond_21
    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->lastKnownCelsius:Ljava/lang/Boolean;

    if-eqz v0, :cond_30

    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->lastKnownCelsius:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_30

    move v0, v1

    :goto_2e
    move v1, v0

    goto :goto_d

    :cond_30
    move v0, v2

    goto :goto_2e
.end method

.method private isHandledBcmCode(I)Z
    .registers 3

    .prologue
    .line 1742
    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmDoorAll:I

    if-eq p1, v0, :cond_30

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmDoorLock:I

    if-eq p1, v0, :cond_30

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmSeatHeat:I

    if-eq p1, v0, :cond_30

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmSeatVent:I

    if-eq p1, v0, :cond_30

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmParkBrake:I

    if-eq p1, v0, :cond_30

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmRemoteHeat:I

    if-eq p1, v0, :cond_30

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmWindowOpen:I

    if-eq p1, v0, :cond_30

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmBattCond:I

    if-eq p1, v0, :cond_30

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmSunroof:I

    if-eq p1, v0, :cond_30

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmCdm:I

    if-eq p1, v0, :cond_30

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmWindowDetail:I

    if-eq p1, v0, :cond_30

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmWindowAct:I

    if-ne p1, v0, :cond_32

    :cond_30
    const/4 v0, 0x1

    :goto_31
    return v0

    :cond_32
    const/4 v0, 0x0

    goto :goto_31
.end method

.method private isSeatTwoStep(Ljava/lang/String;)Z
    .registers 7

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 1461
    const-string v0, "driver"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    const-string v0, "getDrvSeatHeatOption"

    .line 1464
    :goto_c
    const-string v3, "com.hkmc.micom.bcm"

    const-string v4, "com.hkmc.bcm.IBCMService"

    invoke-direct {p0, v3, v4, v0, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object v0

    .line 1465
    if-eqz v0, :cond_37

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v1, :cond_37

    move v0, v1

    :goto_1d
    return v0

    .line 1462
    :cond_1e
    const-string v0, "passenger"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_29

    const-string v0, "getAstSeatHeatOption"

    goto :goto_c

    .line 1463
    :cond_29
    const-string v0, "rear_left"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_34

    const-string v0, "getRLSeatHeatOption"

    goto :goto_c

    :cond_34
    const-string v0, "getRRSeatHeatOption"

    goto :goto_c

    :cond_37
    move v0, v2

    .line 1465
    goto :goto_1d
.end method

.method static kmAllowed(Ljava/lang/String;)Z
    .registers 2

    .prologue
    .line 747
    if-eqz p0, :cond_a

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_a

    const/4 v0, 0x1

    :goto_9
    return v0

    :cond_a
    const/4 v0, 0x0

    goto :goto_9
.end method

.method private static normalizeLegacyHeaterCallback(I)I
    .registers 4

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 2498
    if-nez p0, :cond_5

    .line 2501
    :cond_4
    :goto_4
    return v0

    .line 2499
    :cond_5
    const/4 v2, 0x2

    if-lt p0, v2, :cond_e

    const/4 v2, 0x4

    if-gt p0, v2, :cond_e

    add-int/lit8 v0, p0, -0x1

    goto :goto_4

    .line 2500
    :cond_e
    if-ne p0, v1, :cond_4

    move v0, v1

    goto :goto_4
.end method

.method private static normalizeVentValue(I)I
    .registers 4

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 2490
    if-nez p0, :cond_5

    .line 2493
    :cond_4
    :goto_4
    return v0

    .line 2491
    :cond_5
    const/4 v2, 0x2

    if-lt p0, v2, :cond_e

    const/4 v2, 0x4

    if-gt p0, v2, :cond_e

    add-int/lit8 v0, p0, -0x1

    goto :goto_4

    .line 2492
    :cond_e
    if-ne p0, v1, :cond_4

    move v0, v1

    goto :goto_4
.end method

.method private static paramSig([Ljava/lang/Class;)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/Class",
            "<*>;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .prologue
    .line 2540
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 2541
    array-length v2, p0

    const/4 v0, 0x0

    :goto_7
    if-ge v0, v2, :cond_20

    aget-object v3, p0, v0

    .line 2542
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_16

    const/16 v4, 0x2c

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2543
    :cond_16
    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2541
    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    .line 2545
    :cond_20
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static parseFloatSafe(Ljava/lang/String;F)F
    .registers 3

    .prologue
    .line 2575
    if-eqz p0, :cond_18

    :try_start_2
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_18

    const-string v0, "--"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    const-string v0, "OFF"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 2578
    :cond_18
    :goto_18
    return p1

    .line 2576
    :cond_19
    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F
    :try_end_1c
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_1c} :catch_1e

    move-result p1

    goto :goto_18

    .line 2577
    :catch_1e
    move-exception v0

    goto :goto_18
.end method

.method private static parseIntSafe(Ljava/lang/String;I)I
    .registers 3

    .prologue
    .line 2566
    if-eqz p0, :cond_18

    :try_start_2
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_18

    const-string v0, "--"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    const-string v0, "OFF"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 2569
    :cond_18
    :goto_18
    return p1

    .line 2567
    :cond_19
    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I
    :try_end_20
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_20} :catch_22

    move-result p1

    goto :goto_18

    .line 2568
    :catch_22
    move-exception v0

    goto :goto_18
.end method

.method private static parseVentArg(Ljava/lang/String;)I
    .registers 4

    .prologue
    const/4 v0, 0x1

    .line 1495
    if-nez p0, :cond_4

    .line 1503
    :cond_3
    :goto_3
    return v0

    .line 1496
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 1497
    const-string v2, "face"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "vent"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "1"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 1498
    const-string v2, "bi"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_46

    const-string v2, "bilevel"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_46

    const-string v2, "bi-level"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_46

    const-string v2, "2"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_48

    :cond_46
    const/4 v0, 0x2

    goto :goto_3

    .line 1499
    :cond_48
    const-string v2, "floor"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_58

    const-string v2, "3"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5a

    :cond_58
    const/4 v0, 0x3

    goto :goto_3

    .line 1500
    :cond_5a
    const-string v2, "mix"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7a

    const-string v2, "floor_def"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7a

    const-string v2, "floor+def"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7a

    const-string v2, "4"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7c

    :cond_7a
    const/4 v0, 0x4

    goto :goto_3

    .line 1501
    :cond_7c
    const-string v2, "defrost"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_9c

    const-string v2, "def"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_9c

    const-string v2, "5"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_9c

    const-string v2, "10"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9f

    :cond_9c
    const/4 v0, 0x5

    goto/16 :goto_3

    .line 1502
    :cond_9f
    invoke-static {v1, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->parseIntSafe(Ljava/lang/String;I)I

    move-result v1

    .line 1503
    const/16 v2, 0xa

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto/16 :goto_3
.end method

.method private pollBodyAndSeats(Ljava/util/Map;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .prologue
    const/4 v4, 0x0

    const/4 v9, 0x2

    const/4 v3, 0x0

    const/4 v2, 0x1

    .line 615
    const-string v0, "com.hkmc.micom.bcm"

    const-string v1, "com.hkmc.bcm.IBCMService"

    const-string v5, "getDrvSeatHeatOption"

    invoke-direct {p0, v0, v1, v5, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object v1

    .line 616
    const-string v0, "com.hkmc.micom.bcm"

    const-string v5, "com.hkmc.bcm.IBCMService"

    const-string v6, "getDrvSeatHeatState"

    invoke-direct {p0, v0, v5, v6, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object v0

    .line 617
    if-eqz v0, :cond_20

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-gez v5, :cond_2a

    :cond_20
    const-string v0, "com.hkmc.micom.usm"

    const-string v5, "com.hkmc.usm.IUSMService"

    const-string v6, "getFrontSeatHeat_DrvState"

    invoke-direct {p0, v0, v5, v6, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object v0

    .line 618
    :cond_2a
    const-string v5, "driver"

    if-eqz v1, :cond_31c

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v1, v2, :cond_31c

    move v1, v2

    :goto_35
    invoke-static {p1, v5, v0, v2, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->decodeSeatState(Ljava/util/Map;Ljava/lang/String;Ljava/lang/Integer;ZZ)V

    .line 619
    if-eqz v0, :cond_40

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-gez v1, :cond_53

    :cond_40
    iget v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmSeatHeatDrv:I

    if-ltz v1, :cond_53

    .line 620
    const-string v1, "seat_heat.driver"

    iget v5, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmSeatHeatDrv:I

    invoke-static {v5}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->normalizeLegacyHeaterCallback(I)I

    move-result v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {p1, v1, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 622
    :cond_53
    iget v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmSeatVentDrv:I

    if-ltz v1, :cond_6e

    if-eqz v0, :cond_5f

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v9, :cond_6e

    .line 623
    :cond_5f
    const-string v0, "seat_vent.driver"

    iget v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmSeatVentDrv:I

    invoke-static {v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->normalizeVentValue(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 626
    :cond_6e
    const-string v0, "com.hkmc.micom.bcm"

    const-string v1, "com.hkmc.bcm.IBCMService"

    const-string v5, "getAstSeatHeatOption"

    invoke-direct {p0, v0, v1, v5, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object v1

    .line 627
    const-string v0, "com.hkmc.micom.bcm"

    const-string v5, "com.hkmc.bcm.IBCMService"

    const-string v6, "getAstSeatHeatState"

    invoke-direct {p0, v0, v5, v6, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object v0

    .line 628
    if-eqz v0, :cond_8a

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-gez v5, :cond_94

    :cond_8a
    const-string v0, "com.hkmc.micom.usm"

    const-string v5, "com.hkmc.usm.IUSMService"

    const-string v6, "getFrontSeatHeat_AstState"

    invoke-direct {p0, v0, v5, v6, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object v0

    .line 629
    :cond_94
    const-string v5, "passenger"

    if-eqz v1, :cond_31f

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v1, v2, :cond_31f

    move v1, v2

    :goto_9f
    invoke-static {p1, v5, v0, v2, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->decodeSeatState(Ljava/util/Map;Ljava/lang/String;Ljava/lang/Integer;ZZ)V

    .line 630
    if-eqz v0, :cond_aa

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-gez v1, :cond_bd

    :cond_aa
    iget v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmSeatHeatAst:I

    if-ltz v1, :cond_bd

    .line 631
    const-string v1, "seat_heat.passenger"

    iget v5, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmSeatHeatAst:I

    invoke-static {v5}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->normalizeLegacyHeaterCallback(I)I

    move-result v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {p1, v1, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 633
    :cond_bd
    iget v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmSeatVentAst:I

    if-ltz v1, :cond_d8

    if-eqz v0, :cond_c9

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v9, :cond_d8

    .line 634
    :cond_c9
    const-string v0, "seat_vent.passenger"

    iget v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmSeatVentAst:I

    invoke-static {v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->normalizeVentValue(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 637
    :cond_d8
    const-string v0, "com.hkmc.micom.bcm"

    const-string v1, "com.hkmc.bcm.IBCMService"

    const-string v5, "getRLSeatHeatOption"

    invoke-direct {p0, v0, v1, v5, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object v0

    .line 638
    const-string v1, "com.hkmc.micom.bcm"

    const-string v5, "com.hkmc.bcm.IBCMService"

    const-string v6, "getRLSeatHeatState"

    invoke-direct {p0, v1, v5, v6, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object v1

    .line 639
    const-string v5, "rear_left"

    if-eqz v0, :cond_322

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v2, :cond_322

    move v0, v2

    :goto_f7
    invoke-static {p1, v5, v1, v3, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->decodeSeatState(Ljava/util/Map;Ljava/lang/String;Ljava/lang/Integer;ZZ)V

    .line 640
    if-eqz v1, :cond_102

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-gez v0, :cond_115

    :cond_102
    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmSeatHeatRl:I

    if-ltz v0, :cond_115

    .line 641
    const-string v0, "seat_heat.rear_left"

    iget v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmSeatHeatRl:I

    invoke-static {v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->normalizeLegacyHeaterCallback(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 644
    :cond_115
    const-string v0, "com.hkmc.micom.bcm"

    const-string v1, "com.hkmc.bcm.IBCMService"

    const-string v5, "getRRSeatHeatOption"

    invoke-direct {p0, v0, v1, v5, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object v0

    .line 645
    const-string v1, "com.hkmc.micom.bcm"

    const-string v5, "com.hkmc.bcm.IBCMService"

    const-string v6, "getRRSeatHeatState"

    invoke-direct {p0, v1, v5, v6, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object v1

    .line 646
    const-string v5, "rear_right"

    if-eqz v0, :cond_325

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v2, :cond_325

    move v0, v2

    :goto_134
    invoke-static {p1, v5, v1, v3, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->decodeSeatState(Ljava/util/Map;Ljava/lang/String;Ljava/lang/Integer;ZZ)V

    .line 647
    if-eqz v1, :cond_13f

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-gez v0, :cond_152

    :cond_13f
    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmSeatHeatRr:I

    if-ltz v0, :cond_152

    .line 648
    const-string v0, "seat_heat.rear_right"

    iget v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmSeatHeatRr:I

    invoke-static {v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->normalizeLegacyHeaterCallback(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 651
    :cond_152
    const-string v0, "com.hkmc.micom.bcm"

    const-string v1, "com.hkmc.bcm.IBCMService"

    const-string v5, "getDrvWdwOpenState"

    invoke-direct {p0, v0, v1, v5, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object v0

    .line 652
    const-string v1, "com.hkmc.micom.bcm"

    const-string v5, "com.hkmc.bcm.IBCMService"

    const-string v6, "getAstWdwOpenState"

    invoke-direct {p0, v1, v5, v6, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object v1

    .line 653
    const-string v5, "com.hkmc.micom.bcm"

    const-string v6, "com.hkmc.bcm.IBCMService"

    const-string v7, "getRLWdwOpenState"

    invoke-direct {p0, v5, v6, v7, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object v5

    .line 654
    const-string v6, "com.hkmc.micom.bcm"

    const-string v7, "com.hkmc.bcm.IBCMService"

    const-string v8, "getRRWdwOpenState"

    invoke-direct {p0, v6, v7, v8, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object v6

    .line 655
    const-string v7, "window.fl"

    if-eqz v0, :cond_328

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v8

    if-ltz v8, :cond_328

    :goto_184
    invoke-static {p1, v7, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->putWindowFlag(Ljava/util/Map;Ljava/lang/String;Ljava/lang/Integer;)V

    .line 656
    const-string v7, "window.fr"

    if-eqz v1, :cond_337

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ltz v0, :cond_337

    move-object v0, v1

    :goto_192
    invoke-static {p1, v7, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->putWindowFlag(Ljava/util/Map;Ljava/lang/String;Ljava/lang/Integer;)V

    .line 657
    const-string v1, "window.rl"

    if-eqz v5, :cond_346

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ltz v0, :cond_346

    move-object v0, v5

    :goto_1a0
    invoke-static {p1, v1, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->putWindowFlag(Ljava/util/Map;Ljava/lang/String;Ljava/lang/Integer;)V

    .line 658
    const-string v0, "window.rr"

    if-eqz v6, :cond_355

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ltz v1, :cond_355

    move-object v4, v6

    :cond_1ae
    :goto_1ae
    invoke-static {p1, v0, v4}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->putWindowFlag(Ljava/util/Map;Ljava/lang/String;Ljava/lang/Integer;)V

    .line 660
    const-string v0, "com.hkmc.micom.bcm"

    const-string v1, "com.hkmc.bcm.IBCMService"

    const-string v4, "getSunRoofOpnSta"

    invoke-direct {p0, v0, v1, v4, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object v0

    .line 661
    if-eqz v0, :cond_365

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eqz v1, :cond_1c9

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v1, v2, :cond_365

    .line 662
    :cond_1c9
    const-string v1, "sunroof.open"

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v2, :cond_361

    const-string v0, "1"

    :goto_1d3
    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 668
    :cond_1d6
    :goto_1d6
    const-string v0, "door.fl"

    iget v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmOpenFl:I

    invoke-static {p1, v0, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->putOpenFlag(Ljava/util/Map;Ljava/lang/String;I)V

    .line 669
    const-string v0, "door.fr"

    iget v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmOpenFr:I

    invoke-static {p1, v0, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->putOpenFlag(Ljava/util/Map;Ljava/lang/String;I)V

    .line 670
    const-string v0, "door.rl"

    iget v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmOpenRl:I

    invoke-static {p1, v0, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->putOpenFlag(Ljava/util/Map;Ljava/lang/String;I)V

    .line 671
    const-string v0, "door.rr"

    iget v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmOpenRr:I

    invoke-static {p1, v0, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->putOpenFlag(Ljava/util/Map;Ljava/lang/String;I)V

    .line 672
    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmOpenFl:I

    if-gez v0, :cond_202

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmOpenFr:I

    if-gez v0, :cond_202

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmOpenRl:I

    if-gez v0, :cond_202

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmOpenRr:I

    if-ltz v0, :cond_21c

    .line 673
    :cond_202
    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmOpenFl:I

    if-eq v0, v2, :cond_212

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmOpenFr:I

    if-eq v0, v2, :cond_212

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmOpenRl:I

    if-eq v0, v2, :cond_212

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmOpenRr:I

    if-ne v0, v2, :cond_37d

    :cond_212
    move v0, v2

    .line 674
    :goto_213
    const-string v1, "door.any_open"

    if-eqz v0, :cond_380

    const-string v0, "1"

    :goto_219
    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 676
    :cond_21c
    const-string v0, "door.lock.fl"

    iget v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmUnlockFl:I

    invoke-static {p1, v0, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->putLockFlag(Ljava/util/Map;Ljava/lang/String;I)V

    .line 677
    const-string v0, "door.lock.fr"

    iget v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmUnlockFr:I

    invoke-static {p1, v0, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->putLockFlag(Ljava/util/Map;Ljava/lang/String;I)V

    .line 678
    const-string v0, "door.lock.rl"

    iget v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmUnlockRl:I

    invoke-static {p1, v0, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->putLockFlag(Ljava/util/Map;Ljava/lang/String;I)V

    .line 679
    const-string v0, "door.lock.rr"

    iget v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmUnlockRr:I

    invoke-static {p1, v0, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->putLockFlag(Ljava/util/Map;Ljava/lang/String;I)V

    .line 680
    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmLockState:I

    if-eqz v0, :cond_240

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmLockState:I

    if-ne v0, v2, :cond_388

    .line 681
    :cond_240
    const-string v1, "door.lock_state"

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmLockState:I

    if-nez v0, :cond_384

    const-string v0, "1"

    :goto_248
    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 688
    :cond_24b
    :goto_24b
    const-string v0, "com.hkmc.micom.bcm"

    const-string v1, "com.hkmc.bcm.IBCMService"

    const-string v4, "getHsOpnClsState"

    invoke-direct {p0, v0, v1, v4, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object v0

    .line 689
    if-eqz v0, :cond_3b1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eq v1, v2, :cond_263

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v1, v9, :cond_3b1

    :cond_263
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 690
    :goto_267
    if-eq v0, v2, :cond_26b

    if-ne v0, v9, :cond_274

    .line 691
    :cond_26b
    const-string v1, "charge_door.open"

    if-ne v0, v2, :cond_3b5

    const-string v0, "1"

    :goto_271
    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 693
    :cond_274
    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmTrunkOpen:I

    if-eqz v0, :cond_27c

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmTrunkOpen:I

    if-ne v0, v2, :cond_292

    .line 694
    :cond_27c
    const-string v1, "trunk.open"

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmTrunkOpen:I

    if-ne v0, v2, :cond_3b9

    const-string v0, "1"

    :goto_284
    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 695
    const-string v1, "trunk.ptg_state"

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmTrunkOpen:I

    if-ne v0, v2, :cond_3bd

    const-string v0, "1"

    :goto_28f
    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 697
    :cond_292
    const-string v0, "hood.open"

    iget v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmHoodOpen:I

    invoke-static {p1, v0, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->putOpenFlag(Ljava/util/Map;Ljava/lang/String;I)V

    .line 699
    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmWheelHeat:I

    if-eqz v0, :cond_2a1

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmWheelHeat:I

    if-ne v0, v2, :cond_2ac

    .line 700
    :cond_2a1
    const-string v1, "wheel_heat"

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmWheelHeat:I

    if-ne v0, v2, :cond_3c1

    const-string v0, "1"

    :goto_2a9
    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 702
    :cond_2ac
    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmDefogger:I

    if-eqz v0, :cond_2b4

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmDefogger:I

    if-ne v0, v2, :cond_2bf

    .line 703
    :cond_2b4
    const-string v1, "defogger"

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmDefogger:I

    if-ne v0, v2, :cond_3c5

    const-string v0, "1"

    :goto_2bc
    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 706
    :cond_2bf
    const-string v0, "com.hkmc.micom.bcm"

    const-string v1, "com.hkmc.bcm.IBCMService"

    const-string v4, "getBattCondIndSta"

    invoke-direct {p0, v0, v1, v4, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object v0

    .line 707
    if-eqz v0, :cond_2d1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-gez v1, :cond_2db

    :cond_2d1
    iget v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmBattCond:I

    if-ltz v1, :cond_2db

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmBattCond:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 708
    :cond_2db
    if-eqz v0, :cond_2f6

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eqz v1, :cond_2e9

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v1, v2, :cond_2f6

    .line 709
    :cond_2e9
    const-string v1, "hv.conditioning_active"

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v2, :cond_3c9

    const-string v0, "1"

    :goto_2f3
    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 713
    :cond_2f6
    const-string v0, "com.hkmc.micom.system"

    const-string v1, "com.hkmc.micom.ISystemService"

    const-string v4, "getEPBStatus"

    invoke-direct {p0, v0, v1, v4, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object v0

    .line 714
    if-eqz v0, :cond_3d1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eq v1, v2, :cond_30e

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v1, v9, :cond_3d1

    .line 715
    :cond_30e
    const-string v1, "parking_brake"

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v9, :cond_3cd

    const-string v0, "1"

    :goto_318
    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 719
    :cond_31b
    :goto_31b
    return-void

    :cond_31c
    move v1, v3

    .line 618
    goto/16 :goto_35

    :cond_31f
    move v1, v3

    .line 629
    goto/16 :goto_9f

    :cond_322
    move v0, v3

    .line 639
    goto/16 :goto_f7

    :cond_325
    move v0, v3

    .line 646
    goto/16 :goto_134

    .line 655
    :cond_328
    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmWdwFl:I

    if-ltz v0, :cond_334

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmWdwFl:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_184

    :cond_334
    move-object v0, v4

    goto/16 :goto_184

    .line 656
    :cond_337
    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmWdwFr:I

    if-ltz v0, :cond_343

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmWdwFr:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_192

    :cond_343
    move-object v0, v4

    goto/16 :goto_192

    .line 657
    :cond_346
    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmWdwRl:I

    if-ltz v0, :cond_352

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmWdwRl:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_1a0

    :cond_352
    move-object v0, v4

    goto/16 :goto_1a0

    .line 658
    :cond_355
    iget v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmWdwRr:I

    if-ltz v1, :cond_1ae

    iget v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmWdwRr:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    goto/16 :goto_1ae

    .line 662
    :cond_361
    const-string v0, "0"

    goto/16 :goto_1d3

    .line 663
    :cond_365
    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmSunroofOpen:I

    if-eqz v0, :cond_36d

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmSunroofOpen:I

    if-ne v0, v2, :cond_1d6

    .line 664
    :cond_36d
    const-string v1, "sunroof.open"

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmSunroofOpen:I

    if-ne v0, v2, :cond_37a

    const-string v0, "1"

    :goto_375
    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_1d6

    :cond_37a
    const-string v0, "0"

    goto :goto_375

    :cond_37d
    move v0, v3

    .line 673
    goto/16 :goto_213

    .line 674
    :cond_380
    const-string v0, "0"

    goto/16 :goto_219

    .line 681
    :cond_384
    const-string v0, "0"

    goto/16 :goto_248

    .line 682
    :cond_388
    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmUnlockFl:I

    if-eqz v0, :cond_390

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmUnlockFl:I

    if-ne v0, v2, :cond_24b

    .line 683
    :cond_390
    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmUnlockFl:I

    if-eq v0, v2, :cond_3a0

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmUnlockFr:I

    if-eq v0, v2, :cond_3a0

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmUnlockRl:I

    if-eq v0, v2, :cond_3a0

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmUnlockRr:I

    if-ne v0, v2, :cond_3ac

    :cond_3a0
    move v0, v2

    .line 684
    :goto_3a1
    const-string v1, "door.lock_state"

    if-eqz v0, :cond_3ae

    const-string v0, "0"

    :goto_3a7
    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_24b

    :cond_3ac
    move v0, v3

    .line 683
    goto :goto_3a1

    .line 684
    :cond_3ae
    const-string v0, "1"

    goto :goto_3a7

    .line 689
    :cond_3b1
    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmCdmState:I

    goto/16 :goto_267

    .line 691
    :cond_3b5
    const-string v0, "0"

    goto/16 :goto_271

    .line 694
    :cond_3b9
    const-string v0, "0"

    goto/16 :goto_284

    .line 695
    :cond_3bd
    const-string v0, "0"

    goto/16 :goto_28f

    .line 700
    :cond_3c1
    const-string v0, "0"

    goto/16 :goto_2a9

    .line 703
    :cond_3c5
    const-string v0, "0"

    goto/16 :goto_2bc

    .line 709
    :cond_3c9
    const-string v0, "0"

    goto/16 :goto_2f3

    .line 715
    :cond_3cd
    const-string v0, "0"

    goto/16 :goto_318

    .line 716
    :cond_3d1
    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmParkBrake:I

    if-eq v0, v2, :cond_3d9

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmParkBrake:I

    if-ne v0, v9, :cond_31b

    .line 717
    :cond_3d9
    const-string v1, "parking_brake"

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmParkBrake:I

    if-ne v0, v9, :cond_3e6

    const-string v0, "1"

    :goto_3e1
    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_31b

    :cond_3e6
    const-string v0, "0"

    goto :goto_3e1
.end method

.method private pollDatcClimate(Ljava/util/Map;)V
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .prologue
    const/4 v13, 0x0

    const/4 v12, 0x2

    const/high16 v5, -0x80000000

    const/4 v7, 0x0

    const/4 v6, 0x1

    .line 420
    const/16 v0, 0xd

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcStatus(I)Ljava/lang/Float;

    move-result-object v0

    .line 421
    if-eqz v0, :cond_32a

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_32a

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 422
    :goto_20
    if-eq v0, v6, :cond_2e

    if-eq v0, v12, :cond_2e

    iget v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->datcStatusTempUnit:I

    if-eq v1, v6, :cond_2c

    iget v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->datcStatusTempUnit:I

    if-ne v1, v12, :cond_2e

    .line 423
    :cond_2c
    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->datcStatusTempUnit:I

    .line 425
    :cond_2e
    if-eq v0, v6, :cond_4e

    if-eq v0, v12, :cond_4e

    .line 426
    const-string v1, "com.hkmc.micom.datc"

    const-string v2, "com.hkmc.datc.IDATCService"

    const-string v3, "getTemperatureUnit"

    invoke-direct {p0, v1, v2, v3, v7}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object v1

    .line 427
    if-eqz v1, :cond_4e

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-eq v2, v6, :cond_4a

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ne v2, v12, :cond_4e

    .line 428
    :cond_4a
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 431
    :cond_4e
    invoke-direct {p0, v12}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcStatus(I)Ljava/lang/Float;

    move-result-object v1

    .line 433
    if-eq v0, v6, :cond_56

    if-ne v0, v12, :cond_330

    .line 434
    :cond_56
    if-ne v0, v6, :cond_32d

    move v0, v6

    .line 435
    :goto_59
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->lastKnownCelsius:Ljava/lang/Boolean;

    move v8, v0

    .line 451
    :goto_60
    const-string v1, "climate.temp_unit"

    if-eqz v8, :cond_3b3

    const-string v0, "C"

    :goto_66
    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 453
    iget v3, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->datcOutsideF10:I

    .line 454
    iget v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->datcOutsideC10:I

    .line 455
    if-ne v3, v5, :cond_71

    if-eq v1, v5, :cond_89

    .line 456
    :cond_71
    if-ne v1, v5, :cond_3b7

    const/high16 v0, 0x7fc00000    # Float.NaN

    .line 457
    :goto_75
    if-ne v3, v5, :cond_3bd

    const/high16 v2, 0x7fc00000    # Float.NaN

    .line 460
    :goto_79
    if-ne v1, v5, :cond_3c3

    const/16 v1, 0xff

    .line 462
    :goto_7d
    if-ne v3, v5, :cond_3c7

    const/16 v3, 0xff

    .line 463
    :goto_81
    if-eqz v8, :cond_3cb

    const-string v4, "C"

    :goto_85
    move-object v5, p1

    .line 458
    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/ipc/TemperatureNormalizer;->resolveAmbientPair(FIFILjava/lang/String;Ljava/util/Map;)V

    .line 467
    :cond_89
    const-string v0, "com.hkmc.micom.datc"

    const-string v1, "com.hkmc.datc.IDATCService"

    const-string v2, "getDriverOnlyValue"

    invoke-direct {p0, v0, v1, v2, v7}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object v11

    .line 468
    if-eqz v11, :cond_a8

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ltz v0, :cond_a8

    .line 469
    const-string v1, "climate.driver_only"

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v6, :cond_3cf

    const-string v0, "1"

    :goto_a5
    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 472
    :cond_a8
    const/16 v0, 0xc

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcStatus(I)Ljava/lang/Float;

    move-result-object v0

    .line 474
    if-eqz v0, :cond_595

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_595

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    cmpl-float v1, v1, v13

    if-ltz v1, :cond_595

    .line 475
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    if-ne v0, v6, :cond_3d3

    move v0, v6

    .line 476
    :goto_cd
    const-string v2, "climate.on"

    if-eqz v0, :cond_3d6

    const-string v1, "1"

    :goto_d3
    invoke-interface {p1, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move v9, v0

    .line 480
    :goto_d7
    const/16 v0, 0x8

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcStatus(I)Ljava/lang/Float;

    move-result-object v0

    .line 481
    if-eqz v0, :cond_110

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_110

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    cmpl-float v1, v1, v13

    if-ltz v1, :cond_110

    .line 482
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 483
    if-ltz v1, :cond_110

    const/4 v0, 0x3

    if-gt v1, v0, :cond_110

    .line 484
    const-string v2, "climate.auto"

    if-lt v1, v6, :cond_3da

    const-string v0, "1"

    :goto_104
    invoke-interface {p1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 485
    const-string v0, "climate.auto_level"

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 489
    :cond_110
    const-string v0, "climate.air_clean"

    const/4 v1, 0x7

    invoke-direct {p0, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcStatus(I)Ljava/lang/Float;

    move-result-object v1

    invoke-static {p1, v0, v1, v6}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->putDatcBool(Ljava/util/Map;Ljava/lang/String;Ljava/lang/Float;I)V

    .line 490
    const/16 v0, 0x9

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcStatus(I)Ljava/lang/Float;

    move-result-object v0

    .line 491
    const-string v1, "climate.ac"

    invoke-static {p1, v1, v0, v6}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->putDatcBool(Ljava/util/Map;Ljava/lang/String;Ljava/lang/Float;I)V

    .line 492
    const-string v0, "climate.front_defrost"

    const/16 v1, 0xa

    invoke-direct {p0, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcStatus(I)Ljava/lang/Float;

    move-result-object v1

    invoke-static {p1, v0, v1, v6}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->putDatcBool(Ljava/util/Map;Ljava/lang/String;Ljava/lang/Float;I)V

    .line 493
    const-string v0, "climate.recirc"

    const/16 v1, 0xb

    invoke-direct {p0, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcStatus(I)Ljava/lang/Float;

    move-result-object v1

    invoke-static {p1, v0, v1, v6}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->putDatcBool(Ljava/util/Map;Ljava/lang/String;Ljava/lang/Float;I)V

    .line 494
    const/16 v0, 0x16

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcStatus(I)Ljava/lang/Float;

    move-result-object v0

    .line 496
    if-eqz v0, :cond_592

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_592

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    cmpl-float v1, v1, v13

    if-ltz v1, :cond_592

    .line 497
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    if-ne v0, v6, :cond_3de

    move v0, v6

    .line 498
    :goto_160
    const-string v2, "climate.sync"

    if-eqz v0, :cond_3e1

    const-string v1, "1"

    :goto_166
    invoke-interface {p1, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move v10, v0

    .line 502
    :goto_16a
    const/16 v0, 0x30

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcStatus(I)Ljava/lang/Float;

    move-result-object v0

    .line 503
    if-eqz v0, :cond_3e5

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_3e5

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    if-eqz v1, :cond_190

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    if-ne v1, v6, :cond_3e5

    .line 504
    :cond_190
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 506
    :goto_19c
    if-eqz v0, :cond_3f9

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eqz v1, :cond_1aa

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v1, v6, :cond_3f9

    .line 507
    :cond_1aa
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->lastKnownHeatState:I

    .line 508
    const-string v1, "climate.heat"

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v6, :cond_3f5

    const-string v0, "1"

    :goto_1ba
    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 516
    :goto_1bd
    const-string v1, "com.hkmc.micom.datc"

    const-string v2, "com.hkmc.datc.IDATCService"

    const-string v3, "getClimateInfo"

    const/16 v4, 0x1a

    move-object v0, p0

    move v5, v7

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntArgInt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)Ljava/lang/Integer;

    move-result-object v0

    .line 517
    if-eqz v0, :cond_1e6

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eqz v1, :cond_1d9

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v1, v6, :cond_1e6

    .line 518
    :cond_1d9
    const-string v1, "climate.smart_vent"

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v6, :cond_425

    const-string v0, "1"

    :goto_1e3
    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 520
    :cond_1e6
    const-string v1, "com.hkmc.micom.datc"

    const-string v2, "com.hkmc.datc.IDATCService"

    const-string v3, "getClimateInfo"

    const/16 v4, 0x19

    move-object v0, p0

    move v5, v7

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntArgInt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)Ljava/lang/Integer;

    move-result-object v0

    .line 521
    if-eqz v0, :cond_20f

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eqz v1, :cond_202

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v1, v6, :cond_20f

    .line 522
    :cond_202
    const-string v1, "climate.auto_defog"

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v6, :cond_429

    const-string v0, "1"

    :goto_20c
    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 524
    :cond_20f
    const-string v1, "com.hkmc.micom.datc"

    const-string v2, "com.hkmc.datc.IDATCService"

    const-string v3, "getClimateInfo"

    const/16 v4, 0x17

    move-object v0, p0

    move v5, v7

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntArgInt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)Ljava/lang/Integer;

    move-result-object v0

    .line 525
    if-eqz v0, :cond_238

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eqz v1, :cond_22b

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v1, v6, :cond_238

    .line 526
    :cond_22b
    const-string v1, "climate.after_blow"

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v6, :cond_42d

    const-string v0, "1"

    :goto_235
    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 528
    :cond_238
    const-string v1, "com.hkmc.micom.datc"

    const-string v2, "com.hkmc.datc.IDATCService"

    const-string v3, "getClimateInfo"

    const/16 v4, 0x1b

    move-object v0, p0

    move v5, v7

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntArgInt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)Ljava/lang/Integer;

    move-result-object v0

    .line 529
    if-eqz v0, :cond_261

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eqz v1, :cond_254

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v1, v6, :cond_261

    .line 530
    :cond_254
    const-string v1, "climate.rear_lock"

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v6, :cond_431

    const-string v0, "1"

    :goto_25e
    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 534
    :cond_261
    const/16 v0, 0x2b

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcStatus(I)Ljava/lang/Float;

    move-result-object v0

    .line 535
    if-eqz v0, :cond_288

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_288

    .line 536
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 537
    if-eqz v0, :cond_27f

    if-ne v0, v6, :cond_288

    .line 538
    :cond_27f
    const-string v1, "climate.rear_on"

    if-nez v0, :cond_435

    const-string v0, "1"

    :goto_285
    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 543
    :cond_288
    const/4 v0, 0x5

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcStatus(I)Ljava/lang/Float;

    move-result-object v0

    .line 544
    if-eqz v0, :cond_2c2

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_2c2

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    cmpl-float v1, v1, v13

    if-ltz v1, :cond_2c2

    .line 545
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 546
    if-ltz v0, :cond_43d

    const/16 v1, 0x9

    if-gt v0, v1, :cond_43d

    .line 547
    if-gt v0, v6, :cond_439

    move v0, v7

    .line 548
    :goto_2b2
    if-lez v0, :cond_2b6

    .line 549
    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->lastKnownFanStep:I

    .line 551
    :cond_2b6
    const-string v1, "climate.fan_speed"

    if-eqz v9, :cond_2bb

    move v7, v0

    :cond_2bb
    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 557
    :cond_2c2
    :goto_2c2
    const/4 v0, 0x6

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcStatus(I)Ljava/lang/Float;

    move-result-object v0

    .line 558
    if-eqz v0, :cond_2ec

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_2ec

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    cmpl-float v1, v1, v13

    if-ltz v1, :cond_2ec

    .line 559
    const-string v1, "climate.vent_mode"

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 562
    :cond_2ec
    invoke-direct {p0, v12}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcStatus(I)Ljava/lang/Float;

    move-result-object v1

    .line 563
    const/4 v0, 0x0

    .line 564
    if-eqz v1, :cond_45e

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v2

    if-nez v2, :cond_45e

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v2

    const/high16 v3, 0x41200000    # 10.0f

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_45e

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v2

    const/high16 v3, 0x42be0000    # 95.0f

    cmpg-float v2, v2, v3

    if-gtz v2, :cond_45e

    .line 565
    if-eqz v8, :cond_450

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->formatHalf(F)Ljava/lang/String;

    move-result-object v0

    .line 566
    :goto_31b
    const-string v1, "climate.driver_temp"

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 575
    :cond_320
    :goto_320
    if-eqz v10, :cond_48e

    if-eqz v0, :cond_48e

    .line 576
    const-string v1, "climate.passenger_temp"

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 612
    :cond_329
    :goto_329
    return-void

    :cond_32a
    move v0, v7

    .line 421
    goto/16 :goto_20

    :cond_32d
    move v0, v7

    .line 434
    goto/16 :goto_59

    .line 436
    :cond_330
    if-eqz v1, :cond_357

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_357

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v0

    const/high16 v2, 0x41600000    # 14.0f

    cmpl-float v0, v0, v2

    if-ltz v0, :cond_357

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v0

    const/high16 v2, 0x42100000    # 36.0f

    cmpg-float v0, v0, v2

    if-gtz v0, :cond_357

    .line 438
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->lastKnownCelsius:Ljava/lang/Boolean;

    move v8, v6

    goto/16 :goto_60

    .line 439
    :cond_357
    if-eqz v1, :cond_37e

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_37e

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v0

    const/high16 v2, 0x42600000    # 56.0f

    cmpl-float v0, v0, v2

    if-ltz v0, :cond_37e

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v0

    const/high16 v1, 0x42be0000    # 95.0f

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_37e

    .line 441
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->lastKnownCelsius:Ljava/lang/Boolean;

    move v8, v7

    goto/16 :goto_60

    .line 442
    :cond_37e
    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->lastKnownCelsius:Ljava/lang/Boolean;

    if-eqz v0, :cond_38b

    .line 443
    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->lastKnownCelsius:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    move v8, v0

    goto/16 :goto_60

    .line 446
    :cond_38b
    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->datcAmbientStateC:I

    .line 447
    iget v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->datcAmbientStateF:I

    .line 448
    const/16 v2, 0xff

    if-eq v0, v2, :cond_3b1

    const/4 v2, -0x1

    if-eq v0, v2, :cond_3b1

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->datcOutsideC10:I

    if-eq v0, v5, :cond_3b1

    const/16 v0, 0xff

    if-eq v1, v0, :cond_3ad

    const/4 v0, -0x1

    if-eq v1, v0, :cond_3ad

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->datcOutsideF10:I

    const/16 v1, -0x190

    if-ne v0, v1, :cond_3b1

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->datcOutsideC10:I

    const/16 v1, -0x190

    if-eq v0, v1, :cond_3b1

    :cond_3ad
    move v0, v6

    :goto_3ae
    move v8, v0

    goto/16 :goto_60

    :cond_3b1
    move v0, v7

    goto :goto_3ae

    .line 451
    :cond_3b3
    const-string v0, "F"

    goto/16 :goto_66

    .line 456
    :cond_3b7
    int-to-float v0, v1

    const/high16 v2, 0x41200000    # 10.0f

    div-float/2addr v0, v2

    goto/16 :goto_75

    .line 457
    :cond_3bd
    int-to-float v2, v3

    const/high16 v4, 0x41200000    # 10.0f

    div-float/2addr v2, v4

    goto/16 :goto_79

    .line 460
    :cond_3c3
    iget v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->datcAmbientStateC:I

    goto/16 :goto_7d

    .line 462
    :cond_3c7
    iget v3, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->datcAmbientStateF:I

    goto/16 :goto_81

    .line 463
    :cond_3cb
    const-string v4, "F"

    goto/16 :goto_85

    .line 469
    :cond_3cf
    const-string v0, "0"

    goto/16 :goto_a5

    :cond_3d3
    move v0, v7

    .line 475
    goto/16 :goto_cd

    .line 476
    :cond_3d6
    const-string v1, "0"

    goto/16 :goto_d3

    .line 484
    :cond_3da
    const-string v0, "0"

    goto/16 :goto_104

    :cond_3de
    move v0, v7

    .line 497
    goto/16 :goto_160

    .line 498
    :cond_3e1
    const-string v1, "0"

    goto/16 :goto_166

    .line 505
    :cond_3e5
    const-string v1, "com.hkmc.micom.datc"

    const-string v2, "com.hkmc.datc.IDATCService"

    const-string v3, "getClimateInfo"

    const/16 v4, 0x18

    move-object v0, p0

    move v5, v7

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntArgInt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_19c

    .line 508
    :cond_3f5
    const-string v0, "0"

    goto/16 :goto_1ba

    .line 509
    :cond_3f9
    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->lastKnownHeatState:I

    if-ltz v0, :cond_40f

    .line 510
    const-string v1, "climate.heat"

    if-eqz v9, :cond_40c

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->lastKnownHeatState:I

    if-ne v0, v6, :cond_40c

    const-string v0, "1"

    :goto_407
    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_1bd

    :cond_40c
    const-string v0, "0"

    goto :goto_407

    .line 512
    :cond_40f
    const-string v1, "climate.heat"

    if-eqz v9, :cond_422

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->lastHeaterKw:F

    const/high16 v2, 0x3e800000    # 0.25f

    cmpl-float v0, v0, v2

    if-lez v0, :cond_422

    const-string v0, "1"

    :goto_41d
    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_1bd

    :cond_422
    const-string v0, "0"

    goto :goto_41d

    .line 518
    :cond_425
    const-string v0, "0"

    goto/16 :goto_1e3

    .line 522
    :cond_429
    const-string v0, "0"

    goto/16 :goto_20c

    .line 526
    :cond_42d
    const-string v0, "0"

    goto/16 :goto_235

    .line 530
    :cond_431
    const-string v0, "0"

    goto/16 :goto_25e

    .line 538
    :cond_435
    const-string v0, "0"

    goto/16 :goto_285

    .line 547
    :cond_439
    add-int/lit8 v0, v0, -0x1

    goto/16 :goto_2b2

    .line 552
    :cond_43d
    const/16 v1, 0xa

    if-ne v0, v1, :cond_2c2

    .line 553
    const-string v0, "climate.fan_speed"

    if-eqz v9, :cond_447

    iget v7, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->lastKnownFanStep:I

    :cond_447
    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_2c2

    .line 565
    :cond_450
    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_31b

    .line 567
    :cond_45e
    if-eqz v1, :cond_475

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    if-ne v2, v6, :cond_475

    .line 568
    const-string v0, "LO"

    .line 569
    const-string v1, "climate.driver_temp"

    const-string v2, "LO"

    invoke-interface {p1, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_320

    .line 570
    :cond_475
    if-eqz v1, :cond_320

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/16 v2, 0xfe

    if-ne v1, v2, :cond_320

    .line 571
    const-string v0, "HI"

    .line 572
    const-string v1, "climate.driver_temp"

    const-string v2, "HI"

    invoke-interface {p1, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_320

    .line 577
    :cond_48e
    if-eqz v11, :cond_49f

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v6, :cond_49f

    .line 578
    const-string v0, "climate.passenger_temp"

    const-string v1, "OFF"

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_329

    .line 579
    :cond_49f
    if-eqz v8, :cond_4fe

    .line 580
    const/16 v0, 0x1d

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcStatus(I)Ljava/lang/Float;

    move-result-object v0

    .line 581
    if-eqz v0, :cond_329

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_329

    .line 582
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 583
    if-ne v1, v6, :cond_4c6

    .line 584
    const-string v0, "climate.passenger_temp"

    const-string v1, "LO"

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_329

    .line 585
    :cond_4c6
    const/16 v2, 0xfe

    if-ne v1, v2, :cond_4d3

    .line 586
    const-string v0, "climate.passenger_temp"

    const-string v1, "HI"

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_329

    .line 587
    :cond_4d3
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    const/high16 v2, 0x40800000    # 4.0f

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_329

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    const/high16 v2, 0x42180000    # 38.0f

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_329

    .line 588
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    float-to-double v0, v0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    div-double/2addr v0, v2

    const-wide/high16 v2, 0x402c000000000000L    # 14.0

    add-double/2addr v0, v2

    .line 589
    const-string v2, "climate.passenger_temp"

    double-to-float v0, v0

    invoke-static {v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->formatHalf(F)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_329

    .line 593
    :cond_4fe
    const/16 v0, 0x1f

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcStatus(I)Ljava/lang/Float;

    move-result-object v0

    .line 594
    if-eqz v0, :cond_557

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_557

    .line 595
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 596
    if-ne v0, v6, :cond_523

    .line 597
    const-string v0, "climate.passenger_temp"

    const-string v1, "LO"

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_329

    .line 598
    :cond_523
    const/16 v1, 0xfe

    if-ne v0, v1, :cond_530

    .line 599
    const-string v0, "climate.passenger_temp"

    const-string v1, "HI"

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_329

    .line 600
    :cond_530
    const/16 v1, 0x3a

    if-lt v0, v1, :cond_543

    const/16 v1, 0x5f

    if-gt v0, v1, :cond_543

    .line 601
    const-string v1, "climate.passenger_temp"

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_329

    .line 602
    :cond_543
    const/4 v1, 0x6

    if-lt v0, v1, :cond_329

    const/16 v1, 0x22

    if-gt v0, v1, :cond_329

    .line 603
    const-string v1, "climate.passenger_temp"

    add-int/lit8 v0, v0, 0x38

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_329

    .line 606
    :cond_557
    const/16 v0, 0x1d

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callDatcStatus(I)Ljava/lang/Float;

    move-result-object v0

    .line 607
    if-eqz v0, :cond_329

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_329

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    const/high16 v2, 0x40800000    # 4.0f

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_329

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    const/high16 v2, 0x42180000    # 38.0f

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_329

    .line 608
    const-string v1, "climate.passenger_temp"

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    add-int/lit8 v0, v0, 0x38

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_329

    :cond_592
    move v10, v7

    goto/16 :goto_16a

    :cond_595
    move v9, v7

    goto/16 :goto_d7
.end method

.method private pollHevEvReady()Ljava/lang/Integer;
    .registers 8

    .prologue
    const/4 v6, 0x0

    .line 1885
    :try_start_1
    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->cachedHevEvRdyFlag:Ljava/lang/Integer;

    if-nez v0, :cond_22

    .line 1886
    const-string v0, "com.hkmc.hev.HEVManager$HEVFlag"

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {p0, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->getInterfaceLoader(Z)Ljava/lang/ClassLoader;

    move-result-object v2

    invoke-static {v0, v1, v2}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 1887
    const-string v1, "EV_RDY"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 1888
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->cachedHevEvRdyFlag:Ljava/lang/Integer;

    .line 1890
    :cond_22
    const-string v1, "com.hkmc.micom.hev"

    const-string v2, "com.hkmc.hev.IHEVService"

    const-string v3, "getHEVStatus"

    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->cachedHevEvRdyFlag:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v5, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntArgInt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)Ljava/lang/Integer;
    :try_end_33
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_33} :catch_35

    move-result-object v0

    .line 1892
    :goto_34
    return-object v0

    .line 1891
    :catch_35
    move-exception v0

    move-object v0, v6

    .line 1892
    goto :goto_34
.end method

.method private pollHevHybridStatus(Ljava/util/Map;)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .prologue
    const/16 v10, 0x3e8

    const/16 v7, 0xff

    const/4 v6, 0x1

    const/4 v9, 0x0

    const/high16 v8, 0x41200000    # 10.0f

    .line 1817
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 1818
    iget-wide v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->lastHevStatusPollMs:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_24

    iget-wide v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->lastHevStatusPollMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x3e8

    cmp-long v2, v2, v4

    if-gez v2, :cond_24

    .line 1819
    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->lastHevStatus:Ljava/util/Map;

    invoke-interface {p1, v0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 1859
    :goto_23
    return-void

    .line 1822
    :cond_24
    iput-wide v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->lastHevStatusPollMs:J

    .line 1823
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 1824
    const-string v1, "HEV_SYSTEM_MODE"

    const/4 v2, 0x6

    invoke-direct {p0, v1, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->readHevFlag(Ljava/lang/String;I)Ljava/lang/Integer;

    move-result-object v1

    .line 1825
    if-eqz v1, :cond_6c

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ltz v2, :cond_6c

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ge v2, v7, :cond_6c

    .line 1826
    const-string v2, "hev.mode"

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1827
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    sget-object v3, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->HEV_MODE_NAMES:[Ljava/lang/String;

    array-length v3, v3

    if-ge v2, v3, :cond_6c

    .line 1828
    const-string v2, "hev.mode_name"

    sget-object v3, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->HEV_MODE_NAMES:[Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    aget-object v3, v3, v4

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1829
    const-string v2, "hev.mode_text"

    sget-object v3, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->HEV_MODE_TEXT_KO:[Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    aget-object v1, v3, v1

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1832
    :cond_6c
    const-string v1, "CHARGE_STATE"

    const/4 v2, 0x7

    invoke-direct {p0, v1, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->readHevFlag(Ljava/lang/String;I)Ljava/lang/Integer;

    move-result-object v1

    .line 1833
    if-eqz v1, :cond_8a

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ltz v2, :cond_8a

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ge v2, v7, :cond_8a

    .line 1834
    const-string v2, "hev.battery_level"

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1836
    :cond_8a
    const-string v1, "ELECTRIC_MOTOR_USAGE"

    const/4 v2, 0x5

    invoke-direct {p0, v1, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->readHevFlag(Ljava/lang/String;I)Ljava/lang/Integer;

    move-result-object v1

    .line 1837
    if-eqz v1, :cond_aa

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ltz v2, :cond_aa

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/16 v3, 0x64

    if-gt v2, v3, :cond_aa

    .line 1838
    const-string v2, "hev.ev_usage"

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1840
    :cond_aa
    const-string v1, "AVG_FCI"

    const/4 v2, 0x2

    invoke-direct {p0, v1, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->readHevFlag(Ljava/lang/String;I)Ljava/lang/Integer;

    move-result-object v1

    .line 1841
    if-eqz v1, :cond_da

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-lez v2, :cond_da

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ge v2, v10, :cond_da

    .line 1842
    const-string v2, "hev.avg_fuel"

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v4, "%.1f"

    new-array v5, v6, [Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v8

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    aput-object v1, v5, v9

    invoke-static {v3, v4, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1846
    :cond_da
    const-string v1, "TERM_AVG_FCI_INDEX"

    const/4 v2, 0x3

    invoke-direct {p0, v1, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->readHevFlag(Ljava/lang/String;I)Ljava/lang/Integer;

    move-result-object v1

    .line 1847
    const-string v2, "TERM_AVG_FCI"

    const/4 v3, 0x4

    invoke-direct {p0, v2, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->readHevFlag(Ljava/lang/String;I)Ljava/lang/Integer;

    move-result-object v2

    .line 1848
    if-eqz v2, :cond_111

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-lez v3, :cond_111

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ge v3, v10, :cond_111

    .line 1849
    const-string v3, "hev.trip_fuel"

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v5, "%.1f"

    new-array v6, v6, [Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v7

    int-to-float v7, v7

    div-float/2addr v7, v8

    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    aput-object v7, v6, v9

    invoke-static {v4, v5, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1851
    :cond_111
    iget-object v3, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->driveFuelTracker:Lcom/gen5w/launcher/svc/DriveFuelTracker;

    .line 1852
    if-eqz v3, :cond_131

    .line 1853
    if-eqz v1, :cond_128

    if-eqz v2, :cond_128

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v3, v1, v2, v4, v5}, Lcom/gen5w/launcher/svc/DriveFuelTracker;->onHevSegmentSample(IIJ)V

    .line 1854
    :cond_128
    const-string v1, "hev.drive_fuel"

    invoke-virtual {v3}, Lcom/gen5w/launcher/svc/DriveFuelTracker;->getDriveFuelFormatted()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1856
    :cond_131
    iget-object v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->lastHevStatus:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 1857
    iget-object v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->lastHevStatus:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 1858
    invoke-interface {p1, v0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    goto/16 :goto_23
.end method

.method private static putByteFlag(Ljava/util/Map;Ljava/lang/String;Ljava/lang/Integer;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ")V"
        }
    .end annotation

    .prologue
    .line 2464
    if-eqz p2, :cond_17

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ltz v0, :cond_17

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0xff

    if-gt v0, v1, :cond_17

    .line 2465
    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2467
    :cond_17
    return-void
.end method

.method private static putDatcBool(Ljava/util/Map;Ljava/lang/String;Ljava/lang/Float;I)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/Float;",
            "I)V"
        }
    .end annotation

    .prologue
    .line 2458
    if-eqz p2, :cond_24

    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_24

    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_24

    .line 2459
    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    if-ne v0, p3, :cond_25

    const-string v0, "1"

    :goto_21
    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2461
    :cond_24
    return-void

    .line 2459
    :cond_25
    const-string v0, "0"

    goto :goto_21
.end method

.method private static putLockFlag(Ljava/util/Map;Ljava/lang/String;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .prologue
    .line 2483
    if-eqz p2, :cond_5

    const/4 v0, 0x1

    if-ne p2, v0, :cond_c

    .line 2484
    :cond_5
    if-nez p2, :cond_d

    const-string v0, "1"

    :goto_9
    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2486
    :cond_c
    return-void

    .line 2484
    :cond_d
    const-string v0, "0"

    goto :goto_9
.end method

.method private static putOpenFlag(Ljava/util/Map;Ljava/lang/String;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .prologue
    const/4 v0, 0x1

    .line 2477
    if-eqz p2, :cond_5

    if-ne p2, v0, :cond_c

    .line 2478
    :cond_5
    if-ne p2, v0, :cond_d

    const-string v0, "1"

    :goto_9
    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2480
    :cond_c
    return-void

    .line 2478
    :cond_d
    const-string v0, "0"

    goto :goto_9
.end method

.method private static putWindowFlag(Ljava/util/Map;Ljava/lang/String;Ljava/lang/Integer;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ")V"
        }
    .end annotation

    .prologue
    const/4 v1, 0x1

    .line 2471
    if-eqz p2, :cond_1a

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eqz v0, :cond_f

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v1, :cond_1a

    .line 2472
    :cond_f
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v1, :cond_1b

    const-string v0, "1"

    :goto_17
    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2474
    :cond_1a
    return-void

    .line 2472
    :cond_1b
    const-string v0, "0"

    goto :goto_17
.end method

.method private readHevFlag(Ljava/lang/String;I)Ljava/lang/Integer;
    .registers 10

    .prologue
    const/4 v6, 0x0

    .line 1864
    :try_start_1
    iget-object v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->cachedHevFlags:Ljava/util/Map;

    monitor-enter v1
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_4} :catch_41

    .line 1865
    :try_start_4
    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->cachedHevFlags:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;
    :try_end_c
    .catchall {:try_start_4 .. :try_end_c} :catchall_3e

    .line 1866
    if-nez v0, :cond_2c

    .line 1869
    :try_start_e
    const-string v0, "com.hkmc.hev.HEVManager$HEVFlag"

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct {p0, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->getInterfaceLoader(Z)Ljava/lang/ClassLoader;

    move-result-object v3

    invoke-static {v0, v2, v3}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 1870
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I
    :try_end_22
    .catch Ljava/lang/Throwable; {:try_start_e .. :try_end_22} :catch_44
    .catchall {:try_start_e .. :try_end_22} :catchall_3e

    move-result p2

    .line 1873
    :goto_23
    :try_start_23
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1874
    iget-object v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->cachedHevFlags:Ljava/util/Map;

    invoke-interface {v2, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1876
    :cond_2c
    monitor-exit v1
    :try_end_2d
    .catchall {:try_start_23 .. :try_end_2d} :catchall_3e

    .line 1877
    :try_start_2d
    const-string v1, "com.hkmc.micom.hev"

    const-string v2, "com.hkmc.hev.IHEVService"

    const-string v3, "getHEVStatus"

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v5, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntArgInt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)Ljava/lang/Integer;
    :try_end_3c
    .catch Ljava/lang/Throwable; {:try_start_2d .. :try_end_3c} :catch_41

    move-result-object v0

    .line 1879
    :goto_3d
    return-object v0

    .line 1876
    :catchall_3e
    move-exception v0

    :try_start_3f
    monitor-exit v1
    :try_end_40
    .catchall {:try_start_3f .. :try_end_40} :catchall_3e

    :try_start_40
    throw v0
    :try_end_41
    .catch Ljava/lang/Throwable; {:try_start_40 .. :try_end_41} :catch_41

    .line 1878
    :catch_41
    move-exception v0

    move-object v0, v6

    .line 1879
    goto :goto_3d

    .line 1871
    :catch_44
    move-exception v0

    goto :goto_23
.end method

.method private resolveListenerTx(Ljava/lang/String;Ljava/lang/String;I)I
    .registers 7

    .prologue
    .line 1898
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "$Stub"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {p0, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->getInterfaceLoader(Z)Ljava/lang/ClassLoader;

    move-result-object v2

    invoke-static {v0, v1, v2}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 1899
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "TRANSACTION_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 1900
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 1901
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I
    :try_end_3c
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3c} :catch_3e

    move-result p3

    .line 1903
    :goto_3d
    return p3

    .line 1902
    :catch_3e
    move-exception v0

    goto :goto_3d
.end method

.method private static resolveToggleArg(Ljava/lang/String;Z)Z
    .registers 6

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 1395
    if-eqz p0, :cond_4b

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4b

    .line 1396
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    .line 1397
    const-string v3, "1"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_30

    const-string v3, "on"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_30

    const-string v3, "true"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_31

    .line 1400
    :cond_30
    :goto_30
    return v0

    .line 1398
    :cond_31
    const-string v3, "0"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_49

    const-string v3, "off"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_49

    const-string v3, "false"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4b

    :cond_49
    move v0, v1

    goto :goto_30

    .line 1400
    :cond_4b
    if-eqz p1, :cond_30

    move v0, v1

    goto :goto_30
.end method

.method private varargs declared-synchronized resolveTx(Ljava/lang/String;Ljava/lang/String;Z[Ljava/lang/Class;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;
    .registers 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z[",
            "Ljava/lang/Class",
            "<*>;)",
            "Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;"
        }
    .end annotation

    .prologue
    .line 2051
    monitor-enter p0

    :try_start_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "#"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "#"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static/range {p4 .. p4}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->paramSig([Ljava/lang/Class;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 2052
    iget-object v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txCache:Ljava/util/Map;

    invoke-interface {v1, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;

    .line 2053
    if-eqz v1, :cond_38

    .line 2054
    iget v2, v1, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;->code:I
    :try_end_32
    .catchall {:try_start_1 .. :try_end_32} :catchall_e3

    const/4 v3, -0x2

    if-ne v2, v3, :cond_36

    const/4 v1, 0x0

    .line 2093
    :cond_36
    :goto_36
    monitor-exit p0

    return-object v1

    .line 2057
    :cond_38
    :try_start_38
    move/from16 v0, p3

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->getInterfaceLoader(Z)Ljava/lang/ClassLoader;

    move-result-object v7

    .line 2058
    const/4 v1, 0x0

    invoke-static {p1, v1, v7}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 2059
    const/4 v2, 0x0

    .line 2060
    invoke-virtual {v1}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v8

    array-length v9, v8

    const/4 v1, 0x0

    move v5, v1

    :goto_4b
    if-ge v5, v9, :cond_76

    aget-object v1, v8, v5

    .line 2061
    invoke-virtual {v1}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5d

    .line 2060
    :cond_59
    add-int/lit8 v1, v5, 0x1

    move v5, v1

    goto :goto_4b

    .line 2064
    :cond_5d
    invoke-virtual {v1}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v10

    .line 2065
    array-length v3, v10

    move-object/from16 v0, p4

    array-length v4, v0

    if-ne v3, v4, :cond_59

    .line 2068
    const/4 v3, 0x1

    .line 2069
    const/4 v4, 0x0

    :goto_69
    array-length v11, v10

    if-ge v4, v11, :cond_73

    .line 2070
    aget-object v11, v10, v4

    aget-object v12, p4, v4

    if-eq v11, v12, :cond_87

    .line 2071
    const/4 v3, 0x0

    .line 2075
    :cond_73
    if-eqz v3, :cond_59

    move-object v2, v1

    .line 2080
    :cond_76
    if-nez v2, :cond_8a

    .line 2081
    iget-object v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txCache:Ljava/util/Map;

    new-instance v2, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;

    const/4 v3, -0x2

    sget-object v4, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    invoke-direct {v2, v3, v4}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;-><init>(ILjava/lang/Class;)V

    invoke-interface {v1, v6, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2082
    const/4 v1, 0x0

    goto :goto_36

    .line 2069
    :cond_87
    add-int/lit8 v4, v4, 0x1

    goto :goto_69

    .line 2084
    :cond_8a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "$Stub"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    invoke-static {v1, v3, v7}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 2085
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "TRANSACTION_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 2086
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 2087
    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v3

    .line 2088
    new-instance v1, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;

    invoke-virtual {v2}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v2

    invoke-direct {v1, v3, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;-><init>(ILjava/lang/Class;)V

    .line 2089
    iget-object v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txCache:Ljava/util/Map;

    invoke-interface {v2, v6, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_d0
    .catch Ljava/lang/Throwable; {:try_start_38 .. :try_end_d0} :catch_d2
    .catchall {:try_start_38 .. :try_end_d0} :catchall_e3

    goto/16 :goto_36

    .line 2091
    :catch_d2
    move-exception v1

    .line 2092
    :try_start_d3
    iget-object v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txCache:Ljava/util/Map;

    new-instance v2, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;

    const/4 v3, -0x2

    sget-object v4, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    invoke-direct {v2, v3, v4}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;-><init>(ILjava/lang/Class;)V

    invoke-interface {v1, v6, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_e0
    .catchall {:try_start_d3 .. :try_end_e0} :catchall_e3

    .line 2093
    const/4 v1, 0x0

    goto/16 :goto_36

    .line 2051
    :catchall_e3
    move-exception v1

    monitor-exit p0

    throw v1
.end method

.method private declared-synchronized resolveTxByName(Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;
    .registers 9

    .prologue
    const/4 v3, -0x2

    const/4 v1, 0x0

    .line 2031
    monitor-enter p0

    :try_start_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "#ANY#"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 2032
    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txCache:Ljava/util/Map;

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;

    .line 2033
    if-eqz v0, :cond_2b

    .line 2034
    iget v2, v0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;->code:I
    :try_end_26
    .catchall {:try_start_3 .. :try_end_26} :catchall_85

    if-ne v2, v3, :cond_29

    move-object v0, v1

    .line 2046
    :cond_29
    :goto_29
    monitor-exit p0

    return-object v0

    .line 2037
    :cond_2b
    const/4 v0, 0x0

    :try_start_2c
    invoke-direct {p0, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->getInterfaceLoader(Z)Ljava/lang/ClassLoader;

    move-result-object v0

    .line 2038
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "$Stub"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v3, v4, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 2039
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "TRANSACTION_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 2040
    const/4 v0, 0x1

    invoke-virtual {v3, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 2041
    new-instance v0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v3

    sget-object v4, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    invoke-direct {v0, v3, v4}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;-><init>(ILjava/lang/Class;)V

    .line 2042
    iget-object v3, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txCache:Ljava/util/Map;

    invoke-interface {v3, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_74
    .catch Ljava/lang/Throwable; {:try_start_2c .. :try_end_74} :catch_75
    .catchall {:try_start_2c .. :try_end_74} :catchall_85

    goto :goto_29

    .line 2044
    :catch_75
    move-exception v0

    .line 2045
    :try_start_76
    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txCache:Ljava/util/Map;

    new-instance v3, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;

    const/4 v4, -0x2

    sget-object v5, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    invoke-direct {v3, v4, v5}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;-><init>(ILjava/lang/Class;)V

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_83
    .catchall {:try_start_76 .. :try_end_83} :catchall_85

    move-object v0, v1

    .line 2046
    goto :goto_29

    .line 2031
    :catchall_85
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private rpmWanted()Z
    .registers 12

    .prologue
    const/4 v4, 0x0

    const-wide/16 v2, 0x0

    .line 1920
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    .line 1921
    iget-wide v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->rpmWantCheckedMs:J

    sub-long v0, v6, v0

    const-wide/16 v8, 0x1f4

    cmp-long v0, v0, v8

    if-gez v0, :cond_14

    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->rpmWantCached:Z

    .line 1939
    :goto_13
    return v0

    .line 1922
    :cond_14
    iput-wide v6, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->rpmWantCheckedMs:J

    .line 1925
    :try_start_16
    sget-object v0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->RPM_WANT:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_6c

    sget-object v0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->RPM_WANT:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v8, 0x40

    cmp-long v0, v0, v8

    if-gez v0, :cond_6c

    .line 1926
    new-instance v5, Ljava/io/FileInputStream;

    sget-object v0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->RPM_WANT:Ljava/io/File;

    invoke-direct {v5, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_31
    .catch Ljava/lang/Throwable; {:try_start_16 .. :try_end_31} :catch_65

    .line 1928
    const/16 v0, 0x40

    :try_start_33
    new-array v0, v0, [B

    .line 1929
    invoke-virtual {v5, v0}, Ljava/io/FileInputStream;->read([B)I

    move-result v1

    .line 1930
    if-lez v1, :cond_6a

    new-instance v8, Ljava/lang/String;

    const/4 v9, 0x0

    const-string v10, "US-ASCII"

    invoke-direct {v8, v0, v9, v1, v10}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    :try_end_4a
    .catchall {:try_start_33 .. :try_end_4a} :catchall_60

    move-result-wide v0

    .line 1932
    :goto_4b
    :try_start_4b
    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V
    :try_end_4e
    .catch Ljava/lang/Throwable; {:try_start_4b .. :try_end_4e} :catch_65

    .line 1938
    :goto_4e
    cmp-long v2, v0, v2

    if-lez v2, :cond_68

    sub-long v0, v6, v0

    const-wide/16 v2, 0xbb8

    cmp-long v0, v0, v2

    if-gez v0, :cond_68

    const/4 v0, 0x1

    :goto_5b
    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->rpmWantCached:Z

    .line 1939
    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->rpmWantCached:Z

    goto :goto_13

    .line 1932
    :catchall_60
    move-exception v0

    :try_start_61
    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V

    .line 1933
    throw v0
    :try_end_65
    .catch Ljava/lang/Throwable; {:try_start_61 .. :try_end_65} :catch_65

    .line 1935
    :catch_65
    move-exception v0

    move-wide v0, v2

    .line 1936
    goto :goto_4e

    :cond_68
    move v0, v4

    .line 1938
    goto :goto_5b

    :cond_6a
    move-wide v0, v2

    goto :goto_4b

    :cond_6c
    move-wide v0, v2

    goto :goto_4e
.end method

.method private setAllWindows(IILjava/lang/String;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;
    .registers 13

    .prologue
    .line 1231
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->ensureVrSignalsEnabled()V

    .line 1232
    const-string v0, "com.hkmc.vr"

    const-string v1, "com.hkmc.vr.IVRService"

    const-string v2, "set_Window_ALL_UPDOWN"

    invoke-direct {p0, v0, v1, v2, p1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntWrite1(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v0

    .line 1233
    if-nez v0, :cond_1f

    .line 1234
    const-string v1, "com.hkmc.micom.bcm"

    const-string v2, "com.hkmc.bcm.IBCMService"

    const-string v3, "requestWindowAndIMSCmd"

    const/4 v6, 0x7

    move-object v0, p0

    move v4, p2

    move v5, p2

    move v7, p2

    move v8, p2

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntWrite5(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIII)Z

    move-result v0

    .line 1237
    :cond_1f
    new-instance v1, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    if-eqz v0, :cond_27

    :goto_23
    invoke-direct {v1, v0, p3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    return-object v1

    :cond_27
    const-string p3, "Window control unavailable"

    goto :goto_23
.end method

.method private setSeatClimate(Ljava/lang/String;ZIZ)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;
    .registers 13

    .prologue
    const/4 v7, 0x0

    const/4 v6, 0x1

    const/4 v1, 0x2

    .line 1469
    if-eqz p4, :cond_59

    if-eqz p2, :cond_59

    move v0, v1

    :goto_8
    invoke-static {v0, p3}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v7, v0}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 1470
    if-nez v4, :cond_5b

    const-string v0, "off"

    .line 1473
    :goto_14
    const-string v2, "driver"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_74

    const-string v2, "Driver "

    move-object v3, v2

    .line 1477
    :goto_1f
    if-eqz p2, :cond_90

    const-string v2, "seat_heat"

    :goto_23
    new-array v5, v1, [Ljava/lang/String;

    aput-object p1, v5, v7

    aput-object v0, v5, v6

    invoke-direct {p0, v2, v5}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->tryHmgCommandChecked(Ljava/lang/String;[Ljava/lang/String;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    move-result-object v2

    .line 1478
    if-eqz v2, :cond_98

    .line 1479
    iget-boolean v1, v2, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;->ok:Z

    if-eqz v1, :cond_96

    .line 1480
    new-instance v2, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-eqz p2, :cond_93

    const-string v1, "Heat -> "

    :goto_42
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v6, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    move-object v0, v2

    .line 1489
    :goto_58
    return-object v0

    .line 1469
    :cond_59
    const/4 v0, 0x3

    goto :goto_8

    .line 1471
    :cond_5b
    if-eqz p4, :cond_67

    if-eqz p2, :cond_67

    if-ne v4, v6, :cond_64

    const-string v0, "low"

    goto :goto_14

    :cond_64
    const-string v0, "high"

    goto :goto_14

    .line 1472
    :cond_67
    if-ne v4, v6, :cond_6c

    const-string v0, "low"

    goto :goto_14

    :cond_6c
    if-ne v4, v1, :cond_71

    const-string v0, "medium"

    goto :goto_14

    :cond_71
    const-string v0, "high"

    goto :goto_14

    .line 1474
    :cond_74
    const-string v2, "passenger"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_80

    const-string v2, "Passenger "

    move-object v3, v2

    goto :goto_1f

    .line 1475
    :cond_80
    const-string v2, "rear_left"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8c

    const-string v2, "Rear Left "

    move-object v3, v2

    goto :goto_1f

    :cond_8c
    const-string v2, "Rear Right "

    move-object v3, v2

    goto :goto_1f

    .line 1477
    :cond_90
    const-string v2, "seat_vent"

    goto :goto_23

    .line 1480
    :cond_93
    const-string v1, "Vent -> "

    goto :goto_42

    :cond_96
    move-object v0, v2

    .line 1481
    goto :goto_58

    .line 1483
    :cond_98
    if-nez v4, :cond_d4

    .line 1485
    :goto_9a
    const-string v2, "driver"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_e3

    const-string v2, "setFrontSeatHeatDrvStep"

    .line 1488
    :goto_a4
    const-string v4, "com.hkmc.micom.usm"

    const-string v5, "com.hkmc.usm.IUSMService"

    invoke-direct {p0, v4, v5, v2, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntWrite1(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v4

    .line 1489
    new-instance v2, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    if-eqz v4, :cond_ff

    .line 1490
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-eqz p2, :cond_fc

    const-string v1, "Heat -> "

    :goto_bd
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1491
    :goto_cf
    invoke-direct {v2, v4, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    move-object v0, v2

    .line 1489
    goto :goto_58

    .line 1484
    :cond_d4
    if-eqz p2, :cond_e0

    if-eqz p4, :cond_dd

    if-ne v4, v1, :cond_dd

    const/16 v1, 0x8

    goto :goto_9a

    :cond_dd
    add-int/lit8 v1, v4, 0x5

    goto :goto_9a

    :cond_e0
    add-int/lit8 v1, v4, 0x2

    goto :goto_9a

    .line 1486
    :cond_e3
    const-string v2, "passenger"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_ee

    const-string v2, "setFrontSeatHeatAstStep"

    goto :goto_a4

    .line 1487
    :cond_ee
    const-string v2, "rear_left"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f9

    const-string v2, "setRearSeatHeatLeftStep"

    goto :goto_a4

    :cond_f9
    const-string v2, "setRearSeatHeatRightStep"

    goto :goto_a4

    .line 1490
    :cond_fc
    const-string v1, "Vent -> "

    goto :goto_bd

    .line 1491
    :cond_ff
    const-string v0, "USM seat command unavailable"

    goto :goto_cf
.end method

.method private setSingleWindow(Ljava/lang/String;IIIIILjava/lang/String;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;
    .registers 18

    .prologue
    .line 1379
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->ensureVrSignalsEnabled()V

    .line 1380
    const-string v1, "com.hkmc.vr"

    const-string v2, "com.hkmc.vr.IVRService"

    invoke-direct {p0, v1, v2, p1, p2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntWrite1(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v1

    .line 1381
    if-nez v1, :cond_1e

    .line 1382
    const-string v2, "com.hkmc.micom.bcm"

    const-string v3, "com.hkmc.bcm.IBCMService"

    const-string v4, "requestWindowAndIMSCmd"

    const/4 v7, 0x7

    move-object v1, p0

    move v5, p3

    move v6, p4

    move v8, p5

    move/from16 v9, p6

    invoke-direct/range {v1 .. v9}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntWrite5(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIII)Z

    move-result v1

    .line 1384
    :cond_1e
    new-instance v2, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    if-eqz v1, :cond_28

    :goto_22
    move-object/from16 v0, p7

    invoke-direct {v2, v1, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    return-object v2

    :cond_28
    const-string p7, "Window control unavailable"

    goto :goto_22
.end method

.method private static sleepQuietly(J)V
    .registers 4

    .prologue
    .line 1224
    :try_start_0
    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_3} :catch_4

    .line 1228
    :goto_3
    return-void

    .line 1225
    :catch_4
    move-exception v0

    .line 1226
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    goto :goto_3
.end method

.method private varargs tryHmgCommandChecked(Ljava/lang/String;[Ljava/lang/String;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;
    .registers 4

    .prologue
    .line 1517
    const/4 v0, 0x0

    return-object v0
.end method

.method private tryLaunchpadService(Z)Z
    .registers 12

    .prologue
    const/4 v3, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 1521
    if-eqz p1, :cond_39

    .line 1522
    const-string v0, "com.paytondev.launchpad.PRECONDITION_STOP"

    .line 1524
    :goto_7
    new-array v5, v3, [Ljava/lang/String;

    const-string v3, "com.paytondev.precondition"

    aput-object v3, v5, v2

    const-string v3, "com.paytondev.launchpad"

    aput-object v3, v5, v1

    .line 1525
    array-length v6, v5

    move v4, v2

    :goto_13
    if-ge v4, v6, :cond_87

    aget-object v3, v5, v4

    .line 1526
    new-instance v7, Ljava/io/File;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "/data/data/"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->isDirectory()Z

    move-result v7

    if-nez v7, :cond_3c

    .line 1525
    :cond_35
    :goto_35
    add-int/lit8 v3, v4, 0x1

    move v4, v3

    goto :goto_13

    .line 1523
    :cond_39
    const-string v0, "com.paytondev.launchpad.PRECONDITION_START"

    goto :goto_7

    .line 1530
    :cond_3c
    const/4 v7, 0x6

    :try_start_3d
    new-array v7, v7, [Ljava/lang/String;

    const/4 v8, 0x0

    const-string v9, "/system/bin/am"

    aput-object v9, v7, v8

    const/4 v8, 0x1

    const-string v9, "startservice"

    aput-object v9, v7, v8

    const/4 v8, 0x2

    const-string v9, "-a"

    aput-object v9, v7, v8

    const/4 v8, 0x3

    aput-object v0, v7, v8

    const/4 v8, 0x4

    const-string v9, "-n"

    aput-object v9, v7, v8

    const/4 v8, 0x5

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v9, "/com.paytondev.launchpad.PreconditioningService"

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v7, v8

    const-wide/16 v8, 0x5dc

    invoke-static {v7, v8, v9}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->runCommandCapture([Ljava/lang/String;J)Lcom/gen5w/launcher/svc/PreferredHomeHelper$CommandResult;

    move-result-object v3

    .line 1535
    iget v7, v3, Lcom/gen5w/launcher/svc/PreferredHomeHelper$CommandResult;->exitCode:I

    if-nez v7, :cond_85

    iget-object v3, v3, Lcom/gen5w/launcher/svc/PreferredHomeHelper$CommandResult;->output:Ljava/lang/String;

    const-string v7, "Error:"

    invoke-virtual {v3, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    :try_end_7d
    .catch Ljava/lang/Throwable; {:try_start_3d .. :try_end_7d} :catch_89

    move-result v3

    if-nez v3, :cond_85

    move v3, v1

    .line 1536
    :goto_81
    if-eqz v3, :cond_35

    move v0, v1

    .line 1542
    :goto_84
    return v0

    :cond_85
    move v3, v2

    .line 1535
    goto :goto_81

    :cond_87
    move v0, v2

    .line 1542
    goto :goto_84

    .line 1539
    :catch_89
    move-exception v3

    goto :goto_35
.end method

.method private static validSpeed(Ljava/lang/Float;)F
    .registers 3

    .prologue
    .line 214
    if-eqz p0, :cond_1f

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_1f

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_1f

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    const/high16 v1, 0x43c80000    # 400.0f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_22

    :cond_1f
    const/high16 v0, 0x7fc00000    # Float.NaN

    :goto_21
    return v0

    :cond_22
    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    goto :goto_21
.end method

.method private vent()Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;
    .registers 8

    .prologue
    const/4 v6, 0x1

    .line 1252
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 1253
    iget-wide v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->lastVentMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x7d0

    cmp-long v2, v2, v4

    if-ltz v2, :cond_18

    iget-object v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->venting:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v2

    if-nez v2, :cond_20

    :cond_18
    new-instance v0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    const-string v1, "Windows Vent: already sent"

    invoke-direct {v0, v6, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    .line 1262
    :goto_1f
    return-object v0

    .line 1254
    :cond_20
    iput-wide v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->lastVentMs:J

    .line 1255
    new-instance v0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$1;

    const-string v1, "km-vent"

    invoke-direct {v0, p0, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$1;-><init>(Lcom/gen5w/launcher/svc/DirectCarServiceBridge;Ljava/lang/String;)V

    .line 1260
    invoke-virtual {v0, v6}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 1261
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1262
    new-instance v0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    const-string v1, "Windows Vent"

    invoke-direct {v0, v6, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    goto :goto_1f
.end method

.method private static ventLearned()I
    .registers 3

    .prologue
    const/4 v1, -0x1

    .line 1350
    :try_start_1
    new-instance v2, Ljava/io/FileInputStream;

    sget-object v0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->VENT_WAY:Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 1351
    invoke-virtual {v2}, Ljava/io/FileInputStream;->read()I

    move-result v0

    add-int/lit8 v0, v0, -0x30

    .line 1352
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    .line 1353
    if-ltz v0, :cond_19

    sget-object v2, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->VENT_WAYS:[[I

    array-length v2, v2
    :try_end_16
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_16} :catch_1b

    if-ge v0, v2, :cond_19

    .line 1355
    :goto_18
    return v0

    :cond_19
    move v0, v1

    .line 1353
    goto :goto_18

    .line 1354
    :catch_1b
    move-exception v0

    move v0, v1

    .line 1355
    goto :goto_18
.end method

.method private static ventModeName(I)Ljava/lang/String;
    .registers 3

    .prologue
    .line 2527
    packed-switch p0, :pswitch_data_2a

    .line 2535
    :pswitch_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MODE "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_16
    return-object v0

    .line 2528
    :pswitch_17
    const-string v0, "AUTO"

    goto :goto_16

    .line 2529
    :pswitch_1a
    const-string v0, "FACE"

    goto :goto_16

    .line 2530
    :pswitch_1d
    const-string v0, "BI-LEVEL"

    goto :goto_16

    .line 2531
    :pswitch_20
    const-string v0, "FLOOR"

    goto :goto_16

    .line 2532
    :pswitch_23
    const-string v0, "FLOOR+DEF"

    goto :goto_16

    .line 2534
    :pswitch_26
    const-string v0, "DEFROST"

    goto :goto_16

    .line 2527
    nop

    :pswitch_data_2a
    .packed-switch 0x0
        :pswitch_17
        :pswitch_1a
        :pswitch_1d
        :pswitch_20
        :pswitch_23
        :pswitch_26
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_26
    .end packed-switch
.end method

.method private static ventNote(Ljava/lang/String;)V
    .registers 9

    .prologue
    .line 1371
    :try_start_0
    new-instance v1, Ljava/io/FileWriter;

    sget-object v2, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->VENT_LOG:Ljava/io/File;

    sget-object v0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->VENT_LOG:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v4

    const-wide/32 v6, 0xea60

    cmp-long v0, v4, v6

    if-gez v0, :cond_3e

    const/4 v0, 0x1

    :goto_12
    invoke-direct {v1, v2, v0}, Ljava/io/FileWriter;-><init>(Ljava/io/File;Z)V

    .line 1372
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V

    .line 1373
    invoke-virtual {v1}, Ljava/io/FileWriter;->close()V
    :try_end_3d
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3d} :catch_40

    .line 1376
    :goto_3d
    return-void

    .line 1371
    :cond_3e
    const/4 v0, 0x0

    goto :goto_12

    .line 1374
    :catch_40
    move-exception v0

    goto :goto_3d
.end method

.method private ventNow()V
    .registers 12

    .prologue
    const/4 v10, 0x3

    const/4 v1, -0x1

    const/4 v9, 0x2

    const/4 v5, 0x0

    const/4 v4, 0x1

    .line 1266
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->ensureBcmListenerRegistered()V

    .line 1267
    invoke-static {}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->ventLearned()I

    move-result v8

    .line 1268
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->windowStates()[I

    move-result-object v2

    .line 1269
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "press: windows "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v2}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", known way "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->ventNote(Ljava/lang/String;)V

    .line 1270
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->ensureVrSignalsEnabled()V

    move v0, v1

    .line 1271
    :goto_38
    sget-object v3, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->VENT_WAYS:[[I

    array-length v3, v3

    if-ge v0, v3, :cond_7d

    .line 1272
    if-gez v0, :cond_49

    move v7, v8

    .line 1273
    :goto_40
    if-ltz v7, :cond_46

    if-ltz v0, :cond_4b

    if-ne v7, v8, :cond_4b

    .line 1271
    :cond_46
    add-int/lit8 v0, v0, 0x1

    goto :goto_38

    :cond_49
    move v7, v0

    .line 1272
    goto :goto_40

    .line 1274
    :cond_4b
    aget v3, v2, v5

    if-ne v3, v4, :cond_67

    aget v3, v2, v4

    if-ne v3, v4, :cond_67

    move v3, v4

    :goto_54
    aget v6, v2, v9

    if-ne v6, v4, :cond_69

    aget v2, v2, v10

    if-ne v2, v4, :cond_69

    move v6, v4

    .line 1275
    :goto_5d
    if-gez v8, :cond_6b

    move v2, v5

    :goto_60
    if-le v0, v2, :cond_6d

    if-eqz v3, :cond_6d

    if-eqz v6, :cond_6d

    .line 1293
    :cond_66
    :goto_66
    return-void

    :cond_67
    move v3, v5

    .line 1274
    goto :goto_54

    :cond_69
    move v6, v5

    goto :goto_5d

    :cond_6b
    move v2, v1

    .line 1275
    goto :goto_60

    .line 1276
    :cond_6d
    invoke-direct {p0, v7}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->ventTry(I)[I

    move-result-object v2

    .line 1277
    invoke-static {v2, v4}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->all([II)Z

    move-result v3

    if-eqz v3, :cond_46

    .line 1278
    if-eq v7, v8, :cond_66

    invoke-static {v7}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->ventRemember(I)V

    goto :goto_66

    .line 1282
    :cond_7d
    aget v0, v2, v5

    if-eq v0, v4, :cond_c6

    aget v0, v2, v4

    if-eq v0, v4, :cond_c6

    move v1, v5

    .line 1283
    :goto_86
    const/4 v0, 0x5

    if-ge v1, v0, :cond_a8

    move v0, v5

    .line 1284
    :goto_8a
    if-ge v0, v9, :cond_9f

    const-string v2, "com.hkmc.vr"

    const-string v3, "com.hkmc.vr.IVRService"

    sget-object v6, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->VENT_WINDOWS:[Ljava/lang/String;

    aget-object v6, v6, v0

    invoke-direct {p0, v2, v3, v6, v4}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntWrite1(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z

    const-wide/16 v2, 0x12c

    invoke-static {v2, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->sleepQuietly(J)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_8a

    .line 1285
    :cond_9f
    const-wide/16 v2, 0x1f4

    invoke-static {v2, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->sleepQuietly(J)V

    .line 1283
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_86

    .line 1287
    :cond_a8
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->windowStates()[I

    move-result-object v2

    .line 1288
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "front, 5 times code 1 -> "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v2}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->ventNote(Ljava/lang/String;)V

    .line 1290
    :cond_c6
    invoke-static {v2, v4}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->any([II)Z

    move-result v0

    if-eqz v0, :cond_da

    .line 1291
    aget v0, v2, v9

    if-ne v0, v4, :cond_d4

    aget v0, v2, v10

    if-eq v0, v4, :cond_66

    :cond_d4
    const-string v0, "\ucc3d\ubb38 \ud658\uae30: \ub4b7\ucc3d\ubb38\uc740 \ucc28\uac00 \ubc18\uc751\ud558\uc9c0 \uc54a\uc558\uc5b4\uc694"

    invoke-static {v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->ventToast(Ljava/lang/String;)V

    goto :goto_66

    .line 1292
    :cond_da
    const-string v0, "\ucc3d\ubb38 \ud658\uae30: \ucc28\uac00 \ubc18\uc751\ud558\uc9c0 \uc54a\uc558\uc5b4\uc694"

    invoke-static {v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->ventToast(Ljava/lang/String;)V

    goto :goto_66
.end method

.method private static ventRemember(I)V
    .registers 4

    .prologue
    .line 1361
    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    sget-object v1, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->VENT_WAY:Ljava/io/File;

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 1362
    add-int/lit8 v1, p0, 0x30

    invoke-virtual {v0, v1}, Ljava/io/FileOutputStream;->write(I)V

    .line 1363
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_f
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_f} :catch_10

    .line 1367
    :goto_f
    return-void

    .line 1364
    :catch_10
    move-exception v0

    .line 1365
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "not remembered: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->ventNote(Ljava/lang/String;)V

    goto :goto_f
.end method

.method private ventSend(I)V
    .registers 9

    .prologue
    const/4 v0, 0x0

    const/4 v6, 0x1

    .line 1323
    sget-object v1, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->VENT_WAYS:[[I

    aget-object v1, v1, p1

    .line 1324
    aget v2, v1, v0

    if-ne v2, v6, :cond_16

    .line 1325
    const-string v0, "com.hkmc.vr"

    const-string v2, "com.hkmc.vr.IVRService"

    const-string v3, "set_Window_ALL_UPDOWN"

    aget v1, v1, v6

    invoke-direct {p0, v0, v2, v3, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntWrite1(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z

    .line 1332
    :cond_15
    return-void

    .line 1328
    :cond_16
    :goto_16
    sget-object v2, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->VENT_WINDOWS:[Ljava/lang/String;

    array-length v2, v2

    if-ge v0, v2, :cond_15

    .line 1329
    if-lez v0, :cond_22

    const-wide/16 v2, 0xf0

    invoke-static {v2, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->sleepQuietly(J)V

    .line 1330
    :cond_22
    const-string v2, "com.hkmc.vr"

    const-string v3, "com.hkmc.vr.IVRService"

    sget-object v4, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->VENT_WINDOWS:[Ljava/lang/String;

    aget-object v4, v4, v0

    aget v5, v1, v6

    invoke-direct {p0, v2, v3, v4, v5}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntWrite1(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z

    .line 1328
    add-int/lit8 v0, v0, 0x1

    goto :goto_16
.end method

.method private static ventToast(Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 1318
    const/16 v0, 0xa

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "/system/bin/am"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "broadcast"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "-a"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "com.hkmc.intent.action.TOAST"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "-e"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "com.hkmc.intent.extra.TOAST_MESSAGE"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    aput-object p0, v0, v1

    const/4 v1, 0x7

    const-string v2, "--ez"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "com.hkmc.intent.extra.TOAST_POPUPSHOWING"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "true"

    aput-object v2, v0, v1

    invoke-static {v0}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->runCommandCapture([Ljava/lang/String;)Lcom/gen5w/launcher/svc/PreferredHomeHelper$CommandResult;

    .line 1320
    return-void
.end method

.method private ventTry(I)[I
    .registers 14

    .prologue
    const/4 v1, 0x0

    .line 1297
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    .line 1298
    new-instance v8, Ljava/lang/StringBuilder;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "way "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ":"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v8, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1299
    const-string v3, ""

    .line 1300
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->ventSend(I)V

    .line 1301
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->windowStates()[I

    move-result-object v4

    move v5, v1

    move v0, v1

    .line 1303
    :goto_2e
    const/16 v2, 0x28

    if-ge v5, v2, :cond_ad

    .line 1304
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->windowStates()[I

    move-result-object v4

    .line 1305
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "open"

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v4}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v9, " far"

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v9, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->wdwDetail:[I

    invoke-static {v9}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v9, " move"

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v9, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->wdwAct:[I

    invoke-static {v9}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1306
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_95

    .line 1307
    const-string v0, " +"

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v10

    sub-long/2addr v10, v6

    invoke-virtual {v0, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "ms "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v0, v1

    .line 1311
    :goto_8c
    const-wide/16 v10, 0x64

    invoke-static {v10, v11}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->sleepQuietly(J)V

    .line 1303
    add-int/lit8 v5, v5, 0x1

    move-object v3, v2

    goto :goto_2e

    .line 1310
    :cond_95
    const/4 v2, 0x1

    invoke-static {v4, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->all([II)Z

    move-result v2

    if-eqz v2, :cond_ab

    add-int/lit8 v0, v0, 0x1

    const/16 v2, 0xf

    if-le v0, v2, :cond_ab

    move-object v0, v4

    .line 1313
    :goto_a3
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->ventNote(Ljava/lang/String;)V

    .line 1314
    return-object v0

    :cond_ab
    move-object v2, v3

    goto :goto_8c

    :cond_ad
    move-object v0, v4

    goto :goto_a3
.end method

.method private windowStates()[I
    .registers 11

    .prologue
    const/4 v5, 0x3

    const/4 v1, 0x2

    const/4 v9, 0x4

    const/4 v8, 0x1

    const/4 v2, 0x0

    .line 1336
    new-array v3, v9, [Ljava/lang/String;

    const-string v0, "getDrvWdwOpenState"

    aput-object v0, v3, v2

    const-string v0, "getAstWdwOpenState"

    aput-object v0, v3, v8

    const-string v0, "getRLWdwOpenState"

    aput-object v0, v3, v1

    const-string v0, "getRRWdwOpenState"

    aput-object v0, v3, v5

    .line 1337
    new-array v4, v9, [I

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmWdwFl:I

    aput v0, v4, v2

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmWdwFr:I

    aput v0, v4, v8

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmWdwRl:I

    aput v0, v4, v1

    iget v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->bcmWdwRr:I

    aput v0, v4, v5

    new-array v5, v9, [I

    move v1, v2

    .line 1338
    :goto_2c
    if-ge v1, v9, :cond_5d

    .line 1339
    const-string v0, "com.hkmc.micom.bcm"

    const-string v6, "com.hkmc.bcm.IBCMService"

    aget-object v7, v3, v1

    invoke-direct {p0, v0, v6, v7, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object v0

    .line 1340
    if-eqz v0, :cond_50

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-eqz v6, :cond_46

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-ne v6, v8, :cond_50

    :cond_46
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :goto_4a
    aput v0, v5, v1

    .line 1338
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_2c

    .line 1340
    :cond_50
    aget v0, v4, v1

    if-eqz v0, :cond_58

    aget v0, v4, v1

    if-ne v0, v8, :cond_5b

    :cond_58
    aget v0, v4, v1

    goto :goto_4a

    :cond_5b
    const/4 v0, -0x1

    goto :goto_4a

    .line 1342
    :cond_5d
    return-object v5
.end method


# virtual methods
.method executeCommand(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;"
        }
    .end annotation

    .prologue
    const/4 v4, 0x0

    .line 722
    if-nez p1, :cond_50

    const-string v1, ""

    .line 723
    :goto_5
    if-nez p2, :cond_5b

    const-string v0, ""

    .line 724
    :goto_9
    const/16 v2, 0x3a

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    .line 725
    if-lez v2, :cond_29

    .line 726
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_21

    .line 727
    add-int/lit8 v0, v2, 0x1

    invoke-virtual {v1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 729
    :cond_21
    invoke-virtual {v1, v4, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 731
    :cond_29
    if-eqz p3, :cond_60

    .line 732
    :goto_2b
    invoke-static {v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->kmAllowed(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_66

    .line 733
    new-instance v0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Refused: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " is not enabled in this build"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v4, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    .line 738
    :goto_4f
    return-object v0

    .line 722
    :cond_50
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    goto :goto_5

    .line 723
    :cond_5b
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_9

    .line 731
    :cond_60
    new-instance p3, Ljava/util/HashMap;

    invoke-direct {p3}, Ljava/util/HashMap;-><init>()V

    goto :goto_2b

    .line 736
    :cond_66
    :try_start_66
    invoke-direct {p0, v1, v0, p3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->executeCommandInternal(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;
    :try_end_69
    .catch Ljava/lang/Throwable; {:try_start_66 .. :try_end_69} :catch_6b

    move-result-object v0

    goto :goto_4f

    .line 737
    :catch_6b
    move-exception v1

    .line 738
    new-instance v0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Exception: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v4, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;-><init>(ZLjava/lang/String;)V

    goto :goto_4f
.end method

.method flushDriveFuel()V
    .registers 2

    .prologue
    .line 194
    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->driveFuelTracker:Lcom/gen5w/launcher/svc/DriveFuelTracker;

    .line 195
    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/DriveFuelTracker;->flush()V

    .line 196
    :cond_7
    return-void
.end method

.method initDriveFuel(Ljava/io/File;)V
    .registers 3

    .prologue
    .line 190
    new-instance v0, Lcom/gen5w/launcher/svc/DriveFuelTracker;

    invoke-direct {v0, p1}, Lcom/gen5w/launcher/svc/DriveFuelTracker;-><init>(Ljava/io/File;)V

    iput-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->driveFuelTracker:Lcom/gen5w/launcher/svc/DriveFuelTracker;

    .line 191
    return-void
.end method

.method pollDriveFuelBackground()V
    .registers 19

    .prologue
    .line 200
    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->driveFuelTracker:Lcom/gen5w/launcher/svc/DriveFuelTracker;

    .line 201
    if-nez v10, :cond_7

    .line 211
    :cond_6
    :goto_6
    return-void

    .line 202
    :cond_7
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v14

    .line 203
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    .line 204
    const-string v3, "tm_hscan_service"

    const-string v4, "com.hkmc.telematics.hscan.tm_interface.ITM_HSCANService"

    const-string v5, "getCarSpeed"

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object/from16 v2, p0

    invoke-direct/range {v2 .. v7}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callFloatArgByte(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;BZ)Ljava/lang/Float;

    move-result-object v2

    .line 205
    invoke-direct/range {p0 .. p0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->pollHevEvReady()Ljava/lang/Integer;

    move-result-object v12

    .line 206
    if-eqz v12, :cond_65

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_65

    const/4 v4, 0x1

    :goto_2b
    invoke-static {v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->validSpeed(Ljava/lang/Float;)F

    move-result v5

    move-object v3, v10

    move-wide v6, v14

    invoke-virtual/range {v3 .. v9}, Lcom/gen5w/launcher/svc/DriveFuelTracker;->onIgnitionAndSpeed(ZFJJ)V

    .line 207
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->driveStart:Lcom/gen5w/launcher/svc/DriveStart;

    invoke-static {v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->validSpeed(Ljava/lang/Float;)F

    move-result v13

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v16

    invoke-virtual/range {v11 .. v17}, Lcom/gen5w/launcher/svc/DriveStart;->sample(Ljava/lang/Integer;FJJ)V

    .line 208
    const-string v2, "TERM_AVG_FCI_INDEX"

    const/4 v3, 0x3

    move-object/from16 v0, p0

    invoke-direct {v0, v2, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->readHevFlag(Ljava/lang/String;I)Ljava/lang/Integer;

    move-result-object v2

    .line 209
    const-string v3, "TERM_AVG_FCI"

    const/4 v4, 0x4

    move-object/from16 v0, p0

    invoke-direct {v0, v3, v4}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->readHevFlag(Ljava/lang/String;I)Ljava/lang/Integer;

    move-result-object v3

    .line 210
    if-eqz v2, :cond_6

    if-eqz v3, :cond_6

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v10, v2, v3, v8, v9}, Lcom/gen5w/launcher/svc/DriveFuelTracker;->onHevSegmentSample(IIJ)V

    goto :goto_6

    .line 206
    :cond_65
    const/4 v4, 0x0

    goto :goto_2b
.end method

.method private pollExtended0(Ljava/util/Map;)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .prologue
    const v10, 0x47435000    # 50000.0f

    const/high16 v9, 0x42c80000    # 100.0f

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    .line 298
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->ensureBcmListenerRegistered()V

    .line 299
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->ensureDatcListenerRegistered()V

    .line 302
    const-string v1, "tm_hscan_service"

    const-string v2, "com.hkmc.telematics.hscan.tm_interface.ITM_HSCANService"

    const-string v3, "ableDriveDistance"

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntArgByte(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;BZ)Ljava/lang/Integer;

    move-result-object v0

    .line 303
    if-eqz v0, :cond_32

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ltz v1, :cond_32

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/16 v2, 0x9c4

    if-ge v1, v2, :cond_32

    .line 304
    const-string v1, "hv.range"

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 306
    :cond_32
    const-string v0, "tm_hscan_service"

    const-string v1, "com.hkmc.telematics.hscan.tm_interface.ITM_HSCANService"

    const-string v2, "remainBatteryPercentage"

    invoke-direct {p0, v0, v1, v2, v5}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callNumericNoArgAsFloat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Float;

    move-result-object v0

    .line 307
    if-eqz v0, :cond_65

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_65

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    cmpl-float v1, v1, v8

    if-ltz v1, :cond_65

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    cmpg-float v1, v1, v9

    if-gtz v1, :cond_65

    .line 308
    const-string v1, "hv.soc"

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->formatCompactFloat(F)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 310
    :cond_65
    const-string v1, "tm_hscan_service"

    const-string v2, "com.hkmc.telematics.hscan.tm_interface.ITM_HSCANService"

    const-string v3, "getOdometer"

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callFloatArgByte(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;BZ)Ljava/lang/Float;

    move-result-object v0

    .line 311
    if-eqz v0, :cond_91

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_91

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    cmpl-float v1, v1, v8

    if-lez v1, :cond_91

    .line 312
    const-string v1, "odometer"

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->formatCompactFloat(F)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 314
    :cond_91
    const-string v0, "tm_hscan_service"

    const-string v1, "com.hkmc.telematics.hscan.tm_interface.ITM_HSCANService"

    const-string v2, "getBatSoc"

    invoke-direct {p0, v0, v1, v2, v5}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object v0

    .line 315
    if-eqz v0, :cond_b4

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-lez v1, :cond_b4

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/16 v2, 0x64

    if-gt v1, v2, :cond_b4

    .line 316
    const-string v1, "battery12v.soc"

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 319
    :cond_b4
    const-string v1, "tm_hscan_service"

    const-string v2, "com.hkmc.telematics.hscan.tm_interface.ITM_HSCANService"

    const-string v3, "getBATSNSRError"

    invoke-direct {p0, v1, v2, v3, v5}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object v1

    .line 320
    const-string v2, "tm_hscan_service"

    const-string v3, "com.hkmc.telematics.hscan.tm_interface.ITM_HSCANService"

    const-string v6, "getBATSNSRInvalid"

    invoke-direct {p0, v2, v3, v6, v5}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object v2

    .line 321
    if-eqz v0, :cond_e7

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-lez v3, :cond_e7

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/16 v6, 0x64

    if-gt v3, v6, :cond_e7

    .line 323
    if-eqz v1, :cond_3a6

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eqz v1, :cond_3a6

    const-string v0, "\uc810\uac80"

    .line 327
    :goto_e2
    const-string v1, "battery12v.status"

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 329
    :cond_e7
    const-string v0, "tm_hscan_service"

    const-string v1, "com.hkmc.telematics.hscan.tm_interface.ITM_HSCANService"

    const-string v2, "getChargingStatus"

    invoke-direct {p0, v0, v1, v2, v5}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object v0

    .line 330
    if-eqz v0, :cond_102

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ltz v1, :cond_102

    .line 331
    const-string v1, "charging"

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 333
    :cond_102
    const-string v0, "tm_hscan_service"

    const-string v1, "com.hkmc.telematics.hscan.tm_interface.ITM_HSCANService"

    const-string v2, "getRemainChargingTime"

    invoke-direct {p0, v0, v1, v2, v5}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object v0

    .line 334
    if-eqz v0, :cond_125

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ltz v1, :cond_125

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/16 v2, 0x2710

    if-ge v1, v2, :cond_125

    .line 335
    const-string v1, "charging.remain_min"

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 337
    :cond_125
    const-string v0, "tyre.fl_status"

    const-string v1, "tm_hscan_service"

    const-string v2, "com.hkmc.telematics.hscan.tm_interface.ITM_HSCANService"

    const-string v3, "getFrontLeftTirePressureStatus"

    invoke-direct {p0, v1, v2, v3, v5}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->putByteFlag(Ljava/util/Map;Ljava/lang/String;Ljava/lang/Integer;)V

    .line 338
    const-string v0, "tyre.fr_status"

    const-string v1, "tm_hscan_service"

    const-string v2, "com.hkmc.telematics.hscan.tm_interface.ITM_HSCANService"

    const-string v3, "getFrontRightTirePressureStatus"

    invoke-direct {p0, v1, v2, v3, v5}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->putByteFlag(Ljava/util/Map;Ljava/lang/String;Ljava/lang/Integer;)V

    .line 339
    const-string v0, "tyre.rl_status"

    const-string v1, "tm_hscan_service"

    const-string v2, "com.hkmc.telematics.hscan.tm_interface.ITM_HSCANService"

    const-string v3, "getRearLeftTirePressureStatus"

    invoke-direct {p0, v1, v2, v3, v5}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->putByteFlag(Ljava/util/Map;Ljava/lang/String;Ljava/lang/Integer;)V

    .line 340
    const-string v0, "tyre.rr_status"

    const-string v1, "tm_hscan_service"

    const-string v2, "com.hkmc.telematics.hscan.tm_interface.ITM_HSCANService"

    const-string v3, "getRearRightTirePressureStatus"

    invoke-direct {p0, v1, v2, v3, v5}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->putByteFlag(Ljava/util/Map;Ljava/lang/String;Ljava/lang/Integer;)V

    .line 342
    const-string v0, "tm_hscan_service"

    const-string v1, "com.hkmc.telematics.hscan.tm_interface.ITM_HSCANService"

    const-string v2, "driveLineEleConsum"

    invoke-direct {p0, v0, v1, v2, v5}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callNumericNoArgAsFloat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Float;

    move-result-object v0

    .line 343
    if-eqz v0, :cond_198

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_198

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    const/high16 v2, -0x3c6a0000    # -300.0f

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_198

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    const/high16 v2, 0x44160000    # 600.0f

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_198

    .line 344
    const-string v1, "energy.drivetrain_kw"

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->formatCompactFloat(F)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 346
    :cond_198
    const-string v0, "tm_hscan_service"

    const-string v1, "com.hkmc.telematics.hscan.tm_interface.ITM_HSCANService"

    const-string v2, "airConEleConsum"

    invoke-direct {p0, v0, v1, v2, v5}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callNumericNoArgAsFloat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Float;

    move-result-object v0

    .line 347
    if-eqz v0, :cond_1e2

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_1e2

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    cmpl-float v1, v1, v8

    if-ltz v1, :cond_1e2

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    cmpg-float v1, v1, v10

    if-gtz v1, :cond_1e2

    .line 348
    const-string v1, "energy.climate_kw"

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v2

    cmpl-float v2, v2, v9

    if-lez v2, :cond_3c2

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v3, "%.2f"

    new-array v6, v5, [Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    const/high16 v7, 0x447a0000    # 1000.0f

    div-float/2addr v0, v7

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    aput-object v0, v6, v4

    invoke-static {v2, v3, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :goto_1df
    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 350
    :cond_1e2
    const-string v0, "tm_hscan_service"

    const-string v1, "com.hkmc.telematics.hscan.tm_interface.ITM_HSCANService"

    const-string v2, "electricConsum"

    invoke-direct {p0, v0, v1, v2, v5}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callNumericNoArgAsFloat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Float;

    move-result-object v0

    .line 351
    if-eqz v0, :cond_219

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_219

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    cmpl-float v1, v1, v8

    if-ltz v1, :cond_219

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    cmpg-float v1, v1, v10

    if-gtz v1, :cond_219

    .line 352
    const-string v1, "energy.electronics_w"

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 354
    :cond_219
    const-string v0, "tm_hscan_service"

    const-string v1, "com.hkmc.telematics.hscan.tm_interface.ITM_HSCANService"

    const-string v2, "heaterEleConsum"

    invoke-direct {p0, v0, v1, v2, v5}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callNumericNoArgAsFloat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Float;

    move-result-object v1

    .line 355
    if-eqz v1, :cond_26d

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_26d

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v0

    cmpl-float v0, v0, v8

    if-ltz v0, :cond_26d

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v0

    cmpg-float v0, v0, v10

    if-gtz v0, :cond_26d

    .line 356
    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v0

    cmpl-float v0, v0, v9

    if-lez v0, :cond_3cc

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v0

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float/2addr v0, v2

    .line 357
    :goto_24e
    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->lastHeaterKw:F

    .line 358
    const-string v2, "energy.care_kw"

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v3

    cmpl-float v3, v3, v9

    if-lez v3, :cond_3d2

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v3, "%.2f"

    new-array v6, v5, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    aput-object v0, v6, v4

    invoke-static {v1, v3, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :goto_26a
    invoke-interface {p1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 361
    :cond_26d
    const-string v0, "com.hkmc.pgs"

    const-string v1, "com.hkmc.pgs.IPgsService"

    const-string v2, "getRvmGuideLineState"

    invoke-direct {p0, v0, v1, v2, v4}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object v0

    .line 362
    if-eqz v0, :cond_294

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eq v1, v5, :cond_286

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_294

    .line 363
    :cond_286
    const-string v1, "guide_lines"

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_3dc

    const-string v0, "1"

    :goto_291
    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 368
    :cond_294
    const-string v0, "tm_hscan_service"

    const-string v1, "com.hkmc.telematics.hscan.tm_interface.ITM_HSCANService"

    const-string v2, "getFuelLevel"

    invoke-direct {p0, v0, v1, v2, v5}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object v0

    .line 369
    if-eqz v0, :cond_2b7

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ltz v1, :cond_2b7

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/16 v2, 0x64

    if-gt v1, v2, :cond_2b7

    .line 370
    const-string v1, "fuel.level"

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 372
    :cond_2b7
    const-string v0, "tm_hscan_service"

    const-string v1, "com.hkmc.telematics.hscan.tm_interface.ITM_HSCANService"

    const-string v2, "getDistanceEmptyInfo"

    invoke-direct {p0, v0, v1, v2, v5}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object v0

    .line 373
    if-eqz v0, :cond_2da

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-lt v1, v5, :cond_2da

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/16 v2, 0x7cf

    if-gt v1, v2, :cond_2da

    .line 374
    const-string v1, "fuel.dte"

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 376
    :cond_2da
    const-string v0, "tm_hscan_service"

    const-string v1, "com.hkmc.telematics.hscan.tm_interface.ITM_HSCANService"

    const-string v2, "getLowFuelWarn"

    invoke-direct {p0, v0, v1, v2, v5}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object v0

    .line 377
    if-eqz v0, :cond_2fb

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eqz v1, :cond_2f2

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v1, v5, :cond_2fb

    .line 378
    :cond_2f2
    const-string v1, "fuel.low"

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 380
    :cond_2fb
    const-string v0, "tm_hscan_service"

    const-string v1, "com.hkmc.telematics.hscan.tm_interface.ITM_HSCANService"

    const-string v2, "getAvgFuel"

    invoke-direct {p0, v0, v1, v2, v5}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callNumericNoArgAsFloat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Float;

    move-result-object v0

    .line 381
    if-eqz v0, :cond_338

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_338

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    const v2, 0x3dcccccd    # 0.1f

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_338

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    const v2, 0x42c7cccd    # 99.9f

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_338

    .line 382
    const-string v1, "fuel.avg"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v3, "%.1f"

    new-array v6, v5, [Ljava/lang/Object;

    aput-object v0, v6, v4

    invoke-static {v2, v3, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 386
    :cond_338
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->pollDatcClimate(Ljava/util/Map;)V

    .line 389
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->pollHevHybridStatus(Ljava/util/Map;)V

    .line 392
    invoke-static {}, Lcom/gen5w/launcher/svc/DriveModeTail;->ensureStarted()V

    .line 393
    invoke-static {}, Lcom/gen5w/launcher/svc/DriveModeTail;->lastCode()I

    move-result v0

    .line 394
    if-lez v0, :cond_368

    .line 395
    const-string v1, "drive.mode_code"

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 396
    invoke-static {v0}, Lcom/gen5w/launcher/svc/DriveModeTail;->name(I)Ljava/lang/String;

    move-result-object v0

    .line 397
    if-eqz v0, :cond_35b

    const-string v1, "drive.mode"

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 398
    :cond_35b
    const-string v1, "drive.mode_live"

    invoke-static {}, Lcom/gen5w/launcher/svc/DriveModeTail;->live()Z

    move-result v0

    if-eqz v0, :cond_3e0

    const-string v0, "1"

    :goto_365
    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 402
    :cond_368
    invoke-static {}, Lcom/gen5w/launcher/svc/MediaLogTail;->ensureStarted()V

    .line 403
    invoke-static {}, Lcom/gen5w/launcher/svc/MediaLogTail;->currentArt()Ljava/lang/String;

    move-result-object v0

    .line 404
    if-eqz v0, :cond_376

    const-string v1, "bt.art"

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 405
    :cond_376
    invoke-static {}, Lcom/gen5w/launcher/svc/MediaLogTail;->radioArt()[Ljava/lang/String;

    move-result-object v0

    .line 406
    if-eqz v0, :cond_38a

    .line 407
    const-string v1, "radio.art"

    aget-object v2, v0, v4

    invoke-interface {p1, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 408
    const-string v1, "radio.art_frq"

    aget-object v0, v0, v5

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 410
    :cond_38a
    const-string v0, "bt.popups_closed"

    invoke-static {}, Lcom/gen5w/launcher/svc/MediaLogTail;->popupsClosed()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 411
    invoke-static {}, Lcom/gen5w/launcher/svc/MediaLogTail;->aaState()Ljava/lang/String;

    move-result-object v0

    .line 412
    if-eqz v0, :cond_3a2

    const-string v1, "phone.aa"

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 415
    :cond_3a2
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->pollBodyAndSeats(Ljava/util/Map;)V

    .line 416
    return-void

    .line 324
    :cond_3a6
    if-eqz v2, :cond_3b2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eqz v1, :cond_3b2

    const-string v0, "\ud655\uc778\ubd88\uac00"

    goto/16 :goto_e2

    .line 325
    :cond_3b2
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0x3c

    if-ge v0, v1, :cond_3be

    const-string v0, "\ub0ae\uc74c"

    goto/16 :goto_e2

    .line 326
    :cond_3be
    const-string v0, "\uc815\uc0c1"

    goto/16 :goto_e2

    .line 348
    :cond_3c2
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->formatCompactFloat(F)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1df

    .line 356
    :cond_3cc
    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v0

    goto/16 :goto_24e

    .line 358
    :cond_3d2
    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->formatCompactFloat(F)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_26a

    .line 363
    :cond_3dc
    const-string v0, "0"

    goto/16 :goto_291

    .line 398
    :cond_3e0
    const-string v0, "0"

    goto :goto_365
.end method

.method private pollFast0(Ljava/util/Map;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 219
    const-string v1, "tm_hscan_service"

    const-string v2, "com.hkmc.telematics.hscan.tm_interface.ITM_HSCANService"

    const-string v3, "getCarSpeed"

    const/4 v4, 0x0

    const/4 v5, 0x1

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callFloatArgByte(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;BZ)Ljava/lang/Float;

    move-result-object v8

    .line 220
    if-eqz v8, :cond_4a

    invoke-virtual {v8}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_4a

    invoke-virtual {v8}, Ljava/lang/Float;->floatValue()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_4a

    invoke-virtual {v8}, Ljava/lang/Float;->floatValue()F

    move-result v0

    const/high16 v1, 0x43c80000    # 400.0f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_4a

    .line 221
    const-string v0, "speed"

    invoke-virtual {v8}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-static {v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->formatCompactFloat(F)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 222
    const-string v1, "moving"

    invoke-virtual {v8}, Ljava/lang/Float;->floatValue()F

    move-result v0

    const/high16 v2, 0x3f000000    # 0.5f

    cmpl-float v0, v0, v2

    if-lez v0, :cond_244

    const-string v0, "1"

    :goto_47
    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 224
    :cond_4a
    const-string v0, "tm_hscan_service"

    const-string v1, "com.hkmc.telematics.hscan.tm_interface.ITM_HSCANService"

    const-string v2, "IsCarMoving"

    const/4 v3, 0x1

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object v0

    .line 225
    if-eqz v0, :cond_72

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eqz v1, :cond_64

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_72

    .line 226
    :cond_64
    const-string v1, "moving"

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_248

    const-string v0, "1"

    :goto_6f
    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 228
    :cond_72
    const-string v0, "tm_hscan_service"

    const-string v1, "com.hkmc.telematics.hscan.tm_interface.ITM_HSCANService"

    const-string v2, "navi_getSasAngleVal"

    const/4 v3, 0x1

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callNumericNoArgAsFloat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Float;

    move-result-object v0

    .line 229
    if-eqz v0, :cond_251

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_251

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_251

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    const v2, 0x477fff00    # 65535.0f

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_251

    .line 230
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v2, 0x3d4ccccd    # 0.05f

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_251

    .line 231
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 232
    const v1, 0x8000

    if-ge v0, v1, :cond_24c

    :goto_c3
    int-to-float v0, v0

    const/high16 v1, 0x41200000    # 10.0f

    div-float/2addr v0, v1

    .line 233
    const-string v1, "steering.angle"

    invoke-static {v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->formatCompactFloat(F)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 240
    :cond_d0
    :goto_d0
    const-string v0, "tm_hscan_service"

    const-string v1, "com.hkmc.telematics.hscan.tm_interface.ITM_HSCANService"

    const-string v2, "getAccelPdlVal"

    const/4 v3, 0x1

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callNumericNoArgAsFloat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Float;

    move-result-object v0

    .line 241
    if-eqz v0, :cond_107

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_107

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_107

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    const/high16 v2, 0x447a0000    # 1000.0f

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_107

    .line 242
    const-string v1, "pedal.accel"

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->formatCompactFloat(F)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 244
    :cond_107
    const-string v0, "tm_hscan_service"

    const-string v1, "com.hkmc.telematics.hscan.tm_interface.ITM_HSCANService"

    const-string v2, "getCylPrsrVal"

    const/4 v3, 0x1

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callNumericNoArgAsFloat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Float;

    move-result-object v0

    .line 245
    if-eqz v0, :cond_13f

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_13f

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_13f

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    const v2, 0x461c4000    # 10000.0f

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_13f

    .line 246
    const-string v1, "brake.pressure"

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->formatCompactFloat(F)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 249
    :cond_13f
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->rpmWanted()Z

    move-result v0

    if-eqz v0, :cond_152

    .line 250
    invoke-virtual {p0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->readRpm()Ljava/lang/Float;

    move-result-object v0

    .line 251
    const-string v1, "engine.rpm"

    if-nez v0, :cond_285

    const-string v0, "-1"

    :goto_14f
    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 255
    :cond_152
    const-string v0, "com.hkmc.micom.system"

    const-string v1, "com.hkmc.micom.ISystemService"

    const-string v2, "getGearPStatus"

    const/4 v3, 0x0

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object v0

    .line 256
    if-eqz v0, :cond_17a

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eqz v1, :cond_16c

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_17a

    .line 257
    :cond_16c
    const-string v1, "gear.park"

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_293

    const-string v0, "1"

    :goto_177
    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 259
    :cond_17a
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->pollHevEvReady()Ljava/lang/Integer;

    move-result-object v2

    .line 260
    if-eqz v2, :cond_198

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ltz v0, :cond_198

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const v1, 0xffff

    if-eq v0, v1, :cond_198

    .line 261
    const-string v0, "hv.ready"

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 263
    :cond_198
    iget-object v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->driveStart:Lcom/gen5w/launcher/svc/DriveStart;

    invoke-static {v8}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->validSpeed(Ljava/lang/Float;)F

    move-result v3

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    invoke-virtual/range {v1 .. v7}, Lcom/gen5w/launcher/svc/DriveStart;->sample(Ljava/lang/Integer;FJJ)V

    .line 264
    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->driveStart:Lcom/gen5w/launcher/svc/DriveStart;

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/DriveStart;->phase()Ljava/lang/String;

    move-result-object v0

    .line 265
    if-eqz v0, :cond_1b6

    const-string v1, "car.phase"

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 266
    :cond_1b6
    iget-object v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->driveFuelTracker:Lcom/gen5w/launcher/svc/DriveFuelTracker;

    .line 267
    if-eqz v1, :cond_1d3

    .line 268
    if-eqz v2, :cond_297

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_297

    const/4 v2, 0x1

    :goto_1c4
    invoke-static {v8}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->validSpeed(Ljava/lang/Float;)F

    move-result v3

    .line 269
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    .line 268
    invoke-virtual/range {v1 .. v7}, Lcom/gen5w/launcher/svc/DriveFuelTracker;->onIgnitionAndSpeed(ZFJJ)V

    .line 273
    :cond_1d3
    const-string v0, "com.hkmc.micom.audiosetup"

    const-string v1, "com.hkmc.media.IMicomAudioService"

    const-string v2, "getCurStreamType"

    const/4 v3, 0x0

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object v1

    .line 274
    const/4 v3, -0x1

    .line 275
    const/4 v2, -0x1

    .line 276
    if-eqz v1, :cond_29a

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ltz v0, :cond_29a

    .line 277
    const/4 v0, 0x3

    new-array v0, v0, [I

    const/4 v4, 0x0

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    aput v1, v0, v4

    const/4 v1, 0x1

    const/4 v4, 0x3

    aput v4, v0, v1

    const/4 v1, 0x2

    const/16 v4, 0xe

    aput v4, v0, v1

    .line 279
    :goto_1fb
    array-length v5, v0

    const/4 v1, 0x0

    move v4, v1

    :goto_1fe
    if-ge v4, v5, :cond_2aa

    aget v1, v0, v4

    .line 280
    invoke-direct {p0, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callVolumeGet(I)Ljava/lang/Integer;

    move-result-object v6

    .line 281
    if-eqz v6, :cond_2a2

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v7

    if-ltz v7, :cond_2a2

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v7

    const/16 v8, 0x2d

    if-gt v7, v8, :cond_2a2

    .line 282
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v2

    move v0, v1

    move v3, v2

    .line 287
    :goto_21c
    if-ltz v3, :cond_229

    .line 288
    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->lastAudioStream:I

    .line 289
    const-string v0, "audio.volume"

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 291
    :cond_229
    const-string v0, "com.hkmc.micom.audiosetup"

    const-string v1, "com.hkmc.media.IMicomAudioService"

    const-string v2, "getUserMuteState"

    const/4 v3, 0x0

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callIntNoArg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object v0

    .line 292
    if-eqz v0, :cond_243

    .line 293
    const-string v1, "audio.muted"

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eqz v0, :cond_2a7

    const-string v0, "1"

    :goto_240
    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 295
    :cond_243
    return-void

    .line 222
    :cond_244
    const-string v0, "0"

    goto/16 :goto_47

    .line 226
    :cond_248
    const-string v0, "0"

    goto/16 :goto_6f

    .line 232
    :cond_24c
    const/high16 v1, 0x10000

    sub-int/2addr v0, v1

    goto/16 :goto_c3

    .line 235
    :cond_251
    const-string v0, "tm_hscan_service"

    const-string v1, "com.hkmc.telematics.hscan.tm_interface.ITM_HSCANService"

    const-string v2, "getSasAngleVal"

    const/4 v3, 0x1

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->callNumericNoArgAsFloat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Float;

    move-result-object v0

    .line 236
    if-eqz v0, :cond_d0

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_d0

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v2, 0x44870000    # 1080.0f

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_d0

    .line 237
    const-string v1, "steering.angle"

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->formatCompactFloat(F)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_d0

    .line 251
    :cond_285
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_14f

    .line 257
    :cond_293
    const-string v0, "0"

    goto/16 :goto_177

    .line 268
    :cond_297
    const/4 v2, 0x0

    goto/16 :goto_1c4

    .line 278
    :cond_29a
    const/4 v0, 0x2

    new-array v0, v0, [I

    fill-array-data v0, :array_2ae

    goto/16 :goto_1fb

    .line 279
    :cond_2a2
    add-int/lit8 v1, v4, 0x1

    move v4, v1

    goto/16 :goto_1fe

    .line 293
    :cond_2a7
    const-string v0, "0"

    goto :goto_240

    :cond_2aa
    move v0, v2

    goto/16 :goto_21c

    .line 278
    nop

    :array_2ae
    .array-data 4
        0x3
        0xe
    .end array-data
.end method

.method declared-synchronized readRpm()Ljava/lang/Float;
    .registers 7

    .prologue
    const/4 v1, 0x0

    .line 1949
    monitor-enter p0

    :try_start_2
    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->rpmGetter:Ljava/lang/reflect/Method;

    if-nez v0, :cond_16

    .line 1950
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->rpmRetryAtMs:J
    :try_end_c
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_c} :catch_51
    .catchall {:try_start_2 .. :try_end_c} :catchall_66

    cmp-long v0, v2, v4

    if-gez v0, :cond_13

    move-object v0, v1

    .line 1961
    :goto_11
    monitor-exit p0

    return-object v0

    .line 1951
    :cond_13
    :try_start_13
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->connectRpm()V

    .line 1953
    :cond_16
    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->rpmGetter:Ljava/lang/reflect/Method;

    iget-object v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->rpmService:Ljava/lang/Object;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    iget v5, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->rpmSignalType:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    .line 1954
    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v2

    if-nez v2, :cond_4a

    const/4 v2, 0x0

    cmpg-float v2, v0, v2

    if-ltz v2, :cond_4a

    const v2, 0x463b8000    # 12000.0f

    cmpl-float v2, v0, v2

    if-lez v2, :cond_4c

    :cond_4a
    move-object v0, v1

    goto :goto_11

    .line 1955
    :cond_4c
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    :try_end_4f
    .catch Ljava/lang/Throwable; {:try_start_13 .. :try_end_4f} :catch_51
    .catchall {:try_start_13 .. :try_end_4f} :catchall_66

    move-result-object v0

    goto :goto_11

    .line 1956
    :catch_51
    move-exception v0

    .line 1957
    const/4 v0, 0x0

    :try_start_53
    iput-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->rpmGetter:Ljava/lang/reflect/Method;

    .line 1958
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->rpmService:Ljava/lang/Object;

    .line 1959
    const/4 v0, -0x1

    iput v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->rpmSignalType:I

    .line 1960
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    const-wide/16 v4, 0xbb8

    add-long/2addr v2, v4

    iput-wide v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->rpmRetryAtMs:J
    :try_end_64
    .catchall {:try_start_53 .. :try_end_64} :catchall_66

    move-object v0, v1

    .line 1961
    goto :goto_11

    .line 1949
    :catchall_66
    move-exception v0

    monitor-exit p0

    throw v0
.end method


# KM: counted (KmTally)
.method pollFast(Ljava/util/Map;)V
    .registers 6

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    invoke-direct {p0, p1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->pollFast0(Ljava/util/Map;)V

    const-string v2, "pollFast"

    invoke-static {v2, v0, v1}, Lcom/gen5w/launcher/svc/KmTally;->add(Ljava/lang/String;J)V

    return-void
.end method


# KM: counted (KmTally)
.method pollExtended(Ljava/util/Map;)V
    .registers 6

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    invoke-direct {p0, p1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->pollExtended0(Ljava/util/Map;)V

    const-string v2, "pollExtended"

    invoke-static {v2, v0, v1}, Lcom/gen5w/launcher/svc/KmTally;->add(Ljava/lang/String;J)V

    return-void
.end method

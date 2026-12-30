.class public final Lcom/gen5w/launcher/render/RpmMode;
.super Ljava/lang/Object;
.source "RpmMode.java"


# static fields
.field private static final ALL:Lcom/gen5w/launcher/render/Live;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/gen5w/launcher/render/Live",
            "<",
            "Lcom/gen5w/launcher/render/CircularRingGaugeView;",
            ">;"
        }
    .end annotation
.end field

.field private static final ARC:Landroid/graphics/RectF;

.field private static final FM:Landroid/graphics/Paint$FontMetrics;

.field private static final HOOKED:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Lcom/gen5w/launcher/render/CircularRingGaugeView;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field static final MAX_RPM:F = 8000.0f

.field private static accentField:Ljava/lang/reflect/Field;

.field private static extra:Ljava/lang/ClassLoader;

.field private static gPill:Landroid/graphics/Paint;

.field private static gPillText:Landroid/graphics/Paint;

.field private static getter:Ljava/lang/reflect/Method;

.field private static volatile hasRpm:Z

.field private static volatile hasSpeed:Z

.field public static volatile hevModeText:Ljava/lang/String;

.field private static main:Landroid/os/Handler;

.field private static volatile mode:I

.field private static poller:Ljava/lang/Thread;

.field private static prefLoaded:Z

.field private static retryAt:J

.field private static volatile rpm:Z

.field private static volatile rpmTarget:F

.field private static rpmType:I

.field private static seenAt:J

.field private static seenDay:Z

.field private static seenDrive:Ljava/lang/String;

.field private static seenHasRpm:Z

.field private static seenHasSpeed:Z

.field private static seenHev:Ljava/lang/String;

.field private static seenLive:Z

.field private static seenMode:I

.field private static seenRpm:F

.field private static seenSpeed:F

.field private static seenView:Landroid/view/View;

.field private static service:Ljava/lang/Object;

.field private static shownRpm:F

.field private static shownSpeed:F

.field private static volatile speedTarget:F

.field public static volatile telemetryDriveMode:Ljava/lang/String;

.field public static volatile telemetryDriveModeLive:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    const/4 v1, -0x1

    .line 30
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/render/RpmMode;->HOOKED:Ljava/util/Map;

    .line 31
    new-instance v0, Lcom/gen5w/launcher/render/Live;

    invoke-direct {v0}, Lcom/gen5w/launcher/render/Live;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/render/RpmMode;->ALL:Lcom/gen5w/launcher/render/Live;

    .line 162
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/render/RpmMode;->ARC:Landroid/graphics/RectF;

    .line 216
    const/4 v0, 0x1

    sput-boolean v0, Lcom/gen5w/launcher/render/RpmMode;->telemetryDriveModeLive:Z

    .line 293
    sput v1, Lcom/gen5w/launcher/render/RpmMode;->rpmType:I

    .line 306
    new-instance v0, Landroid/graphics/Paint$FontMetrics;

    invoke-direct {v0}, Landroid/graphics/Paint$FontMetrics;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/render/RpmMode;->FM:Landroid/graphics/Paint$FontMetrics;

    .line 346
    sput v1, Lcom/gen5w/launcher/render/RpmMode;->seenMode:I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static accent(Lcom/gen5w/launcher/render/CircularRingGaugeView;)I
    .registers 4

    .prologue
    const v2, -0xd02c3c

    .line 182
    :try_start_3
    sget-object v0, Lcom/gen5w/launcher/render/RpmMode;->accentField:Ljava/lang/reflect/Field;

    if-nez v0, :cond_17

    .line 183
    const-class v0, Lcom/gen5w/launcher/render/CircularRingGaugeView;

    const-string v1, "accentColor"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/render/RpmMode;->accentField:Ljava/lang/reflect/Field;

    .line 184
    sget-object v0, Lcom/gen5w/launcher/render/RpmMode;->accentField:Ljava/lang/reflect/Field;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 186
    :cond_17
    sget-object v0, Lcom/gen5w/launcher/render/RpmMode;->accentField:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v0

    .line 187
    if-eqz v0, :cond_20

    .line 189
    :goto_1f
    return v0

    .line 187
    :cond_20
    const v0, -0xd02c3c

    invoke-static {v0}, Lcom/gen5w/launcher/render/DayTheme;->c(I)I
    :try_end_26
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_26} :catch_28

    move-result v0

    goto :goto_1f

    .line 188
    :catch_28
    move-exception v0

    .line 189
    invoke-static {v2}, Lcom/gen5w/launcher/render/DayTheme;->c(I)I

    move-result v0

    goto :goto_1f
.end method

.method static synthetic access$000(Lcom/gen5w/launcher/render/CircularRingGaugeView;)V
    .registers 1

    .prologue
    .line 28
    invoke-static {p0}, Lcom/gen5w/launcher/render/RpmMode;->toggle(Lcom/gen5w/launcher/render/CircularRingGaugeView;)V

    return-void
.end method

.method static synthetic access$100()Lcom/gen5w/launcher/render/Live;
    .registers 1

    .prologue
    .line 28
    sget-object v0, Lcom/gen5w/launcher/render/RpmMode;->ALL:Lcom/gen5w/launcher/render/Live;

    return-object v0
.end method

.method static synthetic access$200()Z
    .registers 1

    .prologue
    .line 28
    sget-boolean v0, Lcom/gen5w/launcher/render/RpmMode;->rpm:Z

    return v0
.end method

.method static synthetic access$300()F
    .registers 1

    .prologue
    .line 28
    invoke-static {}, Lcom/gen5w/launcher/render/RpmMode;->read()F

    move-result v0

    return v0
.end method

.method static synthetic access$400()F
    .registers 1

    .prologue
    .line 28
    sget v0, Lcom/gen5w/launcher/render/RpmMode;->rpmTarget:F

    return v0
.end method

.method static synthetic access$402(F)F
    .registers 1

    .prologue
    .line 28
    sput p0, Lcom/gen5w/launcher/render/RpmMode;->rpmTarget:F

    return p0
.end method

.method static synthetic access$500()Z
    .registers 1

    .prologue
    .line 28
    sget-boolean v0, Lcom/gen5w/launcher/render/RpmMode;->hasRpm:Z

    return v0
.end method

.method static synthetic access$502(Z)Z
    .registers 1

    .prologue
    .line 28
    sput-boolean p0, Lcom/gen5w/launcher/render/RpmMode;->hasRpm:Z

    return p0
.end method

.method static synthetic access$600(Landroid/view/View;)Z
    .registers 2

    .prologue
    .line 28
    invoke-static {p0}, Lcom/gen5w/launcher/render/RpmMode;->changed(Landroid/view/View;)Z

    move-result v0

    return v0
.end method

.method private static declared-synchronized changed(Landroid/view/View;)Z
    .registers 15

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 356
    const-class v3, Lcom/gen5w/launcher/render/RpmMode;

    monitor-enter v3

    :try_start_5
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    .line 357
    invoke-static {}, Lcom/gen5w/launcher/render/DayTheme;->isDay()Z

    move-result v6

    .line 358
    invoke-static {}, Lcom/gen5w/launcher/render/RpmMode;->driveModeText()Ljava/lang/String;

    move-result-object v7

    .line 359
    sget-object v8, Lcom/gen5w/launcher/render/RpmMode;->hevModeText:Ljava/lang/String;

    .line 360
    sget-object v2, Lcom/gen5w/launcher/render/RpmMode;->seenView:Landroid/view/View;

    if-ne p0, v2, :cond_62

    sget-wide v10, Lcom/gen5w/launcher/render/RpmMode;->seenAt:J

    sub-long v10, v4, v10

    const-wide/16 v12, 0x7d0

    cmp-long v2, v10, v12

    if-gez v2, :cond_62

    sget v2, Lcom/gen5w/launcher/render/RpmMode;->mode:I

    sget v9, Lcom/gen5w/launcher/render/RpmMode;->seenMode:I

    if-ne v2, v9, :cond_62

    sget v2, Lcom/gen5w/launcher/render/RpmMode;->speedTarget:F

    sget v9, Lcom/gen5w/launcher/render/RpmMode;->seenSpeed:F

    cmpl-float v2, v2, v9

    if-nez v2, :cond_62

    sget v2, Lcom/gen5w/launcher/render/RpmMode;->rpmTarget:F

    sget v9, Lcom/gen5w/launcher/render/RpmMode;->seenRpm:F

    cmpl-float v2, v2, v9

    if-nez v2, :cond_62

    sget-boolean v2, Lcom/gen5w/launcher/render/RpmMode;->hasSpeed:Z

    sget-boolean v9, Lcom/gen5w/launcher/render/RpmMode;->seenHasSpeed:Z

    if-ne v2, v9, :cond_62

    sget-boolean v2, Lcom/gen5w/launcher/render/RpmMode;->hasRpm:Z

    sget-boolean v9, Lcom/gen5w/launcher/render/RpmMode;->seenHasRpm:Z

    if-ne v2, v9, :cond_62

    sget-boolean v2, Lcom/gen5w/launcher/render/RpmMode;->seenDay:Z

    if-ne v6, v2, :cond_62

    sget-boolean v2, Lcom/gen5w/launcher/render/RpmMode;->telemetryDriveModeLive:Z

    sget-boolean v9, Lcom/gen5w/launcher/render/RpmMode;->seenLive:Z

    if-ne v2, v9, :cond_62

    sget-object v2, Lcom/gen5w/launcher/render/RpmMode;->seenDrive:Ljava/lang/String;

    .line 362
    invoke-static {v7, v2}, Lcom/gen5w/launcher/render/RpmMode;->eq(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_62

    sget-object v2, Lcom/gen5w/launcher/render/RpmMode;->seenHev:Ljava/lang/String;

    invoke-static {v8, v2}, Lcom/gen5w/launcher/render/RpmMode;->eq(Ljava/lang/String;Ljava/lang/String;)Z
    :try_end_5a
    .catchall {:try_start_5 .. :try_end_5a} :catchall_88

    move-result v2

    if-eqz v2, :cond_62

    move v2, v1

    .line 363
    :goto_5e
    if-eqz v2, :cond_64

    .line 367
    :goto_60
    monitor-exit v3

    return v0

    :cond_62
    move v2, v0

    .line 362
    goto :goto_5e

    .line 364
    :cond_64
    :try_start_64
    sput-object p0, Lcom/gen5w/launcher/render/RpmMode;->seenView:Landroid/view/View;

    sput-wide v4, Lcom/gen5w/launcher/render/RpmMode;->seenAt:J

    sget v0, Lcom/gen5w/launcher/render/RpmMode;->mode:I

    sput v0, Lcom/gen5w/launcher/render/RpmMode;->seenMode:I

    sget v0, Lcom/gen5w/launcher/render/RpmMode;->speedTarget:F

    sput v0, Lcom/gen5w/launcher/render/RpmMode;->seenSpeed:F

    sget v0, Lcom/gen5w/launcher/render/RpmMode;->rpmTarget:F

    sput v0, Lcom/gen5w/launcher/render/RpmMode;->seenRpm:F

    .line 365
    sget-boolean v0, Lcom/gen5w/launcher/render/RpmMode;->hasSpeed:Z

    sput-boolean v0, Lcom/gen5w/launcher/render/RpmMode;->seenHasSpeed:Z

    sget-boolean v0, Lcom/gen5w/launcher/render/RpmMode;->hasRpm:Z

    sput-boolean v0, Lcom/gen5w/launcher/render/RpmMode;->seenHasRpm:Z

    sput-boolean v6, Lcom/gen5w/launcher/render/RpmMode;->seenDay:Z

    sget-boolean v0, Lcom/gen5w/launcher/render/RpmMode;->telemetryDriveModeLive:Z

    sput-boolean v0, Lcom/gen5w/launcher/render/RpmMode;->seenLive:Z

    .line 366
    sput-object v7, Lcom/gen5w/launcher/render/RpmMode;->seenDrive:Ljava/lang/String;

    sput-object v8, Lcom/gen5w/launcher/render/RpmMode;->seenHev:Ljava/lang/String;
    :try_end_86
    .catchall {:try_start_64 .. :try_end_86} :catchall_88

    move v0, v1

    .line 367
    goto :goto_60

    .line 356
    :catchall_88
    move-exception v0

    monitor-exit v3

    throw v0
.end method

.method private static cls(Ljava/lang/String;)Ljava/lang/Class;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/Class",
            "<*>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .prologue
    const/4 v7, 0x1

    const/4 v0, 0x0

    .line 411
    :try_start_2
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    :try_end_5
    .catch Ljava/lang/ClassNotFoundException; {:try_start_2 .. :try_end_5} :catch_7

    move-result-object v0

    .line 423
    :goto_6
    return-object v0

    .line 412
    :catch_7
    move-exception v1

    .line 413
    sget-object v1, Lcom/gen5w/launcher/render/RpmMode;->extra:Ljava/lang/ClassLoader;

    if-nez v1, :cond_55

    .line 414
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 415
    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "com.hkmc.ext.hcan.jar"

    aput-object v3, v2, v0

    const-string v3, "automotive.jar"

    aput-object v3, v2, v7

    array-length v3, v2

    :goto_1d
    if-ge v0, v3, :cond_44

    aget-object v4, v2, v0

    .line 416
    new-instance v5, Ljava/io/File;

    const-string v6, "/system/framework"

    invoke-direct {v5, v6, v4}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 417
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_31

    .line 415
    :goto_2e
    add-int/lit8 v0, v0, 0x1

    goto :goto_1d

    .line 418
    :cond_31
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_3c

    const/16 v4, 0x3a

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 419
    :cond_3c
    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2e

    .line 421
    :cond_44
    new-instance v0, Ldalvik/system/PathClassLoader;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-class v2, Lcom/gen5w/launcher/render/RpmMode;

    invoke-virtual {v2}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ldalvik/system/PathClassLoader;-><init>(Ljava/lang/String;Ljava/lang/ClassLoader;)V

    sput-object v0, Lcom/gen5w/launcher/render/RpmMode;->extra:Ljava/lang/ClassLoader;

    .line 423
    :cond_55
    sget-object v0, Lcom/gen5w/launcher/render/RpmMode;->extra:Ljava/lang/ClassLoader;

    invoke-static {p0, v7, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    goto :goto_6
.end method

.method private static connect()V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v9, 0x0

    const/4 v8, 0x1

    const/4 v7, 0x0

    .line 391
    const-string v0, "android.os.ServiceManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getService"

    new-array v2, v8, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    aput-object v3, v2, v7

    .line 392
    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v8, [Ljava/lang/Object;

    const-string v2, "tm_hscan_service"

    aput-object v2, v1, v7

    invoke-virtual {v0, v9, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/IBinder;

    .line 393
    if-nez v0, :cond_2b

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "no tm_hscan_service"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 394
    :cond_2b
    const-string v1, "com.hkmc.telematics.hscan.tm_interface.ITM_HSCANService"

    .line 395
    invoke-interface {v0}, Landroid/os/IBinder;->getInterfaceDescriptor()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3f

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "descriptor"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 396
    :cond_3f
    const-string v2, "com.hkmc.telematics.hscan.tm_interface.TM_HSCANAdapter$CAN_SIGNAL_TYPE"

    invoke-static {v2}, Lcom/gen5w/launcher/render/RpmMode;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 397
    const-string v3, "CAN_GET_RPM"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/reflect/Field;->getByte(Ljava/lang/Object;)B

    move-result v2

    .line 398
    const/4 v3, 0x3

    if-eq v2, v3, :cond_5a

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "CAN_GET_RPM"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 399
    :cond_5a
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "$Stub"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/gen5w/launcher/render/RpmMode;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v4, "asInterface"

    new-array v5, v8, [Ljava/lang/Class;

    const-class v6, Landroid/os/IBinder;

    aput-object v6, v5, v7

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v8, [Ljava/lang/Object;

    aput-object v0, v4, v7

    invoke-virtual {v3, v9, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 400
    invoke-static {v1}, Lcom/gen5w/launcher/render/RpmMode;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v3, "setCanSignalValue"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v7

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v8

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 401
    invoke-virtual {v1}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v3

    sget-object v4, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    if-eq v3, v4, :cond_aa

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "return type"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 402
    :cond_aa
    sput v2, Lcom/gen5w/launcher/render/RpmMode;->rpmType:I

    .line 403
    sput-object v0, Lcom/gen5w/launcher/render/RpmMode;->service:Ljava/lang/Object;

    .line 404
    sput-object v1, Lcom/gen5w/launcher/render/RpmMode;->getter:Ljava/lang/reflect/Method;

    .line 405
    return-void
.end method

.method public static draw(Lcom/gen5w/launcher/render/CircularRingGaugeView;Landroid/graphics/Canvas;)Z
    .registers 15

    .prologue
    .line 195
    sget-object v0, Lcom/gen5w/launcher/render/RpmMode;->HOOKED:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    const/4 v0, 0x0

    .line 210
    :goto_9
    return v0

    .line 196
    :cond_a
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/CircularRingGaugeView;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/CircularRingGaugeView;->getHeight()I

    move-result v2

    .line 197
    if-lez v1, :cond_16

    if-gtz v2, :cond_18

    :cond_16
    const/4 v0, 0x1

    goto :goto_9

    .line 198
    :cond_18
    sget v3, Lcom/gen5w/launcher/render/RpmMode;->mode:I

    .line 199
    sget-boolean v0, Lcom/gen5w/launcher/render/RpmMode;->hasSpeed:Z

    if-eqz v0, :cond_d7

    sget v0, Lcom/gen5w/launcher/render/RpmMode;->speedTarget:F

    :goto_20
    sget-boolean v4, Lcom/gen5w/launcher/render/RpmMode;->hasRpm:Z

    if-eqz v4, :cond_da

    sget v4, Lcom/gen5w/launcher/render/RpmMode;->rpmTarget:F

    const/high16 v5, 0x447a0000    # 1000.0f

    div-float/2addr v4, v5

    move v5, v4

    .line 200
    :goto_2a
    const/4 v4, 0x0

    .line 201
    const/4 v6, 0x1

    if-eq v3, v6, :cond_de

    sget v6, Lcom/gen5w/launcher/render/RpmMode;->shownSpeed:F

    sub-float v6, v0, v6

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    const v7, 0x3ecccccd    # 0.4f

    cmpl-float v6, v6, v7

    if-lez v6, :cond_de

    sget v4, Lcom/gen5w/launcher/render/RpmMode;->shownSpeed:F

    sget v6, Lcom/gen5w/launcher/render/RpmMode;->shownSpeed:F

    sub-float/2addr v0, v6

    const v6, 0x3f19999a    # 0.6f

    mul-float/2addr v0, v6

    add-float/2addr v0, v4

    sput v0, Lcom/gen5w/launcher/render/RpmMode;->shownSpeed:F

    const/4 v0, 0x1

    .line 202
    :goto_4a
    if-eqz v3, :cond_e3

    sget v4, Lcom/gen5w/launcher/render/RpmMode;->shownRpm:F

    sub-float v4, v5, v4

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const v6, 0x3cf5c28f    # 0.03f

    cmpl-float v4, v4, v6

    if-lez v4, :cond_e3

    sget v0, Lcom/gen5w/launcher/render/RpmMode;->shownRpm:F

    sget v4, Lcom/gen5w/launcher/render/RpmMode;->shownRpm:F

    sub-float v4, v5, v4

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v4, v5

    add-float/2addr v0, v4

    sput v0, Lcom/gen5w/launcher/render/RpmMode;->shownRpm:F

    const/4 v0, 0x1

    .line 203
    :goto_68
    if-eqz v0, :cond_6d

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/CircularRingGaugeView;->postInvalidateOnAnimation()V

    .line 204
    :cond_6d
    invoke-static {}, Lcom/gen5w/launcher/render/RpmMode;->driveModeText()Ljava/lang/String;

    move-result-object v9

    sget-object v0, Lcom/gen5w/launcher/render/RpmMode;->hevModeText:Ljava/lang/String;

    if-nez v0, :cond_e6

    const-string v0, ""

    .line 205
    :goto_77
    sget v4, Lcom/gen5w/launcher/render/RpmMode;->shownSpeed:F

    sget v5, Lcom/gen5w/launcher/render/RpmMode;->shownRpm:F

    .line 206
    sget-boolean v6, Lcom/gen5w/launcher/render/RpmMode;->hasSpeed:Z

    if-eqz v6, :cond_ed

    sget v6, Lcom/gen5w/launcher/render/RpmMode;->speedTarget:F

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    .line 207
    :goto_89
    sget-boolean v7, Lcom/gen5w/launcher/render/RpmMode;->hasRpm:Z

    if-eqz v7, :cond_f0

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v8, "%,d"

    const/4 v10, 0x1

    new-array v10, v10, [Ljava/lang/Object;

    const/4 v11, 0x0

    sget v12, Lcom/gen5w/launcher/render/RpmMode;->rpmTarget:F

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    aput-object v12, v10, v11

    invoke-static {v7, v8, v10}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    :goto_a5
    sget-boolean v8, Lcom/gen5w/launcher/render/RpmMode;->hasRpm:Z

    if-eqz v8, :cond_f3

    sget v8, Lcom/gen5w/launcher/render/RpmMode;->rpmTarget:F

    const/high16 v10, 0x42480000    # 50.0f

    cmpg-float v8, v8, v10

    if-gez v8, :cond_f3

    const/4 v8, 0x1

    .line 208
    :goto_b2
    const-string v10, "NORMAL"

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_bb

    const/4 v9, 0x0

    :cond_bb
    sget-boolean v10, Lcom/gen5w/launcher/render/RpmMode;->telemetryDriveModeLive:Z

    .line 209
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v11

    if-eqz v11, :cond_cb

    const-string v11, "--"

    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_f5

    :cond_cb
    const/4 v11, 0x0

    :goto_cc
    invoke-static {p0}, Lcom/gen5w/launcher/render/RpmMode;->accent(Lcom/gen5w/launcher/render/CircularRingGaugeView;)I

    move-result v12

    move-object v0, p1

    .line 205
    invoke-static/range {v0 .. v12}, Lcom/gen5w/launcher/render/SteelDial;->draw(Landroid/graphics/Canvas;IIIFFLjava/lang/String;Ljava/lang/String;ZLjava/lang/String;ZLjava/lang/String;I)V

    .line 210
    const/4 v0, 0x1

    goto/16 :goto_9

    .line 199
    :cond_d7
    const/4 v0, 0x0

    goto/16 :goto_20

    :cond_da
    const/4 v4, 0x0

    move v5, v4

    goto/16 :goto_2a

    .line 201
    :cond_de
    sput v0, Lcom/gen5w/launcher/render/RpmMode;->shownSpeed:F

    move v0, v4

    goto/16 :goto_4a

    .line 202
    :cond_e3
    sput v5, Lcom/gen5w/launcher/render/RpmMode;->shownRpm:F

    goto :goto_68

    .line 204
    :cond_e6
    sget-object v0, Lcom/gen5w/launcher/render/RpmMode;->hevModeText:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_77

    .line 206
    :cond_ed
    const-string v6, "--"

    goto :goto_89

    .line 207
    :cond_f0
    const-string v7, "--"

    goto :goto_a5

    :cond_f3
    const/4 v8, 0x0

    goto :goto_b2

    :cond_f5
    move-object v11, v0

    .line 209
    goto :goto_cc
.end method

.method private static driveModeText()Ljava/lang/String;
    .registers 3

    .prologue
    const/4 v0, 0x0

    .line 244
    :try_start_1
    invoke-static {}, Lcom/gen5w/launcher/ipc/DriveModeStore;->current()Ljava/lang/String;
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_4} :catch_16

    move-result-object v1

    .line 245
    :goto_5
    if-eqz v1, :cond_11

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_13

    :cond_11
    sget-object v1, Lcom/gen5w/launcher/render/RpmMode;->telemetryDriveMode:Ljava/lang/String;

    .line 246
    :cond_13
    if-nez v1, :cond_19

    .line 249
    :cond_15
    :goto_15
    return-object v0

    .line 244
    :catch_16
    move-exception v1

    move-object v1, v0

    goto :goto_5

    .line 247
    :cond_19
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 248
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_15

    const-string v2, "NONE"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_15

    const-string v2, "--"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_15

    const-string v2, "NULL"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_15

    move-object v0, v1

    .line 249
    goto :goto_15
.end method

.method private static eq(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 3

    .prologue
    .line 371
    if-nez p0, :cond_8

    if-nez p1, :cond_6

    const/4 v0, 0x1

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x0

    goto :goto_5

    :cond_8
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    goto :goto_5
.end method

.method private static existingListener(Landroid/view/View;)Landroid/view/View$OnTouchListener;
    .registers 5

    .prologue
    const/4 v1, 0x0

    .line 128
    :try_start_1
    const-class v0, Landroid/view/View;

    const-string v2, "mListenerInfo"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 129
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 130
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 131
    if-nez v0, :cond_15

    move-object v0, v1

    .line 136
    :goto_14
    return-object v0

    .line 132
    :cond_15
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "mOnTouchListener"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 133
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 134
    invoke-virtual {v2, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View$OnTouchListener;
    :try_end_29
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_29} :catch_2a

    goto :goto_14

    .line 135
    :catch_2a
    move-exception v0

    move-object v0, v1

    .line 136
    goto :goto_14
.end method

.method private static hook(Lcom/gen5w/launcher/render/CircularRingGaugeView;)V
    .registers 5

    .prologue
    const/4 v0, 0x1

    const/4 v3, 0x2

    .line 56
    sget-object v1, Lcom/gen5w/launcher/render/RpmMode;->HOOKED:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 105
    :goto_a
    return-void

    .line 57
    :cond_b
    sget-object v1, Lcom/gen5w/launcher/render/RpmMode;->HOOKED:Ljava/util/Map;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v1, p0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    sget-object v1, Lcom/gen5w/launcher/render/RpmMode;->ALL:Lcom/gen5w/launcher/render/Live;

    invoke-virtual {v1, p0}, Lcom/gen5w/launcher/render/Live;->add(Ljava/lang/Object;)V

    .line 59
    sget-boolean v1, Lcom/gen5w/launcher/render/RpmMode;->prefLoaded:Z

    if-nez v1, :cond_44

    .line 60
    sput-boolean v0, Lcom/gen5w/launcher/render/RpmMode;->prefLoaded:Z

    .line 61
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/CircularRingGaugeView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/gen5w/launcher/render/RpmMode;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 62
    const-string v2, "center_mode_v1"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    sput v1, Lcom/gen5w/launcher/render/RpmMode;->mode:I

    .line 63
    sget v1, Lcom/gen5w/launcher/render/RpmMode;->mode:I

    if-ltz v1, :cond_35

    sget v1, Lcom/gen5w/launcher/render/RpmMode;->mode:I

    if-le v1, v3, :cond_37

    :cond_35
    sput v3, Lcom/gen5w/launcher/render/RpmMode;->mode:I

    .line 64
    :cond_37
    sget v1, Lcom/gen5w/launcher/render/RpmMode;->mode:I

    if-eqz v1, :cond_68

    :goto_3b
    sput-boolean v0, Lcom/gen5w/launcher/render/RpmMode;->rpm:Z

    .line 65
    sget-boolean v0, Lcom/gen5w/launcher/render/RpmMode;->rpm:Z

    if-eqz v0, :cond_44

    invoke-static {}, Lcom/gen5w/launcher/render/RpmMode;->startPoller()V

    :cond_44
    move-object v0, p0

    .line 68
    :goto_45
    if-eqz v0, :cond_77

    .line 69
    invoke-virtual {v0}, Landroid/view/View;->isClickable()Z

    move-result v1

    if-eqz v1, :cond_6a

    .line 73
    :goto_4d
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/CircularRingGaugeView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v1

    mul-int/lit8 v1, v1, 0x3

    .line 74
    invoke-static {v0}, Lcom/gen5w/launcher/render/RpmMode;->existingListener(Landroid/view/View;)Landroid/view/View$OnTouchListener;

    move-result-object v2

    .line 75
    new-instance v3, Lcom/gen5w/launcher/render/RpmMode$1;

    invoke-direct {v3, v2, v1, p0}, Lcom/gen5w/launcher/render/RpmMode$1;-><init>(Landroid/view/View$OnTouchListener;ILcom/gen5w/launcher/render/CircularRingGaugeView;)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    goto :goto_a

    .line 64
    :cond_68
    const/4 v0, 0x0

    goto :goto_3b

    .line 70
    :cond_6a
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 71
    instance-of v1, v0, Landroid/view/View;

    if-eqz v1, :cond_75

    check-cast v0, Landroid/view/View;

    goto :goto_45

    :cond_75
    const/4 v0, 0x0

    goto :goto_45

    :cond_77
    move-object v0, p0

    goto :goto_4d
.end method

.method public static ledClick(Landroid/view/View;Ljava/lang/Object;)V
    .registers 3

    .prologue
    .line 109
    if-eqz p0, :cond_4

    if-nez p1, :cond_5

    .line 124
    :cond_4
    :goto_4
    return-void

    .line 110
    :cond_5
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/view/View;->setClickable(Z)V

    .line 111
    new-instance v0, Lcom/gen5w/launcher/render/RpmMode$2;

    invoke-direct {v0, p1}, Lcom/gen5w/launcher/render/RpmMode$2;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_4
.end method

.method static parseLeading(Ljava/lang/String;)F
    .registers 6

    .prologue
    const/high16 v1, 0x7fc00000    # Float.NaN

    .line 166
    if-nez p0, :cond_5

    .line 176
    :goto_4
    return v1

    .line 167
    :cond_5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 168
    const/4 v0, 0x0

    :goto_b
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v0, v3, :cond_35

    .line 169
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 170
    const/16 v4, 0x30

    if-lt v3, v4, :cond_1d

    const/16 v4, 0x39

    if-le v3, v4, :cond_21

    :cond_1d
    const/16 v4, 0x2e

    if-ne v3, v4, :cond_27

    :cond_21
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 168
    :cond_24
    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    .line 171
    :cond_27
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-gtz v4, :cond_35

    const/16 v4, 0x20

    if-eq v3, v4, :cond_24

    const/16 v4, 0x2d

    if-eq v3, v4, :cond_24

    .line 174
    :cond_35
    :try_start_35
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-nez v0, :cond_3e

    move v0, v1

    :goto_3c
    move v1, v0

    goto :goto_4

    :cond_3e
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F
    :try_end_45
    .catch Ljava/lang/NumberFormatException; {:try_start_35 .. :try_end_45} :catch_47

    move-result v0

    goto :goto_3c

    .line 175
    :catch_47
    move-exception v0

    goto :goto_4
.end method

.method static pill(Landroid/graphics/Canvas;Ljava/lang/String;FFFIIZF)V
    .registers 18

    .prologue
    .line 268
    invoke-static {p4}, Lcom/gen5w/launcher/render/RpmMode;->pillPaint(F)V

    .line 269
    sget-object v0, Lcom/gen5w/launcher/render/RpmMode;->gPillText:Landroid/graphics/Paint;

    invoke-virtual {v0, p6}, Landroid/graphics/Paint;->setColor(I)V

    .line 270
    sget-object v0, Lcom/gen5w/launcher/render/RpmMode;->gPillText:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    .line 271
    if-eqz p7, :cond_8d

    const v0, 0x3f666666    # 0.9f

    mul-float/2addr v0, p4

    .line 272
    :goto_14
    const v2, 0x3f4ccccd    # 0.8f

    mul-float/2addr v2, p4

    const/high16 v3, 0x3fe00000    # 1.75f

    mul-float/2addr v3, p4

    .line 273
    add-float/2addr v1, v0

    const/high16 v4, 0x40000000    # 2.0f

    mul-float/2addr v4, v2

    add-float/2addr v1, v4

    .line 274
    sget-object v4, Lcom/gen5w/launcher/render/RpmMode;->ARC:Landroid/graphics/RectF;

    const/high16 v5, 0x40000000    # 2.0f

    div-float v5, v1, v5

    sub-float v5, p2, v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float v6, v3, v6

    sub-float v6, p3, v6

    const/high16 v7, 0x40000000    # 2.0f

    div-float v7, v1, v7

    add-float/2addr v7, p2

    const/high16 v8, 0x40000000    # 2.0f

    div-float v8, v3, v8

    add-float/2addr v8, p3

    invoke-virtual {v4, v5, v6, v7, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 275
    sget-object v4, Lcom/gen5w/launcher/render/RpmMode;->gPill:Landroid/graphics/Paint;

    invoke-virtual {v4, p5}, Landroid/graphics/Paint;->setColor(I)V

    .line 276
    sget-object v4, Lcom/gen5w/launcher/render/RpmMode;->ARC:Landroid/graphics/RectF;

    const/high16 v5, 0x40000000    # 2.0f

    div-float v5, v3, v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v3, v6

    sget-object v6, Lcom/gen5w/launcher/render/RpmMode;->gPill:Landroid/graphics/Paint;

    invoke-virtual {p0, v4, v5, v3, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 277
    sget-object v3, Lcom/gen5w/launcher/render/RpmMode;->FM:Landroid/graphics/Paint$FontMetrics;

    sget-object v4, Lcom/gen5w/launcher/render/RpmMode;->gPillText:Landroid/graphics/Paint;

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->getFontMetrics(Landroid/graphics/Paint$FontMetrics;)F

    .line 278
    iget v4, v3, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget v3, v3, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v3, v4

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    sub-float v3, p3, v3

    .line 279
    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v1, v4

    sub-float v1, p2, v1

    add-float/2addr v1, v2

    .line 280
    if-eqz p7, :cond_8f

    .line 281
    sget-object v2, Lcom/gen5w/launcher/render/RpmMode;->gPill:Landroid/graphics/Paint;

    invoke-virtual {v2, p6}, Landroid/graphics/Paint;->setColor(I)V

    .line 282
    const/high16 v2, 0x3e800000    # 0.25f

    mul-float/2addr v2, p4

    add-float/2addr v2, v1

    const/high16 v4, 0x3e800000    # 0.25f

    mul-float/2addr v4, p4

    sget-object v5, Lcom/gen5w/launcher/render/RpmMode;->gPill:Landroid/graphics/Paint;

    invoke-virtual {p0, v2, p3, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 283
    add-float/2addr v0, v1

    .line 285
    :goto_79
    sget-object v1, Lcom/gen5w/launcher/render/RpmMode;->gPillText:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 286
    sget-object v1, Lcom/gen5w/launcher/render/RpmMode;->gPillText:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, v0, v3, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 287
    sget-object v0, Lcom/gen5w/launcher/render/RpmMode;->gPillText:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 288
    return-void

    .line 271
    :cond_8d
    const/4 v0, 0x0

    goto :goto_14

    :cond_8f
    move v0, v1

    goto :goto_79
.end method

.method private static pillPaint(F)V
    .registers 3

    .prologue
    const/4 v1, 0x1

    .line 253
    sget-object v0, Lcom/gen5w/launcher/render/RpmMode;->gPill:Landroid/graphics/Paint;

    if-nez v0, :cond_1a

    .line 254
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lcom/gen5w/launcher/render/RpmMode;->gPill:Landroid/graphics/Paint;

    .line 255
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lcom/gen5w/launcher/render/RpmMode;->gPillText:Landroid/graphics/Paint;

    .line 256
    sget-object v0, Lcom/gen5w/launcher/render/RpmMode;->gPillText:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 258
    :cond_1a
    sget-object v0, Lcom/gen5w/launcher/render/RpmMode;->gPillText:Landroid/graphics/Paint;

    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 259
    return-void
.end method

.method static pillWidth(Ljava/lang/String;F)F
    .registers 4

    .prologue
    .line 263
    invoke-static {p1}, Lcom/gen5w/launcher/render/RpmMode;->pillPaint(F)V

    .line 264
    sget-object v0, Lcom/gen5w/launcher/render/RpmMode;->gPillText:Landroid/graphics/Paint;

    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    const/high16 v1, 0x40200000    # 2.5f

    mul-float/2addr v1, p1

    add-float/2addr v0, v1

    return v0
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .prologue
    .line 141
    const-string v0, "km_center_ring"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private static read()F
    .registers 6

    .prologue
    const/high16 v1, -0x40800000    # -1.0f

    .line 377
    :try_start_2
    sget-object v0, Lcom/gen5w/launcher/render/RpmMode;->getter:Ljava/lang/reflect/Method;

    if-nez v0, :cond_14

    .line 378
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sget-wide v4, Lcom/gen5w/launcher/render/RpmMode;->retryAt:J

    cmp-long v0, v2, v4

    if-gez v0, :cond_11

    .line 386
    :goto_10
    return v1

    .line 379
    :cond_11
    invoke-static {}, Lcom/gen5w/launcher/render/RpmMode;->connect()V

    .line 381
    :cond_14
    sget-object v0, Lcom/gen5w/launcher/render/RpmMode;->getter:Ljava/lang/reflect/Method;

    sget-object v2, Lcom/gen5w/launcher/render/RpmMode;->service:Ljava/lang/Object;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    sget v5, Lcom/gen5w/launcher/render/RpmMode;->rpmType:I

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

    .line 382
    const/4 v2, 0x0

    cmpg-float v2, v0, v2

    if-ltz v2, :cond_48

    const v2, 0x463b8000    # 12000.0f

    cmpl-float v2, v0, v2

    if-gtz v2, :cond_48

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z
    :try_end_45
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_45} :catch_4b

    move-result v2

    if-eqz v2, :cond_49

    :cond_48
    move v0, v1

    :cond_49
    move v1, v0

    goto :goto_10

    .line 383
    :catch_4b
    move-exception v0

    .line 384
    const/4 v0, 0x0

    sput-object v0, Lcom/gen5w/launcher/render/RpmMode;->getter:Ljava/lang/reflect/Method;

    .line 385
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    const-wide/16 v4, 0xbb8

    add-long/2addr v2, v4

    sput-wide v2, Lcom/gen5w/launcher/render/RpmMode;->retryAt:J

    goto :goto_10
.end method

.method public static set(Lcom/gen5w/launcher/render/CircularRingGaugeView;FLjava/lang/String;ZLjava/lang/String;)V
    .registers 7

    .prologue
    .line 42
    if-nez p0, :cond_3

    .line 53
    :cond_2
    :goto_2
    return-void

    .line 43
    :cond_3
    const-string v0, "speed"

    invoke-virtual {v0, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2e

    .line 44
    invoke-static {p0}, Lcom/gen5w/launcher/render/RpmMode;->hook(Lcom/gen5w/launcher/render/CircularRingGaugeView;)V

    .line 45
    invoke-static {p2}, Lcom/gen5w/launcher/render/RpmMode;->parseLeading(Ljava/lang/String;)F

    move-result v1

    .line 46
    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_32

    const/4 v0, 0x1

    :goto_19
    sput-boolean v0, Lcom/gen5w/launcher/render/RpmMode;->hasSpeed:Z

    .line 47
    sget-boolean v0, Lcom/gen5w/launcher/render/RpmMode;->hasSpeed:Z

    if-eqz v0, :cond_21

    sput v1, Lcom/gen5w/launcher/render/RpmMode;->speedTarget:F

    .line 48
    :cond_21
    sget-boolean v0, Lcom/gen5w/launcher/render/RpmMode;->rpm:Z

    if-nez v0, :cond_2

    .line 49
    invoke-static {p0}, Lcom/gen5w/launcher/render/RpmMode;->changed(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 50
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/CircularRingGaugeView;->postInvalidate()V

    .line 52
    :cond_2e
    invoke-virtual {p0, p1, p2, p3}, Lcom/gen5w/launcher/render/CircularRingGaugeView;->setTelemetry(FLjava/lang/String;Z)V

    goto :goto_2

    .line 46
    :cond_32
    const/4 v0, 0x0

    goto :goto_19
.end method

.method private static declared-synchronized startPoller()V
    .registers 3

    .prologue
    .line 309
    const-class v1, Lcom/gen5w/launcher/render/RpmMode;

    monitor-enter v1

    :try_start_3
    sget-object v0, Lcom/gen5w/launcher/render/RpmMode;->poller:Ljava/lang/Thread;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_29

    if-eqz v0, :cond_9

    .line 332
    :goto_7
    monitor-exit v1

    return-void

    .line 310
    :cond_9
    :try_start_9
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/gen5w/launcher/render/RpmMode;->main:Landroid/os/Handler;

    .line 311
    new-instance v0, Lcom/gen5w/launcher/render/RpmMode$3;

    const-string v2, "km-center-rpm"

    invoke-direct {v0, v2}, Lcom/gen5w/launcher/render/RpmMode$3;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/gen5w/launcher/render/RpmMode;->poller:Ljava/lang/Thread;

    .line 330
    sget-object v0, Lcom/gen5w/launcher/render/RpmMode;->poller:Ljava/lang/Thread;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 331
    sget-object v0, Lcom/gen5w/launcher/render/RpmMode;->poller:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_28
    .catchall {:try_start_9 .. :try_end_28} :catchall_29

    goto :goto_7

    .line 309
    :catchall_29
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public static takeSnapshot(Ljava/lang/Object;)V
    .registers 9

    .prologue
    const/4 v0, 0x0

    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 220
    if-nez p0, :cond_6

    .line 236
    :goto_5
    return-void

    .line 222
    :cond_6
    :try_start_6
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "getRaw"

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Class;

    const/4 v6, 0x0

    const-class v7, Ljava/lang/String;

    aput-object v7, v5, v6

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 223
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 224
    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    const-string v6, "drive.mode_live"

    aput-object v6, v4, v5

    invoke-virtual {v3, p0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 225
    const-string v5, "0"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_7b

    :goto_30
    sput-boolean v1, Lcom/gen5w/launcher/render/RpmMode;->telemetryDriveModeLive:Z

    .line 226
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    const-string v4, "hev.mode_text"

    aput-object v4, v1, v2

    invoke-virtual {v3, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 227
    if-nez v1, :cond_7d

    move-object v1, v0

    :goto_41
    sput-object v1, Lcom/gen5w/launcher/render/RpmMode;->hevModeText:Ljava/lang/String;

    .line 228
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    const-string v4, "hev.battery_level"

    aput-object v4, v1, v2

    invoke-virtual {v3, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 229
    if-nez v1, :cond_82

    move-object v1, v0

    :goto_52
    invoke-static {v1}, Lcom/gen5w/launcher/render/BatteryBar;->update(Ljava/lang/String;)V

    .line 230
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    const-string v4, "car.phase"

    aput-object v4, v1, v2

    invoke-virtual {v3, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 231
    if-nez v1, :cond_87

    const-string v1, ""

    :goto_65
    invoke-static {v1}, Lcom/gen5w/launcher/render/AnalogClock;->phase(Ljava/lang/String;)V

    .line 232
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    const-string v4, "outside_temp"

    aput-object v4, v1, v2

    invoke-virtual {v3, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 233
    if-nez v1, :cond_8c

    :goto_76
    sput-object v0, Lcom/gen5w/launcher/render/KmWeather;->carTemp:Ljava/lang/String;

    goto :goto_5

    .line 234
    :catch_79
    move-exception v0

    goto :goto_5

    :cond_7b
    move v1, v2

    .line 225
    goto :goto_30

    .line 227
    :cond_7d
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_41

    .line 229
    :cond_82
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_52

    .line 231
    :cond_87
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_65

    .line 233
    :cond_8c
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    :try_end_8f
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_8f} :catch_79

    move-result-object v0

    goto :goto_76
.end method

.method static tens(FF)F
    .registers 5

    .prologue
    const/high16 v2, 0x41200000    # 10.0f

    .line 339
    cmpg-float v0, p0, v2

    if-gez v0, :cond_8

    const/4 p1, 0x0

    .line 340
    :cond_7
    :goto_7
    return p1

    :cond_8
    cmpl-float v0, p1, v2

    if-ltz v0, :cond_18

    sub-float v0, p0, p1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v1, 0x41000000    # 8.0f

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_7

    :cond_18
    div-float v0, p0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v0, v0

    mul-float p1, v0, v2

    goto :goto_7
.end method

.method private static toggle(Lcom/gen5w/launcher/render/CircularRingGaugeView;)V
    .registers 2

    .prologue
    .line 145
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/RpmMode;->toggle(Lcom/gen5w/launcher/render/CircularRingGaugeView;I)V

    .line 146
    return-void
.end method

.method private static toggle(Lcom/gen5w/launcher/render/CircularRingGaugeView;I)V
    .registers 6

    .prologue
    const/4 v3, 0x0

    .line 149
    sget v0, Lcom/gen5w/launcher/render/RpmMode;->mode:I

    add-int/2addr v0, p1

    add-int/lit8 v0, v0, 0x3

    rem-int/lit8 v0, v0, 0x3

    sput v0, Lcom/gen5w/launcher/render/RpmMode;->mode:I

    .line 150
    sget v0, Lcom/gen5w/launcher/render/RpmMode;->mode:I

    if-eqz v0, :cond_55

    const/4 v0, 0x1

    :goto_f
    sput-boolean v0, Lcom/gen5w/launcher/render/RpmMode;->rpm:Z

    .line 151
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/CircularRingGaugeView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/RpmMode;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "center_mode_v1"

    sget v2, Lcom/gen5w/launcher/render/RpmMode;->mode:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "center_rpm"

    sget-boolean v2, Lcom/gen5w/launcher/render/RpmMode;->rpm:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 152
    sput v3, Lcom/gen5w/launcher/render/RpmMode;->shownSpeed:F

    .line 153
    sput v3, Lcom/gen5w/launcher/render/RpmMode;->shownRpm:F

    .line 154
    sget-boolean v0, Lcom/gen5w/launcher/render/RpmMode;->rpm:Z

    if-eqz v0, :cond_3b

    invoke-static {}, Lcom/gen5w/launcher/render/RpmMode;->startPoller()V

    .line 155
    :cond_3b
    sget-object v0, Lcom/gen5w/launcher/render/RpmMode;->ALL:Lcom/gen5w/launcher/render/Live;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/Live;->all()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_45
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_57

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gen5w/launcher/render/CircularRingGaugeView;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/CircularRingGaugeView;->invalidate()V

    goto :goto_45

    .line 150
    :cond_55
    const/4 v0, 0x0

    goto :goto_f

    .line 156
    :cond_57
    return-void
.end method

.method public static visible()Z
    .registers 4

    .prologue
    .line 301
    sget-object v0, Lcom/gen5w/launcher/render/RpmMode;->ALL:Lcom/gen5w/launcher/render/Live;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/Live;->all()Ljava/util/List;

    move-result-object v1

    .line 302
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_24

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gen5w/launcher/render/CircularRingGaugeView;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/CircularRingGaugeView;->getWindowVisibility()I

    move-result v3

    if-nez v3, :cond_a

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/CircularRingGaugeView;->isShown()Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    .line 303
    :goto_23
    return v0

    :cond_24
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    goto :goto_23
.end method

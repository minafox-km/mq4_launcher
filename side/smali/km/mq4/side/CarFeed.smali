.class final Lkm/mq4/side/CarFeed;
.super Ljava/lang/Object;
.source "CarFeed.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkm/mq4/side/CarFeed$Listener;
    }
.end annotation


# static fields
.field private static final LISTENERS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lkm/mq4/side/CarFeed$Listener;",
            ">;"
        }
    .end annotation
.end field

.field private static final LOCK:Ljava/lang/Object;

.field private static final MAIN:Landroid/os/Handler;

.field private static extra:Ljava/lang/ClassLoader;

.field private static getter:Ljava/lang/reflect/Method;

.field static volatile hasRpm:Z

.field static volatile hasSpeed:Z

.field private static kickAt:J

.field static volatile linked:Z

.field private static retryAt:J

.field static volatile rpm:F

.field private static rpm1:Ljava/lang/Thread;

.field private static rpmType:I

.field private static service:Ljava/lang/Object;

.field static volatile speed:F

.field private static users:I

.field static volatile values:Ljava/util/Map;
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

.field private static values1:Ljava/lang/Thread;

.field static volatile wantRpm:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    .line 23
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lkm/mq4/side/CarFeed;->values:Ljava/util/Map;

    .line 28
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lkm/mq4/side/CarFeed;->MAIN:Landroid/os/Handler;

    .line 29
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lkm/mq4/side/CarFeed;->LISTENERS:Ljava/util/List;

    .line 30
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lkm/mq4/side/CarFeed;->LOCK:Ljava/lang/Object;

    .line 157
    const/4 v0, -0x1

    sput v0, Lkm/mq4/side/CarFeed;->rpmType:I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/util/List;
    .registers 1

    .prologue
    .line 20
    sget-object v0, Lkm/mq4/side/CarFeed;->LISTENERS:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$100()V
    .registers 0

    .prologue
    .line 20
    invoke-static {}, Lkm/mq4/side/CarFeed;->values()V

    return-void
.end method

.method static synthetic access$200()V
    .registers 0

    .prologue
    .line 20
    invoke-static {}, Lkm/mq4/side/CarFeed;->rpms()V

    return-void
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

    .line 193
    :try_start_2
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    :try_end_5
    .catch Ljava/lang/ClassNotFoundException; {:try_start_2 .. :try_end_5} :catch_7

    move-result-object v0

    .line 205
    :goto_6
    return-object v0

    .line 194
    :catch_7
    move-exception v1

    .line 195
    sget-object v1, Lkm/mq4/side/CarFeed;->extra:Ljava/lang/ClassLoader;

    if-nez v1, :cond_55

    .line 196
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 197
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

    .line 198
    new-instance v5, Ljava/io/File;

    const-string v6, "/system/framework"

    invoke-direct {v5, v6, v4}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 199
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_31

    .line 197
    :goto_2e
    add-int/lit8 v0, v0, 0x1

    goto :goto_1d

    .line 200
    :cond_31
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_3c

    const/16 v4, 0x3a

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 201
    :cond_3c
    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2e

    .line 203
    :cond_44
    new-instance v0, Ldalvik/system/PathClassLoader;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-class v2, Lkm/mq4/side/CarFeed;

    invoke-virtual {v2}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ldalvik/system/PathClassLoader;-><init>(Ljava/lang/String;Ljava/lang/ClassLoader;)V

    sput-object v0, Lkm/mq4/side/CarFeed;->extra:Ljava/lang/ClassLoader;

    .line 205
    :cond_55
    sget-object v0, Lkm/mq4/side/CarFeed;->extra:Ljava/lang/ClassLoader;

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

    .line 177
    const-string v0, "android.os.ServiceManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getService"

    new-array v2, v8, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    aput-object v3, v2, v7

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v8, [Ljava/lang/Object;

    const-string v2, "tm_hscan_service"

    aput-object v2, v1, v7

    invoke-virtual {v0, v9, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/IBinder;

    .line 178
    if-nez v0, :cond_2b

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "no tm_hscan_service"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 179
    :cond_2b
    const-string v1, "com.hkmc.telematics.hscan.tm_interface.ITM_HSCANService"

    .line 180
    invoke-interface {v0}, Landroid/os/IBinder;->getInterfaceDescriptor()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3f

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "descriptor"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 181
    :cond_3f
    const-string v2, "com.hkmc.telematics.hscan.tm_interface.TM_HSCANAdapter$CAN_SIGNAL_TYPE"

    invoke-static {v2}, Lkm/mq4/side/CarFeed;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "CAN_GET_RPM"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/reflect/Field;->getByte(Ljava/lang/Object;)B

    move-result v2

    .line 182
    const/4 v3, 0x3

    if-eq v2, v3, :cond_5a

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "CAN_GET_RPM"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 183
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

    invoke-static {v3}, Lkm/mq4/side/CarFeed;->cls(Ljava/lang/String;)Ljava/lang/Class;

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

    .line 184
    invoke-static {v1}, Lkm/mq4/side/CarFeed;->cls(Ljava/lang/String;)Ljava/lang/Class;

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

    .line 185
    invoke-virtual {v1}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v3

    sget-object v4, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    if-eq v3, v4, :cond_aa

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "return type"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 186
    :cond_aa
    sput v2, Lkm/mq4/side/CarFeed;->rpmType:I

    .line 187
    sput-object v0, Lkm/mq4/side/CarFeed;->service:Ljava/lang/Object;

    .line 188
    sput-object v1, Lkm/mq4/side/CarFeed;->getter:Ljava/lang/reflect/Method;

    .line 189
    return-void
.end method

.method static get(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 53
    sget-object v0, Lkm/mq4/side/CarFeed;->values:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 54
    if-eqz v0, :cond_1a

    const-string v1, "--"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1a

    const-string v1, "null"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1d

    :cond_1a
    const-string v0, ""

    :goto_1c
    return-object v0

    :cond_1d
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_1c
.end method

.method static kick(J)V
    .registers 6

    .prologue
    .line 59
    sget-object v1, Lkm/mq4/side/CarFeed;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 60
    :try_start_3
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    add-long/2addr v2, p0

    sput-wide v2, Lkm/mq4/side/CarFeed;->kickAt:J

    .line 61
    sget-object v0, Lkm/mq4/side/CarFeed;->LOCK:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 62
    monitor-exit v1

    .line 63
    return-void

    .line 62
    :catchall_11
    move-exception v0

    monitor-exit v1
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v0
.end method

.method static listen(Lkm/mq4/side/CarFeed$Listener;Z)V
    .registers 3

    .prologue
    .line 48
    sget-object v0, Lkm/mq4/side/CarFeed;->LISTENERS:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 49
    if-eqz p1, :cond_c

    sget-object v0, Lkm/mq4/side/CarFeed;->LISTENERS:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 50
    :cond_c
    return-void
.end method

.method private static read()F
    .registers 6

    .prologue
    const/high16 v1, -0x40800000    # -1.0f

    .line 163
    :try_start_2
    sget-object v0, Lkm/mq4/side/CarFeed;->getter:Ljava/lang/reflect/Method;

    if-nez v0, :cond_14

    .line 164
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sget-wide v4, Lkm/mq4/side/CarFeed;->retryAt:J

    cmp-long v0, v2, v4

    if-gez v0, :cond_11

    .line 172
    :goto_10
    return v1

    .line 165
    :cond_11
    invoke-static {}, Lkm/mq4/side/CarFeed;->connect()V

    .line 167
    :cond_14
    sget-object v0, Lkm/mq4/side/CarFeed;->getter:Ljava/lang/reflect/Method;

    sget-object v2, Lkm/mq4/side/CarFeed;->service:Ljava/lang/Object;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    sget v5, Lkm/mq4/side/CarFeed;->rpmType:I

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

    .line 168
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

    .line 169
    :catch_4b
    move-exception v0

    .line 170
    const/4 v0, 0x0

    sput-object v0, Lkm/mq4/side/CarFeed;->getter:Ljava/lang/reflect/Method;

    .line 171
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    const-wide/16 v4, 0xbb8

    add-long/2addr v2, v4

    sput-wide v2, Lkm/mq4/side/CarFeed;->retryAt:J

    goto :goto_10
.end method

.method private static rpms()V
    .registers 6

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 134
    :cond_2
    :goto_2
    :try_start_2
    sget-object v3, Lkm/mq4/side/CarFeed;->LOCK:Ljava/lang/Object;

    monitor-enter v3
    :try_end_5
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_5} :catch_34
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_5} :catch_3b

    :try_start_5
    sget v0, Lkm/mq4/side/CarFeed;->users:I

    if-lez v0, :cond_36

    sget-boolean v0, Lkm/mq4/side/CarFeed;->wantRpm:Z

    if-eqz v0, :cond_36

    move v0, v1

    :goto_e
    monitor-exit v3
    :try_end_f
    .catchall {:try_start_5 .. :try_end_f} :catchall_38

    .line 135
    if-eqz v0, :cond_3d

    const-wide/16 v4, 0x64

    :goto_13
    :try_start_13
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V

    .line 136
    if-eqz v0, :cond_2

    .line 137
    invoke-static {}, Lkm/mq4/side/CarFeed;->read()F

    move-result v3

    .line 138
    const/4 v0, 0x0

    cmpl-float v0, v3, v0

    if-ltz v0, :cond_40

    move v0, v1

    :goto_22
    sput-boolean v0, Lkm/mq4/side/CarFeed;->hasRpm:Z

    .line 139
    sget-boolean v0, Lkm/mq4/side/CarFeed;->hasRpm:Z

    if-eqz v0, :cond_30

    sget v0, Lkm/mq4/side/CarFeed;->rpm:F

    invoke-static {v3, v0}, Lkm/mq4/side/CarFeed;->tens(FF)F

    move-result v0

    sput v0, Lkm/mq4/side/CarFeed;->rpm:F

    .line 140
    :cond_30
    invoke-static {}, Lkm/mq4/side/DialPage;->redraw()V
    :try_end_33
    .catch Ljava/lang/InterruptedException; {:try_start_13 .. :try_end_33} :catch_34
    .catch Ljava/lang/Throwable; {:try_start_13 .. :try_end_33} :catch_3b

    goto :goto_2

    .line 141
    :catch_34
    move-exception v0

    .line 142
    return-void

    :cond_36
    move v0, v2

    .line 134
    goto :goto_e

    :catchall_38
    move-exception v0

    :try_start_39
    monitor-exit v3
    :try_end_3a
    .catchall {:try_start_39 .. :try_end_3a} :catchall_38

    :try_start_3a
    throw v0
    :try_end_3b
    .catch Ljava/lang/InterruptedException; {:try_start_3a .. :try_end_3b} :catch_34
    .catch Ljava/lang/Throwable; {:try_start_3a .. :try_end_3b} :catch_3b

    .line 143
    :catch_3b
    move-exception v0

    goto :goto_2

    .line 135
    :cond_3d
    const-wide/16 v4, 0x1f4

    goto :goto_13

    :cond_40
    move v0, v2

    .line 138
    goto :goto_22
.end method

.method static side(Ljava/util/Map;)V
    .registers 2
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
    .line 75
    if-eqz p0, :cond_6

    sget-boolean v0, Lkm/mq4/side/CarFeed;->linked:Z

    if-eqz v0, :cond_7

    .line 78
    :cond_6
    :goto_6
    return-void

    .line 76
    :cond_7
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0, p0}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    sput-object v0, Lkm/mq4/side/CarFeed;->values:Ljava/util/Map;

    .line 77
    invoke-static {}, Lkm/mq4/side/CarFeed;->tell()V

    goto :goto_6
.end method

.method static tell()V
    .registers 2

    .prologue
    .line 66
    sget-object v0, Lkm/mq4/side/CarFeed;->MAIN:Landroid/os/Handler;

    new-instance v1, Lkm/mq4/side/CarFeed$1;

    invoke-direct {v1}, Lkm/mq4/side/CarFeed$1;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 71
    return-void
.end method

.method static tens(FF)F
    .registers 5

    .prologue
    const/high16 v2, 0x41200000    # 10.0f

    .line 150
    cmpg-float v0, p0, v2

    if-gez v0, :cond_8

    const/4 p1, 0x0

    .line 151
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

.method private static declared-synchronized threads()V
    .registers 3

    .prologue
    .line 83
    const-class v1, Lkm/mq4/side/CarFeed;

    monitor-enter v1

    :try_start_3
    sget-object v0, Lkm/mq4/side/CarFeed;->values1:Ljava/lang/Thread;

    if-nez v0, :cond_1b

    .line 84
    new-instance v0, Lkm/mq4/side/CarFeed$2;

    const-string v2, "km-side-values"

    invoke-direct {v0, v2}, Lkm/mq4/side/CarFeed$2;-><init>(Ljava/lang/String;)V

    sput-object v0, Lkm/mq4/side/CarFeed;->values1:Ljava/lang/Thread;

    .line 87
    sget-object v0, Lkm/mq4/side/CarFeed;->values1:Ljava/lang/Thread;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 88
    sget-object v0, Lkm/mq4/side/CarFeed;->values1:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 90
    :cond_1b
    sget-object v0, Lkm/mq4/side/CarFeed;->rpm1:Ljava/lang/Thread;

    if-nez v0, :cond_33

    .line 91
    new-instance v0, Lkm/mq4/side/CarFeed$3;

    const-string v2, "km-side-rpm"

    invoke-direct {v0, v2}, Lkm/mq4/side/CarFeed$3;-><init>(Ljava/lang/String;)V

    sput-object v0, Lkm/mq4/side/CarFeed;->rpm1:Ljava/lang/Thread;

    .line 94
    sget-object v0, Lkm/mq4/side/CarFeed;->rpm1:Ljava/lang/Thread;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 95
    sget-object v0, Lkm/mq4/side/CarFeed;->rpm1:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_33
    .catchall {:try_start_3 .. :try_end_33} :catchall_35

    .line 97
    :cond_33
    monitor-exit v1

    return-void

    .line 83
    :catchall_35
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method static use(Z)V
    .registers 5

    .prologue
    .line 40
    sget-object v1, Lkm/mq4/side/CarFeed;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 41
    const/4 v2, 0x0

    :try_start_4
    sget v3, Lkm/mq4/side/CarFeed;->users:I

    if-eqz p0, :cond_1c

    const/4 v0, 0x1

    :goto_9
    add-int/2addr v0, v3

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    sput v0, Lkm/mq4/side/CarFeed;->users:I

    .line 42
    sget-object v0, Lkm/mq4/side/CarFeed;->LOCK:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 43
    monitor-exit v1
    :try_end_16
    .catchall {:try_start_4 .. :try_end_16} :catchall_1e

    .line 44
    if-eqz p0, :cond_1b

    invoke-static {}, Lkm/mq4/side/CarFeed;->threads()V

    .line 45
    :cond_1b
    return-void

    .line 41
    :cond_1c
    const/4 v0, -0x1

    goto :goto_9

    .line 43
    :catchall_1e
    move-exception v0

    :try_start_1f
    monitor-exit v1
    :try_end_20
    .catchall {:try_start_1f .. :try_end_20} :catchall_1e

    throw v0
.end method

.method private static values()V
    .registers 12

    .prologue
    const-wide/16 v10, 0x3e8

    const-wide/16 v8, 0x0

    .line 102
    :goto_4
    :try_start_4
    sget-object v1, Lkm/mq4/side/CarFeed;->LOCK:Ljava/lang/Object;

    monitor-enter v1
    :try_end_7
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_7} :catch_14
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_7} :catch_59

    .line 103
    :goto_7
    :try_start_7
    sget v0, Lkm/mq4/side/CarFeed;->users:I

    if-nez v0, :cond_16

    sget-object v0, Lkm/mq4/side/CarFeed;->LOCK:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V

    goto :goto_7

    .line 104
    :catchall_11
    move-exception v0

    monitor-exit v1
    :try_end_13
    .catchall {:try_start_7 .. :try_end_13} :catchall_11

    :try_start_13
    throw v0
    :try_end_14
    .catch Ljava/lang/InterruptedException; {:try_start_13 .. :try_end_14} :catch_14
    .catch Ljava/lang/Throwable; {:try_start_13 .. :try_end_14} :catch_59

    .line 122
    :catch_14
    move-exception v0

    .line 123
    return-void

    .line 104
    :cond_16
    :try_start_16
    monitor-exit v1
    :try_end_17
    .catchall {:try_start_16 .. :try_end_17} :catchall_11

    .line 105
    :try_start_17
    const-string v0, "gen5w_launcher_ctl"

    const/16 v1, 0x5dc

    invoke-static {v0, v1}, Lkm/mq4/side/HomeCar;->vehicle(Ljava/lang/String;I)Ljava/util/Map;

    move-result-object v1

    .line 106
    if-eqz v1, :cond_5e

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5e

    const/4 v0, 0x1

    :goto_28
    sput-boolean v0, Lkm/mq4/side/CarFeed;->linked:Z

    .line 107
    sget-boolean v0, Lkm/mq4/side/CarFeed;->linked:Z

    if-eqz v0, :cond_30

    sput-object v1, Lkm/mq4/side/CarFeed;->values:Ljava/util/Map;

    .line 108
    :cond_30
    invoke-static {}, Lkm/mq4/side/CarFeed;->tell()V

    .line 109
    sget-object v4, Lkm/mq4/side/CarFeed;->LOCK:Ljava/lang/Object;

    monitor-enter v4
    :try_end_36
    .catch Ljava/lang/InterruptedException; {:try_start_17 .. :try_end_36} :catch_14
    .catch Ljava/lang/Throwable; {:try_start_17 .. :try_end_36} :catch_59

    .line 110
    :try_start_36
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    add-long v2, v0, v10

    .line 111
    :cond_3c
    sget v0, Lkm/mq4/side/CarFeed;->users:I

    if-lez v0, :cond_54

    .line 112
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    .line 113
    sget-wide v0, Lkm/mq4/side/CarFeed;->kickAt:J

    cmp-long v0, v0, v6

    if-lez v0, :cond_60

    sget-wide v0, Lkm/mq4/side/CarFeed;->kickAt:J

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    .line 114
    :goto_50
    cmp-long v5, v0, v6

    if-gtz v5, :cond_62

    .line 121
    :cond_54
    :goto_54
    monitor-exit v4

    goto :goto_4

    :catchall_56
    move-exception v0

    monitor-exit v4
    :try_end_58
    .catchall {:try_start_36 .. :try_end_58} :catchall_56

    :try_start_58
    throw v0
    :try_end_59
    .catch Ljava/lang/InterruptedException; {:try_start_58 .. :try_end_59} :catch_14
    .catch Ljava/lang/Throwable; {:try_start_58 .. :try_end_59} :catch_59

    .line 124
    :catch_59
    move-exception v0

    .line 125
    invoke-static {v10, v11}, Landroid/os/SystemClock;->sleep(J)V

    goto :goto_4

    .line 106
    :cond_5e
    const/4 v0, 0x0

    goto :goto_28

    :cond_60
    move-wide v0, v2

    .line 113
    goto :goto_50

    .line 115
    :cond_62
    :try_start_62
    sget-object v5, Lkm/mq4/side/CarFeed;->LOCK:Ljava/lang/Object;

    sub-long/2addr v0, v6

    invoke-virtual {v5, v0, v1}, Ljava/lang/Object;->wait(J)V

    .line 116
    sget-wide v0, Lkm/mq4/side/CarFeed;->kickAt:J

    cmp-long v0, v0, v8

    if-eqz v0, :cond_3c

    sget-wide v0, Lkm/mq4/side/CarFeed;->kickAt:J

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    cmp-long v0, v0, v6

    if-gtz v0, :cond_3c

    .line 117
    const-wide/16 v0, 0x0

    sput-wide v0, Lkm/mq4/side/CarFeed;->kickAt:J
    :try_end_7c
    .catchall {:try_start_62 .. :try_end_7c} :catchall_56

    goto :goto_54
.end method

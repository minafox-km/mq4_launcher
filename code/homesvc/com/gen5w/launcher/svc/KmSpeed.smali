.class final Lcom/gen5w/launcher/svc/KmSpeed;
.super Ljava/lang/Object;
.source "KmSpeed.java"


# static fields
.field private static final KIND:Ljava/lang/String; = "com.hkmc.telematics.hscan.tm_interface.ITM_HSCANService"

.field private static final SERVICE:Ljava/lang/String; = "tm_hscan_service"

.field private static ask:Ljava/lang/reflect/Method;

.field private static car:Ljava/lang/Object;


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    return-void
.end method

.method static declared-synchronized now()F
    .registers 10

    .prologue
    const/high16 v1, 0x7fc00000    # Float.NaN

    .line 17
    const-class v2, Lcom/gen5w/launcher/svc/KmSpeed;

    monitor-enter v2

    :try_start_5
    invoke-static {}, Ljava/lang/System;->nanoTime()J
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_a7

    move-result-wide v4

    .line 19
    :try_start_9
    sget-object v0, Lcom/gen5w/launcher/svc/KmSpeed;->car:Ljava/lang/Object;

    if-nez v0, :cond_70

    .line 20
    const-string v0, "android.os.ServiceManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v3, "getService"

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/Class;

    const/4 v7, 0x0

    const-class v8, Ljava/lang/String;

    aput-object v8, v6, v7

    invoke-virtual {v0, v3, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v3, 0x0

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/Object;

    const/4 v7, 0x0

    const-string v8, "tm_hscan_service"

    aput-object v8, v6, v7

    invoke-virtual {v0, v3, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/IBinder;
    :try_end_30
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_30} :catch_9d
    .catchall {:try_start_9 .. :try_end_30} :catchall_aa

    .line 21
    if-nez v0, :cond_39

    .line 33
    :try_start_32
    const-string v0, "speed"

    invoke-static {v0, v4, v5}, Lcom/gen5w/launcher/svc/KmTally;->add(Ljava/lang/String;J)V
    :try_end_37
    .catchall {:try_start_32 .. :try_end_37} :catchall_a7

    .line 31
    :goto_37
    monitor-exit v2

    return v1

    .line 24
    :cond_39
    :try_start_39
    const-string v3, "com.hkmc.telematics.hscan.tm_interface.ITM_HSCANService"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v6, "getCarSpeed"

    const/4 v7, 0x1

    new-array v7, v7, [Ljava/lang/Class;

    const/4 v8, 0x0

    sget-object v9, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    aput-object v9, v7, v8

    invoke-virtual {v3, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    sput-object v3, Lcom/gen5w/launcher/svc/KmSpeed;->ask:Ljava/lang/reflect/Method;

    .line 25
    const-string v3, "com.hkmc.telematics.hscan.tm_interface.ITM_HSCANService$Stub"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v6, "asInterface"

    const/4 v7, 0x1

    new-array v7, v7, [Ljava/lang/Class;

    const/4 v8, 0x0

    const-class v9, Landroid/os/IBinder;

    aput-object v9, v7, v8

    invoke-virtual {v3, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    const/4 v6, 0x0

    const/4 v7, 0x1

    new-array v7, v7, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object v0, v7, v8

    invoke-virtual {v3, v6, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/svc/KmSpeed;->car:Ljava/lang/Object;

    .line 27
    :cond_70
    sget-object v0, Lcom/gen5w/launcher/svc/KmSpeed;->ask:Ljava/lang/reflect/Method;

    sget-object v3, Lcom/gen5w/launcher/svc/KmSpeed;->car:Ljava/lang/Object;

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/Object;

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static {v8}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v8

    aput-object v8, v6, v7

    invoke-virtual {v0, v3, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F
    :try_end_88
    .catch Ljava/lang/Throwable; {:try_start_39 .. :try_end_88} :catch_9d
    .catchall {:try_start_39 .. :try_end_88} :catchall_aa

    move-result v0

    .line 28
    const/4 v3, 0x0

    cmpl-float v3, v0, v3

    if-ltz v3, :cond_9b

    const/high16 v3, 0x43c80000    # 400.0f

    cmpg-float v3, v0, v3

    if-gez v3, :cond_9b

    .line 33
    :goto_94
    :try_start_94
    const-string v1, "speed"

    invoke-static {v1, v4, v5}, Lcom/gen5w/launcher/svc/KmTally;->add(Ljava/lang/String;J)V
    :try_end_99
    .catchall {:try_start_94 .. :try_end_99} :catchall_a7

    move v1, v0

    .line 28
    goto :goto_37

    :cond_9b
    move v0, v1

    goto :goto_94

    .line 29
    :catch_9d
    move-exception v0

    .line 30
    const/4 v0, 0x0

    :try_start_9f
    sput-object v0, Lcom/gen5w/launcher/svc/KmSpeed;->car:Ljava/lang/Object;
    :try_end_a1
    .catchall {:try_start_9f .. :try_end_a1} :catchall_aa

    .line 33
    :try_start_a1
    const-string v0, "speed"

    invoke-static {v0, v4, v5}, Lcom/gen5w/launcher/svc/KmTally;->add(Ljava/lang/String;J)V
    :try_end_a6
    .catchall {:try_start_a1 .. :try_end_a6} :catchall_a7

    goto :goto_37

    .line 17
    :catchall_a7
    move-exception v0

    monitor-exit v2

    throw v0

    .line 33
    :catchall_aa
    move-exception v0

    :try_start_ab
    const-string v1, "speed"

    invoke-static {v1, v4, v5}, Lcom/gen5w/launcher/svc/KmTally;->add(Ljava/lang/String;J)V

    .line 34
    throw v0
    :try_end_b1
    .catchall {:try_start_ab .. :try_end_b1} :catchall_a7
.end method

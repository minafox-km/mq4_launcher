.class final Lcom/gen5w/launcher/svc/KmFast;
.super Ljava/lang/Object;
.source "KmFast.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/svc/KmFast$Rule;,
        Lcom/gen5w/launcher/svc/KmFast$Radio;
    }
.end annotation


# static fields
.field private static final BT:Ljava/lang/String; = "com.android.bluetooth"

.field private static final CARPLAY:Ljava/lang/String; = "com.daudio.app.dipo"

.field private static final FAILED:Ljava/io/File;

.field private static final FAILED2:Ljava/io/File;

.field private static final MANAGER:Ljava/lang/String; = "com.broadcom.bt.service.btcmservice.HfDeviceBTCMService"

.field private static final OFF:Ljava/io/File;

.field private static final ON:Ljava/io/File;

.field private static final PROFILE:Ljava/lang/String; = "com.android.vehiclesettings"

.field static final PROP_ON:Ljava/lang/String; = "sys.km.bt_on"

.field static final PROP_PHONE:Ljava/lang/String; = "sys.km.bt_phone"

.field private static am:Ljava/lang/Object;

.field private static volatile music:Z

.field private static volatile session:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    .line 30
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/data/com.gen5w.launcher/files/km_fast_off"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/gen5w/launcher/svc/KmFast;->OFF:Ljava/io/File;

    .line 31
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/data/com.gen5w.launcher/files/km_fast_on"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/gen5w/launcher/svc/KmFast;->ON:Ljava/io/File;

    .line 34
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/local/tmp/km-fast-carplay.failed"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/gen5w/launcher/svc/KmFast;->FAILED2:Ljava/io/File;

    .line 35
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/local/tmp/km-fast2.failed"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/gen5w/launcher/svc/KmFast;->FAILED:Ljava/io/File;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    return-void
.end method

.method static synthetic access$000()V
    .registers 0

    .prologue
    .line 27
    invoke-static {}, Lcom/gen5w/launcher/svc/KmFast;->watch()V

    return-void
.end method

.method static synthetic access$100(Ljava/lang/String;)V
    .registers 1

    .prologue
    .line 27
    invoke-static {p0}, Lcom/gen5w/launcher/svc/KmFast;->prop(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(Ljava/lang/String;)V
    .registers 1

    .prologue
    .line 27
    invoke-static {p0}, Lcom/gen5w/launcher/svc/KmFast;->note(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$300()Ljava/io/File;
    .registers 1

    .prologue
    .line 27
    sget-object v0, Lcom/gen5w/launcher/svc/KmFast;->FAILED2:Ljava/io/File;

    return-object v0
.end method

.method private static age(J)J
    .registers 4

    .prologue
    .line 342
    const-string v0, "com.android.bluetooth"

    invoke-static {v0, p0, p1}, Lcom/gen5w/launcher/svc/KmFast;->age(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method private static age(Ljava/lang/String;J)J
    .registers 10

    .prologue
    .line 347
    invoke-static {p0}, Lcom/gen5w/launcher/svc/KmFast;->pid(Ljava/lang/String;)I

    move-result v0

    .line 348
    if-gez v0, :cond_9

    const-wide/16 v0, -0x1

    :goto_8
    return-wide v0

    :cond_9
    const-wide/16 v2, 0x0

    new-instance v1, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "/proc/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "/stat"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lcom/gen5w/launcher/svc/KmFast;->started(Ljava/io/File;)J

    move-result-wide v0

    sub-long v0, p1, v0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    goto :goto_8
.end method

.method private static am()Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v3, 0x0

    .line 418
    sget-object v0, Lcom/gen5w/launcher/svc/KmFast;->am:Ljava/lang/Object;

    if-nez v0, :cond_1c

    .line 419
    const-string v0, "android.app.ActivityManagerNative"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getDefault"

    new-array v2, v3, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/svc/KmFast;->am:Ljava/lang/Object;

    .line 421
    :cond_1c
    sget-object v0, Lcom/gen5w/launcher/svc/KmFast;->am:Ljava/lang/Object;

    return-object v0
.end method

.method private static carplay()V
    .registers 9

    .prologue
    const/4 v8, 0x1

    .line 460
    const-string v0, "com.daudio.app.dipo"

    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmFast;->pid(Ljava/lang/String;)I

    move-result v0

    .line 462
    :try_start_7
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    new-instance v2, Landroid/content/ComponentName;

    const-string v3, "com.daudio.app.dipo"

    const-string v4, "com.daudio.app.dipo.service.DipoService"

    invoke-direct {v2, v3, v4}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v1

    .line 463
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "CarPlay app: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "android.app.IActivityManager"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v4, "startService"

    const/4 v5, 0x4

    invoke-static {v3, v4, v5}, Lcom/gen5w/launcher/svc/KmFast;->find(Ljava/lang/Class;Ljava/lang/String;I)Ljava/lang/reflect/Method;

    move-result-object v3

    invoke-static {}, Lcom/gen5w/launcher/svc/KmFast;->am()Ljava/lang/Object;

    move-result-object v4

    const/4 v5, 0x4

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    const/4 v7, 0x0

    aput-object v7, v5, v6

    const/4 v6, 0x1

    aput-object v1, v5, v6

    const/4 v1, 0x2

    const/4 v6, 0x0

    aput-object v6, v5, v1

    const/4 v1, 0x3

    const/4 v6, 0x0

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v1

    invoke-virtual {v3, v4, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/gen5w/launcher/svc/KmFast;->note(Ljava/lang/String;)V
    :try_end_5a
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_5a} :catch_68

    .line 468
    new-instance v1, Lcom/gen5w/launcher/svc/KmFast$2;

    const-string v2, "km-fast-look"

    invoke-direct {v1, v2, v0}, Lcom/gen5w/launcher/svc/KmFast$2;-><init>(Ljava/lang/String;I)V

    .line 483
    invoke-virtual {v1, v8}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 484
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 485
    :goto_67
    return-void

    .line 464
    :catch_68
    move-exception v0

    .line 465
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CarPlay app: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmFast;->why(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmFast;->note(Ljava/lang/String;)V

    goto :goto_67
.end method

.method private static close(Ljava/io/FileInputStream;)V
    .registers 2

    .prologue
    .line 409
    if-eqz p0, :cond_5

    .line 410
    :try_start_2
    invoke-virtual {p0}, Ljava/io/FileInputStream;->close()V
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_5} :catch_6

    .line 415
    :cond_5
    :goto_5
    return-void

    .line 412
    :catch_6
    move-exception v0

    goto :goto_5
.end method

.method private static failed(I)V
    .registers 5

    .prologue
    .line 526
    if-nez p0, :cond_8

    .line 527
    sget-object v0, Lcom/gen5w/launcher/svc/KmFast;->FAILED:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 538
    :goto_7
    return-void

    .line 530
    :cond_8
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "did not come on, "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " in a row"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmFast;->note(Ljava/lang/String;)V

    .line 532
    :try_start_24
    new-instance v0, Ljava/io/FileOutputStream;

    sget-object v1, Lcom/gen5w/launcher/svc/KmFast;->FAILED:Ljava/io/File;

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 533
    const/16 v1, 0x9

    invoke-static {p0, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    add-int/lit8 v1, v1, 0x30

    invoke-virtual {v0, v1}, Ljava/io/FileOutputStream;->write(I)V

    .line 534
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_39
    .catch Ljava/lang/Throwable; {:try_start_24 .. :try_end_39} :catch_3a

    goto :goto_7

    .line 535
    :catch_3a
    move-exception v0

    .line 536
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[bt] "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_7
.end method

.method private static failures()I
    .registers 6

    .prologue
    const/4 v0, 0x0

    .line 518
    sget-object v1, Lcom/gen5w/launcher/svc/KmFast;->ON:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    sget-object v1, Lcom/gen5w/launcher/svc/KmFast;->FAILED:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->lastModified()J

    move-result-wide v4

    cmp-long v1, v2, v4

    if-lez v1, :cond_12

    .line 522
    :cond_11
    :goto_11
    return v0

    .line 521
    :cond_12
    sget-object v1, Lcom/gen5w/launcher/svc/KmFast;->FAILED:Ljava/io/File;

    invoke-static {v1}, Lcom/gen5w/launcher/svc/KmFast;->first(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    .line 522
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_11

    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x30

    if-le v2, v3, :cond_11

    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x39

    if-gt v2, v3, :cond_11

    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    add-int/lit8 v0, v0, -0x30

    goto :goto_11
.end method

.method static find(Ljava/lang/Class;Ljava/lang/String;I)Ljava/lang/reflect/Method;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class",
            "<*>;",
            "Ljava/lang/String;",
            "I)",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 425
    invoke-virtual {p0}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v1

    array-length v2, v1

    const/4 v0, 0x0

    :goto_6
    if-ge v0, v2, :cond_23

    aget-object v3, v1, v0

    .line 426
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_20

    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v4

    array-length v4, v4

    if-ne v4, p2, :cond_20

    .line 427
    const/4 v0, 0x1

    invoke-virtual {v3, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 428
    return-object v3

    .line 425
    :cond_20
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 431
    :cond_23
    new-instance v0, Ljava/lang/NoSuchMethodException;

    invoke-direct {v0, p1}, Ljava/lang/NoSuchMethodException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static first(Ljava/io/File;)Ljava/lang/String;
    .registers 7

    .prologue
    const/4 v2, 0x0

    .line 390
    const/4 v0, 0x0

    .line 392
    :try_start_2
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_7} :catch_27
    .catchall {:try_start_2 .. :try_end_7} :catchall_2f

    .line 393
    const/16 v0, 0x40

    :try_start_9
    new-array v3, v0, [B

    .line 394
    invoke-virtual {v1, v3}, Ljava/io/FileInputStream;->read([B)I

    move-result v4

    .line 396
    :goto_f
    if-ge v2, v4, :cond_1b

    aget-byte v0, v3, v2

    const/16 v5, 0x20

    if-le v0, v5, :cond_1b

    .line 397
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_f

    .line 399
    :cond_1b
    new-instance v0, Ljava/lang/String;

    const/4 v4, 0x0

    const-string v5, "US-ASCII"

    invoke-direct {v0, v3, v4, v2, v5}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V
    :try_end_23
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_23} :catch_3a
    .catchall {:try_start_9 .. :try_end_23} :catchall_36

    .line 403
    invoke-static {v1}, Lcom/gen5w/launcher/svc/KmFast;->close(Ljava/io/FileInputStream;)V

    .line 401
    :goto_26
    return-object v0

    .line 400
    :catch_27
    move-exception v1

    move-object v1, v0

    .line 401
    :goto_29
    :try_start_29
    const-string v0, ""
    :try_end_2b
    .catchall {:try_start_29 .. :try_end_2b} :catchall_36

    .line 403
    invoke-static {v1}, Lcom/gen5w/launcher/svc/KmFast;->close(Ljava/io/FileInputStream;)V

    goto :goto_26

    :catchall_2f
    move-exception v1

    move-object v2, v1

    move-object v3, v0

    :goto_32
    invoke-static {v3}, Lcom/gen5w/launcher/svc/KmFast;->close(Ljava/io/FileInputStream;)V

    .line 404
    throw v2

    .line 403
    :catchall_36
    move-exception v0

    move-object v2, v0

    move-object v3, v1

    goto :goto_32

    .line 400
    :catch_3a
    move-exception v0

    goto :goto_29
.end method

.method static kept()I
    .registers 10

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 436
    new-instance v4, Landroid/os/Binder;

    invoke-direct {v4}, Landroid/os/Binder;-><init>()V

    .line 438
    :try_start_8
    const-string v0, "android.app.IActivityManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    .line 439
    const-string v0, "getContentProviderExternal"

    const/4 v6, 0x3

    invoke-static {v5, v0, v6}, Lcom/gen5w/launcher/svc/KmFast;->find(Ljava/lang/Class;Ljava/lang/String;I)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-static {}, Lcom/gen5w/launcher/svc/KmFast;->am()Ljava/lang/Object;

    move-result-object v6

    const/4 v7, 0x3

    new-array v7, v7, [Ljava/lang/Object;

    const/4 v8, 0x0

    const-string v9, "settings"

    aput-object v9, v7, v8

    const/4 v8, 0x1

    const/4 v9, 0x0

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v7, v8

    const/4 v8, 0x2

    aput-object v4, v7, v8

    invoke-virtual {v0, v6, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2f
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_2f} :catch_b4

    move-result-object v0

    .line 441
    :try_start_30
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const-string v7, "provider"

    invoke-virtual {v6, v7}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 442
    const-string v6, "android.content.IContentProvider"

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    const-string v7, "call"

    const/4 v8, 0x4

    invoke-static {v6, v7, v8}, Lcom/gen5w/launcher/svc/KmFast;->find(Ljava/lang/Class;Ljava/lang/String;I)Ljava/lang/reflect/Method;

    move-result-object v6

    const/4 v7, 0x4

    new-array v7, v7, [Ljava/lang/Object;

    const/4 v8, 0x0

    const/4 v9, 0x0

    aput-object v9, v7, v8

    const/4 v8, 0x1

    const-string v9, "GET_global"

    aput-object v9, v7, v8

    const/4 v8, 0x2

    const-string v9, "bluetooth_on"

    aput-object v9, v7, v8

    const/4 v8, 0x3

    const/4 v9, 0x0

    aput-object v9, v7, v8

    invoke-virtual {v6, v0, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Bundle;
    :try_end_66
    .catchall {:try_start_30 .. :try_end_66} :catchall_99

    .line 443
    if-nez v0, :cond_86

    move-object v0, v3

    .line 444
    :goto_69
    if-nez v0, :cond_8d

    const/4 v0, -0x1

    .line 446
    :goto_6c
    :try_start_6c
    const-string v1, "removeContentProviderExternal"

    const/4 v2, 0x2

    invoke-static {v5, v1, v2}, Lcom/gen5w/launcher/svc/KmFast;->find(Ljava/lang/Class;Ljava/lang/String;I)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-static {}, Lcom/gen5w/launcher/svc/KmFast;->am()Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    const-string v6, "settings"

    aput-object v6, v3, v5

    const/4 v5, 0x1

    aput-object v4, v3, v5

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_85
    .catch Ljava/lang/Throwable; {:try_start_6c .. :try_end_85} :catch_b4

    .line 450
    :goto_85
    return v0

    .line 443
    :cond_86
    :try_start_86
    const-string v3, "value"

    invoke-virtual {v0, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_69

    .line 444
    :cond_8d
    const-string v3, "0"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_92
    .catchall {:try_start_86 .. :try_end_92} :catchall_99

    move-result v0

    if-eqz v0, :cond_97

    move v0, v1

    goto :goto_6c

    :cond_97
    move v0, v2

    goto :goto_6c

    .line 446
    :catchall_99
    move-exception v0

    :try_start_9a
    const-string v1, "removeContentProviderExternal"

    const/4 v2, 0x2

    invoke-static {v5, v1, v2}, Lcom/gen5w/launcher/svc/KmFast;->find(Ljava/lang/Class;Ljava/lang/String;I)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-static {}, Lcom/gen5w/launcher/svc/KmFast;->am()Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    const-string v6, "settings"

    aput-object v6, v3, v5

    const/4 v5, 0x1

    aput-object v4, v3, v5

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 447
    throw v0
    :try_end_b4
    .catch Ljava/lang/Throwable; {:try_start_9a .. :try_end_b4} :catch_b4

    .line 448
    :catch_b4
    move-exception v0

    .line 449
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[bt] setting: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 450
    const/4 v0, -0x1

    goto :goto_85
.end method

.method static line(Ljava/io/File;)Ljava/lang/String;
    .registers 7

    .prologue
    .line 373
    const/4 v0, 0x0

    .line 375
    :try_start_1
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_6} :catch_3f
    .catchall {:try_start_1 .. :try_end_6} :catchall_34

    .line 376
    const/16 v0, 0x200

    :try_start_8
    new-array v2, v0, [B

    .line 377
    invoke-virtual {v1, v2}, Ljava/io/FileInputStream;->read([B)I

    move-result v3

    .line 378
    if-gtz v3, :cond_1e

    const-string v0, ""

    .line 379
    :goto_12
    const/16 v2, 0xa

    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(I)I
    :try_end_17
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_17} :catch_27
    .catchall {:try_start_8 .. :try_end_17} :catchall_3b

    move-result v2

    .line 380
    if-gez v2, :cond_2e

    .line 384
    :goto_1a
    invoke-static {v1}, Lcom/gen5w/launcher/svc/KmFast;->close(Ljava/io/FileInputStream;)V

    .line 382
    :goto_1d
    return-object v0

    .line 378
    :cond_1e
    :try_start_1e
    new-instance v0, Ljava/lang/String;

    const/4 v4, 0x0

    const-string v5, "US-ASCII"

    invoke-direct {v0, v2, v4, v3, v5}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V
    :try_end_26
    .catch Ljava/lang/Throwable; {:try_start_1e .. :try_end_26} :catch_27
    .catchall {:try_start_1e .. :try_end_26} :catchall_3b

    goto :goto_12

    .line 381
    :catch_27
    move-exception v0

    .line 382
    :goto_28
    :try_start_28
    const-string v0, ""
    :try_end_2a
    .catchall {:try_start_28 .. :try_end_2a} :catchall_3b

    .line 384
    invoke-static {v1}, Lcom/gen5w/launcher/svc/KmFast;->close(Ljava/io/FileInputStream;)V

    goto :goto_1d

    .line 380
    :cond_2e
    const/4 v3, 0x0

    :try_start_2f
    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    :try_end_32
    .catch Ljava/lang/Throwable; {:try_start_2f .. :try_end_32} :catch_27
    .catchall {:try_start_2f .. :try_end_32} :catchall_3b

    move-result-object v0

    goto :goto_1a

    .line 384
    :catchall_34
    move-exception v1

    move-object v2, v1

    move-object v3, v0

    :goto_37
    invoke-static {v3}, Lcom/gen5w/launcher/svc/KmFast;->close(Ljava/io/FileInputStream;)V

    .line 385
    throw v2

    .line 384
    :catchall_3b
    move-exception v0

    move-object v2, v0

    move-object v3, v1

    goto :goto_37

    .line 381
    :catch_3f
    move-exception v1

    move-object v1, v0

    goto :goto_28
.end method

.method private static manager()Ljava/lang/String;
    .registers 6

    .prologue
    .line 489
    new-instance v0, Ljava/io/File;

    const-string v1, "/storage/upgrade/update.cfg"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 490
    const-string v0, "no, an update is waiting"

    .line 496
    :goto_f
    return-object v0

    .line 493
    :cond_10
    :try_start_10
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "com.android.bluetooth"

    const-string v3, "com.broadcom.bt.service.btcmservice.HfDeviceBTCMService"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v0

    .line 494
    const-string v1, "android.app.IActivityManager"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "startService"

    const/4 v3, 0x4

    invoke-static {v1, v2, v3}, Lcom/gen5w/launcher/svc/KmFast;->find(Ljava/lang/Class;Ljava/lang/String;I)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-static {}, Lcom/gen5w/launcher/svc/KmFast;->am()Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x4

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    const/4 v5, 0x0

    aput-object v5, v3, v4

    const/4 v4, 0x1

    aput-object v0, v3, v4

    const/4 v0, 0x2

    const/4 v4, 0x0

    aput-object v4, v3, v0

    const/4 v0, 0x3

    const/4 v4, 0x0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v0

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    :try_end_50
    .catch Ljava/lang/Throwable; {:try_start_10 .. :try_end_50} :catch_52

    move-result-object v0

    goto :goto_f

    .line 495
    :catch_52
    move-exception v0

    .line 496
    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_f
.end method

.method static music()V
    .registers 4

    .prologue
    .line 267
    sget-boolean v0, Lcom/gen5w/launcher/svc/KmFast;->music:Z

    if-nez v0, :cond_17

    .line 268
    const/4 v0, 0x1

    sput-boolean v0, Lcom/gen5w/launcher/svc/KmFast;->music:Z

    .line 269
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const-wide/32 v2, 0x927c0

    cmp-long v0, v0, v2

    if-gez v0, :cond_17

    .line 270
    const-string v0, "CarPlay music"

    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmFast;->note(Ljava/lang/String;)V

    .line 273
    :cond_17
    return-void
.end method

.method private static note(Ljava/lang/String;)V
    .registers 9

    .prologue
    .line 338
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v2, "[bt] %.1f s up: %s"

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    long-to-float v5, v6

    const/high16 v6, 0x447a0000    # 1000.0f

    div-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    aput-object v5, v3, v4

    const/4 v4, 0x1

    aput-object p0, v3, v4

    invoke-static {v1, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 339
    return-void
.end method

.method static off()Z
    .registers 1

    .prologue
    .line 514
    sget-object v0, Lcom/gen5w/launcher/svc/KmFast;->OFF:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    return v0
.end method

.method static pid(Ljava/lang/String;)I
    .registers 2

    .prologue
    .line 352
    invoke-static {p0}, Lcom/gen5w/launcher/svc/KmProc;->of(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method private static prop(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 501
    const-string v0, "1"

    invoke-static {p0, v0}, Lcom/gen5w/launcher/svc/KmFast;->prop(Ljava/lang/String;Ljava/lang/String;)V

    .line 502
    return-void
.end method

.method static prop(Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .prologue
    .line 506
    :try_start_0
    const-string v0, "android.os.SystemProperties"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "set"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Class;

    const/4 v3, 0x0

    const-class v4, Ljava/lang/String;

    aput-object v4, v2, v3

    const/4 v3, 0x1

    const-class v4, Ljava/lang/String;

    aput-object v4, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    const/4 v3, 0x1

    aput-object p1, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_26
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_26} :catch_27

    .line 510
    :goto_26
    return-void

    .line 507
    :catch_27
    move-exception v0

    .line 508
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[bt] "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_26
.end method

.method static ready(JJ)Z
    .registers 6

    .prologue
    .line 456
    const-wide/16 v0, 0xfa0

    cmp-long v0, p2, v0

    if-gez v0, :cond_d

    const-wide/32 v0, 0xd6d8

    cmp-long v0, p0, v0

    if-ltz v0, :cond_f

    :cond_d
    const/4 v0, 0x1

    :goto_e
    return v0

    :cond_f
    const/4 v0, 0x0

    goto :goto_e
.end method

.method static session()V
    .registers 4

    .prologue
    .line 257
    sget-boolean v0, Lcom/gen5w/launcher/svc/KmFast;->session:Z

    if-nez v0, :cond_17

    .line 258
    const/4 v0, 0x1

    sput-boolean v0, Lcom/gen5w/launcher/svc/KmFast;->session:Z

    .line 259
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const-wide/32 v2, 0x493e0

    cmp-long v0, v0, v2

    if-gez v0, :cond_17

    .line 260
    const-string v0, "CarPlay session"

    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmFast;->note(Ljava/lang/String;)V

    .line 263
    :cond_17
    return-void
.end method

.method static stands()Z
    .registers 1

    .prologue
    .line 252
    sget-boolean v0, Lcom/gen5w/launcher/svc/KmFast;->session:Z

    return v0
.end method

.method static start()V
    .registers 4

    .prologue
    .line 47
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 48
    new-instance v2, Lcom/gen5w/launcher/svc/KmFast$1;

    const-string v3, "km-fast"

    invoke-direct {v2, v3, v0, v1}, Lcom/gen5w/launcher/svc/KmFast$1;-><init>(Ljava/lang/String;J)V

    .line 62
    const/4 v0, 0x1

    invoke-virtual {v2, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 63
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 64
    return-void
.end method

.method static started(Ljava/io/File;)J
    .registers 7

    .prologue
    .line 357
    const/4 v0, 0x0

    .line 359
    :try_start_1
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_6} :catch_37
    .catchall {:try_start_1 .. :try_end_6} :catchall_3f

    .line 360
    const/16 v0, 0x200

    :try_start_8
    new-array v0, v0, [B

    .line 361
    invoke-virtual {v2, v0}, Ljava/io/FileInputStream;->read([B)I

    move-result v1

    .line 362
    new-instance v3, Ljava/lang/String;

    const/4 v4, 0x0

    const-string v5, "US-ASCII"

    invoke-direct {v3, v0, v4, v1, v5}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    .line 363
    const/16 v0, 0x29

    invoke-virtual {v3, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x2

    invoke-virtual {v3, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x13

    aget-object v0, v0, v1

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    :try_end_2f
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_2f} :catch_48
    .catchall {:try_start_8 .. :try_end_2f} :catchall_45

    move-result-wide v0

    const-wide/16 v4, 0xa

    mul-long/2addr v0, v4

    .line 367
    invoke-static {v2}, Lcom/gen5w/launcher/svc/KmFast;->close(Ljava/io/FileInputStream;)V

    .line 365
    :goto_36
    return-wide v0

    .line 364
    :catch_37
    move-exception v1

    move-object v2, v0

    .line 365
    :goto_39
    const-wide/16 v0, 0x0

    .line 367
    invoke-static {v2}, Lcom/gen5w/launcher/svc/KmFast;->close(Ljava/io/FileInputStream;)V

    goto :goto_36

    :catchall_3f
    move-exception v1

    move-object v2, v0

    :goto_41
    invoke-static {v2}, Lcom/gen5w/launcher/svc/KmFast;->close(Ljava/io/FileInputStream;)V

    .line 368
    throw v1

    .line 367
    :catchall_45
    move-exception v0

    move-object v1, v0

    goto :goto_41

    .line 364
    :catch_48
    move-exception v0

    goto :goto_39
.end method

.method private static watch()V
    .registers 24

    .prologue
    .line 67
    sget-object v2, Lcom/gen5w/launcher/svc/KmFast;->OFF:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_1bd

    invoke-static {}, Lcom/gen5w/launcher/svc/KmFast;->failures()I

    move-result v2

    const/4 v3, 0x2

    if-ge v2, v3, :cond_1bd

    const/4 v2, 0x1

    move v8, v2

    .line 68
    :goto_11
    new-instance v2, Lcom/gen5w/launcher/svc/KmFast$Rule;

    invoke-direct {v2, v8}, Lcom/gen5w/launcher/svc/KmFast$Rule;-><init>(Z)V

    .line 69
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "watching, "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-eqz v8, :cond_1c1

    const-string v3, "helps"

    :goto_25
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/gen5w/launcher/svc/KmFast;->note(Ljava/lang/String;)V

    .line 70
    if-nez v8, :cond_3c

    .line 71
    const-string v3, "sys.km.bt_on"

    invoke-static {v3}, Lcom/gen5w/launcher/svc/KmFast;->prop(Ljava/lang/String;)V

    .line 72
    const-string v3, "sys.km.bt_phone"

    invoke-static {v3}, Lcom/gen5w/launcher/svc/KmFast;->prop(Ljava/lang/String;)V

    .line 74
    :cond_3c
    new-instance v20, Lcom/gen5w/launcher/svc/KmFast$Radio;

    invoke-direct/range {v20 .. v20}, Lcom/gen5w/launcher/svc/KmFast$Radio;-><init>()V

    .line 76
    const/16 v18, -0x2

    .line 77
    const/4 v7, 0x0

    .line 78
    const-wide/16 v16, 0x0

    .line 79
    const-wide/16 v14, 0x0

    .line 80
    const/4 v6, 0x0

    .line 81
    if-eqz v8, :cond_1d1

    sget-object v3, Lcom/gen5w/launcher/svc/KmFast;->FAILED2:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_63

    sget-object v3, Lcom/gen5w/launcher/svc/KmFast;->ON:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->lastModified()J

    move-result-wide v4

    sget-object v3, Lcom/gen5w/launcher/svc/KmFast;->FAILED2:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->lastModified()J

    move-result-wide v10

    cmp-long v3, v4, v10

    if-lez v3, :cond_1d1

    :cond_63
    const/4 v3, 0x1

    .line 82
    :goto_64
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    move-wide v10, v4

    move v9, v3

    move v12, v6

    move v13, v7

    move/from16 v19, v8

    .line 84
    :goto_6e
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    .line 85
    invoke-virtual/range {v20 .. v20}, Lcom/gen5w/launcher/svc/KmFast$Radio;->state()I

    move-result v5

    .line 86
    move/from16 v0, v18

    if-eq v5, v0, :cond_9a

    .line 87
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "state "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual/range {v20 .. v20}, Lcom/gen5w/launcher/svc/KmFast$Radio;->how()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/gen5w/launcher/svc/KmFast;->note(Ljava/lang/String;)V

    move/from16 v18, v5

    .line 90
    :cond_9a
    if-gez v5, :cond_1d4

    const-wide/16 v6, -0x1

    :goto_9e
    invoke-virtual/range {v2 .. v7}, Lcom/gen5w/launcher/svc/KmFast$Rule;->step(JIJ)I

    move-result v6

    .line 91
    const/4 v7, 0x1

    if-ne v6, v7, :cond_20c

    .line 92
    if-nez v13, :cond_d1

    .line 93
    invoke-static {}, Lcom/gen5w/launcher/svc/KmFast;->kept()I

    move-result v6

    .line 94
    if-gtz v6, :cond_b3

    if-gez v6, :cond_1ea

    iget-boolean v7, v2, Lcom/gen5w/launcher/svc/KmFast$Rule;->began:Z

    if-eqz v7, :cond_1ea

    :cond_b3
    const/4 v13, 0x1

    .line 95
    :goto_b4
    if-nez v13, :cond_d1

    .line 96
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v21, "not wanted by the car\'s settings: "

    move-object/from16 v0, v21

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/gen5w/launcher/svc/KmFast;->note(Ljava/lang/String;)V

    .line 97
    const/4 v6, 0x0

    iput-boolean v6, v2, Lcom/gen5w/launcher/svc/KmFast$Rule;->act:Z

    .line 100
    :cond_d1
    if-eqz v13, :cond_ed

    .line 102
    :try_start_d3
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "switch on again: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual/range {v20 .. v20}, Lcom/gen5w/launcher/svc/KmFast$Radio;->enable()Z

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/gen5w/launcher/svc/KmFast;->note(Ljava/lang/String;)V
    :try_end_ed
    .catch Ljava/lang/Throwable; {:try_start_d3 .. :try_end_ed} :catch_1ed

    .line 110
    :cond_ed
    :goto_ed
    if-ltz v5, :cond_22b

    move-wide v6, v3

    .line 119
    :goto_f0
    if-eqz v19, :cond_107

    iget-wide v10, v2, Lcom/gen5w/launcher/svc/KmFast$Rule;->onAt:J

    const-wide/16 v22, 0x0

    cmp-long v5, v10, v22

    if-gtz v5, :cond_100

    invoke-virtual {v2, v3, v4}, Lcom/gen5w/launcher/svc/KmFast$Rule;->over(J)Z

    move-result v5

    if-eqz v5, :cond_107

    .line 120
    :cond_100
    const/16 v19, 0x0

    .line 121
    const-string v5, "sys.km.bt_on"

    invoke-static {v5}, Lcom/gen5w/launcher/svc/KmFast;->prop(Ljava/lang/String;)V

    .line 123
    :cond_107
    iget-wide v10, v2, Lcom/gen5w/launcher/svc/KmFast$Rule;->onAt:J

    const-wide/16 v22, 0x0

    cmp-long v5, v10, v22

    if-lez v5, :cond_12a

    const-wide/16 v10, 0x0

    cmp-long v5, v16, v10

    if-nez v5, :cond_12a

    .line 124
    sget-boolean v5, Lcom/gen5w/launcher/svc/KmFast;->session:Z

    if-nez v5, :cond_11f

    invoke-virtual/range {v20 .. v20}, Lcom/gen5w/launcher/svc/KmFast$Radio;->phone()Z

    move-result v5

    if-eqz v5, :cond_24d

    .line 126
    :cond_11f
    sget-boolean v5, Lcom/gen5w/launcher/svc/KmFast;->session:Z

    if-eqz v5, :cond_249

    const-string v5, "phone: CarPlay"

    :goto_125
    invoke-static {v5}, Lcom/gen5w/launcher/svc/KmFast;->note(Ljava/lang/String;)V

    move-wide/from16 v16, v3

    .line 133
    :cond_12a
    :goto_12a
    if-nez v12, :cond_148

    const-wide/16 v10, 0x0

    cmp-long v5, v16, v10

    if-lez v5, :cond_148

    sget-boolean v5, Lcom/gen5w/launcher/svc/KmFast;->session:Z

    if-nez v5, :cond_142

    iget-boolean v5, v2, Lcom/gen5w/launcher/svc/KmFast$Rule;->nobody:Z

    if-nez v5, :cond_142

    sub-long v10, v3, v16

    const-wide/16 v22, 0x61a8

    cmp-long v5, v10, v22

    if-lez v5, :cond_148

    .line 134
    :cond_142
    const/4 v12, 0x1

    .line 135
    const-string v5, "sys.km.bt_phone"

    invoke-static {v5}, Lcom/gen5w/launcher/svc/KmFast;->prop(Ljava/lang/String;)V

    .line 137
    :cond_148
    if-eqz v8, :cond_16e

    iget-wide v10, v2, Lcom/gen5w/launcher/svc/KmFast$Rule;->onAt:J

    const-wide/16 v22, 0x0

    cmp-long v5, v10, v22

    if-lez v5, :cond_16e

    .line 138
    invoke-static {}, Lcom/gen5w/launcher/svc/KmWifi;->step()Ljava/lang/String;

    move-result-object v5

    .line 139
    if-eqz v5, :cond_16e

    .line 140
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "car\'s Wi-Fi: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/gen5w/launcher/svc/KmFast;->note(Ljava/lang/String;)V

    .line 143
    :cond_16e
    if-eqz v9, :cond_27e

    iget-wide v10, v2, Lcom/gen5w/launcher/svc/KmFast$Rule;->onAt:J

    const-wide/16 v22, 0x0

    cmp-long v5, v10, v22

    if-lez v5, :cond_27e

    sub-long v10, v3, v14

    const-wide/16 v22, 0x3e8

    cmp-long v5, v10, v22

    if-ltz v5, :cond_27e

    .line 145
    const-string v5, "com.android.vehiclesettings"

    invoke-static {v5, v3, v4}, Lcom/gen5w/launcher/svc/KmFast;->age(Ljava/lang/String;J)J

    move-result-wide v10

    invoke-static {v3, v4, v10, v11}, Lcom/gen5w/launcher/svc/KmFast;->ready(JJ)Z

    move-result v5

    if-eqz v5, :cond_27a

    .line 146
    const/4 v9, 0x0

    move v5, v9

    move-wide v14, v3

    .line 147
    invoke-static {}, Lcom/gen5w/launcher/svc/KmFast;->carplay()V

    .line 150
    :goto_192
    invoke-virtual {v2, v3, v4}, Lcom/gen5w/launcher/svc/KmFast$Rule;->over(J)Z

    move-result v3

    if-eqz v3, :cond_25e

    if-nez v12, :cond_1a2

    iget-wide v10, v2, Lcom/gen5w/launcher/svc/KmFast$Rule;->onAt:J

    const-wide/16 v22, 0x0

    cmp-long v3, v10, v22

    if-nez v3, :cond_25e

    :cond_1a2
    if-eqz v5, :cond_1ac

    iget-wide v10, v2, Lcom/gen5w/launcher/svc/KmFast$Rule;->onAt:J

    const-wide/16 v22, 0x0

    cmp-long v3, v10, v22

    if-gtz v3, :cond_25e

    .line 155
    :cond_1ac
    iget v3, v2, Lcom/gen5w/launcher/svc/KmFast$Rule;->asked:I

    if-lez v3, :cond_1bc

    .line 156
    iget-wide v2, v2, Lcom/gen5w/launcher/svc/KmFast$Rule;->onAt:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-lez v2, :cond_272

    const/4 v2, 0x0

    :goto_1b9
    invoke-static {v2}, Lcom/gen5w/launcher/svc/KmFast;->failed(I)V

    .line 158
    :cond_1bc
    return-void

    .line 67
    :cond_1bd
    const/4 v2, 0x0

    move v8, v2

    goto/16 :goto_11

    .line 69
    :cond_1c1
    sget-object v3, Lcom/gen5w/launcher/svc/KmFast;->OFF:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_1cd

    const-string v3, "switched off"

    goto/16 :goto_25

    :cond_1cd
    const-string v3, "rests after two failures"

    goto/16 :goto_25

    .line 81
    :cond_1d1
    const/4 v3, 0x0

    goto/16 :goto_64

    .line 90
    :cond_1d4
    const/16 v6, 0xa

    if-ne v5, v6, :cond_1e0

    iget-wide v6, v2, Lcom/gen5w/launcher/svc/KmFast$Rule;->onAt:J

    const-wide/16 v22, 0x0

    cmp-long v6, v6, v22

    if-lez v6, :cond_1e4

    :cond_1e0
    const-wide/16 v6, 0x0

    goto/16 :goto_9e

    :cond_1e4
    invoke-static {v3, v4}, Lcom/gen5w/launcher/svc/KmFast;->age(J)J

    move-result-wide v6

    goto/16 :goto_9e

    .line 94
    :cond_1ea
    const/4 v13, 0x0

    goto/16 :goto_b4

    .line 103
    :catch_1ed
    move-exception v6

    .line 104
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v21, "switch on: "

    move-object/from16 v0, v21

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-static {v6}, Lcom/gen5w/launcher/svc/KmFast;->why(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/gen5w/launcher/svc/KmFast;->note(Ljava/lang/String;)V

    goto/16 :goto_ed

    .line 107
    :cond_20c
    const/4 v7, 0x2

    if-ne v6, v7, :cond_ed

    .line 108
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "manager: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {}, Lcom/gen5w/launcher/svc/KmFast;->manager()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/gen5w/launcher/svc/KmFast;->note(Ljava/lang/String;)V

    goto/16 :goto_ed

    .line 112
    :cond_22b
    if-eqz v19, :cond_246

    sub-long v6, v3, v10

    const-wide/16 v22, 0x1f40

    cmp-long v5, v6, v22

    if-lez v5, :cond_246

    .line 114
    const-string v5, "nobody tells the state"

    invoke-static {v5}, Lcom/gen5w/launcher/svc/KmFast;->note(Ljava/lang/String;)V

    .line 115
    const/16 v19, 0x0

    .line 116
    const-string v5, "sys.km.bt_on"

    invoke-static {v5}, Lcom/gen5w/launcher/svc/KmFast;->prop(Ljava/lang/String;)V

    .line 117
    const-string v5, "sys.km.bt_phone"

    invoke-static {v5}, Lcom/gen5w/launcher/svc/KmFast;->prop(Ljava/lang/String;)V

    :cond_246
    move-wide v6, v10

    goto/16 :goto_f0

    .line 126
    :cond_249
    const-string v5, "phone connected"

    goto/16 :goto_125

    .line 127
    :cond_24d
    iget-wide v10, v2, Lcom/gen5w/launcher/svc/KmFast$Rule;->onAt:J

    sub-long v10, v3, v10

    const-wide/16 v22, 0x61a8

    cmp-long v5, v10, v22

    if-lez v5, :cond_12a

    .line 129
    const/4 v5, 0x1

    iput-boolean v5, v2, Lcom/gen5w/launcher/svc/KmFast$Rule;->nobody:Z

    move-wide/from16 v16, v3

    goto/16 :goto_12a

    .line 153
    :cond_25e
    iget-wide v10, v2, Lcom/gen5w/launcher/svc/KmFast$Rule;->onAt:J

    const-wide/16 v22, 0x0

    cmp-long v3, v10, v22

    if-lez v3, :cond_26f

    const-wide/16 v10, 0x1f4

    :goto_268
    invoke-static {v10, v11}, Landroid/os/SystemClock;->sleep(J)V

    move-wide v10, v6

    move v9, v5

    .line 154
    goto/16 :goto_6e

    .line 153
    :cond_26f
    const-wide/16 v10, 0xfa

    goto :goto_268

    .line 156
    :cond_272
    invoke-static {}, Lcom/gen5w/launcher/svc/KmFast;->failures()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_1b9

    :cond_27a
    move v5, v9

    move-wide v14, v3

    goto/16 :goto_192

    :cond_27e
    move v5, v9

    goto/16 :goto_192
.end method

.method static why(Ljava/lang/Throwable;)Ljava/lang/String;
    .registers 6

    .prologue
    const/4 v4, 0x1

    .line 244
    :goto_1
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_c

    .line 245
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    goto :goto_1

    .line 247
    :cond_c
    invoke-virtual {p0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v1

    .line 248
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    array-length v0, v1

    if-lez v0, :cond_57

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " at "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v3, 0x0

    aget-object v3, v1, v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_32
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    array-length v0, v1

    if-le v0, v4, :cond_5a

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " < "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget-object v1, v1, v4

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_4e
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_57
    const-string v0, ""

    goto :goto_32

    :cond_5a
    const-string v0, ""

    goto :goto_4e
.end method

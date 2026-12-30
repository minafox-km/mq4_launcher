.class public final Lcom/gen5w/launcher/ipc/BtAvrcp;
.super Ljava/lang/Object;
.source "BtAvrcp.java"


# static fields
.field private static final CLS:Ljava/lang/String; = "com.broadcom.bt.avrcp.BluetoothAvrcpController"

.field public static final CMD_PAUSE:I = 0x5

.field public static final CMD_PLAY:I = 0x4

.field private static final TAG:Ljava/lang/String; = "Gen5WMedia"

.field private static volatile controller:Ljava/lang/Object;

.field private static listener:Ljava/lang/Object;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$002(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 1

    .line 15
    sput-object p0, Lcom/gen5w/launcher/ipc/BtAvrcp;->controller:Ljava/lang/Object;

    return-object p0
.end method

.method public static declared-synchronized init(Landroid/content/Context;)V
    .registers 10

    const-class v0, Lcom/gen5w/launcher/ipc/BtAvrcp;

    monitor-enter v0

    .line 28
    :try_start_3
    sget-object v1, Lcom/gen5w/launcher/ipc/BtAvrcp;->controller:Ljava/lang/Object;

    if-nez v1, :cond_5a

    sget-object v1, Lcom/gen5w/launcher/ipc/BtAvrcp;->listener:Ljava/lang/Object;
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_5c

    if-nez v1, :cond_5a

    if-nez p0, :cond_e

    goto :goto_5a

    :cond_e
    const/4 v1, 0x0

    :try_start_f
    const-string v2, "com.broadcom.bt.avrcp.BluetoothAvrcpController"

    .line 32
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 33
    new-instance v3, Lcom/gen5w/launcher/ipc/BtAvrcp$1;

    invoke-direct {v3, v2}, Lcom/gen5w/launcher/ipc/BtAvrcp$1;-><init>(Ljava/lang/Class;)V

    sput-object v3, Lcom/gen5w/launcher/ipc/BtAvrcp;->listener:Ljava/lang/Object;

    const-string v3, "getProxy"

    const/4 v4, 0x2

    .line 47
    new-array v5, v4, [Ljava/lang/Class;

    const-class v6, Landroid/content/Context;

    const/4 v7, 0x0

    aput-object v6, v5, v7

    const-class v6, Landroid/bluetooth/BluetoothProfile$ServiceListener;

    const/4 v8, 0x1

    aput-object v6, v5, v8

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 48
    new-array v3, v4, [Ljava/lang/Object;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    aput-object p0, v3, v7

    sget-object p0, Lcom/gen5w/launcher/ipc/BtAvrcp;->listener:Ljava/lang/Object;

    aput-object p0, v3, v8

    invoke-virtual {v2, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3e
    .catch Ljava/lang/Throwable; {:try_start_f .. :try_end_3e} :catch_3f
    .catchall {:try_start_f .. :try_end_3e} :catchall_5c

    goto :goto_58

    :catch_3f
    move-exception p0

    .line 50
    :try_start_40
    sput-object v1, Lcom/gen5w/launcher/ipc/BtAvrcp;->listener:Ljava/lang/Object;

    const-string v1, "Gen5WMedia"

    .line 51
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "AVRCP controller unavailable: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_58
    .catchall {:try_start_40 .. :try_end_58} :catchall_5c

    .line 53
    :goto_58
    monitor-exit v0

    return-void

    .line 29
    :cond_5a
    :goto_5a
    monitor-exit v0

    return-void

    :catchall_5c
    move-exception p0

    .line 27
    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized release()V
    .registers 6

    const-class v0, Lcom/gen5w/launcher/ipc/BtAvrcp;

    monitor-enter v0

    .line 75
    :try_start_3
    sget-object v1, Lcom/gen5w/launcher/ipc/BtAvrcp;->controller:Ljava/lang/Object;

    const/4 v2, 0x0

    .line 76
    sput-object v2, Lcom/gen5w/launcher/ipc/BtAvrcp;->controller:Ljava/lang/Object;

    .line 77
    sput-object v2, Lcom/gen5w/launcher/ipc/BtAvrcp;->listener:Ljava/lang/Object;
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_20

    if-eqz v1, :cond_1e

    .line 80
    :try_start_c
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "closeProxy"

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v4, [Ljava/lang/Object;

    invoke-virtual {v2, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1e
    .catch Ljava/lang/Throwable; {:try_start_c .. :try_end_1e} :catch_1e
    .catchall {:try_start_c .. :try_end_1e} :catchall_20

    .line 84
    :catch_1e
    :cond_1e
    monitor-exit v0

    return-void

    :catchall_20
    move-exception v1

    .line 74
    monitor-exit v0

    throw v1
.end method

.method public static togglePlayPause(Z)Z
    .registers 9

    .line 57
    sget-object v0, Lcom/gen5w/launcher/ipc/BtAvrcp;->controller:Ljava/lang/Object;

    const/4 v1, 0x0

    if-nez v0, :cond_d

    const-string p0, "Gen5WMedia"

    const-string v0, "AVRCP controller not connected; falling back"

    .line 59
    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 63
    :cond_d
    :try_start_d
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "sendBTAudioCommand"

    const/4 v4, 0x2

    new-array v5, v4, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v1

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v7, 0x1

    aput-object v6, v5, v7

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    if-eqz p0, :cond_27

    const/4 p0, 0x5

    goto :goto_28

    :cond_27
    const/4 p0, 0x4

    .line 65
    :goto_28
    new-array v3, v4, [Ljava/lang/Object;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v7

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v2, "Gen5WMedia"

    .line 66
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "AVRCP sendBTAudioCommand("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ") -> "

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_58
    .catch Ljava/lang/Throwable; {:try_start_d .. :try_end_58} :catch_59

    return v7

    :catch_59
    move-exception p0

    const-string v0, "Gen5WMedia"

    .line 69
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "AVRCP send failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

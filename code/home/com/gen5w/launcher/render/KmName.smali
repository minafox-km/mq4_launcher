.class final Lcom/gen5w/launcher/render/KmName;
.super Ljava/lang/Object;
.source "KmName.java"


# static fields
.field private static final CALL:Ljava/lang/String; = "com.hkmc.carplay.call.widgetupdate"

.field private static final LIBRARY:Ljava/lang/String; = "/system/framework/com.tcc.iap2.jar"

.field private static final NEWS:Landroid/content/BroadcastReceiver;

.field private static final SERVER:Ljava/lang/String; = "com.remote.service.IAP2SERVICE"

.field private static asked:Z

.field static library:Ljava/lang/ClassLoader;

.field private static link:Landroid/content/ServiceConnection;

.field private static listening:Z

.field private static server:Ljava/lang/Object;

.field private static worker:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 26
    new-instance v0, Lcom/gen5w/launcher/render/KmName$1;

    invoke-direct {v0}, Lcom/gen5w/launcher/render/KmName$1;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/render/KmName;->NEWS:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    return-void
.end method

.method static synthetic access$000()Landroid/content/ServiceConnection;
    .registers 1

    .prologue
    .line 18
    sget-object v0, Lcom/gen5w/launcher/render/KmName;->link:Landroid/content/ServiceConnection;

    return-object v0
.end method

.method static synthetic access$100()Ljava/lang/Object;
    .registers 1

    .prologue
    .line 18
    sget-object v0, Lcom/gen5w/launcher/render/KmName;->server:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$102(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 1

    .prologue
    .line 18
    sput-object p0, Lcom/gen5w/launcher/render/KmName;->server:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$202(Z)Z
    .registers 1

    .prologue
    .line 18
    sput-boolean p0, Lcom/gen5w/launcher/render/KmName;->asked:Z

    return p0
.end method

.method static synthetic access$300(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 2

    .prologue
    .line 18
    invoke-static {p0, p1}, Lcom/gen5w/launcher/render/KmName;->call(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method static ask(Landroid/content/Context;)V
    .registers 5

    .prologue
    .line 71
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/KmName;->listen(Landroid/content/Context;Z)V

    .line 72
    sget-object v0, Lcom/gen5w/launcher/render/KmName;->link:Landroid/content/ServiceConnection;

    if-eqz v0, :cond_9

    .line 109
    :goto_8
    return-void

    .line 75
    :cond_9
    new-instance v0, Lcom/gen5w/launcher/render/KmName$2;

    invoke-direct {v0}, Lcom/gen5w/launcher/render/KmName$2;-><init>()V

    .line 100
    :try_start_e
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.remote.service.IAP2SERVICE"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v1

    if-eqz v1, :cond_39

    .line 101
    sput-object v0, Lcom/gen5w/launcher/render/KmName;->link:Landroid/content/ServiceConnection;
    :try_end_1e
    .catch Ljava/lang/Throwable; {:try_start_e .. :try_end_1e} :catch_1f

    goto :goto_8

    .line 106
    :catch_1f
    move-exception v0

    .line 107
    const-string v1, "KmName"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "bind: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_8

    .line 103
    :cond_39
    :try_start_39
    const-string v1, "KmName"

    const-string v2, "no server"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    invoke-virtual {p0, v0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_43
    .catch Ljava/lang/Throwable; {:try_start_39 .. :try_end_43} :catch_1f

    goto :goto_8
.end method

.method private static call(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 4

    .prologue
    .line 132
    sget-object v0, Lcom/gen5w/launcher/render/KmName;->worker:Landroid/os/Handler;

    if-nez v0, :cond_19

    .line 133
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "km-name"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 134
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 135
    new-instance v1, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v1, Lcom/gen5w/launcher/render/KmName;->worker:Landroid/os/Handler;

    .line 137
    :cond_19
    sget-object v0, Lcom/gen5w/launcher/render/KmName;->worker:Landroid/os/Handler;

    new-instance v1, Lcom/gen5w/launcher/render/KmName$3;

    invoke-direct {v1, p0, p1}, Lcom/gen5w/launcher/render/KmName$3;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 147
    return-void
.end method

.method private static listen(Landroid/content/Context;Z)V
    .registers 6

    .prologue
    .line 54
    sget-boolean v0, Lcom/gen5w/launcher/render/KmName;->listening:Z

    if-ne p1, v0, :cond_5

    .line 67
    :goto_4
    return-void

    .line 58
    :cond_5
    if-eqz p1, :cond_3a

    .line 59
    :try_start_7
    sget-object v0, Lcom/gen5w/launcher/render/KmName;->NEWS:Landroid/content/BroadcastReceiver;

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "com.hkmc.carplay.call.widgetupdate"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 63
    :goto_13
    sput-boolean p1, Lcom/gen5w/launcher/render/KmName;->listening:Z
    :try_end_15
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_15} :catch_16

    goto :goto_4

    .line 64
    :catch_16
    move-exception v0

    .line 65
    const-string v1, "KmName"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "listen "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4

    .line 61
    :cond_3a
    :try_start_3a
    sget-object v0, Lcom/gen5w/launcher/render/KmName;->NEWS:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_3f
    .catch Ljava/lang/Throwable; {:try_start_3a .. :try_end_3f} :catch_16

    goto :goto_13
.end method

.method static named(Landroid/content/Intent;)Ljava/lang/String;
    .registers 8

    .prologue
    const/4 v2, 0x0

    const/16 v6, 0x3c

    const/4 v5, 0x0

    .line 44
    invoke-virtual {p0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    if-nez v0, :cond_55

    move-object v1, v2

    .line 45
    :goto_b
    instance-of v0, v1, [Ljava/lang/String;

    if-eqz v0, :cond_91

    move-object v0, v1

    .line 46
    check-cast v0, [Ljava/lang/String;

    array-length v0, v0

    if-lez v0, :cond_19

    check-cast v1, [Ljava/lang/String;

    aget-object v2, v1, v5

    .line 48
    :cond_19
    :goto_19
    const-string v1, "KmName"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "car says: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-nez v2, :cond_60

    const-string v0, "no name"

    :goto_2a
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", state "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "phone_call_state"

    const/4 v4, -0x1

    invoke-virtual {p0, v3, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 49
    if-nez v2, :cond_80

    const-string v0, ""

    .line 50
    :goto_4a
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-le v1, v6, :cond_54

    invoke-virtual {v0, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :cond_54
    return-object v0

    .line 44
    :cond_55
    invoke-virtual {p0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "phone_call_name"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    goto :goto_b

    .line 48
    :cond_60
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " letters"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2a

    .line 49
    :cond_80
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "[\\p{Cntrl}\\p{Cf}]"

    const-string v2, " "

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_4a

    :cond_91
    move-object v2, v1

    goto :goto_19
.end method

.method static stop(Landroid/content/Context;)V
    .registers 6

    .prologue
    const/4 v4, 0x0

    const/4 v3, 0x0

    .line 112
    invoke-static {p0, v3}, Lcom/gen5w/launcher/render/KmName;->listen(Landroid/content/Context;Z)V

    .line 113
    sget-object v0, Lcom/gen5w/launcher/render/KmName;->link:Landroid/content/ServiceConnection;

    .line 114
    sput-object v4, Lcom/gen5w/launcher/render/KmName;->link:Landroid/content/ServiceConnection;

    .line 115
    if-nez v0, :cond_c

    .line 128
    :goto_b
    return-void

    .line 118
    :cond_c
    sget-boolean v1, Lcom/gen5w/launcher/render/KmName;->asked:Z

    if-eqz v1, :cond_1b

    sget-object v1, Lcom/gen5w/launcher/render/KmName;->server:Ljava/lang/Object;

    if-eqz v1, :cond_1b

    .line 119
    const-string v1, "Iap2SvcTelephonyStopCallState"

    sget-object v2, Lcom/gen5w/launcher/render/KmName;->server:Ljava/lang/Object;

    invoke-static {v1, v2}, Lcom/gen5w/launcher/render/KmName;->call(Ljava/lang/String;Ljava/lang/Object;)V

    .line 121
    :cond_1b
    sput-boolean v3, Lcom/gen5w/launcher/render/KmName;->asked:Z

    .line 122
    sput-object v4, Lcom/gen5w/launcher/render/KmName;->server:Ljava/lang/Object;

    .line 124
    :try_start_1f
    invoke-virtual {p0, v0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_22
    .catch Ljava/lang/Throwable; {:try_start_1f .. :try_end_22} :catch_23

    goto :goto_b

    .line 125
    :catch_23
    move-exception v0

    .line 126
    const-string v1, "KmName"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "unbind: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_b
.end method

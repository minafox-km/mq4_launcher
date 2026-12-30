.class public final Lcom/gen5w/launcher/ipc/SwitcherClient;
.super Ljava/lang/Object;
.source "SwitcherClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/ipc/SwitcherClient$DaemonThreadFactory;,
        Lcom/gen5w/launcher/ipc/SwitcherClient$RejectAwareTask;,
        Lcom/gen5w/launcher/ipc/SwitcherClient$SimpleCallback;,
        Lcom/gen5w/launcher/ipc/SwitcherClient$Callback;,
        Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;,
        Lcom/gen5w/launcher/ipc/SwitcherClient$VehicleReply;,
        Lcom/gen5w/launcher/ipc/SwitcherClient$Status;
    }
.end annotation


# static fields
.field private static final CMD_EXECUTOR:Ljava/util/concurrent/ExecutorService;

.field private static final CMD_TIMEOUT_MS:I = 0x898

.field private static final FAST_TIMEOUT_MS:I = 0x4b0

.field private static final MAIN:Landroid/os/Handler;

.field public static final SOCKET_NAME:Ljava/lang/String; = "gen5w_launcher_ctl"

.field private static final STATUS_EXECUTOR:Ljava/util/concurrent/ExecutorService;

.field private static final STATUS_IN_FLIGHT:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method static constructor <clinit>()V
    .registers 10

    .line 142
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/gen5w/launcher/ipc/SwitcherClient;->MAIN:Landroid/os/Handler;

    .line 143
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcom/gen5w/launcher/ipc/SwitcherClient;->STATUS_IN_FLIGHT:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 144
    new-instance v0, Lcom/gen5w/launcher/ipc/SwitcherClient$DaemonThreadFactory;

    const-string v1, "switcher-status-"

    invoke-direct {v0, v1}, Lcom/gen5w/launcher/ipc/SwitcherClient$DaemonThreadFactory;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/ipc/SwitcherClient;->STATUS_EXECUTOR:Ljava/util/concurrent/ExecutorService;

    .line 146
    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v7, Ljava/util/concurrent/LinkedBlockingQueue;

    const/16 v1, 0x30

    invoke-direct {v7, v1}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    new-instance v8, Lcom/gen5w/launcher/ipc/SwitcherClient$DaemonThreadFactory;

    const-string v1, "switcher-cmd-"

    invoke-direct {v8, v1}, Lcom/gen5w/launcher/ipc/SwitcherClient$DaemonThreadFactory;-><init>(Ljava/lang/String;)V

    new-instance v9, Lcom/gen5w/launcher/ipc/SwitcherClient$1;

    invoke-direct {v9}, Lcom/gen5w/launcher/ipc/SwitcherClient$1;-><init>()V

    const/4 v2, 0x1

    const/4 v3, 0x4

    const-wide/16 v4, 0x1e

    move-object v1, v0

    invoke-direct/range {v1 .. v9}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;Ljava/util/concurrent/RejectedExecutionHandler;)V

    sput-object v0, Lcom/gen5w/launcher/ipc/SwitcherClient;->CMD_EXECUTOR:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Landroid/os/Handler;
    .registers 1

    .line 37
    sget-object v0, Lcom/gen5w/launcher/ipc/SwitcherClient;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$100()Ljava/util/concurrent/atomic/AtomicBoolean;
    .registers 1

    .line 37
    sget-object v0, Lcom/gen5w/launcher/ipc/SwitcherClient;->STATUS_IN_FLIGHT:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object v0
.end method

.method static synthetic access$200(Ljava/lang/String;I)Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 37
    invoke-static {p0, p1}, Lcom/gen5w/launcher/ipc/SwitcherClient;->sendRawCommandBlocking(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Ljava/lang/String;)Z
    .registers 1

    .line 37
    invoke-static {p0}, Lcom/gen5w/launcher/ipc/SwitcherClient;->setVehicleKeysWireBlocking(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static buildSetKeysWire(Ljava/util/Collection;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 305
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SET_KEYS|"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p0, :cond_34

    const/4 v1, 0x1

    .line 308
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_e
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_34

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-nez v2, :cond_1d

    goto :goto_e

    .line 310
    :cond_1d
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 311
    invoke-static {v2}, Lcom/gen5w/launcher/ipc/VehicleQueryClient;->isValidKey(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_28

    goto :goto_e

    :cond_28
    if-nez v1, :cond_2f

    const/16 v1, 0x2c

    .line 312
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 313
    :cond_2f
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    goto :goto_e

    .line 317
    :cond_34
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static closeQuietly(Ljava/io/Closeable;)V
    .registers 1

    if-eqz p0, :cond_5

    .line 420
    :try_start_2
    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_5} :catch_5

    :catch_5
    :cond_5
    return-void
.end method

.method public static fetchHmgApiLauncherEntriesBlocking()Ljava/util/List;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;",
            ">;"
        }
    .end annotation

    .line 93
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :try_start_5
    const-string v1, "HMGAPI_MODS"

    .line 95
    invoke-static {v1}, Lcom/gen5w/launcher/ipc/SwitcherClient;->sendRawCommandBlocking(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 96
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v1, "entries"

    .line 97
    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-nez v1, :cond_19

    return-object v0

    :cond_19
    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 101
    :goto_1b
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_7f

    .line 102
    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-nez v4, :cond_28

    goto :goto_7c

    :cond_28
    const-string v5, "package"

    const-string v6, ""

    .line 104
    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    const-string v5, "class"

    const-string v6, ""

    .line 105
    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    .line 106
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_7c

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_4d

    goto :goto_7c

    :cond_4d
    const-string v5, "iconBase64"

    const-string v6, ""

    .line 107
    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    .line 109
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v7
    :try_end_5a
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_5a} :catch_7f

    if-nez v7, :cond_62

    .line 111
    :try_start_5c
    invoke-static {v5, v2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v5
    :try_end_60
    .catch Ljava/lang/Throwable; {:try_start_5c .. :try_end_60} :catch_62

    move-object v11, v5

    goto :goto_63

    :catch_62
    :cond_62
    move-object v11, v6

    .line 115
    :goto_63
    :try_start_63
    new-instance v5, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;

    const-string v6, "mod"

    const-string v7, ""

    .line 116
    invoke-virtual {v4, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v6, "title"

    const-string v10, ""

    .line 119
    invoke-virtual {v4, v6, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    move-object v6, v5

    invoke-direct/range {v6 .. v11}, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[B)V

    .line 115
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_7c
    .catch Ljava/lang/Throwable; {:try_start_63 .. :try_end_7c} :catch_7f

    :cond_7c
    :goto_7c
    add-int/lit8 v3, v3, 0x1

    goto :goto_1b

    :catch_7f
    :cond_7f
    return-object v0
.end method

.method public static fetchVehicleBlocking()Lcom/gen5w/launcher/ipc/SwitcherClient$VehicleReply;
    .registers 10

    .line 330
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    const/4 v1, -0x1

    const/4 v2, 0x0

    :try_start_7
    const-string v3, "VEHICLE"

    .line 332
    invoke-static {v3}, Lcom/gen5w/launcher/ipc/SwitcherClient;->sendRawCommandBlocking(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 333
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v3, "ok"

    .line 334
    invoke-virtual {v4, v3, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    const-string v5, "code"

    .line 335
    invoke-virtual {v4, v5, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    const-string v6, "error"

    const-string v7, ""

    .line 336
    invoke-virtual {v4, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "values"

    .line 337
    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_48

    .line 339
    invoke-virtual {v4}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v7

    .line 340
    :goto_32
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_48

    .line 341
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    const-string v9, "-"

    .line 342
    invoke-virtual {v4, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v0, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_32

    .line 345
    :cond_48
    new-instance v4, Lcom/gen5w/launcher/ipc/SwitcherClient$VehicleReply;

    if-eqz v3, :cond_54

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_54

    const/4 v3, 0x1

    goto :goto_55

    :cond_54
    const/4 v3, 0x0

    :goto_55
    invoke-direct {v4, v3, v5, v6, v0}, Lcom/gen5w/launcher/ipc/SwitcherClient$VehicleReply;-><init>(ZILjava/lang/String;Ljava/util/Map;)V
    :try_end_58
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_58} :catch_59

    return-object v4

    :catch_59
    move-exception v3

    .line 347
    new-instance v4, Lcom/gen5w/launcher/ipc/SwitcherClient$VehicleReply;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "svc: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v4, v2, v1, v3, v0}, Lcom/gen5w/launcher/ipc/SwitcherClient$VehicleReply;-><init>(ZILjava/lang/String;Ljava/util/Map;)V

    return-object v4
.end method

.method public static runRootAmAsync(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/SwitcherClient$SimpleCallback;)V
    .registers 10

    .line 230
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ROOT_AM|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lcom/gen5w/launcher/ipc/SwitcherClient;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "|"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/gen5w/launcher/ipc/SwitcherClient;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "|"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/gen5w/launcher/ipc/SwitcherClient;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "|"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 231
    invoke-static {p3}, Lcom/gen5w/launcher/ipc/SwitcherClient;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "|"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p4}, Lcom/gen5w/launcher/ipc/SwitcherClient;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "|"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p5}, Lcom/gen5w/launcher/ipc/SwitcherClient;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "|"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p6}, Lcom/gen5w/launcher/ipc/SwitcherClient;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/16 p1, 0x898

    .line 232
    invoke-static {p0, p1, p7}, Lcom/gen5w/launcher/ipc/SwitcherClient;->sendSimpleWireAsync(Ljava/lang/String;ILcom/gen5w/launcher/ipc/SwitcherClient$SimpleCallback;)V

    return-void
.end method

.method private static safe(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    if-nez p0, :cond_5

    const-string p0, ""

    goto :goto_19

    :cond_5
    const/16 v0, 0x7c

    const/16 v1, 0x5f

    .line 287
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0xa

    const/16 v1, 0x20

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    :goto_19
    return-object p0
.end method

.method public static sendAsync(Ljava/lang/String;Lcom/gen5w/launcher/ipc/SwitcherClient$Callback;)V
    .registers 6

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p0, :cond_f

    const-string v2, "STATUS"

    .line 176
    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d

    goto :goto_f

    :cond_d
    const/4 v2, 0x0

    goto :goto_10

    :cond_f
    :goto_f
    const/4 v2, 0x1

    :goto_10
    if-eqz v2, :cond_1b

    .line 177
    sget-object v3, Lcom/gen5w/launcher/ipc/SwitcherClient;->STATUS_IN_FLIGHT:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3, v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_1b

    return-void

    :cond_1b
    if-eqz v2, :cond_20

    .line 180
    sget-object v0, Lcom/gen5w/launcher/ipc/SwitcherClient;->STATUS_EXECUTOR:Ljava/util/concurrent/ExecutorService;

    goto :goto_22

    :cond_20
    sget-object v0, Lcom/gen5w/launcher/ipc/SwitcherClient;->CMD_EXECUTOR:Ljava/util/concurrent/ExecutorService;

    .line 181
    :goto_22
    new-instance v1, Lcom/gen5w/launcher/ipc/SwitcherClient$2;

    invoke-direct {v1, p0, p1, v2}, Lcom/gen5w/launcher/ipc/SwitcherClient$2;-><init>(Ljava/lang/String;Lcom/gen5w/launcher/ipc/SwitcherClient$Callback;Z)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static sendBlocking(Ljava/lang/String;)Lcom/gen5w/launcher/ipc/SwitcherClient$Status;
    .registers 8

    .line 352
    new-instance v0, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;

    invoke-direct {v0}, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;-><init>()V

    const/4 v1, 0x0

    if-nez p0, :cond_e

    :try_start_8
    const-string p0, "STATUS"

    goto :goto_e

    :catch_b
    move-exception p0

    goto/16 :goto_b6

    .line 354
    :cond_e
    :goto_e
    invoke-static {p0}, Lcom/gen5w/launcher/ipc/SwitcherClient;->sendRawCommandBlocking(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 355
    iput-object p0, v0, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->rawJson:Ljava/lang/String;

    .line 356
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const/4 p0, 0x1

    .line 357
    iput-boolean p0, v0, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->serviceReachable:Z

    const-string p0, "ok"

    .line 358
    invoke-virtual {v2, p0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    iput-boolean p0, v0, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->ok:Z

    const-string p0, "message"

    const-string v3, ""

    .line 359
    invoke-virtual {v2, p0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->message:Ljava/lang/String;

    const-string p0, "activeHome"

    const-string v3, "unknown"

    .line 360
    invoke-virtual {v2, p0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->activeHome:Ljava/lang/String;

    const-string p0, "isCustomHome"

    .line 361
    invoke-virtual {v2, p0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    iput-boolean p0, v0, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->isCustomHome:Z

    const-string p0, "homeEnabled"

    .line 362
    invoke-virtual {v2, p0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    iput-boolean p0, v0, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->homeEnabled:Z

    const-string p0, "strikes"

    .line 363
    invoke-virtual {v2, p0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    iput p0, v0, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->strikes:I

    const-string p0, "trippedReason"

    const-string v3, ""

    .line 364
    invoke-virtual {v2, p0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->trippedReason:Ljava/lang/String;

    const-string p0, "lastEvent"

    const-string v3, ""

    .line 365
    invoke-virtual {v2, p0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->lastEvent:Ljava/lang/String;

    const-string p0, "lastError"

    const-string v3, ""

    .line 366
    invoke-virtual {v2, p0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->lastError:Ljava/lang/String;

    const-string p0, "usbSignal"

    const-string v3, "NONE"

    .line 367
    invoke-virtual {v2, p0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->usbSignal:Ljava/lang/String;

    const-string p0, "graceRemainingSec"

    const-wide/16 v3, 0x0

    .line 368
    invoke-virtual {v2, p0, v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    iput-wide v5, v0, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->graceRemainingSec:J

    const-string p0, "deadmanRemainingSec"

    .line 369
    invoke-virtual {v2, p0, v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    iput-wide v5, v0, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->deadmanRemainingSec:J

    const-string p0, "healthConfirmRemainingSec"

    .line 370
    invoke-virtual {v2, p0, v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v3

    iput-wide v3, v0, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->healthConfirmRemainingSec:J

    const-string p0, "appPid"

    const/4 v3, -0x1

    .line 371
    invoke-virtual {v2, p0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    iput p0, v0, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->appPid:I

    const-string p0, "crashesIn60s"

    .line 372
    invoke-virtual {v2, p0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    iput p0, v0, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->crashesIn60s:I

    const-string p0, "appVersionCode"

    .line 373
    invoke-virtual {v2, p0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    iput p0, v0, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->appVersionCode:I

    const-string p0, "appVersionName"

    const-string v3, ""

    .line 374
    invoke-virtual {v2, p0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->appVersionName:Ljava/lang/String;
    :try_end_b5
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_b5} :catch_b

    return-object v0

    .line 377
    :goto_b6
    iput-boolean v1, v0, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->serviceReachable:Z

    .line 378
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "home-switcher offline ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->message:Ljava/lang/String;

    return-object v0
.end method

.method public static sendCarCommandAsync(Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/SwitcherClient$SimpleCallback;)V
    .registers 5

    .line 239
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CAR_CMD|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lcom/gen5w/launcher/ipc/SwitcherClient;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "|"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/gen5w/launcher/ipc/SwitcherClient;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/16 p1, 0x898

    .line 240
    invoke-static {p0, p1, p2}, Lcom/gen5w/launcher/ipc/SwitcherClient;->sendSimpleWireAsync(Ljava/lang/String;ILcom/gen5w/launcher/ipc/SwitcherClient$SimpleCallback;)V

    return-void
.end method

.method private static sendRawCommandBlocking(Ljava/lang/String;)Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x4b0

    .line 384
    invoke-static {p0, v0}, Lcom/gen5w/launcher/ipc/SwitcherClient;->sendRawCommandBlocking(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static sendRawCommandBlocking(Ljava/lang/String;I)Ljava/lang/String;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 388
    new-instance v0, Landroid/net/LocalSocket;

    invoke-direct {v0}, Landroid/net/LocalSocket;-><init>()V

    const/4 v1, 0x0

    .line 393
    :try_start_6
    new-instance v2, Landroid/net/LocalSocketAddress;

    const-string v3, "gen5w_launcher_ctl"

    sget-object v4, Landroid/net/LocalSocketAddress$Namespace;->ABSTRACT:Landroid/net/LocalSocketAddress$Namespace;

    invoke-direct {v2, v3, v4}, Landroid/net/LocalSocketAddress;-><init>(Ljava/lang/String;Landroid/net/LocalSocketAddress$Namespace;)V

    invoke-virtual {v0, v2}, Landroid/net/LocalSocket;->connect(Landroid/net/LocalSocketAddress;)V

    const/16 v2, 0x1f4

    .line 394
    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/net/LocalSocket;->setSoTimeout(I)V

    .line 395
    invoke-virtual {v0}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p1
    :try_end_1f
    .catchall {:try_start_6 .. :try_end_1f} :catchall_80

    .line 396
    :try_start_1f
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\n"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v2, "UTF-8"

    invoke-virtual {p0, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/OutputStream;->write([B)V

    .line 397
    invoke-virtual {p1}, Ljava/io/OutputStream;->flush()V

    .line 399
    invoke-virtual {v0}, Landroid/net/LocalSocket;->getInputStream()Ljava/io/InputStream;

    move-result-object p0
    :try_end_40
    .catchall {:try_start_1f .. :try_end_40} :catchall_7d

    .line 400
    :try_start_40
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    const-string v4, "UTF-8"

    invoke-direct {v3, p0, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_4c
    .catchall {:try_start_40 .. :try_end_4c} :catchall_78

    .line 401
    :try_start_4c
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_6a

    .line 402
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3
    :try_end_5a
    .catchall {:try_start_4c .. :try_end_5a} :catchall_72

    if-eqz v3, :cond_5d

    goto :goto_6a

    .line 407
    :cond_5d
    invoke-static {p1}, Lcom/gen5w/launcher/ipc/SwitcherClient;->closeQuietly(Ljava/io/Closeable;)V

    .line 408
    invoke-static {v2}, Lcom/gen5w/launcher/ipc/SwitcherClient;->closeQuietly(Ljava/io/Closeable;)V

    .line 409
    invoke-static {p0}, Lcom/gen5w/launcher/ipc/SwitcherClient;->closeQuietly(Ljava/io/Closeable;)V

    .line 411
    :try_start_66
    invoke-virtual {v0}, Landroid/net/LocalSocket;->close()V
    :try_end_69
    .catch Ljava/lang/Throwable; {:try_start_66 .. :try_end_69} :catch_69

    :catch_69
    return-object v1

    .line 403
    :cond_6a
    :goto_6a
    :try_start_6a
    new-instance v1, Ljava/io/IOException;

    const-string v3, "Empty reply from home-switcher"

    invoke-direct {v1, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_72
    .catchall {:try_start_6a .. :try_end_72} :catchall_72

    :catchall_72
    move-exception v1

    move-object v5, v2

    move-object v2, p0

    move-object p0, v1

    move-object v1, v5

    goto :goto_83

    :catchall_78
    move-exception v2

    move-object v5, v2

    move-object v2, p0

    move-object p0, v5

    goto :goto_83

    :catchall_7d
    move-exception p0

    move-object v2, v1

    goto :goto_83

    :catchall_80
    move-exception p0

    move-object p1, v1

    move-object v2, p1

    .line 407
    :goto_83
    invoke-static {p1}, Lcom/gen5w/launcher/ipc/SwitcherClient;->closeQuietly(Ljava/io/Closeable;)V

    .line 408
    invoke-static {v1}, Lcom/gen5w/launcher/ipc/SwitcherClient;->closeQuietly(Ljava/io/Closeable;)V

    .line 409
    invoke-static {v2}, Lcom/gen5w/launcher/ipc/SwitcherClient;->closeQuietly(Ljava/io/Closeable;)V

    .line 411
    :try_start_8c
    invoke-virtual {v0}, Landroid/net/LocalSocket;->close()V
    :try_end_8f
    .catch Ljava/lang/Throwable; {:try_start_8c .. :try_end_8f} :catch_8f

    .line 414
    :catch_8f
    throw p0
.end method

.method private static sendSimpleWireAsync(Ljava/lang/String;ILcom/gen5w/launcher/ipc/SwitcherClient$SimpleCallback;)V
    .registers 5

    .line 247
    sget-object v0, Lcom/gen5w/launcher/ipc/SwitcherClient;->CMD_EXECUTOR:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/gen5w/launcher/ipc/SwitcherClient$3;

    invoke-direct {v1, p0, p1, p2}, Lcom/gen5w/launcher/ipc/SwitcherClient$3;-><init>(Ljava/lang/String;ILcom/gen5w/launcher/ipc/SwitcherClient$SimpleCallback;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static setVehicleKeysAsync(Ljava/util/Collection;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 291
    invoke-static {p0}, Lcom/gen5w/launcher/ipc/SwitcherClient;->buildSetKeysWire(Ljava/util/Collection;)Ljava/lang/String;

    move-result-object p0

    .line 292
    sget-object v0, Lcom/gen5w/launcher/ipc/SwitcherClient;->CMD_EXECUTOR:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/gen5w/launcher/ipc/SwitcherClient$4;

    invoke-direct {v1, p0}, Lcom/gen5w/launcher/ipc/SwitcherClient$4;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static setVehicleKeysBlocking(Ljava/util/Collection;)Z
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 301
    invoke-static {p0}, Lcom/gen5w/launcher/ipc/SwitcherClient;->buildSetKeysWire(Ljava/util/Collection;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gen5w/launcher/ipc/SwitcherClient;->setVehicleKeysWireBlocking(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static setVehicleKeysWireBlocking(Ljava/lang/String;)Z
    .registers 3

    const/4 v0, 0x0

    .line 322
    :try_start_1
    invoke-static {p0}, Lcom/gen5w/launcher/ipc/SwitcherClient;->sendRawCommandBlocking(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 323
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "ok"

    invoke-virtual {v1, p0, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0
    :try_end_10
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_10} :catch_11

    return p0

    :catch_11
    return v0
.end method

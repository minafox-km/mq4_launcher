.class Lcom/gen5w/launcher/svc/MediaLogTail$1;
.super Ljava/lang/Object;
.source "MediaLogTail.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/svc/MediaLogTail;->ensureStarted()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .prologue
    .line 54
    :goto_0
    const/4 v0, 0x0

    .line 56
    :try_start_1
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v1

    const/16 v2, 0xe

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "logcat"

    aput-object v4, v2, v3

    const/4 v3, 0x1

    const-string v4, "-v"

    aput-object v4, v2, v3

    const/4 v3, 0x2

    const-string v4, "brief"

    aput-object v4, v2, v3

    const/4 v3, 0x3

    const-string v4, "-s"

    aput-object v4, v2, v3

    const/4 v3, 0x4

    const-string v4, "BluetoothAvrcpCT:D"

    aput-object v4, v2, v3

    const/4 v3, 0x5

    const-string v4, "BTA_BT_PLAYER_MANAGER:D"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "SplitScreenViewBTAudio:D"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "SplitScreen:D"

    aput-object v4, v2, v3

    const/16 v3, 0x8

    const-string v4, "AAProjection:I"

    aput-object v4, v2, v3

    const/16 v3, 0x9

    const-string v4, "HKMC_RadioGE_v250916:D"

    aput-object v4, v2, v3

    const/16 v3, 0xa

    const-string v4, "CarPlay_:I"

    aput-object v4, v2, v3

    const/16 v3, 0xb

    const-string v4, "InCall:D"

    aput-object v4, v2, v3

    const/16 v3, 0xc

    const-string v4, "ExFW:I"

    aput-object v4, v2, v3

    const/16 v3, 0xd

    # KM: the car on or on its way to off (KmPhone.sound)
    const-string v4, "BluelightService:D"

    aput-object v4, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v0

    .line 59
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    const-string v4, "UTF-8"

    invoke-direct {v2, v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 61
    :goto_51
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_69

    .line 62
    invoke-static {v2}, Lcom/gen5w/launcher/svc/MediaLogTail;->handle(Ljava/lang/String;)V
    :try_end_5a
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_5a} :catch_5b
    .catchall {:try_start_1 .. :try_end_5a} :catchall_6f

    goto :goto_51

    .line 64
    :catch_5b
    move-exception v1

    .line 66
    if-eqz v0, :cond_61

    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V

    .line 69
    :cond_61
    :goto_61
    const-wide/16 v0, 0x1388

    :try_start_63
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_66
    .catch Ljava/lang/InterruptedException; {:try_start_63 .. :try_end_66} :catch_67

    goto :goto_0

    .line 70
    :catch_67
    move-exception v0

    .line 71
    return-void

    .line 66
    :cond_69
    if-eqz v0, :cond_61

    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V

    goto :goto_61

    :catchall_6f
    move-exception v1

    if-eqz v0, :cond_75

    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V

    .line 67
    :cond_75
    throw v1
.end method

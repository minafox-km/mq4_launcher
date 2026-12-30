.class public final Lcom/gen5w/launcher/ipc/CarPlayFix;
.super Ljava/lang/Object;
.source "CarPlayFix.java"


# static fields
.field static final BANDS:I = 0x1e

.field static final CMD_PLAY_PAUSE:I = 0x3

.field private static final CONN:Landroid/content/ServiceConnection;

.field static final CPL_MAGIC:I = 0x314c5043

.field static final DIPO:Ljava/lang/String; = "com.hkmc.dipoaudio.widgetupdate"

.field static final DIPO_PKG:Ljava/lang/String; = "com.daudio.app.dipo"

.field static final DIR:Ljava/io/File;

.field static final LIVE:Ljava/lang/String; = "/data/eqengine/cpw/live.bin"

.field static final NSPEC:I = 0x30

.field private static final OUT:[F

.field static final REMOTE_ACTION:Ljava/lang/String; = "android.intent.action.REMOTE_CARPLAY_SERVICE"

.field private static final SHAPE:[F

.field private static final SPEC:[F

.field static final USB:Ljava/lang/String; = "com.hkmc.audio.usb.widgetupdate"

.field static final WANT:Ljava/io/File;

.field private static volatile binding:Z

.field public static volatile btArt:Ljava/lang/String;

.field static volatile carplayArt:Ljava/lang/String;

.field static volatile carplayPlaying:Z

.field private static volatile feed:Ljava/lang/Thread;

.field private static volatile freshAt:J

.field private static volatile pendingAt:J

.field private static volatile pendingToggle:Z

.field private static volatile remote:Ljava/lang/Object;

.field private static seq:I

.field static volatile usbArt:Ljava/lang/String;

.field private static wantWritten:J


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .prologue
    const/16 v2, 0x1e

    .line 27
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/data/com.gen5w.launcher/cache"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->DIR:Ljava/io/File;

    .line 30
    const-string v0, ""

    sput-object v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->carplayArt:Ljava/lang/String;

    .line 31
    const-string v0, ""

    sput-object v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->usbArt:Ljava/lang/String;

    .line 33
    const-string v0, ""

    sput-object v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->btArt:Ljava/lang/String;

    .line 53
    new-instance v0, Lcom/gen5w/launcher/ipc/CarPlayFix$1;

    invoke-direct {v0}, Lcom/gen5w/launcher/ipc/CarPlayFix$1;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->CONN:Landroid/content/ServiceConnection;

    .line 191
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/data/com.gen5w.launcher/files/eqlive.want"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->WANT:Ljava/io/File;

    .line 195
    new-array v0, v2, [F

    sput-object v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->OUT:[F

    .line 196
    new-array v0, v2, [F

    sput-object v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->SHAPE:[F

    .line 197
    const/16 v0, 0x30

    new-array v0, v0, [F

    sput-object v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->SPEC:[F

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$002(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 1

    .prologue
    .line 24
    sput-object p0, Lcom/gen5w/launcher/ipc/CarPlayFix;->remote:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$1000()V
    .registers 0

    .prologue
    .line 24
    invoke-static {}, Lcom/gen5w/launcher/ipc/CarPlayFix;->dispatch()V

    return-void
.end method

.method static synthetic access$102(Z)Z
    .registers 1

    .prologue
    .line 24
    sput-boolean p0, Lcom/gen5w/launcher/ipc/CarPlayFix;->binding:Z

    return p0
.end method

.method static synthetic access$200()Z
    .registers 1

    .prologue
    .line 24
    sget-boolean v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->pendingToggle:Z

    return v0
.end method

.method static synthetic access$202(Z)Z
    .registers 1

    .prologue
    .line 24
    sput-boolean p0, Lcom/gen5w/launcher/ipc/CarPlayFix;->pendingToggle:Z

    return p0
.end method

.method static synthetic access$300()V
    .registers 0

    .prologue
    .line 24
    invoke-static {}, Lcom/gen5w/launcher/ipc/CarPlayFix;->sendToggle()V

    return-void
.end method

.method static synthetic access$400()J
    .registers 2

    .prologue
    .line 24
    sget-wide v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->wantWritten:J

    return-wide v0
.end method

.method static synthetic access$402(J)J
    .registers 2

    .prologue
    .line 24
    sput-wide p0, Lcom/gen5w/launcher/ipc/CarPlayFix;->wantWritten:J

    return-wide p0
.end method

.method static synthetic access$500(J)V
    .registers 2

    .prologue
    .line 24
    invoke-static {p0, p1}, Lcom/gen5w/launcher/ipc/CarPlayFix;->writeWant(J)V

    return-void
.end method

.method static synthetic access$600()Ljava/nio/MappedByteBuffer;
    .registers 1

    .prologue
    .line 24
    invoke-static {}, Lcom/gen5w/launcher/ipc/CarPlayFix;->map()Ljava/nio/MappedByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$700()[F
    .registers 1

    .prologue
    .line 24
    sget-object v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->SPEC:[F

    return-object v0
.end method

.method static synthetic access$800()J
    .registers 2

    .prologue
    .line 24
    sget-wide v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->freshAt:J

    return-wide v0
.end method

.method static synthetic access$802(J)J
    .registers 2

    .prologue
    .line 24
    sput-wide p0, Lcom/gen5w/launcher/ipc/CarPlayFix;->freshAt:J

    return-wide p0
.end method

.method static synthetic access$900(IF)V
    .registers 2

    .prologue
    .line 24
    invoke-static {p0, p1}, Lcom/gen5w/launcher/ipc/CarPlayFix;->put(IF)V

    return-void
.end method

.method private static app()Landroid/content/Context;
    .registers 4

    .prologue
    const/4 v1, 0x0

    .line 76
    :try_start_1
    const-string v0, "android.app.ActivityThread"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v2, "currentApplication"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;
    :try_end_1a
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1a} :catch_1b

    .line 78
    :goto_1a
    return-object v0

    .line 77
    :catch_1b
    move-exception v0

    move-object v0, v1

    .line 78
    goto :goto_1a
.end method

.method public static art(Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .prologue
    const/4 v1, 0x0

    .line 331
    const-string v0, "bt.art"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    if-eqz p2, :cond_21

    const-string v0, "/"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_21

    move-object v0, p2

    :goto_14
    sput-object v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->btArt:Ljava/lang/String;

    .line 332
    :cond_16
    if-eqz p1, :cond_20

    const-string v0, "bt."

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_24

    .line 336
    :cond_20
    :goto_20
    return-object p2

    .line 331
    :cond_21
    const-string v0, ""

    goto :goto_14

    .line 333
    :cond_24
    const-string v0, "media.source"

    invoke-virtual {p0, v0}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 334
    const-string v2, "carplay"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_40

    sget-object v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->carplayArt:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_3e

    sget-object v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->carplayArt:Ljava/lang/String;

    :goto_3c
    move-object p2, v0

    goto :goto_20

    :cond_3e
    move-object v0, v1

    goto :goto_3c

    .line 335
    :cond_40
    const-string v2, "usb"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    sget-object v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->usbArt:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_52

    sget-object v1, Lcom/gen5w/launcher/ipc/CarPlayFix;->usbArt:Ljava/lang/String;

    :cond_52
    move-object p2, v1

    goto :goto_20
.end method

.method public static before(Landroid/content/Intent;)V
    .registers 5

    .prologue
    const/4 v3, 0x1

    .line 140
    if-nez p0, :cond_4

    .line 164
    :cond_3
    :goto_3
    return-void

    .line 141
    :cond_4
    invoke-virtual {p0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 142
    const-string v1, "com.hkmc.dipoaudio.widgetupdate"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "com.hkmc.audio.usb.widgetupdate"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 143
    if-nez v1, :cond_18

    if-eqz v0, :cond_3

    .line 145
    :cond_18
    if-eqz v1, :cond_57

    .line 146
    :try_start_1a
    invoke-static {}, Lcom/gen5w/launcher/ipc/CarPlayFix;->ensureBound()V

    .line 147
    const-string v0, "playstate"

    const/4 v2, -0x1

    invoke-virtual {p0, v0, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 148
    const-string v2, "playstate"

    invoke-virtual {p0, v2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_33

    if-gez v0, :cond_33

    const-string v2, "playstate"

    invoke-virtual {p0, v2}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 149
    :cond_33
    if-ne v0, v3, :cond_79

    const/4 v0, 0x1

    sput-boolean v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->carplayPlaying:Z

    .line 151
    :cond_38
    :goto_38
    const-string v0, "valid_media"

    invoke-virtual {p0, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_57

    const-string v0, "valid_media"

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_57

    .line 152
    const/4 v0, 0x0

    sput-boolean v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->carplayPlaying:Z

    .line 153
    sget-object v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->carplayArt:Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "cp"

    invoke-static {v0, v2, v3}, Lcom/gen5w/launcher/ipc/CarPlayFix;->replace(Ljava/lang/String;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->carplayArt:Ljava/lang/String;

    .line 156
    :cond_57
    const-string v0, "artwork_raw_image"

    invoke-virtual {p0, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_71

    .line 157
    const-string v0, "artwork_raw_image"

    invoke-virtual {p0, v0}, Landroid/content/Intent;->getByteArrayExtra(Ljava/lang/String;)[B

    move-result-object v0

    .line 158
    if-eqz v1, :cond_7f

    sget-object v1, Lcom/gen5w/launcher/ipc/CarPlayFix;->carplayArt:Ljava/lang/String;

    const-string v2, "cp"

    invoke-static {v1, v0, v2}, Lcom/gen5w/launcher/ipc/CarPlayFix;->replace(Ljava/lang/String;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->carplayArt:Ljava/lang/String;

    .line 161
    :cond_71
    :goto_71
    const-string v0, "artwork_raw_image"

    invoke-virtual {p0, v0}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    goto :goto_3

    .line 162
    :catch_77
    move-exception v0

    goto :goto_3

    .line 150
    :cond_79
    if-ltz v0, :cond_38

    const/4 v0, 0x0

    sput-boolean v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->carplayPlaying:Z

    goto :goto_38

    .line 159
    :cond_7f
    sget-object v1, Lcom/gen5w/launcher/ipc/CarPlayFix;->usbArt:Ljava/lang/String;

    const-string v2, "usb"

    invoke-static {v1, v0, v2}, Lcom/gen5w/launcher/ipc/CarPlayFix;->replace(Ljava/lang/String;[BLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->usbArt:Ljava/lang/String;
    :try_end_89
    .catch Ljava/lang/Throwable; {:try_start_1a .. :try_end_89} :catch_77

    goto :goto_71
.end method

.method public static cover(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .prologue
    .line 37
    const-string v0, "carplay"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    sget-object v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->carplayArt:Ljava/lang/String;

    :goto_a
    return-object v0

    :cond_b
    const-string v0, "usb"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    sget-object v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->usbArt:Ljava/lang/String;

    goto :goto_a

    :cond_16
    const-string v0, "bt"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    sget-object v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->btArt:Ljava/lang/String;

    goto :goto_a

    :cond_21
    const-string v0, ""

    goto :goto_a
.end method

.method private static dispatch()V
    .registers 3

    .prologue
    .line 311
    sget-object v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->OUT:[F

    invoke-virtual {v0}, [F->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    .line 312
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lcom/gen5w/launcher/ipc/CarPlayFix$4;

    invoke-direct {v2, v0}, Lcom/gen5w/launcher/ipc/CarPlayFix$4;-><init>([F)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 327
    return-void
.end method

.method static ensureBound()V
    .registers 4

    .prologue
    .line 83
    sget-object v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->remote:Ljava/lang/Object;

    if-nez v0, :cond_8

    sget-boolean v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->binding:Z

    if-eqz v0, :cond_9

    .line 92
    :cond_8
    :goto_8
    return-void

    .line 84
    :cond_9
    invoke-static {}, Lcom/gen5w/launcher/ipc/CarPlayFix;->app()Landroid/content/Context;

    move-result-object v0

    .line 85
    if-eqz v0, :cond_8

    .line 87
    :try_start_f
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.REMOTE_CARPLAY_SERVICE"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "com.daudio.app.dipo"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    .line 88
    sget-object v2, Lcom/gen5w/launcher/ipc/CarPlayFix;->CONN:Landroid/content/ServiceConnection;

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v0

    sput-boolean v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->binding:Z
    :try_end_25
    .catch Ljava/lang/Throwable; {:try_start_f .. :try_end_25} :catch_26

    goto :goto_8

    .line 89
    :catch_26
    move-exception v0

    .line 90
    const/4 v0, 0x0

    sput-boolean v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->binding:Z

    goto :goto_8
.end method

.method static eqFresh()Z
    .registers 4

    .prologue
    .line 201
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/gen5w/launcher/ipc/CarPlayFix;->freshAt:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x5dc

    cmp-long v0, v0, v2

    if-gez v0, :cond_f

    const/4 v0, 0x1

    :goto_e
    return v0

    :cond_f
    const/4 v0, 0x0

    goto :goto_e
.end method

.method public static eqState(I)I
    .registers 3

    .prologue
    .line 176
    const-string v0, "carplay"

    invoke-static {}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->currentSource()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x2

    if-ne p0, v0, :cond_11

    :cond_f
    move v0, p0

    .line 178
    :goto_10
    return v0

    .line 177
    :cond_11
    invoke-static {}, Lcom/gen5w/launcher/ipc/CarPlayFix;->startEqFeed()V

    .line 178
    invoke-static {}, Lcom/gen5w/launcher/ipc/CarPlayFix;->eqFresh()Z

    move-result v0

    if-eqz v0, :cond_1c

    const/4 v0, 0x1

    goto :goto_10

    :cond_1c
    const/4 v0, 0x0

    goto :goto_10
.end method

.method public static eqWanted(Z)Z
    .registers 3

    .prologue
    .line 183
    if-eqz p0, :cond_10

    const-string v0, "carplay"

    invoke-static {}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->currentSource()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10

    const/4 v0, 0x1

    :goto_f
    return v0

    :cond_10
    const/4 v0, 0x0

    goto :goto_f
.end method

.method public static handleCenter(Ljava/lang/String;)Z
    .registers 5

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 123
    if-eqz p0, :cond_10

    const-string v2, "media_center"

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_11

    .line 135
    :cond_10
    :goto_10
    return v0

    .line 124
    :cond_11
    const-string v2, "carplay"

    invoke-static {}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->currentSource()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_10

    .line 125
    sget-object v2, Lcom/gen5w/launcher/ipc/CarPlayFix;->remote:Ljava/lang/Object;

    if-eqz v2, :cond_26

    .line 126
    invoke-static {}, Lcom/gen5w/launcher/ipc/CarPlayFix;->sendToggle()V

    move v0, v1

    .line 127
    goto :goto_10

    .line 129
    :cond_26
    invoke-static {}, Lcom/gen5w/launcher/ipc/CarPlayFix;->want()V

    .line 130
    invoke-static {}, Lcom/gen5w/launcher/ipc/CarPlayFix;->ensureBound()V

    .line 131
    sget-boolean v2, Lcom/gen5w/launcher/ipc/CarPlayFix;->binding:Z

    if-nez v2, :cond_32

    .line 132
    sput-boolean v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->pendingToggle:Z

    goto :goto_10

    :cond_32
    move v0, v1

    .line 135
    goto :goto_10
.end method

.method public static keepFresh(Ljava/lang/String;)Z
    .registers 2

    .prologue
    .line 168
    const-string v0, "carplay"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    sget-boolean v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->carplayPlaying:Z

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    :goto_d
    return v0

    :cond_e
    const/4 v0, 0x0

    goto :goto_d
.end method

.method private static map()Ljava/nio/MappedByteBuffer;
    .registers 8

    .prologue
    const-wide/16 v2, 0x1000

    const/4 v6, 0x0

    .line 286
    :try_start_3
    new-instance v7, Ljava/io/RandomAccessFile;

    const-string v0, "/data/eqengine/cpw/live.bin"

    const-string v1, "r"

    invoke-direct {v7, v0, v1}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_c
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_c} :catch_31
    .catchall {:try_start_3 .. :try_end_c} :catchall_3a

    .line 287
    :try_start_c
    invoke-virtual {v7}, Ljava/io/RandomAccessFile;->length()J
    :try_end_f
    .catch Ljava/lang/Throwable; {:try_start_c .. :try_end_f} :catch_4a
    .catchall {:try_start_c .. :try_end_f} :catchall_48

    move-result-wide v0

    cmp-long v0, v0, v2

    if-gez v0, :cond_1b

    .line 292
    if-eqz v7, :cond_19

    :try_start_16
    invoke-virtual {v7}, Ljava/io/RandomAccessFile;->close()V
    :try_end_19
    .catch Ljava/lang/Throwable; {:try_start_16 .. :try_end_19} :catch_42

    :cond_19
    :goto_19
    move-object v0, v6

    .line 290
    :cond_1a
    :goto_1a
    return-object v0

    .line 288
    :cond_1b
    :try_start_1b
    invoke-virtual {v7}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v0

    sget-object v1, Ljava/nio/channels/FileChannel$MapMode;->READ_ONLY:Ljava/nio/channels/FileChannel$MapMode;

    const-wide/16 v2, 0x0

    const-wide/16 v4, 0x1000

    invoke-virtual/range {v0 .. v5}, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;
    :try_end_28
    .catch Ljava/lang/Throwable; {:try_start_1b .. :try_end_28} :catch_4a
    .catchall {:try_start_1b .. :try_end_28} :catchall_48

    move-result-object v0

    .line 292
    if-eqz v7, :cond_1a

    :try_start_2b
    invoke-virtual {v7}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2e
    .catch Ljava/lang/Throwable; {:try_start_2b .. :try_end_2e} :catch_2f

    goto :goto_1a

    :catch_2f
    move-exception v1

    goto :goto_1a

    .line 289
    :catch_31
    move-exception v0

    move-object v0, v6

    .line 292
    :goto_33
    if-eqz v0, :cond_38

    :try_start_35
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_38
    .catch Ljava/lang/Throwable; {:try_start_35 .. :try_end_38} :catch_44

    :cond_38
    :goto_38
    move-object v0, v6

    .line 290
    goto :goto_1a

    .line 292
    :catchall_3a
    move-exception v0

    move-object v7, v6

    :goto_3c
    if-eqz v7, :cond_41

    :try_start_3e
    invoke-virtual {v7}, Ljava/io/RandomAccessFile;->close()V
    :try_end_41
    .catch Ljava/lang/Throwable; {:try_start_3e .. :try_end_41} :catch_46

    .line 293
    :cond_41
    :goto_41
    throw v0

    .line 292
    :catch_42
    move-exception v0

    goto :goto_19

    :catch_44
    move-exception v0

    goto :goto_38

    :catch_46
    move-exception v1

    goto :goto_41

    :catchall_48
    move-exception v0

    goto :goto_3c

    .line 289
    :catch_4a
    move-exception v0

    move-object v0, v7

    goto :goto_33
.end method

.method public static play()V
    .registers 2

    .prologue
    const/4 v1, 0x0

    .line 111
    sput-boolean v1, Lcom/gen5w/launcher/ipc/CarPlayFix;->carplayPlaying:Z

    .line 112
    sget-object v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->remote:Ljava/lang/Object;

    if-eqz v0, :cond_b

    .line 113
    invoke-static {}, Lcom/gen5w/launcher/ipc/CarPlayFix;->sendToggle()V

    .line 119
    :cond_a
    :goto_a
    return-void

    .line 116
    :cond_b
    const/4 v0, 0x1

    invoke-static {}, Lcom/gen5w/launcher/ipc/CarPlayFix;->want()V

    .line 117
    invoke-static {}, Lcom/gen5w/launcher/ipc/CarPlayFix;->ensureBound()V

    .line 118
    sget-boolean v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->binding:Z

    if-nez v0, :cond_a

    sput-boolean v1, Lcom/gen5w/launcher/ipc/CarPlayFix;->pendingToggle:Z

    goto :goto_a
.end method

.method private static put(IF)V
    .registers 6

    .prologue
    .line 279
    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 280
    sget-object v1, Lcom/gen5w/launcher/ipc/CarPlayFix;->OUT:[F

    sget-object v2, Lcom/gen5w/launcher/ipc/CarPlayFix;->OUT:[F

    aget v2, v2, p0

    cmpl-float v2, v0, v2

    if-ltz v2, :cond_18

    :goto_15
    aput v0, v1, p0

    .line 281
    return-void

    .line 280
    :cond_18
    sget-object v2, Lcom/gen5w/launcher/ipc/CarPlayFix;->OUT:[F

    aget v2, v2, p0

    const v3, 0x3f333333    # 0.7f

    mul-float/2addr v2, v3

    const v3, 0x3e99999a    # 0.3f

    mul-float/2addr v0, v3

    add-float/2addr v0, v2

    goto :goto_15
.end method

.method private static declared-synchronized replace(Ljava/lang/String;[BLjava/lang/String;)Ljava/lang/String;
    .registers 9

    .prologue
    .line 348
    const-class v1, Lcom/gen5w/launcher/ipc/CarPlayFix;

    monitor-enter v1

    if-eqz p0, :cond_13

    :try_start_5
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_13

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 349
    :cond_13
    if-eqz p1, :cond_18

    array-length v0, p1

    if-nez v0, :cond_1c

    :cond_18
    const-string v0, ""
    :try_end_1a
    .catchall {:try_start_5 .. :try_end_1a} :catchall_74

    .line 362
    :goto_1a
    monitor-exit v1

    return-object v0

    .line 351
    :cond_1c
    :try_start_1c
    sget-object v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->DIR:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 352
    sget v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->seq:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->seq:I

    .line 353
    new-instance v0, Ljava/io/File;

    sget-object v2, Lcom/gen5w/launcher/ipc/CarPlayFix;->DIR:Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "-art-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget v4, Lcom/gen5w/launcher/ipc/CarPlayFix;->seq:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".jpg"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 354
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_60
    .catch Ljava/lang/Throwable; {:try_start_1c .. :try_end_60} :catch_70
    .catchall {:try_start_1c .. :try_end_60} :catchall_74

    .line 356
    :try_start_60
    invoke-virtual {v2, p1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_63
    .catchall {:try_start_60 .. :try_end_63} :catchall_6b

    .line 358
    :try_start_63
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 360
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    goto :goto_1a

    .line 358
    :catchall_6b
    move-exception v0

    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 359
    throw v0
    :try_end_70
    .catch Ljava/lang/Throwable; {:try_start_63 .. :try_end_70} :catch_70
    .catchall {:try_start_63 .. :try_end_70} :catchall_74

    .line 361
    :catch_70
    move-exception v0

    .line 362
    :try_start_71
    const-string v0, ""
    :try_end_73
    .catchall {:try_start_71 .. :try_end_73} :catchall_74

    goto :goto_1a

    .line 348
    :catchall_74
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method private static sendToggle()V
    .registers 3

    .prologue
    .line 95
    sget-object v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->remote:Ljava/lang/Object;

    .line 96
    if-nez v0, :cond_5

    .line 107
    :goto_4
    return-void

    .line 97
    :cond_5
    new-instance v1, Lcom/gen5w/launcher/ipc/CarPlayFix$2;

    const-string v2, "cp-playpause"

    invoke-direct {v1, v2, v0}, Lcom/gen5w/launcher/ipc/CarPlayFix$2;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    .line 106
    invoke-virtual {v1}, Lcom/gen5w/launcher/ipc/CarPlayFix$2;->start()V

    goto :goto_4
.end method

.method public static show(Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 7

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 341
    if-eqz p2, :cond_c

    const-string v2, "/"

    invoke-virtual {p2, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_d

    .line 344
    :cond_c
    :goto_c
    return v0

    .line 342
    :cond_d
    if-eqz p1, :cond_17

    const-string v2, "bt."

    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_19

    :cond_17
    move v0, v1

    goto :goto_c

    .line 343
    :cond_19
    const-string v2, "media.source"

    invoke-virtual {p0, v2}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 344
    const-string v3, "bt"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_37

    const-string v3, "carplay"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_37

    const-string v3, "usb"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    :cond_37
    move v0, v1

    goto :goto_c
.end method

.method private static declared-synchronized startEqFeed()V
    .registers 12

    .prologue
    .line 205
    const-class v1, Lcom/gen5w/launcher/ipc/CarPlayFix;

    monitor-enter v1

    :try_start_3
    sget-object v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->feed:Ljava/lang/Thread;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_4f

    if-eqz v0, :cond_9

    .line 276
    :goto_7
    monitor-exit v1

    return-void

    .line 206
    :cond_9
    const/4 v0, 0x0

    :goto_a
    const/16 v2, 0x1e

    if-ge v0, v2, :cond_3a

    .line 207
    int-to-double v2, v0

    const-wide/high16 v4, 0x403d000000000000L    # 29.0

    div-double/2addr v2, v4

    .line 208
    :try_start_12
    sget-object v4, Lcom/gen5w/launcher/ipc/CarPlayFix;->SHAPE:[F

    const-wide v6, 0x3fe199999999999aL    # 0.55

    const-wide v8, 0x3fdccccccccccccdL    # 0.45

    const-wide/high16 v10, 0x3fd0000000000000L    # 0.25

    sub-double/2addr v2, v10

    const-wide v10, 0x3fd6666666666666L    # 0.35

    div-double/2addr v2, v10

    const-wide/high16 v10, 0x4000000000000000L    # 2.0

    invoke-static {v2, v3, v10, v11}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    neg-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->exp(D)D

    move-result-wide v2

    mul-double/2addr v2, v8

    add-double/2addr v2, v6

    double-to-float v2, v2

    aput v2, v4, v0

    .line 206
    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    .line 210
    :cond_3a
    new-instance v0, Lcom/gen5w/launcher/ipc/CarPlayFix$3;

    const-string v2, "cp-eq-feed"

    invoke-direct {v0, v2}, Lcom/gen5w/launcher/ipc/CarPlayFix$3;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->feed:Ljava/lang/Thread;

    .line 274
    sget-object v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->feed:Ljava/lang/Thread;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 275
    sget-object v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->feed:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_4e
    .catchall {:try_start_12 .. :try_end_4e} :catchall_4f

    goto :goto_7

    .line 205
    :catchall_4f
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method private static writeWant(J)V
    .registers 5

    .prologue
    .line 299
    :try_start_0
    sget-object v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->WANT:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 300
    new-instance v1, Ljava/io/FileOutputStream;

    sget-object v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->WANT:Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_10
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_10} :catch_24

    .line 302
    :try_start_10
    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1b
    .catchall {:try_start_10 .. :try_end_1b} :catchall_1f

    .line 304
    :try_start_1b
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    sget-object v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->WANT:Ljava/io/File;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/io/File;->setReadable(ZZ)Z

    .line 308
    :goto_1e
    return-void

    .line 304
    :catchall_1f
    move-exception v0

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 305
    throw v0
    :try_end_24
    .catch Ljava/lang/Throwable; {:try_start_1b .. :try_end_24} :catch_24

    .line 306
    :catch_24
    move-exception v0

    goto :goto_1e
.end method

# KM: a press waits for the CarPlay app a few seconds, not until whenever it comes (GitHub PR 3)
.method private static want()V
    .registers 2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sput-wide v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->pendingAt:J

    const/4 v0, 0x1

    sput-boolean v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->pendingToggle:Z

    return-void
.end method

# KM: whether a press is still waiting; asked once
.method static wanted()Z
    .registers 6

    sget-boolean v5, Lcom/gen5w/launcher/ipc/CarPlayFix;->pendingToggle:Z

    const/4 v4, 0x0

    sput-boolean v4, Lcom/gen5w/launcher/ipc/CarPlayFix;->pendingToggle:Z

    if-eqz v5, :no

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sget-wide v2, Lcom/gen5w/launcher/ipc/CarPlayFix;->pendingAt:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1388

    cmp-long v0, v0, v2

    if-gtz v0, :no

    const/4 v4, 0x1

    :no
    return v4
.end method

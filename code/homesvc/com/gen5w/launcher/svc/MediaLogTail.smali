.class final Lcom/gen5w/launcher/svc/MediaLogTail;
.super Ljava/lang/Object;
.source "MediaLogTail.java"


# static fields
.field private static final ART_DIR:Ljava/lang/String; = "/data/local/tmp"

.field private static final MEDIA_HINT_MS:J = 0x9c4L

.field private static final NO_ART_CLEAR_MS:J = 0x1770L

.field private static final OUR_PKG:Ljava/lang/String; = "com.gen5w.launcher"

.field private static final RADIO_ART_MS:J = 0x36ee80L

.field private static final RADIO_DIR:Ljava/lang/String; = "/data/data/com.hkmc.av.app.radioge/epg_logo/"

.field private static final RADIO_TAG:Ljava/lang/String; = "HKMC_RadioGE_v250916"

.field private static volatile aaConnected:Ljava/lang/Boolean;

.field private static am:Ljava/lang/Object;

.field private static volatile artAt:J

.field private static volatile artPath:Ljava/lang/String;

.field private static volatile artSeq:J

.field private static broadcastIntent:Ljava/lang/reflect/Method;

.field private static getTasks:Ljava/lang/reflect/Method;

.field private static volatile lastTitle:Ljava/lang/String;

.field private static volatile mediaHintAt:J

.field private static volatile popupsClosed:I

.field private static volatile radioArt:[Ljava/lang/String;

.field private static volatile radioArtAt:J

.field private static radioSrc:Ljava/lang/String;

.field private static thread:Ljava/lang/Thread;

.field private static volatile trackChangedAt:J


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    const-wide/16 v0, 0x0

    .line 35
    sput-wide v0, Lcom/gen5w/launcher/svc/MediaLogTail;->artSeq:J

    .line 37
    sput-wide v0, Lcom/gen5w/launcher/svc/MediaLogTail;->trackChangedAt:J

    .line 38
    sput-wide v0, Lcom/gen5w/launcher/svc/MediaLogTail;->artAt:J

    .line 39
    sput-wide v0, Lcom/gen5w/launcher/svc/MediaLogTail;->mediaHintAt:J

    .line 40
    const/4 v0, 0x0

    sput v0, Lcom/gen5w/launcher/svc/MediaLogTail;->popupsClosed:I

    .line 187
    const-string v0, ""

    sput-object v0, Lcom/gen5w/launcher/svc/MediaLogTail;->radioSrc:Ljava/lang/String;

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

.method static aaState()Ljava/lang/String;
    .registers 1

    .prologue
    .line 140
    sget-object v0, Lcom/gen5w/launcher/svc/MediaLogTail;->aaConnected:Ljava/lang/Boolean;

    .line 141
    if-nez v0, :cond_6

    const/4 v0, 0x0

    .line 142
    :goto_5
    return-object v0

    :cond_6
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_f

    const-string v0, "connected"

    goto :goto_5

    :cond_f
    const-string v0, "disconnected"

    goto :goto_5
.end method

.method private static declared-synchronized am()Ljava/lang/Object;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v0, 0x0

    .line 238
    const-class v1, Lcom/gen5w/launcher/svc/MediaLogTail;

    monitor-enter v1

    :try_start_4
    sget-object v2, Lcom/gen5w/launcher/svc/MediaLogTail;->am:Ljava/lang/Object;

    if-nez v2, :cond_53

    .line 239
    const-string v2, "android.app.ActivityManagerNative"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 240
    const-string v3, "getDefault"

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    invoke-virtual {v2, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    sput-object v2, Lcom/gen5w/launcher/svc/MediaLogTail;->am:Ljava/lang/Object;

    .line 241
    const-string v2, "android.app.IActivityManager"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v2

    array-length v3, v2

    :goto_2c
    if-ge v0, v3, :cond_53

    aget-object v4, v2, v0

    .line 242
    const-string v5, "getTasks"

    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_42

    sget-object v5, Lcom/gen5w/launcher/svc/MediaLogTail;->getTasks:Ljava/lang/reflect/Method;

    if-nez v5, :cond_42

    sput-object v4, Lcom/gen5w/launcher/svc/MediaLogTail;->getTasks:Ljava/lang/reflect/Method;

    .line 243
    :cond_42
    const-string v5, "broadcastIntent"

    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_50

    sput-object v4, Lcom/gen5w/launcher/svc/MediaLogTail;->broadcastIntent:Ljava/lang/reflect/Method;

    .line 241
    :cond_50
    add-int/lit8 v0, v0, 0x1

    goto :goto_2c

    .line 246
    :cond_53
    sget-object v0, Lcom/gen5w/launcher/svc/MediaLogTail;->am:Ljava/lang/Object;
    :try_end_55
    .catchall {:try_start_4 .. :try_end_55} :catchall_57

    monitor-exit v1

    return-object v0

    .line 238
    :catchall_57
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method static between(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .prologue
    .line 317
    invoke-virtual {p0, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 318
    if-gez v0, :cond_8

    const/4 v0, 0x0

    .line 323
    :goto_7
    return-object v0

    .line 319
    :cond_8
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr v1, v0

    .line 320
    invoke-virtual {p0, p2, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v0

    .line 321
    if-gez v0, :cond_19

    const/16 v0, 0x29

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v0

    .line 322
    :cond_19
    if-gez v0, :cond_1f

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    .line 323
    :cond_1f
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_7
.end method

.method private static cancelPopup()V
    .registers 4

    .prologue
    const/4 v2, 0x1

    .line 274
    new-instance v0, Landroid/content/Intent;

    const-string v1, "ACTION_SPLITSCREEN_CONTROL"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 275
    const-string v1, "EXTRA_SPLITSCREEN_CONTROL_CANCEL_OSD"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 276
    invoke-static {v0}, Lcom/gen5w/launcher/svc/MediaLogTail;->sendBroadcast(Landroid/content/Intent;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 277
    sget v0, Lcom/gen5w/launcher/svc/MediaLogTail;->popupsClosed:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/gen5w/launcher/svc/MediaLogTail;->popupsClosed:I

    .line 286
    :goto_19
    return-void

    .line 281
    :cond_1a
    :try_start_1a
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    const/4 v1, 0x7

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "/system/bin/am"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "broadcast"

    aput-object v3, v1, v2

    const/4 v2, 0x2

    const-string v3, "-a"

    aput-object v3, v1, v2

    const/4 v2, 0x3

    const-string v3, "ACTION_SPLITSCREEN_CONTROL"

    aput-object v3, v1, v2

    const/4 v2, 0x4

    const-string v3, "--ez"

    aput-object v3, v1, v2

    const/4 v2, 0x5

    const-string v3, "EXTRA_SPLITSCREEN_CONTROL_CANCEL_OSD"

    aput-object v3, v1, v2

    const/4 v2, 0x6

    const-string v3, "true"

    aput-object v3, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;

    .line 283
    sget v0, Lcom/gen5w/launcher/svc/MediaLogTail;->popupsClosed:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/gen5w/launcher/svc/MediaLogTail;->popupsClosed:I
    :try_end_4d
    .catch Ljava/lang/Throwable; {:try_start_1a .. :try_end_4d} :catch_4e

    goto :goto_19

    .line 284
    :catch_4e
    move-exception v0

    goto :goto_19
.end method

.method private static copyArt(Ljava/lang/String;J)V
    .registers 12

    .prologue
    const/4 v1, 0x0

    .line 146
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 147
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_21

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-lez v2, :cond_21

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/32 v4, 0x1e8480

    cmp-long v2, v2, v4

    if-lez v2, :cond_22

    .line 177
    :cond_21
    :goto_21
    return-void

    .line 148
    :cond_22
    sget-wide v2, Lcom/gen5w/launcher/svc/MediaLogTail;->artSeq:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    sput-wide v2, Lcom/gen5w/launcher/svc/MediaLogTail;->artSeq:J

    .line 149
    new-instance v4, Ljava/io/File;

    const-string v5, "/data/local/tmp"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "gen5w-btart-"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".jpg"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v4, v5, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 153
    :try_start_49
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_4e
    .catch Ljava/lang/Throwable; {:try_start_49 .. :try_end_4e} :catch_c6
    .catchall {:try_start_49 .. :try_end_4e} :catchall_a7

    .line 154
    :try_start_4e
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_53
    .catch Ljava/lang/Throwable; {:try_start_4e .. :try_end_53} :catch_ca
    .catchall {:try_start_4e .. :try_end_53} :catchall_be

    .line 155
    const/16 v3, 0x4000

    :try_start_55
    new-array v3, v3, [B

    .line 157
    :goto_57
    invoke-virtual {v2, v3}, Ljava/io/FileInputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_73

    const/4 v6, 0x0

    invoke-virtual {v0, v3, v6, v5}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_61
    .catch Ljava/lang/Throwable; {:try_start_55 .. :try_end_61} :catch_62
    .catchall {:try_start_55 .. :try_end_61} :catchall_c2

    goto :goto_57

    .line 165
    :catch_62
    move-exception v1

    .line 166
    :goto_63
    :try_start_63
    invoke-virtual {v4}, Ljava/io/File;->delete()Z
    :try_end_66
    .catchall {:try_start_63 .. :try_end_66} :catchall_c2

    .line 169
    if-eqz v2, :cond_6b

    :try_start_68
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_6b
    .catch Ljava/lang/Throwable; {:try_start_68 .. :try_end_6b} :catch_b8

    .line 173
    :cond_6b
    :goto_6b
    if-eqz v0, :cond_21

    :try_start_6d
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_70
    .catch Ljava/lang/Throwable; {:try_start_6d .. :try_end_70} :catch_71

    goto :goto_21

    .line 174
    :catch_71
    move-exception v0

    goto :goto_21

    .line 158
    :cond_73
    :try_start_73
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_76
    .catch Ljava/lang/Throwable; {:try_start_73 .. :try_end_76} :catch_62
    .catchall {:try_start_73 .. :try_end_76} :catchall_c2

    .line 159
    const/4 v0, 0x0

    .line 160
    const/4 v3, 0x1

    const/4 v5, 0x0

    :try_start_79
    invoke-virtual {v4, v3, v5}, Ljava/io/File;->setReadable(ZZ)Z

    .line 161
    sget-object v3, Lcom/gen5w/launcher/svc/MediaLogTail;->artPath:Ljava/lang/String;

    .line 162
    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    sput-object v5, Lcom/gen5w/launcher/svc/MediaLogTail;->artPath:Ljava/lang/String;

    .line 163
    sput-wide p1, Lcom/gen5w/launcher/svc/MediaLogTail;->artAt:J

    .line 164
    if-eqz v3, :cond_98

    sget-object v5, Lcom/gen5w/launcher/svc/MediaLogTail;->artPath:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_98

    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->delete()Z
    :try_end_98
    .catch Ljava/lang/Throwable; {:try_start_79 .. :try_end_98} :catch_ca
    .catchall {:try_start_79 .. :try_end_98} :catchall_be

    .line 169
    :cond_98
    if-eqz v2, :cond_9d

    :try_start_9a
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_9d
    .catch Ljava/lang/Throwable; {:try_start_9a .. :try_end_9d} :catch_b6

    .line 173
    :cond_9d
    :goto_9d
    if-eqz v1, :cond_21

    :try_start_9f
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_a2
    .catch Ljava/lang/Throwable; {:try_start_9f .. :try_end_a2} :catch_a4

    goto/16 :goto_21

    .line 174
    :catch_a4
    move-exception v0

    goto/16 :goto_21

    .line 168
    :catchall_a7
    move-exception v0

    move-object v3, v0

    move-object v4, v1

    move-object v2, v1

    .line 169
    :goto_ab
    if-eqz v2, :cond_b0

    :try_start_ad
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_b0
    .catch Ljava/lang/Throwable; {:try_start_ad .. :try_end_b0} :catch_ba

    .line 173
    :cond_b0
    :goto_b0
    if-eqz v4, :cond_b5

    :try_start_b2
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_b5
    .catch Ljava/lang/Throwable; {:try_start_b2 .. :try_end_b5} :catch_bc

    .line 176
    :cond_b5
    :goto_b5
    throw v3

    .line 170
    :catch_b6
    move-exception v2

    goto :goto_9d

    :catch_b8
    move-exception v1

    goto :goto_6b

    :catch_ba
    move-exception v0

    goto :goto_b0

    .line 174
    :catch_bc
    move-exception v0

    goto :goto_b5

    .line 168
    :catchall_be
    move-exception v0

    move-object v3, v0

    move-object v4, v1

    goto :goto_ab

    :catchall_c2
    move-exception v1

    move-object v3, v1

    move-object v4, v0

    goto :goto_ab

    .line 165
    :catch_c6
    move-exception v0

    move-object v0, v1

    move-object v2, v1

    goto :goto_63

    :catch_ca
    move-exception v0

    move-object v0, v1

    goto :goto_63
.end method

.method static currentArt()Ljava/lang/String;
    .registers 8

    .prologue
    const/4 v0, 0x0

    .line 124
    sget-object v1, Lcom/gen5w/launcher/svc/MediaLogTail;->artPath:Ljava/lang/String;

    .line 125
    if-nez v1, :cond_6

    .line 131
    :cond_5
    :goto_5
    return-object v0

    .line 126
    :cond_6
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 128
    sget-wide v4, Lcom/gen5w/launcher/svc/MediaLogTail;->trackChangedAt:J

    sget-wide v6, Lcom/gen5w/launcher/svc/MediaLogTail;->artAt:J

    cmp-long v4, v4, v6

    if-lez v4, :cond_1b

    sget-wide v4, Lcom/gen5w/launcher/svc/MediaLogTail;->trackChangedAt:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x1770

    cmp-long v2, v2, v4

    if-gtz v2, :cond_5

    :cond_1b
    move-object v0, v1

    .line 131
    goto :goto_5
.end method

.method static declared-synchronized ensureStarted()V
    .registers 4

    .prologue
    .line 49
    const-class v1, Lcom/gen5w/launcher/svc/MediaLogTail;

    monitor-enter v1

    :try_start_3
    sget-object v0, Lcom/gen5w/launcher/svc/MediaLogTail;->thread:Ljava/lang/Thread;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_23

    if-eqz v0, :cond_9

    .line 78
    :goto_7
    monitor-exit v1

    return-void

    .line 50
    :cond_9
    :try_start_9
    new-instance v0, Ljava/lang/Thread;

    new-instance v2, Lcom/gen5w/launcher/svc/MediaLogTail$1;

    invoke-direct {v2}, Lcom/gen5w/launcher/svc/MediaLogTail$1;-><init>()V

    const-string v3, "media-log-tail"

    invoke-direct {v0, v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    sput-object v0, Lcom/gen5w/launcher/svc/MediaLogTail;->thread:Ljava/lang/Thread;

    .line 76
    sget-object v0, Lcom/gen5w/launcher/svc/MediaLogTail;->thread:Ljava/lang/Thread;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 77
    sget-object v0, Lcom/gen5w/launcher/svc/MediaLogTail;->thread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_22
    .catchall {:try_start_9 .. :try_end_22} :catchall_23

    goto :goto_7

    .line 49
    :catchall_23
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method static handle(Ljava/lang/String;)V
    .registers 5

    .prologue
    invoke-static {p0}, Lcom/gen5w/launcher/svc/KmCall;->line(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :km_on

    return-void

    :km_on
    .line 81
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 83
    const-string v0, "connectionStatus = "

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 84
    if-ltz v0, :cond_26

    const-string v1, "btcmSetupConnectivityConnectionStatus"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_26

    .line 85
    const-string v1, "true"

    add-int/lit8 v0, v0, 0x13

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_23

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    :goto_20
    sput-object v0, Lcom/gen5w/launcher/svc/MediaLogTail;->aaConnected:Ljava/lang/Boolean;

    .line 120
    :cond_22
    :goto_22
    return-void

    .line 85
    :cond_23
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    goto :goto_20

    .line 88
    :cond_26
    const-string v0, "/data/data/com.hkmc.av.app.radioge/epg_logo/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_32

    .line 89
    invoke-static {p0, v2, v3}, Lcom/gen5w/launcher/svc/MediaLogTail;->radioPicture(Ljava/lang/String;J)V

    goto :goto_22

    .line 92
    :cond_32
    const-string v0, "onGetImageRsp("

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_58

    const-string v0, "filePath="

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_58

    .line 93
    const-string v0, "filePath="

    const-string v1, ","

    invoke-static {p0, v0, v1}, Lcom/gen5w/launcher/svc/MediaLogTail;->between(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 94
    if-eqz v0, :cond_22

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_22

    invoke-static {v0, v2, v3}, Lcom/gen5w/launcher/svc/MediaLogTail;->copyArt(Ljava/lang/String;J)V

    goto :goto_22

    .line 97
    :cond_58
    const-string v0, "entered OSD change"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 98
    if-ltz v0, :cond_84

    .line 99
    sput-wide v2, Lcom/gen5w/launcher/svc/MediaLogTail;->mediaHintAt:J

    .line 100
    const-string v1, " title "

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v0

    .line 101
    if-ltz v0, :cond_81

    add-int/lit8 v0, v0, 0x7

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 102
    :goto_74
    sget-object v1, Lcom/gen5w/launcher/svc/MediaLogTail;->lastTitle:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    .line 103
    sput-object v0, Lcom/gen5w/launcher/svc/MediaLogTail;->lastTitle:Ljava/lang/String;

    .line 104
    sput-wide v2, Lcom/gen5w/launcher/svc/MediaLogTail;->trackChangedAt:J

    goto :goto_22

    .line 101
    :cond_81
    const-string v0, ""

    goto :goto_74

    .line 108
    :cond_84
    const-string v0, "mOSDViewUpdate is true"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_a4

    const-string v0, "onConnectivityStatusUpdate osd show"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_a4

    const-string v0, "In showOSDView"

    .line 109
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_a4

    const-string v0, "Show OSD : mOsdPlayStatus"

    .line 111
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_a8

    .line 112
    :cond_a4
    sput-wide v2, Lcom/gen5w/launcher/svc/MediaLogTail;->mediaHintAt:J

    goto/16 :goto_22

    .line 115
    :cond_a8
    const-string v0, "RightSideOsd ] show:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_22

    .line 116
    sget-wide v0, Lcom/gen5w/launcher/svc/MediaLogTail;->mediaHintAt:J

    sub-long v0, v2, v0

    const-wide/16 v2, 0x9c4

    cmp-long v0, v0, v2

    if-gtz v0, :cond_22

    invoke-static {}, Lcom/gen5w/launcher/svc/MediaLogTail;->isOurLauncherOnTop()Z

    move-result v0

    if-eqz v0, :cond_22

    .line 117
    invoke-static {}, Lcom/gen5w/launcher/svc/MediaLogTail;->cancelPopup()V

    goto/16 :goto_22
.end method

.method static isOurLauncherOnTop()Z
    .registers 8

    .prologue
    const/4 v3, 0x0

    .line 252
    :try_start_1
    invoke-static {}, Lcom/gen5w/launcher/svc/MediaLogTail;->am()Ljava/lang/Object;

    move-result-object v4

    .line 253
    sget-object v1, Lcom/gen5w/launcher/svc/MediaLogTail;->getTasks:Ljava/lang/reflect/Method;

    if-nez v1, :cond_b

    move v1, v3

    .line 269
    :goto_a
    return v1

    .line 254
    :cond_b
    sget-object v1, Lcom/gen5w/launcher/svc/MediaLogTail;->getTasks:Ljava/lang/reflect/Method;

    invoke-virtual {v1}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v5

    .line 255
    array-length v1, v5

    new-array v6, v1, [Ljava/lang/Object;

    move v2, v3

    .line 256
    :goto_15
    array-length v1, v5

    if-ge v2, v1, :cond_42

    .line 257
    aget-object v1, v5, v2

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v1, v7, :cond_2d

    if-nez v2, :cond_2b

    const/4 v1, 0x1

    :goto_21
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v6, v2

    .line 256
    :goto_27
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_15

    :cond_2b
    move v1, v3

    .line 257
    goto :goto_21

    .line 258
    :cond_2d
    aget-object v1, v5, v2

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v1, v7, :cond_3e

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    aput-object v1, v6, v2

    goto :goto_27

    .line 268
    :catch_3b
    move-exception v1

    move v1, v3

    .line 269
    goto :goto_a

    .line 259
    :cond_3e
    const/4 v1, 0x0

    aput-object v1, v6, v2

    goto :goto_27

    .line 261
    :cond_42
    sget-object v1, Lcom/gen5w/launcher/svc/MediaLogTail;->getTasks:Ljava/lang/reflect/Method;

    invoke-virtual {v1, v4, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 262
    instance-of v1, v2, Ljava/util/List;

    if-eqz v1, :cond_56

    move-object v0, v2

    check-cast v0, Ljava/util/List;

    move-object v1, v0

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_58

    :cond_56
    move v1, v3

    goto :goto_a

    .line 263
    :cond_58
    check-cast v2, Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    .line 264
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v4, "topActivity"

    invoke-virtual {v2, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 265
    if-nez v1, :cond_71

    move v1, v3

    goto :goto_a

    .line 266
    :cond_71
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v4, "getPackageName"

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/Class;

    invoke-virtual {v2, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    invoke-virtual {v2, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 267
    const-string v2, "com.gen5w.launcher"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_8c
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_8c} :catch_3b

    move-result v1

    goto/16 :goto_a
.end method

.method static popupsClosed()I
    .registers 1

    .prologue
    .line 135
    sget v0, Lcom/gen5w/launcher/svc/MediaLogTail;->popupsClosed:I

    return v0
.end method

.method static radioArt()[Ljava/lang/String;
    .registers 4

    .prologue
    .line 230
    sget-object v0, Lcom/gen5w/launcher/svc/MediaLogTail;->radioArt:[Ljava/lang/String;

    if-eqz v0, :cond_15

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sget-wide v2, Lcom/gen5w/launcher/svc/MediaLogTail;->radioArtAt:J

    sub-long/2addr v0, v2

    const-wide/32 v2, 0x36ee80

    cmp-long v0, v0, v2

    if-gez v0, :cond_15

    sget-object v0, Lcom/gen5w/launcher/svc/MediaLogTail;->radioArt:[Ljava/lang/String;

    :goto_14
    return-object v0

    :cond_15
    const/4 v0, 0x0

    goto :goto_14
.end method

.method private static radioPicture(Ljava/lang/String;J)V
    .registers 14

    .prologue
    .line 190
    const-string v0, "/data/data/com.hkmc.av.app.radioge/epg_logo/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 191
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const-string v2, "/data/data/com.hkmc.av.app.radioge/epg_logo/"

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-le v1, v2, :cond_22

    const-string v1, ".."

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_23

    .line 226
    :cond_22
    :goto_22
    return-void

    .line 192
    :cond_23
    const-string v1, "frequency : "

    const-string v2, " "

    invoke-static {p0, v1, v2}, Lcom/gen5w/launcher/svc/MediaLogTail;->between(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 193
    if-eqz v1, :cond_22

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_22

    .line 194
    const-string v2, ","

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 195
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 196
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_22

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v3, v4, v6

    if-lez v3, :cond_22

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v4

    const-wide/32 v6, 0x3d0900

    cmp-long v3, v4, v6

    if-gtz v3, :cond_22

    .line 197
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "|"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "|"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 198
    sget-object v3, Lcom/gen5w/launcher/svc/MediaLogTail;->radioSrc:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_93

    sget-object v3, Lcom/gen5w/launcher/svc/MediaLogTail;->radioArt:[Ljava/lang/String;

    if-eqz v3, :cond_93

    .line 199
    sput-wide p1, Lcom/gen5w/launcher/svc/MediaLogTail;->radioArtAt:J

    goto :goto_22

    .line 202
    :cond_93
    new-instance v3, Ljava/io/File;

    const-string v4, "/data/local/tmp"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "gen5w-radio-"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-wide v6, Lcom/gen5w/launcher/svc/MediaLogTail;->artSeq:J

    const-wide/16 v8, 0x1

    add-long/2addr v6, v8

    sput-wide v6, Lcom/gen5w/launcher/svc/MediaLogTail;->artSeq:J

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ".jpg"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 204
    :try_start_ba
    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_bf
    .catch Ljava/lang/Throwable; {:try_start_ba .. :try_end_bf} :catch_dd

    .line 206
    :try_start_bf
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_c4
    .catchall {:try_start_bf .. :try_end_c4} :catchall_d8

    .line 208
    const/16 v5, 0x4000

    :try_start_c6
    new-array v5, v5, [B

    .line 210
    :goto_c8
    invoke-virtual {v4, v5}, Ljava/io/FileInputStream;->read([B)I

    move-result v6

    if-lez v6, :cond_e3

    const/4 v7, 0x0

    invoke-virtual {v2, v5, v7, v6}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_d2
    .catchall {:try_start_c6 .. :try_end_d2} :catchall_d3

    goto :goto_c8

    .line 212
    :catchall_d3
    move-exception v0

    :try_start_d4
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 213
    throw v0
    :try_end_d8
    .catchall {:try_start_d4 .. :try_end_d8} :catchall_d8

    .line 215
    :catchall_d8
    move-exception v0

    :try_start_d9
    invoke-virtual {v4}, Ljava/io/FileInputStream;->close()V

    .line 216
    throw v0
    :try_end_dd
    .catch Ljava/lang/Throwable; {:try_start_d9 .. :try_end_dd} :catch_dd

    .line 223
    :catch_dd
    move-exception v0

    .line 224
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    goto/16 :goto_22

    .line 212
    :cond_e3
    :try_start_e3
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_e6
    .catchall {:try_start_e3 .. :try_end_e6} :catchall_d8

    .line 215
    :try_start_e6
    invoke-virtual {v4}, Ljava/io/FileInputStream;->close()V

    .line 217
    const/4 v2, 0x1

    const/4 v4, 0x0

    invoke-virtual {v3, v2, v4}, Ljava/io/File;->setReadable(ZZ)Z

    .line 218
    sget-object v2, Lcom/gen5w/launcher/svc/MediaLogTail;->radioArt:[Ljava/lang/String;

    .line 219
    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v5

    const/4 v5, 0x1

    aput-object v1, v4, v5

    sput-object v4, Lcom/gen5w/launcher/svc/MediaLogTail;->radioArt:[Ljava/lang/String;

    .line 220
    sput-wide p1, Lcom/gen5w/launcher/svc/MediaLogTail;->radioArtAt:J

    .line 221
    sput-object v0, Lcom/gen5w/launcher/svc/MediaLogTail;->radioSrc:Ljava/lang/String;

    .line 222
    if-eqz v2, :cond_22

    new-instance v0, Ljava/io/File;

    const/4 v1, 0x0

    aget-object v1, v2, v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_110
    .catch Ljava/lang/Throwable; {:try_start_e6 .. :try_end_110} :catch_dd

    goto/16 :goto_22
.end method

.method static sendBroadcast(Landroid/content/Intent;)Z
    .registers 9

    .prologue
    const/4 v1, 0x0

    .line 296
    :try_start_1
    invoke-static {}, Lcom/gen5w/launcher/svc/MediaLogTail;->am()Ljava/lang/Object;

    move-result-object v4

    .line 297
    sget-object v0, Lcom/gen5w/launcher/svc/MediaLogTail;->broadcastIntent:Ljava/lang/reflect/Method;

    if-nez v0, :cond_b

    move v0, v1

    .line 312
    :goto_a
    return v0

    .line 298
    :cond_b
    sget-object v0, Lcom/gen5w/launcher/svc/MediaLogTail;->broadcastIntent:Ljava/lang/reflect/Method;

    invoke-virtual {v0}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v5

    .line 299
    array-length v0, v5

    new-array v6, v0, [Ljava/lang/Object;

    move v3, v1

    move v0, v1

    .line 301
    :goto_16
    array-length v2, v5

    if-ge v3, v2, :cond_4e

    .line 302
    aget-object v2, v5, v3

    const-class v7, Landroid/content/Intent;

    if-ne v2, v7, :cond_25

    aput-object p0, v6, v3

    .line 301
    :goto_21
    add-int/lit8 v2, v3, 0x1

    move v3, v2

    goto :goto_16

    .line 303
    :cond_25
    aget-object v2, v5, v3

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v2, v7, :cond_39

    .line 304
    if-nez v0, :cond_37

    move v2, v1

    :goto_2e
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v6, v3

    .line 305
    add-int/lit8 v0, v0, 0x1

    goto :goto_21

    .line 304
    :cond_37
    const/4 v2, -0x1

    goto :goto_2e

    .line 306
    :cond_39
    aget-object v2, v5, v3

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v2, v7, :cond_4a

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    aput-object v2, v6, v3

    goto :goto_21

    .line 311
    :catch_47
    move-exception v0

    move v0, v1

    .line 312
    goto :goto_a

    .line 307
    :cond_4a
    const/4 v2, 0x0

    aput-object v2, v6, v3

    goto :goto_21

    .line 309
    :cond_4e
    sget-object v0, Lcom/gen5w/launcher/svc/MediaLogTail;->broadcastIntent:Ljava/lang/reflect/Method;

    invoke-virtual {v0, v4, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_53
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_53} :catch_47

    .line 310
    const/4 v0, 0x1

    goto :goto_a
.end method

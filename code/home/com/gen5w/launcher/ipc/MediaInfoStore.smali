.class public final Lcom/gen5w/launcher/ipc/MediaInfoStore;
.super Ljava/lang/Object;
.source "MediaInfoStore.java"


# static fields
.field public static final ACTION_AA:Ljava/lang/String; = "com.hkmc.gpmaudio.widgetupdate"

.field public static final ACTION_BT:Ljava/lang/String; = "com.hkmc.audio.btaudio.widgetupdate"

.field public static final ACTION_CARPLAY:Ljava/lang/String; = "com.hkmc.dipoaudio.widgetupdate"

.field public static final ACTION_DAB:Ljava/lang/String; = "com.hkmc.radio.dab.widgetupdate"

.field public static final ACTION_HEV:Ljava/lang/String; = "com.hkmc.intent.action.hev_update"

.field public static final ACTION_RADIO:Ljava/lang/String; = "com.hkmc.radio.widgetupdate"

.field public static final ACTION_REQUEST_HEV:Ljava/lang/String; = "com.hkmc.intent.action.request_hev_update"

.field public static final ACTION_REQUEST_WIDGET:Ljava/lang/String; = "com.hkmc.request.widgetupdate"

.field public static final ACTION_USB:Ljava/lang/String; = "com.hkmc.audio.usb.widgetupdate"

.field private static final LAST_SEEN:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static final MAX_RAW_EXTRAS:I = 0x28

.field private static final MAX_VALUE_LEN:I = 0xa0

.field private static final REFRESH_MIN_INTERVAL_MS:J = 0x2710L

.field private static final SOURCE_STALE_MS:J = 0xfa0L

.field private static final TAG:Ljava/lang/String; = "Gen5WMedia"

.field private static final VALUES:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile lastLogged:Ljava/lang/String; = ""

.field private static volatile lastRefreshMs:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 64
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/ipc/MediaInfoStore;->VALUES:Ljava/util/Map;

    .line 65
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/ipc/MediaInfoStore;->LAST_SEEN:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Intent;)V
    .registers 1

    .line 44
    invoke-static {p0}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->handle(Landroid/content/Intent;)V

    return-void
.end method

.method private static clearPrefix(Ljava/lang/String;)V
    .registers 4

    .line 356
    sget-object v0, Lcom/gen5w/launcher/ipc/MediaInfoStore;->VALUES:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_22

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 357
    invoke-virtual {v1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 358
    sget-object v2, Lcom/gen5w/launcher/ipc/MediaInfoStore;->VALUES:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_a

    :cond_22
    return-void
.end method

.method static clock(J)Ljava/lang/String;
    .registers 12

    const-wide/16 v0, 0xe10

    .line 266
    div-long v2, p0, v0

    rem-long v0, p0, v0

    const-wide/16 v4, 0x3c

    div-long/2addr v0, v4

    rem-long/2addr p0, v4

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    const/4 v4, 0x2

    const/4 v5, 0x1

    const/4 v7, 0x0

    if-lez v6, :cond_31

    .line 267
    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v8, "%d:%02d:%02d"

    const/4 v9, 0x3

    new-array v9, v9, [Ljava/lang/Object;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, v9, v7

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    aput-object v0, v9, v5

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    aput-object p0, v9, v4

    invoke-static {v6, v8, v9}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_47

    .line 268
    :cond_31
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v3, "%d:%02d"

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    aput-object v0, v4, v7

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    aput-object p0, v4, v5

    invoke-static {v2, v3, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    :goto_47
    return-object p0
.end method

.method public static currentSource()Ljava/lang/String;
    .registers 2

    .line 149
    sget-object v0, Lcom/gen5w/launcher/ipc/MediaInfoStore;->VALUES:Ljava/util/Map;

    const-string v1, "media.source"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public static filter()Landroid/content/IntentFilter;
    .registers 2

    .line 73
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "com.hkmc.audio.btaudio.widgetupdate"

    .line 74
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "com.hkmc.audio.usb.widgetupdate"

    .line 75
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "com.hkmc.radio.widgetupdate"

    .line 76
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "com.hkmc.gpmaudio.widgetupdate"

    .line 77
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "com.hkmc.dipoaudio.widgetupdate"

    .line 78
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "com.hkmc.radio.dab.widgetupdate"

    .line 79
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "com.hkmc.intent.action.hev_update"

    .line 80
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    return-object v0
.end method

.method private static firstNonEmpty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    if-eqz p0, :cond_9

    .line 350
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_9

    return-object p0

    :cond_9
    if-eqz p1, :cond_12

    .line 351
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_12

    return-object p1

    :cond_12
    const/4 p0, 0x0

    return-object p0
.end method

.method private static varargs firstOf(Ljava/util/Map;[Ljava/lang/String;)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;[",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 312
    array-length v0, p1

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v0, :cond_18

    aget-object v2, p1, v1

    .line 313
    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_15

    .line 314
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_15

    return-object v2

    :cond_15
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_18
    const/4 p0, 0x0

    return-object p0
.end method

.method private static handle(Landroid/content/Intent;)V
    .registers 10

    invoke-static {p0}, Lcom/gen5w/launcher/render/KmFrom;->mine(Landroid/content/Intent;)Z

    move-result v0

    if-nez v0, :km_mine

    return-void

    :km_mine
    invoke-static {p0}, Lcom/gen5w/launcher/ipc/CarPlayFix;->before(Landroid/content/Intent;)V

    if-nez p0, :cond_6

    return-void

    .line 175
    :cond_6
    invoke-virtual {p0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 176
    invoke-virtual {p0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p0

    if-eqz v0, :cond_294

    if-nez p0, :cond_14

    goto/16 :goto_294

    .line 180
    :cond_14
    invoke-static {p0}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->readSimpleExtras(Landroid/os/Bundle;)Ljava/util/Map;

    move-result-object p0

    const-string v1, "com.hkmc.intent.action.hev_update"

    .line 182
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5d

    const-string v0, "hev.widget."

    .line 183
    invoke-static {v0}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->clearPrefix(Ljava/lang/String;)V

    .line 184
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5c

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 185
    sget-object v1, Lcom/gen5w/launcher/ipc/MediaInfoStore;->VALUES:Ljava/util/Map;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "hev.widget."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2d

    :cond_5c
    return-void

    .line 190
    :cond_5d
    invoke-static {v0}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->sourceOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_64

    return-void

    .line 194
    :cond_64
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 195
    sget-object v4, Lcom/gen5w/launcher/ipc/MediaInfoStore;->VALUES:Ljava/util/Map;

    const-string v5, "media.source"

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 196
    sget-object v5, Lcom/gen5w/launcher/ipc/MediaInfoStore;->LAST_SEEN:Ljava/util/Map;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v5, v1, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 197
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_ac

    if-eqz v4, :cond_ac

    const-string v5, "radio"

    .line 198
    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_a8

    invoke-static {v1}, Lcom/gen5w/launcher/render/KmFrom;->sure(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_a8

    const-string v5, "playstate"

    const-string v6, "play_state"

    const-string v7, "play"

    filled-new-array {v5, v6, v7}, [Ljava/lang/String;

    move-result-object v5

    .line 199
    invoke-static {p0, v5}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->firstOf(Ljava/util/Map;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->truthy(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_a8

    .line 200
    invoke-static {v4, v2, v3}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->isStale(Ljava/lang/String;J)Z

    move-result v2

    if-eqz v2, :cond_a6

    goto :goto_a8

    :cond_a6
    const/4 v2, 0x0

    goto :goto_a9

    :cond_a8
    :goto_a8
    const/4 v2, 0x1

    :goto_a9
    if-nez v2, :cond_ac

    return-void

    .line 205
    :cond_ac
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b7

    const-string v2, "media."

    .line 206
    invoke-static {v2}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->clearPrefix(Ljava/lang/String;)V

    .line 208
    :cond_b7
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "media.raw."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->clearPrefix(Ljava/lang/String;)V

    .line 209
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_d8
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_10f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 210
    sget-object v4, Lcom/gen5w/launcher/ipc/MediaInfoStore;->VALUES:Ljava/util/Map;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "media.raw."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v4, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_d8

    .line 212
    :cond_10f
    sget-object v2, Lcom/gen5w/launcher/ipc/MediaInfoStore;->VALUES:Ljava/util/Map;

    const-string v3, "media.source"

    invoke-interface {v2, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "media.title"

    const-string v3, "filename"

    const-string v4, "title_name"

    const-string v5, "title"

    const-string v6, "song_title"

    const-string v7, "song_name"

    const-string v8, "track_name"

    .line 214
    filled-new-array/range {v3 .. v8}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, p0, v3}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->putFirst(Ljava/lang/String;Ljava/util/Map;[Ljava/lang/String;)V

    const-string v2, "media.artist"

    const-string v3, "artist_name"

    const-string v4, "artist"

    .line 215
    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, p0, v3}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->putFirst(Ljava/lang/String;Ljava/util/Map;[Ljava/lang/String;)V

    const-string v2, "media.album"

    const-string v3, "album_name"

    const-string v4, "album"

    .line 216
    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, p0, v3}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->putFirst(Ljava/lang/String;Ljava/util/Map;[Ljava/lang/String;)V

    const-string v2, "media.station"

    const-string v3, "broad_name"

    const-string v4, "channel_name"

    const-string v5, "station_name"

    const-string v6, "ps_name"

    const-string v7, "dab_ps_name"

    const-string v8, "mb_channel_name"

    .line 217
    filled-new-array/range {v3 .. v8}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, p0, v3}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->putFirst(Ljava/lang/String;Ljava/util/Map;[Ljava/lang/String;)V

    const-string v2, "media.freq"

    const-string v3, "frq_total"

    const-string v4, "frequency"

    const-string v5, "freq"

    const-string v6, "frq"

    const-string v7, "channel_no"

    .line 218
    filled-new-array {v3, v4, v5, v6, v7}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, p0, v3}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->putFirst(Ljava/lang/String;Ljava/util/Map;[Ljava/lang/String;)V

    const-string v2, "media.playstate"

    const-string v3, "playstate"

    const-string v4, "play_state"

    const-string v5, "play"

    .line 219
    filled-new-array {v3, v4, v5}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, p0, v3}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->putFirst(Ljava/lang/String;Ljava/util/Map;[Ljava/lang/String;)V

    const-string v2, "media.pos_raw"

    const-string v3, "audio_current_time"

    const-string v4, "current_time"

    const-string v5, "position"

    .line 220
    filled-new-array {v3, v4, v5}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, p0, v3}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->putFirst(Ljava/lang/String;Ljava/util/Map;[Ljava/lang/String;)V

    const-string v2, "media.dur_raw"

    const-string v3, "audio_total_time"

    const-string v4, "total_time"

    const-string v5, "duration"

    .line 221
    filled-new-array {v3, v4, v5}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, p0, v3}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->putFirst(Ljava/lang/String;Ljava/util/Map;[Ljava/lang/String;)V

    const-string v2, "radio"

    .line 222
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    invoke-static {v2}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->updateProgress(Z)V

    const-string v2, "radio"

    .line 223
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1bb

    .line 224
    sget-object v2, Lcom/gen5w/launcher/ipc/MediaInfoStore;->VALUES:Ljava/util/Map;

    const-string v3, "media.freq"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->firstNonEmpty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_1d3

    .line 225
    :cond_1bb
    sget-object v2, Lcom/gen5w/launcher/ipc/MediaInfoStore;->VALUES:Ljava/util/Map;

    const-string v3, "media.artist"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    sget-object v3, Lcom/gen5w/launcher/ipc/MediaInfoStore;->VALUES:Ljava/util/Map;

    const-string v4, "media.album"

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v2, v3}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->firstNonEmpty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_1d3
    if-eqz v2, :cond_1dd

    .line 227
    sget-object v3, Lcom/gen5w/launcher/ipc/MediaInfoStore;->VALUES:Ljava/util/Map;

    const-string v4, "media.sub"

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1e4

    .line 229
    :cond_1dd
    sget-object v2, Lcom/gen5w/launcher/ipc/MediaInfoStore;->VALUES:Ljava/util/Map;

    const-string v3, "media.sub"

    invoke-interface {v2, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_1e4
    const-string v2, "radio"

    .line 232
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_205

    .line 233
    sget-object v2, Lcom/gen5w/launcher/ipc/MediaInfoStore;->VALUES:Ljava/util/Map;

    const-string v3, "media.station"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    sget-object v3, Lcom/gen5w/launcher/ipc/MediaInfoStore;->VALUES:Ljava/util/Map;

    const-string v4, "media.freq"

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v2, v3}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->firstNonEmpty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_21d

    .line 234
    :cond_205
    sget-object v2, Lcom/gen5w/launcher/ipc/MediaInfoStore;->VALUES:Ljava/util/Map;

    const-string v3, "media.title"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    sget-object v3, Lcom/gen5w/launcher/ipc/MediaInfoStore;->VALUES:Ljava/util/Map;

    const-string v4, "media.station"

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v2, v3}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->firstNonEmpty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_21d
    if-eqz v2, :cond_227

    .line 236
    sget-object v3, Lcom/gen5w/launcher/ipc/MediaInfoStore;->VALUES:Ljava/util/Map;

    const-string v4, "media.now"

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_22e

    .line 238
    :cond_227
    sget-object v2, Lcom/gen5w/launcher/ipc/MediaInfoStore;->VALUES:Ljava/util/Map;

    const-string v3, "media.now"

    invoke-interface {v2, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 241
    :goto_22e
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "|"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/gen5w/launcher/ipc/MediaInfoStore;->VALUES:Ljava/util/Map;

    const-string v3, "media.now"

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "|"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/gen5w/launcher/ipc/MediaInfoStore;->VALUES:Ljava/util/Map;

    const-string v3, "media.artist"

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "|"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/gen5w/launcher/ipc/MediaInfoStore;->VALUES:Ljava/util/Map;

    const-string v3, "media.playstate"

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 242
    sget-object v2, Lcom/gen5w/launcher/ipc/MediaInfoStore;->lastLogged:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_293

    .line 243
    sput-object v1, Lcom/gen5w/launcher/ipc/MediaInfoStore;->lastLogged:Ljava/lang/String;

    const-string v1, "Gen5WMedia"

    .line 244
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_293
    return-void

    :cond_294
    :goto_294
    return-void
.end method

.method static isPlaying(Ljava/lang/String;)Z
    .registers 4

    .line 130
    sget-object v0, Lcom/gen5w/launcher/ipc/MediaInfoStore;->VALUES:Ljava/util/Map;

    const-string v1, "media.source"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_e

    return v1

    :cond_e
    const-string v2, "radio"

    .line 134
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3b

    const-string v0, "1"

    .line 135
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_37

    const-string v0, "MUTED"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_37

    sget-object p0, Lcom/gen5w/launcher/ipc/MediaInfoStore;->VALUES:Ljava/util/Map;

    const-string v0, "media.raw.radio.radio_sound_off"

    .line 136
    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->truthy(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_38

    :cond_37
    const/4 v1, 0x1

    :cond_38
    xor-int/lit8 p0, v1, 0x1

    return p0

    .line 139
    :cond_3b
    sget-object p0, Lcom/gen5w/launcher/ipc/MediaInfoStore;->VALUES:Ljava/util/Map;

    const-string v0, "media.playstate"

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->truthy(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static isPlayingNow()Z
    .registers 2

    .line 153
    sget-object v0, Lcom/gen5w/launcher/ipc/MediaInfoStore;->VALUES:Ljava/util/Map;

    const-string v1, "media.playstate"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->truthy(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method static isRadioSource()Z
    .registers 3

    const-string v0, "radio"

    .line 157
    sget-object v1, Lcom/gen5w/launcher/ipc/MediaInfoStore;->VALUES:Ljava/util/Map;

    const-string v2, "media.source"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private static isStale(Ljava/lang/String;J)Z
    .registers 7

    invoke-static {p0}, Lcom/gen5w/launcher/ipc/CarPlayFix;->keepFresh(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x0

    return v0

    .line 307
    :cond_8
    sget-object v0, Lcom/gen5w/launcher/ipc/MediaInfoStore;->LAST_SEEN:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    if-eqz p0, :cond_21

    .line 308
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    sub-long v2, p1, v0

    const-wide/16 p0, 0xfa0

    cmp-long p2, v2, p0

    if-lez p2, :cond_1f

    goto :goto_21

    :cond_1f
    const/4 p0, 0x0

    goto :goto_22

    :cond_21
    :goto_21
    const/4 p0, 0x1

    :goto_22
    return p0
.end method

.method public static lastProjectionSource()Ljava/lang/String;
    .registers 5

    .line 298
    sget-object v0, Lcom/gen5w/launcher/ipc/MediaInfoStore;->LAST_SEEN:Ljava/util/Map;

    const-string v1, "aa"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    .line 299
    sget-object v1, Lcom/gen5w/launcher/ipc/MediaInfoStore;->LAST_SEEN:Ljava/util/Map;

    const-string v2, "carplay"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    if-nez v0, :cond_1a

    if-nez v1, :cond_1a

    const/4 v0, 0x0

    return-object v0

    :cond_1a
    if-nez v1, :cond_1f

    const-string v0, "aa"

    return-object v0

    :cond_1f
    if-nez v0, :cond_24

    const-string v0, "carplay"

    return-object v0

    .line 303
    :cond_24
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    cmp-long v0, v1, v3

    if-lez v0, :cond_33

    const-string v0, "carplay"

    goto :goto_35

    :cond_33
    const-string v0, "aa"

    :goto_35
    return-object v0
.end method

.method public static mergeInto(Ljava/util/Map;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 114
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 115
    :cond_8
    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_36

    .line 116
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "media."

    .line 117
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2a

    const-string v2, "hev.widget."

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_8

    :cond_2a
    sget-object v2, Lcom/gen5w/launcher/ipc/MediaInfoStore;->VALUES:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    .line 118
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_8

    .line 121
    :cond_36
    sget-object v0, Lcom/gen5w/launcher/ipc/MediaInfoStore;->VALUES:Ljava/util/Map;

    invoke-interface {p0, v0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 122
    invoke-static {}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->isRadioSource()Z

    move-result v0

    const-string v1, "media.prev_label"

    if-eqz v0, :cond_46

    const-string v2, "\uc774\uc804 \ucc44\ub110"

    goto :goto_48

    :cond_46
    const-string v2, "\uc774\uc804\uace1"

    .line 123
    :goto_48
    invoke-interface {p0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "media.center_label"

    if-eqz v0, :cond_52

    const-string v2, "\uc74c\uc18c\uac70"

    goto :goto_54

    :cond_52
    const-string v2, "\uc7ac\uc0dd/\uc815\uc9c0"

    .line 124
    :goto_54
    invoke-interface {p0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "media.next_label"

    if-eqz v0, :cond_5e

    const-string v0, "\ub2e4\uc74c \ucc44\ub110"

    goto :goto_60

    :cond_5e
    const-string v0, "\ub2e4\uc74c\uace1"

    .line 125
    :goto_60
    invoke-interface {p0, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "media.playing"

    const-string v1, "audio.muted"

    .line 126
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->isPlaying(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_76

    const-string v1, "1"

    goto :goto_78

    :cond_76
    const-string v1, "0"

    :goto_78
    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static newReceiver()Landroid/content/BroadcastReceiver;
    .registers 1

    .line 85
    new-instance v0, Lcom/gen5w/launcher/ipc/MediaInfoStore$1;

    invoke-direct {v0}, Lcom/gen5w/launcher/ipc/MediaInfoStore$1;-><init>()V

    return-object v0
.end method

.method private static parseLong(Ljava/lang/String;)J
    .registers 5

    const-wide/16 v0, -0x1

    if-nez p0, :cond_5

    return-wide v0

    .line 274
    :cond_5
    :try_start_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2
    :try_end_d
    .catch Ljava/lang/NumberFormatException; {:try_start_5 .. :try_end_d} :catch_e

    return-wide v2

    .line 277
    :catch_e
    :try_start_e
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v2
    :try_end_16
    .catch Ljava/lang/NumberFormatException; {:try_start_e .. :try_end_16} :catch_18

    double-to-long v0, v2

    return-wide v0

    :catch_18
    return-wide v0
.end method

.method private static varargs putFirst(Ljava/lang/String;Ljava/util/Map;[Ljava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;[",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 340
    array-length v0, p2

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v0, :cond_25

    aget-object v2, p2, v1

    .line 341
    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_22

    .line 342
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_22

    const-string v3, "null"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_22

    .line 343
    sget-object p1, Lcom/gen5w/launcher/ipc/MediaInfoStore;->VALUES:Ljava/util/Map;

    invoke-interface {p1, p0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_22
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_25
    return-void
.end method

.method private static readSimpleExtras(Landroid/os/Bundle;)Ljava/util/Map;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Bundle;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 320
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 322
    invoke-virtual {p0}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :cond_f
    :goto_f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    const/16 v5, 0x28

    if-lt v3, v5, :cond_20

    goto :goto_4e

    .line 326
    :cond_20
    invoke-virtual {p0, v4}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 327
    instance-of v6, v5, Ljava/lang/CharSequence;

    if-nez v6, :cond_34

    instance-of v6, v5, Ljava/lang/Number;

    if-nez v6, :cond_34

    instance-of v6, v5, Ljava/lang/Boolean;

    if-nez v6, :cond_34

    instance-of v6, v5, Ljava/lang/Character;

    if-eqz v6, :cond_f

    .line 328
    :cond_34
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 329
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v7, 0xa0

    if-le v6, v7, :cond_48

    .line 330
    invoke-virtual {v5, v2, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 332
    :cond_48
    invoke-interface {v0, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_f

    :cond_4e
    :goto_4e
    return-object v0
.end method

.method public static requestRefresh(Landroid/content/Context;)V
    .registers 8

    .line 99
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 100
    sget-wide v2, Lcom/gen5w/launcher/ipc/MediaInfoStore;->lastRefreshMs:J

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-eqz v6, :cond_17

    sget-wide v2, Lcom/gen5w/launcher/ipc/MediaInfoStore;->lastRefreshMs:J

    sub-long v4, v0, v2

    const-wide/16 v2, 0x2710

    cmp-long v6, v4, v2

    if-gez v6, :cond_17

    return-void

    .line 103
    :cond_17
    sput-wide v0, Lcom/gen5w/launcher/ipc/MediaInfoStore;->lastRefreshMs:J

    .line 105
    :try_start_19
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.hkmc.request.widgetupdate"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 106
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.hkmc.intent.action.request_hev_update"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V
    :try_end_2d
    .catch Ljava/lang/Throwable; {:try_start_19 .. :try_end_2d} :catch_2e

    goto :goto_45

    :catch_2e
    move-exception p0

    const-string v0, "Gen5WMedia"

    .line 108
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "refresh request failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_45
    return-void
.end method

.method public static resolveCarCommand(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    if-eqz p0, :cond_1a

    const-string v0, "media_center"

    .line 165
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 166
    invoke-static {}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->isRadioSource()Z

    move-result p0

    if-eqz p0, :cond_17

    const-string p0, "volume_mute_toggle"

    goto :goto_19

    :cond_17
    const-string p0, "media_play_pause"

    :goto_19
    return-object p0

    :cond_1a
    return-object p0
.end method

.method private static sourceOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    const-string v0, "com.hkmc.audio.btaudio.widgetupdate"

    .line 285
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string p0, "bt"

    return-object p0

    :cond_b
    const-string v0, "com.hkmc.audio.usb.widgetupdate"

    .line 286
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    const-string p0, "usb"

    return-object p0

    :cond_16
    const-string v0, "com.hkmc.radio.widgetupdate"

    .line 287
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3f

    const-string v0, "com.hkmc.radio.dab.widgetupdate"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_27

    goto :goto_3f

    :cond_27
    const-string v0, "com.hkmc.gpmaudio.widgetupdate"

    .line 288
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_32

    const-string p0, "aa"

    return-object p0

    :cond_32
    const-string v0, "com.hkmc.dipoaudio.widgetupdate"

    .line 289
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3d

    const-string p0, "carplay"

    return-object p0

    :cond_3d
    const/4 p0, 0x0

    return-object p0

    :cond_3f
    :goto_3f
    const-string p0, "radio"

    return-object p0
.end method

.method static truthy(Ljava/lang/String;)Z
    .registers 3

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 144
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v1, "1"

    .line 145
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_28

    const-string v1, "true"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_28

    const-string v1, "play"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_28

    const-string v1, "playing"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_29

    :cond_28
    const/4 v0, 0x1

    :cond_29
    return v0
.end method

.method static updateProgress(Z)V
    .registers 11

    .line 250
    sget-object v0, Lcom/gen5w/launcher/ipc/MediaInfoStore;->VALUES:Ljava/util/Map;

    const-string v1, "media.pos_raw"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    .line 251
    sget-object v2, Lcom/gen5w/launcher/ipc/MediaInfoStore;->VALUES:Ljava/util/Map;

    const-string v3, "media.dur_raw"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    if-nez p0, :cond_78

    const-wide/16 v4, 0x0

    cmp-long p0, v2, v4

    if-lez p0, :cond_78

    cmp-long p0, v0, v4

    if-gez p0, :cond_29

    goto :goto_78

    :cond_29
    const-wide/32 v6, 0x8ca0

    cmp-long p0, v2, v6

    if-lez p0, :cond_32

    const/4 p0, 0x1

    goto :goto_33

    :cond_32
    const/4 p0, 0x0

    :goto_33
    const-wide/16 v6, 0x3e8

    if-eqz p0, :cond_38

    .line 258
    div-long/2addr v0, v6

    :cond_38
    if-eqz p0, :cond_3b

    .line 259
    div-long/2addr v2, v6

    :cond_3b
    cmp-long p0, v0, v2

    if-lez p0, :cond_40

    move-wide v0, v2

    .line 261
    :cond_40
    sget-object p0, Lcom/gen5w/launcher/ipc/MediaInfoStore;->VALUES:Ljava/util/Map;

    const-string v8, "media.progress"

    cmp-long v9, v2, v4

    if-nez v9, :cond_49

    goto :goto_4d

    :cond_49
    mul-long v6, v6, v0

    div-long v4, v6, v2

    :goto_4d
    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p0, v8, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 262
    sget-object p0, Lcom/gen5w/launcher/ipc/MediaInfoStore;->VALUES:Ljava/util/Map;

    const-string v4, "media.time"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0, v1}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->clock(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " / "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2, v3}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->clock(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 253
    :cond_78
    :goto_78
    sget-object p0, Lcom/gen5w/launcher/ipc/MediaInfoStore;->VALUES:Ljava/util/Map;

    const-string v0, "media.progress"

    const-string v1, "0"

    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 254
    sget-object p0, Lcom/gen5w/launcher/ipc/MediaInfoStore;->VALUES:Ljava/util/Map;

    const-string v0, "media.time"

    const-string v1, " "

    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

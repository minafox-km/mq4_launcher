.class final Lcom/gen5w/launcher/render/KmTop;
.super Ljava/lang/Object;
.source "KmTop.java"


# static fields
.field private static final BUSY:[Ljava/lang/String;

.field static final HIDE:Ljava/lang/String; = "com.mobis.intent.action.navi_keyboard_hide"

.field static final KEY:Ljava/lang/String; = "navi_strip"

.field static final SHOW:Ljava/lang/String; = "com.mobis.intent.action.navi_keyboard_show"

.field private static final SOCKET:Ljava/lang/String; = "gen5w_launcher_scene"

.field private static volatile asked:J

.field private static reader:Ljava/lang/Thread;

.field private static volatile scene:Ljava/lang/String;

.field private static volatile since:J

.field private static volatile typed:J

.field private static volatile typing:Z


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .prologue
    .line 25
    const/16 v0, 0xc

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "Search"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "Select"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "Result"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "Preview"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "Edit"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "List"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "Detail"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "Poi"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "Point"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "Menu"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "Setting"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "Keyboard"

    aput-object v2, v0, v1

    sput-object v0, Lcom/gen5w/launcher/render/KmTop;->BUSY:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;)V
    .registers 1

    .prologue
    .line 20
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmTop;->follow(Landroid/content/Context;)V

    return-void
.end method

.method private static follow(Landroid/content/Context;)V
    .registers 11

    .prologue
    const/4 v1, 0x0

    .line 136
    new-instance v0, Lcom/gen5w/launcher/render/KmTop$2;

    invoke-direct {v0}, Lcom/gen5w/launcher/render/KmTop$2;-><init>()V

    .line 143
    :try_start_6
    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "com.mobis.intent.action.navi_keyboard_show"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 144
    const-string v3, "com.mobis.intent.action.navi_keyboard_hide"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 145
    invoke-virtual {p0, v0, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_15
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_15} :catch_62

    .line 150
    :cond_15
    :goto_15
    invoke-static {}, Lcom/gen5w/launcher/render/KmTop;->over()Z

    move-result v2

    if-nez v2, :cond_a9

    .line 151
    new-instance v3, Landroid/net/LocalSocket;

    invoke-direct {v3}, Landroid/net/LocalSocket;-><init>()V

    .line 153
    :try_start_20
    new-instance v2, Landroid/net/LocalSocketAddress;

    const-string v4, "gen5w_launcher_scene"

    invoke-direct {v2, v4}, Landroid/net/LocalSocketAddress;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Landroid/net/LocalSocket;->connect(Landroid/net/LocalSocketAddress;)V

    .line 155
    const/16 v2, 0x3e8

    invoke-virtual {v3, v2}, Landroid/net/LocalSocket;->setSoTimeout(I)V

    .line 156
    new-instance v4, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {v3}, Landroid/net/LocalSocket;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    const-string v6, "UTF-8"

    invoke-direct {v2, v5, v6}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    const/16 v5, 0x100

    invoke-direct {v4, v2, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    .line 157
    :cond_41
    :goto_41
    invoke-static {}, Lcom/gen5w/launcher/render/KmTop;->over()Z

    move-result v2

    if-nez v2, :cond_51

    .line 158
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J
    :try_end_4a
    .catch Ljava/lang/Throwable; {:try_start_20 .. :try_end_4a} :catch_8f

    move-result-wide v6

    .line 160
    :try_start_4b
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;
    :try_end_4e
    .catch Ljava/io/IOException; {:try_start_4b .. :try_end_4e} :catch_81
    .catch Ljava/lang/Throwable; {:try_start_4b .. :try_end_4e} :catch_8f

    move-result-object v2

    .line 161
    if-nez v2, :cond_7d

    .line 175
    :cond_51
    :goto_51
    :try_start_51
    invoke-virtual {v3}, Landroid/net/LocalSocket;->close()V
    :try_end_54
    .catch Ljava/lang/Throwable; {:try_start_51 .. :try_end_54} :catch_af

    .line 178
    :goto_54
    sput-object v1, Lcom/gen5w/launcher/render/KmTop;->scene:Ljava/lang/String;

    .line 179
    invoke-static {}, Lcom/gen5w/launcher/render/KmTop;->over()Z

    move-result v2

    if-nez v2, :cond_15

    .line 180
    const-wide/16 v2, 0x3e8

    invoke-static {v2, v3}, Landroid/os/SystemClock;->sleep(J)V

    goto :goto_15

    .line 146
    :catch_62
    move-exception v0

    .line 147
    const-string v2, "KmStrip"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "keys: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    move-object v0, v1

    .line 148
    goto :goto_15

    .line 164
    :cond_7d
    :try_start_7d
    invoke-static {v2}, Lcom/gen5w/launcher/render/KmTop;->line(Ljava/lang/String;)V
    :try_end_80
    .catch Ljava/io/IOException; {:try_start_7d .. :try_end_80} :catch_81
    .catch Ljava/lang/Throwable; {:try_start_7d .. :try_end_80} :catch_8f

    goto :goto_41

    .line 165
    :catch_81
    move-exception v2

    .line 166
    :try_start_82
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    sub-long v6, v8, v6

    const-wide/16 v8, 0x384

    cmp-long v5, v6, v8

    if-gez v5, :cond_41

    .line 167
    throw v2
    :try_end_8f
    .catch Ljava/lang/Throwable; {:try_start_82 .. :try_end_8f} :catch_8f

    .line 171
    :catch_8f
    move-exception v2

    .line 172
    const-string v4, "KmStrip"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, ""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_51

    .line 183
    :cond_a9
    if-eqz v0, :cond_ae

    .line 185
    :try_start_ab
    invoke-virtual {p0, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_ae
    .catch Ljava/lang/Throwable; {:try_start_ab .. :try_end_ae} :catch_b1

    .line 189
    :cond_ae
    :goto_ae
    return-void

    .line 176
    :catch_af
    move-exception v2

    goto :goto_54

    .line 186
    :catch_b1
    move-exception v0

    goto :goto_ae
.end method

.method static free(J)Z
    .registers 8

    .prologue
    const/4 v0, 0x0

    .line 71
    sget-object v1, Lcom/gen5w/launcher/render/KmTop;->scene:Ljava/lang/String;

    .line 72
    sget-boolean v2, Lcom/gen5w/launcher/render/KmTop;->typing:Z

    if-eqz v2, :cond_13

    sget-wide v2, Lcom/gen5w/launcher/render/KmTop;->typed:J

    sub-long v2, p0, v2

    const-wide/32 v4, 0x2bf20

    cmp-long v2, v2, v4

    if-gez v2, :cond_13

    .line 79
    :cond_12
    :goto_12
    return v0

    .line 75
    :cond_13
    if-eqz v1, :cond_20

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_20

    .line 76
    invoke-static {v1}, Lcom/gen5w/launcher/render/KmTop;->map(Ljava/lang/String;)Z

    move-result v0

    goto :goto_12

    .line 79
    :cond_20
    if-nez v1, :cond_2c

    sget-wide v2, Lcom/gen5w/launcher/render/KmTop;->since:J

    sub-long v2, p0, v2

    const-wide/16 v4, 0x5dc

    cmp-long v1, v2, v4

    if-lez v1, :cond_12

    :cond_2c
    sget-wide v2, Lcom/gen5w/launcher/render/KmTop;->typed:J

    const-wide/16 v4, 0x0

    cmp-long v1, v2, v4

    if-eqz v1, :cond_3e

    sget-wide v2, Lcom/gen5w/launcher/render/KmTop;->typed:J

    sub-long v2, p0, v2

    const-wide/16 v4, 0x4e20

    cmp-long v1, v2, v4

    if-lez v1, :cond_12

    :cond_3e
    const/4 v0, 0x1

    goto :goto_12
.end method

.method static hidden(Landroid/content/Context;)Z
    .registers 5

    .prologue
    const/4 v0, 0x1

    .line 50
    invoke-static {p0}, Lcom/gen5w/launcher/render/MusicSource;->rear(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_d

    invoke-static {p0}, Lcom/gen5w/launcher/render/KmTop;->on(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_e

    .line 54
    :cond_d
    :goto_d
    return v0

    .line 53
    :cond_e
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/gen5w/launcher/render/KmTop;->want(Landroid/content/Context;)V

    .line 54
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/gen5w/launcher/render/KmTop;->free(J)Z

    move-result v1

    if-eqz v1, :cond_d

    const/4 v0, 0x0

    goto :goto_d
.end method

.method static line(Ljava/lang/String;)V
    .registers 6

    .prologue
    const/4 v1, 0x0

    .line 91
    const-string v0, "N|"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 107
    :cond_9
    :goto_9
    return-void

    .line 94
    :cond_a
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 95
    sget-object v0, Lcom/gen5w/launcher/render/KmTop;->scene:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 98
    sput-object v2, Lcom/gen5w/launcher/render/KmTop;->scene:Ljava/lang/String;

    .line 99
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_29

    invoke-static {v2}, Lcom/gen5w/launcher/render/KmTop;->map(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5a

    :cond_29
    const/4 v0, 0x1

    .line 100
    :goto_2a
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_34

    if-eqz v0, :cond_34

    .line 101
    sput-boolean v1, Lcom/gen5w/launcher/render/KmTop;->typing:Z

    .line 103
    :cond_34
    const-string v3, "KmStrip"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "navigation shows "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-eqz v0, :cond_5c

    const-string v1, ""

    :goto_49
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    if-nez v0, :cond_9

    .line 105
    invoke-static {}, Lcom/gen5w/launcher/render/NaviStrip;->take()V

    goto :goto_9

    :cond_5a
    move v0, v1

    .line 99
    goto :goto_2a

    .line 103
    :cond_5c
    const-string v1, ": strip away"

    goto :goto_49
.end method

.method static map(Ljava/lang/String;)Z
    .registers 6

    .prologue
    const/4 v0, 0x0

    .line 59
    const-string v1, "Map"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_a

    .line 67
    :cond_9
    :goto_9
    return v0

    .line 62
    :cond_a
    sget-object v2, Lcom/gen5w/launcher/render/KmTop;->BUSY:[Ljava/lang/String;

    array-length v3, v2

    move v1, v0

    :goto_e
    if-ge v1, v3, :cond_1b

    aget-object v4, v2, v1

    .line 63
    invoke-virtual {p0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_9

    .line 62
    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    .line 67
    :cond_1b
    const/4 v0, 0x1

    goto :goto_9
.end method

.method static on(Landroid/content/Context;)Z
    .registers 4

    .prologue
    const/4 v0, 0x1

    .line 37
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmTop;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "navi_strip"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-eqz v1, :cond_e

    :goto_d
    return v0

    :cond_e
    const/4 v0, 0x0

    goto :goto_d
.end method

.method private static declared-synchronized over()Z
    .registers 6

    .prologue
    .line 128
    const-class v1, Lcom/gen5w/launcher/render/KmTop;

    monitor-enter v1

    :try_start_3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sget-wide v4, Lcom/gen5w/launcher/render/KmTop;->asked:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0xfa0

    cmp-long v0, v2, v4

    if-lez v0, :cond_16

    .line 129
    const/4 v0, 0x0

    sput-object v0, Lcom/gen5w/launcher/render/KmTop;->reader:Ljava/lang/Thread;
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_18

    .line 130
    const/4 v0, 0x1

    .line 132
    :goto_14
    monitor-exit v1

    return v0

    :cond_16
    const/4 v0, 0x0

    goto :goto_14

    .line 128
    :catchall_18
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .prologue
    .line 45
    const-string v0, "km_center_ring"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method static set(Landroid/content/Context;Z)V
    .registers 5

    .prologue
    .line 41
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmTop;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "navi_strip"

    if-eqz p1, :cond_15

    const/4 v0, 0x1

    :goto_d
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 42
    return-void

    .line 41
    :cond_15
    const/4 v0, 0x0

    goto :goto_d
.end method

.method static typing(ZJ)V
    .registers 4

    .prologue
    .line 83
    sput-boolean p0, Lcom/gen5w/launcher/render/KmTop;->typing:Z

    .line 84
    sput-wide p1, Lcom/gen5w/launcher/render/KmTop;->typed:J

    .line 85
    if-eqz p0, :cond_9

    .line 86
    invoke-static {}, Lcom/gen5w/launcher/render/NaviStrip;->take()V

    .line 88
    :cond_9
    return-void
.end method

.method private static declared-synchronized want(Landroid/content/Context;)V
    .registers 5

    .prologue
    .line 110
    const-class v1, Lcom/gen5w/launcher/render/KmTop;

    monitor-enter v1

    :try_start_3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sput-wide v2, Lcom/gen5w/launcher/render/KmTop;->asked:J

    .line 111
    sget-object v0, Lcom/gen5w/launcher/render/KmTop;->reader:Ljava/lang/Thread;

    if-nez v0, :cond_2f

    .line 112
    sget-wide v2, Lcom/gen5w/launcher/render/KmTop;->asked:J

    sput-wide v2, Lcom/gen5w/launcher/render/KmTop;->since:J

    .line 113
    const/4 v0, 0x0

    sput-object v0, Lcom/gen5w/launcher/render/KmTop;->scene:Ljava/lang/String;

    .line 114
    const/4 v0, 0x0

    sput-boolean v0, Lcom/gen5w/launcher/render/KmTop;->typing:Z

    .line 115
    const-wide/16 v2, 0x0

    sput-wide v2, Lcom/gen5w/launcher/render/KmTop;->typed:J

    .line 116
    new-instance v0, Lcom/gen5w/launcher/render/KmTop$1;

    const-string v2, "km-top"

    invoke-direct {v0, v2, p0}, Lcom/gen5w/launcher/render/KmTop$1;-><init>(Ljava/lang/String;Landroid/content/Context;)V

    sput-object v0, Lcom/gen5w/launcher/render/KmTop;->reader:Ljava/lang/Thread;

    .line 122
    sget-object v0, Lcom/gen5w/launcher/render/KmTop;->reader:Ljava/lang/Thread;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 123
    sget-object v0, Lcom/gen5w/launcher/render/KmTop;->reader:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_2f
    .catchall {:try_start_3 .. :try_end_2f} :catchall_31

    .line 125
    :cond_2f
    monitor-exit v1

    return-void

    .line 110
    :catchall_31
    move-exception v0

    monitor-exit v1

    throw v0
.end method

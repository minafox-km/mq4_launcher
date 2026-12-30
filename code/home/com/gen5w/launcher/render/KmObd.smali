.class final Lcom/gen5w/launcher/render/KmObd;
.super Ljava/lang/Object;
.source "KmObd.java"


# static fields
.field private static final KEY:Ljava/lang/String; = "obd_link"

.field private static final PORT:I = 0xbad2

.field private static at:J

.field private static turn:I

.field private static wish:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    .line 23
    const-wide/32 v0, -0x186a0

    sput-wide v0, Lcom/gen5w/launcher/render/KmObd;->at:J

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    return-void
.end method

.method static synthetic access$000()I
    .registers 1

    .prologue
    .line 20
    sget v0, Lcom/gen5w/launcher/render/KmObd;->turn:I

    return v0
.end method

.method static synthetic access$100(Landroid/content/Context;)Ljava/io/File;
    .registers 2

    .prologue
    .line 20
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmObd;->file(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$200(I)Ljava/lang/String;
    .registers 2

    .prologue
    .line 20
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmObd;->tell(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static file(Landroid/content/Context;)Ljava/io/File;
    .registers 4

    .prologue
    .line 35
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "km_obd"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method static declared-synchronized on(Landroid/content/Context;Ljava/util/Map;)Z
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x1

    .line 40
    const-class v4, Lcom/gen5w/launcher/render/KmObd;

    monitor-enter v4

    :try_start_5
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sget-wide v6, Lcom/gen5w/launcher/render/KmObd;->at:J

    sub-long/2addr v0, v6

    const-wide/16 v6, 0x1388

    cmp-long v0, v0, v6

    if-gez v0, :cond_16

    .line 41
    sget-boolean v0, Lcom/gen5w/launcher/render/KmObd;->wish:Z
    :try_end_14
    .catchall {:try_start_5 .. :try_end_14} :catchall_60

    .line 51
    :cond_14
    :goto_14
    monitor-exit v4

    return v0

    .line 43
    :cond_16
    :try_start_16
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmObd;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "obd_link"

    const/4 v5, 0x1

    invoke-interface {v0, v1, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_38

    move v1, v2

    .line 44
    :goto_24
    if-eqz p1, :cond_36

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_36

    invoke-static {p0}, Lcom/gen5w/launcher/render/KmObd;->file(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_3a

    :cond_36
    move v0, v1

    .line 45
    goto :goto_14

    :cond_38
    move v1, v3

    .line 43
    goto :goto_24

    .line 47
    :cond_3a
    const-string v0, "disabled"

    const-string v5, "obd"

    invoke-interface {p1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_63

    move v0, v2

    .line 48
    :goto_49
    if-eq v0, v1, :cond_14

    .line 49
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmObd;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    const-string v6, "obd_link"

    if-eqz v0, :cond_65

    move v1, v2

    :goto_58
    invoke-interface {v5, v6, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_5f
    .catchall {:try_start_16 .. :try_end_5f} :catchall_60

    goto :goto_14

    .line 40
    :catchall_60
    move-exception v0

    monitor-exit v4

    throw v0

    :cond_63
    move v0, v3

    .line 47
    goto :goto_49

    :cond_65
    move v1, v3

    .line 49
    goto :goto_58
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .prologue
    .line 31
    const-string v0, "km_center_ring"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method static set(Landroid/content/Context;Z)V
    .registers 11

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 60
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    .line 62
    const-class v4, Lcom/gen5w/launcher/render/KmObd;

    monitor-enter v4

    .line 63
    :try_start_9
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    sput-wide v6, Lcom/gen5w/launcher/render/KmObd;->at:J

    .line 64
    sput-boolean p1, Lcom/gen5w/launcher/render/KmObd;->wish:Z

    .line 65
    sget v0, Lcom/gen5w/launcher/render/KmObd;->turn:I

    add-int/lit8 v5, v0, 0x1

    sput v5, Lcom/gen5w/launcher/render/KmObd;->turn:I

    .line 66
    invoke-static {v3}, Lcom/gen5w/launcher/render/KmObd;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    const-string v7, "obd_link"

    if-eqz p1, :cond_5c

    move v0, v1

    :goto_24
    invoke-interface {v6, v7, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_2b
    .catchall {:try_start_9 .. :try_end_2b} :catchall_7b

    .line 68
    :try_start_2b
    new-instance v6, Ljava/io/FileOutputStream;

    invoke-static {v3}, Lcom/gen5w/launcher/render/KmObd;->file(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-direct {v6, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 69
    if-eqz p1, :cond_5e

    const-string v0, "on\n"

    :goto_38
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/io/FileOutputStream;->write([B)V

    .line 70
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V
    :try_end_42
    .catch Ljava/lang/Throwable; {:try_start_2b .. :try_end_42} :catch_61
    .catchall {:try_start_2b .. :try_end_42} :catchall_7b

    .line 74
    :goto_42
    :try_start_42
    monitor-exit v4
    :try_end_43
    .catchall {:try_start_42 .. :try_end_43} :catchall_7b

    .line 75
    if-eqz p1, :cond_7e

    const-string v0, "OBD \uc5f0\uacb0\uc744 \ucf30\uc5b4\uc694. \uc5b4\ub311\ud130\ub97c \ucc3e\uc544\ubcfc\uac8c\uc694"

    :goto_47
    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 76
    new-instance v0, Lcom/gen5w/launcher/render/KmObd$1;

    const-string v2, "km-obd-switch"

    invoke-direct {v0, v2, v5, v3, p1}, Lcom/gen5w/launcher/render/KmObd$1;-><init>(Ljava/lang/String;ILandroid/content/Context;Z)V

    .line 98
    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 99
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 100
    return-void

    :cond_5c
    move v0, v2

    .line 66
    goto :goto_24

    .line 69
    :cond_5e
    :try_start_5e
    const-string v0, "off\n"
    :try_end_60
    .catch Ljava/lang/Throwable; {:try_start_5e .. :try_end_60} :catch_61
    .catchall {:try_start_5e .. :try_end_60} :catchall_7b

    goto :goto_38

    .line 71
    :catch_61
    move-exception v0

    .line 72
    :try_start_62
    const-string v6, "KmObd"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "wish: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_42

    .line 74
    :catchall_7b
    move-exception v0

    monitor-exit v4
    :try_end_7d
    .catchall {:try_start_62 .. :try_end_7d} :catchall_7b

    throw v0

    .line 75
    :cond_7e
    const-string v0, "OBD \uc5f0\uacb0\uc744 \uaed0\uc5b4\uc694. \ucf24 \ub54c\uae4c\uc9c0 \uc5f0\uacb0\ud558\uc9c0 \uc54a\uc544\uc694"

    goto :goto_47
.end method

.method private static tell(I)Ljava/lang/String;
    .registers 6

    .prologue
    .line 103
    new-instance v1, Ljava/net/Socket;

    invoke-direct {v1}, Ljava/net/Socket;-><init>()V

    .line 105
    :try_start_5
    new-instance v0, Ljava/net/InetSocketAddress;

    const-string v2, "127.0.0.1"

    const v3, 0xbad2

    invoke-direct {v0, v2, v3}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    const/16 v2, 0x190

    invoke-virtual {v1, v0, v2}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    .line 106
    const/16 v0, 0xbb8

    invoke-virtual {v1, v0}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 107
    invoke-virtual {v1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/io/OutputStream;->write(I)V

    .line 108
    invoke-virtual {v1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    .line 109
    invoke-virtual {v1}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 110
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 111
    :goto_30
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    const/16 v4, 0x20

    if-ge v3, v4, :cond_49

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v3

    if-ltz v3, :cond_49

    .line 112
    int-to-char v3, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_42
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_42} :catch_43
    .catchall {:try_start_5 .. :try_end_42} :catchall_57

    goto :goto_30

    .line 115
    :catch_43
    move-exception v0

    .line 116
    const/4 v0, 0x0

    .line 119
    :try_start_45
    invoke-virtual {v1}, Ljava/net/Socket;->close()V
    :try_end_48
    .catch Ljava/lang/Throwable; {:try_start_45 .. :try_end_48} :catch_5c

    .line 116
    :goto_48
    return-object v0

    .line 114
    :cond_49
    :try_start_49
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;
    :try_end_50
    .catch Ljava/lang/Throwable; {:try_start_49 .. :try_end_50} :catch_43
    .catchall {:try_start_49 .. :try_end_50} :catchall_57

    move-result-object v0

    .line 119
    :try_start_51
    invoke-virtual {v1}, Ljava/net/Socket;->close()V
    :try_end_54
    .catch Ljava/lang/Throwable; {:try_start_51 .. :try_end_54} :catch_55

    goto :goto_48

    .line 120
    :catch_55
    move-exception v1

    goto :goto_48

    .line 118
    :catchall_57
    move-exception v0

    .line 119
    :try_start_58
    invoke-virtual {v1}, Ljava/net/Socket;->close()V
    :try_end_5b
    .catch Ljava/lang/Throwable; {:try_start_58 .. :try_end_5b} :catch_5e

    .line 123
    :goto_5b
    throw v0

    .line 120
    :catch_5c
    move-exception v1

    goto :goto_48

    :catch_5e
    move-exception v1

    goto :goto_5b
.end method

.method static words(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .prologue
    .line 56
    if-eqz p0, :cond_c

    const-string v0, "\ub20c\ub7ec\uc11c \ucf1c\uae30"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c

    const-string p0, "OBD \uc5f0\uacb0\uc774 \uaebc\uc838 \uc788\uc5b4\uc694 \u00b7 \ucf24 \ub54c\uae4c\uc9c0 \uc5f0\uacb0\ud558\uc9c0 \uc54a\uc544\uc694"

    :cond_c
    return-object p0
.end method

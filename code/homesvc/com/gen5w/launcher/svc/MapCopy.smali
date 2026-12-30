.class final Lcom/gen5w/launcher/svc/MapCopy;
.super Ljava/lang/Object;
.source "MapCopy.java"


# static fields
.field private static final LEAST:J = 0xf4240L

.field private static final NAME:Ljava/lang/String; = "mq4map2d.pack"

.field private static final SPARE:J = 0xc800000L

.field static dir:Ljava/io/File;

.field static kept:[Ljava/lang/String;

.field static mounts:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .prologue
    .line 20
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/local/tmp/km-map"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/gen5w/launcher/svc/MapCopy;->dir:Ljava/io/File;

    .line 21
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "/data/media/0"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "/data/media"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "/sdcard"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "/storage/emulated/0"

    aput-object v2, v0, v1

    sput-object v0, Lcom/gen5w/launcher/svc/MapCopy;->kept:[Ljava/lang/String;

    .line 22
    const-string v0, "/proc/mounts"

    sput-object v0, Lcom/gen5w/launcher/svc/MapCopy;->mounts:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static copy(Ljava/io/File;Ljava/io/File;)Z
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 90
    invoke-static {}, Lcom/gen5w/launcher/svc/MapCopy;->ready()V

    .line 91
    new-instance v2, Ljava/io/File;

    sget-object v3, Lcom/gen5w/launcher/svc/MapCopy;->dir:Ljava/io/File;

    const-string v4, "mq4map2d.tmp"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 92
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v4

    .line 93
    new-instance v3, Landroid/os/StatFs;

    sget-object v6, Lcom/gen5w/launcher/svc/MapCopy;->dir:Ljava/io/File;

    invoke-virtual {v6}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v3, v6}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    .line 94
    invoke-virtual {v3}, Landroid/os/StatFs;->getAvailableBlocks()I

    move-result v6

    int-to-long v6, v6

    invoke-virtual {v3}, Landroid/os/StatFs;->getBlockSize()I

    move-result v3

    int-to-long v8, v3

    mul-long/2addr v6, v8

    sub-long/2addr v6, v4

    const-wide/32 v8, 0xc800000

    cmp-long v3, v6, v8

    if-gez v3, :cond_3c

    .line 95
    const-string v1, "2D \uc9c0\ub3c4\ub97c \uc800\uc7a5\ud560 \uacf5\uac04\uc774 \ubd80\uc871\ud574\uc694"

    invoke-static {v1}, Lcom/gen5w/launcher/svc/MapCopy;->say(Ljava/lang/String;)V

    .line 96
    const-wide/32 v2, 0x927c0

    invoke-static {v2, v3}, Landroid/os/SystemClock;->sleep(J)V

    .line 126
    :goto_3b
    return v0

    .line 99
    :cond_3c
    const-string v0, "2D \uc9c0\ub3c4\ub97c \ucc28\uc5d0 \uc800\uc7a5\ud558\ub294 \uc911\uc774\uc5d0\uc694. \ub05d\ub0a0 \ub54c\uae4c\uc9c0 USB\ub97c \ube7c\uc9c0 \ub9c8\uc138\uc694"

    invoke-static {v0}, Lcom/gen5w/launcher/svc/MapCopy;->say(Ljava/lang/String;)V

    .line 101
    :try_start_41
    new-instance v0, Ljava/util/zip/CRC32;

    invoke-direct {v0}, Ljava/util/zip/CRC32;-><init>()V

    new-instance v3, Ljava/util/zip/CRC32;

    invoke-direct {v3}, Ljava/util/zip/CRC32;-><init>()V

    .line 102
    const/high16 v6, 0x20000

    new-array v6, v6, [B

    .line 103
    new-instance v7, Ljava/io/FileInputStream;

    invoke-direct {v7, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 104
    new-instance v8, Ljava/io/FileOutputStream;

    invoke-direct {v8, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 105
    const/4 v9, 0x1

    const/4 v10, 0x0

    invoke-virtual {v2, v9, v10}, Ljava/io/File;->setReadable(ZZ)Z
    :try_end_5e
    .catch Ljava/lang/Exception; {:try_start_41 .. :try_end_5e} :catch_75

    .line 107
    :goto_5e
    :try_start_5e
    invoke-virtual {v7, v6}, Ljava/io/FileInputStream;->read([B)I

    move-result v9

    if-lez v9, :cond_7f

    .line 108
    const/4 v10, 0x0

    invoke-virtual {v8, v6, v10, v9}, Ljava/io/FileOutputStream;->write([BII)V

    .line 109
    const/4 v10, 0x0

    invoke-virtual {v0, v6, v10, v9}, Ljava/util/zip/CRC32;->update([BII)V
    :try_end_6c
    .catchall {:try_start_5e .. :try_end_6c} :catchall_6d

    goto :goto_5e

    .line 113
    :catchall_6d
    move-exception v0

    :try_start_6e
    invoke-virtual {v7}, Ljava/io/FileInputStream;->close()V

    .line 114
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V

    .line 115
    throw v0
    :try_end_75
    .catch Ljava/lang/Exception; {:try_start_6e .. :try_end_75} :catch_75

    .line 127
    :catch_75
    move-exception v0

    .line 128
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 129
    const-string v1, "2D \uc9c0\ub3c4\ub97c \uc800\uc7a5\ud558\uc9c0 \ubabb\ud588\uc5b4\uc694. USB\ub97c \ub2e4\uc2dc \uaf42\uc544 \uc8fc\uc138\uc694"

    invoke-static {v1}, Lcom/gen5w/launcher/svc/MapCopy;->say(Ljava/lang/String;)V

    .line 130
    throw v0

    .line 111
    :cond_7f
    :try_start_7f
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v9

    invoke-virtual {v9}, Ljava/io/FileDescriptor;->sync()V
    :try_end_86
    .catchall {:try_start_7f .. :try_end_86} :catchall_6d

    .line 113
    :try_start_86
    invoke-virtual {v7}, Ljava/io/FileInputStream;->close()V

    .line 114
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V

    .line 116
    new-instance v7, Ljava/io/FileInputStream;

    invoke-direct {v7, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_91
    .catch Ljava/lang/Exception; {:try_start_86 .. :try_end_91} :catch_75

    .line 118
    :goto_91
    :try_start_91
    invoke-virtual {v7, v6}, Ljava/io/FileInputStream;->read([B)I

    move-result v8

    if-lez v8, :cond_a1

    const/4 v9, 0x0

    invoke-virtual {v3, v6, v9, v8}, Ljava/util/zip/CRC32;->update([BII)V
    :try_end_9b
    .catchall {:try_start_91 .. :try_end_9b} :catchall_9c

    goto :goto_91

    .line 120
    :catchall_9c
    move-exception v0

    :try_start_9d
    invoke-virtual {v7}, Ljava/io/FileInputStream;->close()V

    .line 121
    throw v0

    .line 120
    :cond_a1
    invoke-virtual {v7}, Ljava/io/FileInputStream;->close()V

    .line 122
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v6

    cmp-long v6, v6, v4

    if-nez v6, :cond_b8

    invoke-virtual {v0}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v6

    invoke-virtual {v3}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v8

    cmp-long v0, v6, v8

    if-eqz v0, :cond_c0

    :cond_b8
    new-instance v0, Ljava/io/IOException;

    const-string v1, "copy differs"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 123
    :cond_c0
    invoke-virtual {v2, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_ce

    new-instance v0, Ljava/io/IOException;

    const-string v1, "no rename"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 124
    :cond_ce
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[map] copied "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, " "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 125
    const-string v0, "2D \uc9c0\ub3c4 \uc800\uc7a5\uc774 \ub05d\ub0ac\uc5b4\uc694. USB\ub97c \ube7c\ub3c4 \ub3fc\uc694"

    invoke-static {v0}, Lcom/gen5w/launcher/svc/MapCopy;->say(Ljava/lang/String;)V
    :try_end_f5
    .catch Ljava/lang/Exception; {:try_start_9d .. :try_end_f5} :catch_75

    move v0, v1

    .line 126
    goto/16 :goto_3b
.end method

.method private static in(Ljava/util/List;)Ljava/io/File;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/io/File;"
        }
    .end annotation

    .prologue
    const/4 v3, 0x0

    .line 76
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_5
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3e

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v1, 0x3

    new-array v5, v1, [Ljava/lang/String;

    const-string v1, "MQ4Home/map2d/mq4map2d.pack"

    aput-object v1, v5, v3

    const/4 v1, 0x1

    const-string v2, "MQ4Home/map2d/k8map2d.pack"

    aput-object v2, v5, v1

    const/4 v1, 0x2

    const-string v2, "K8Home/map2d/k8map2d.pack"

    aput-object v2, v5, v1

    array-length v6, v5

    move v2, v3

    :goto_24
    if-ge v2, v6, :cond_5

    aget-object v7, v5, v2

    .line 77
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0, v7}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v8

    const-wide/32 v10, 0xf4240

    cmp-long v7, v8, v10

    if-lez v7, :cond_3a

    move-object v0, v1

    .line 80
    :goto_39
    return-object v0

    .line 76
    :cond_3a
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_24

    .line 80
    :cond_3e
    const/4 v0, 0x0

    goto :goto_39
.end method

.method static once()Z
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    const/4 v8, 0x2

    const/4 v0, 0x1

    .line 49
    new-instance v2, Ljava/io/File;

    sget-object v3, Lcom/gen5w/launcher/svc/MapCopy;->dir:Ljava/io/File;

    const-string v4, "mq4map2d.pack"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 50
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v4

    const-wide/32 v6, 0xf4240

    cmp-long v3, v4, v6

    if-lez v3, :cond_18

    .line 72
    :cond_17
    :goto_17
    return v0

    .line 51
    :cond_18
    sget-object v3, Lcom/gen5w/launcher/svc/MapCopy;->kept:[Ljava/lang/String;

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-static {v3}, Lcom/gen5w/launcher/svc/MapCopy;->in(Ljava/util/List;)Ljava/io/File;

    move-result-object v3

    .line 52
    if-eqz v3, :cond_65

    .line 53
    invoke-static {}, Lcom/gen5w/launcher/svc/MapCopy;->ready()V

    .line 54
    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/String;

    const-string v5, "ln"

    aput-object v5, v4, v1

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v0

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v8

    invoke-static {v4}, Lcom/gen5w/launcher/svc/MapCopy;->run([Ljava/lang/String;)V

    .line 55
    invoke-virtual {v2, v0, v1}, Ljava/io/File;->setReadable(ZZ)Z

    .line 56
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v4

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v6

    cmp-long v4, v4, v6

    if-nez v4, :cond_65

    .line 57
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[map] linked "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_17

    .line 61
    :cond_65
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 62
    new-instance v4, Ljava/io/BufferedReader;

    new-instance v5, Ljava/io/FileReader;

    sget-object v6, Lcom/gen5w/launcher/svc/MapCopy;->mounts:Ljava/lang/String;

    invoke-direct {v5, v6}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v4, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 64
    :cond_76
    :goto_76
    :try_start_76
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_b8

    .line 65
    const-string v6, " "

    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 66
    array-length v6, v5

    if-le v6, v8, :cond_76

    const/4 v6, 0x1

    aget-object v6, v5, v6

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "usb"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_76

    const/4 v6, 0x2

    aget-object v6, v5, v6

    const-string v7, "tmpfs"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_76

    const/4 v6, 0x2

    aget-object v6, v5, v6

    const-string v7, "usbfs"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_76

    const/4 v6, 0x1

    aget-object v5, v5, v6

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_b2
    .catchall {:try_start_76 .. :try_end_b2} :catchall_b3

    goto :goto_76

    .line 69
    :catchall_b3
    move-exception v0

    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V

    .line 70
    throw v0

    .line 69
    :cond_b8
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V

    .line 71
    invoke-static {v3}, Lcom/gen5w/launcher/svc/MapCopy;->in(Ljava/util/List;)Ljava/io/File;

    move-result-object v3

    .line 72
    if-eqz v3, :cond_c7

    invoke-static {v3, v2}, Lcom/gen5w/launcher/svc/MapCopy;->copy(Ljava/io/File;Ljava/io/File;)Z

    move-result v2

    if-nez v2, :cond_17

    :cond_c7
    move v0, v1

    goto/16 :goto_17
.end method

.method private static ready()V
    .registers 3

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 84
    sget-object v0, Lcom/gen5w/launcher/svc/MapCopy;->dir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 85
    sget-object v0, Lcom/gen5w/launcher/svc/MapCopy;->dir:Ljava/io/File;

    invoke-virtual {v0, v2, v1}, Ljava/io/File;->setReadable(ZZ)Z

    .line 86
    sget-object v0, Lcom/gen5w/launcher/svc/MapCopy;->dir:Ljava/io/File;

    invoke-virtual {v0, v2, v1}, Ljava/io/File;->setExecutable(ZZ)Z

    .line 87
    return-void
.end method

.method private static varargs run([Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 141
    :try_start_0
    new-instance v0, Ljava/lang/ProcessBuilder;

    invoke-direct {v0, p0}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    .line 142
    invoke-virtual {v0}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 143
    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    .line 144
    const/16 v2, 0x200

    new-array v2, v2, [B

    .line 145
    :cond_1d
    invoke-virtual {v1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-gtz v3, :cond_1d

    .line 146
    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I
    :try_end_26
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_26} :catch_27

    .line 150
    :goto_26
    return-void

    .line 147
    :catch_27
    move-exception v0

    .line 148
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[map] "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v3, 0x0

    aget-object v3, p0, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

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

.method private static say(Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 135
    const/16 v0, 0xa

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "am"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "broadcast"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "-a"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "com.hkmc.intent.action.TOAST"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "-e"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "com.hkmc.intent.extra.TOAST_MESSAGE"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    aput-object p0, v0, v1

    const/4 v1, 0x7

    const-string v2, "--ez"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "com.hkmc.intent.extra.TOAST_POPUPSHOWING"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "true"

    aput-object v2, v0, v1

    invoke-static {v0}, Lcom/gen5w/launcher/svc/MapCopy;->run([Ljava/lang/String;)V

    .line 137
    return-void
.end method

.method static start()V
    .registers 3

    .prologue
    const/4 v2, 0x1

    .line 29
    new-instance v0, Lcom/gen5w/launcher/svc/MapCopy$1;

    const-string v1, "km-map-copy"

    invoke-direct {v0, v1}, Lcom/gen5w/launcher/svc/MapCopy$1;-><init>(Ljava/lang/String;)V

    .line 42
    invoke-virtual {v0, v2}, Ljava/lang/Thread;->setPriority(I)V

    .line 43
    invoke-virtual {v0, v2}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 44
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 45
    return-void
.end method

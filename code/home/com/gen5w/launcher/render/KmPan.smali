.class final Lcom/gen5w/launcher/render/KmPan;
.super Ljava/lang/Object;
.source "KmPan.java"


# static fields
.field private static volatile press:I


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .registers 1

    .prologue
    .line 18
    invoke-static {}, Lcom/gen5w/launcher/render/KmPan;->ask()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$100()I
    .registers 1

    .prologue
    .line 18
    sget v0, Lcom/gen5w/launcher/render/KmPan;->press:I

    return v0
.end method

.method static synthetic access$102(I)I
    .registers 1

    .prologue
    .line 18
    sput p0, Lcom/gen5w/launcher/render/KmPan;->press:I

    return p0
.end method

.method static synthetic access$200(Landroid/content/Context;Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 18
    invoke-static {p0, p1}, Lcom/gen5w/launcher/render/KmPan;->say(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private static ask()Ljava/lang/String;
    .registers 5

    .prologue
    .line 84
    new-instance v1, Landroid/net/LocalSocket;

    invoke-direct {v1}, Landroid/net/LocalSocket;-><init>()V

    .line 86
    :try_start_5
    new-instance v0, Landroid/net/LocalSocketAddress;

    const-string v2, "km.pan"

    invoke-direct {v0, v2}, Landroid/net/LocalSocketAddress;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Landroid/net/LocalSocket;->connect(Landroid/net/LocalSocketAddress;)V

    .line 87
    const v0, 0x15f90

    invoke-virtual {v1, v0}, Landroid/net/LocalSocket;->setSoTimeout(I)V

    .line 88
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {v1}, Landroid/net/LocalSocket;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    const-string v4, "UTF-8"

    invoke-direct {v2, v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v0, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;
    :try_end_28
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_28} :catch_2d
    .catchall {:try_start_5 .. :try_end_28} :catchall_3e

    move-result-object v0

    .line 94
    :try_start_29
    invoke-virtual {v1}, Landroid/net/LocalSocket;->close()V
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_29 .. :try_end_2c} :catch_43

    .line 91
    :goto_2c
    return-object v0

    .line 89
    :catch_2d
    move-exception v0

    .line 90
    :try_start_2e
    const-string v2, "KmPan"

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_37
    .catchall {:try_start_2e .. :try_end_37} :catchall_3e

    .line 91
    const/4 v0, 0x0

    .line 94
    :try_start_38
    invoke-virtual {v1}, Landroid/net/LocalSocket;->close()V
    :try_end_3b
    .catch Ljava/lang/Exception; {:try_start_38 .. :try_end_3b} :catch_3c

    goto :goto_2c

    .line 95
    :catch_3c
    move-exception v1

    goto :goto_2c

    .line 93
    :catchall_3e
    move-exception v0

    .line 94
    :try_start_3f
    invoke-virtual {v1}, Landroid/net/LocalSocket;->close()V
    :try_end_42
    .catch Ljava/lang/Exception; {:try_start_3f .. :try_end_42} :catch_45

    .line 98
    :goto_42
    throw v0

    .line 95
    :catch_43
    move-exception v1

    goto :goto_2c

    :catch_45
    move-exception v1

    goto :goto_42
.end method

.method private static off(Landroid/content/Context;)Ljava/io/File;
    .registers 4

    .prologue
    .line 26
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "km_pan_off"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method static on(Landroid/content/Context;)Z
    .registers 2

    .prologue
    .line 30
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmPan;->off(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_c

    const/4 v0, 0x1

    :goto_b
    return v0

    :cond_c
    const/4 v0, 0x0

    goto :goto_b
.end method

.method private static say(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 102
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 103
    return-void
.end method

.method static set(Landroid/content/Context;Z)V
    .registers 7

    .prologue
    const/4 v1, 0x1

    .line 34
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    .line 35
    invoke-static {v3}, Lcom/gen5w/launcher/render/KmPan;->on(Landroid/content/Context;)Z

    move-result v0

    if-ne v0, p1, :cond_21

    move v0, v1

    .line 37
    :goto_c
    if-eqz p1, :cond_23

    .line 38
    :try_start_e
    invoke-static {v3}, Lcom/gen5w/launcher/render/KmPan;->off(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->delete()Z
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_15} :catch_30

    .line 45
    :goto_15
    invoke-static {v3}, Lcom/gen5w/launcher/render/KmPan;->on(Landroid/content/Context;)Z

    move-result v2

    if-eq v2, p1, :cond_3b

    .line 46
    const-string v0, "\ubc14\uafb8\uc9c0 \ubabb\ud588\uc5b4\uc694. \ub2e4\uc2dc \ub20c\ub7ec \uc8fc\uc138\uc694"

    invoke-static {v3, v0}, Lcom/gen5w/launcher/render/KmPan;->say(Landroid/content/Context;Ljava/lang/String;)V

    .line 71
    :cond_20
    :goto_20
    return-void

    .line 35
    :cond_21
    const/4 v0, 0x0

    goto :goto_c

    .line 40
    :cond_23
    :try_start_23
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-static {v3}, Lcom/gen5w/launcher/render/KmPan;->off(Landroid/content/Context;)Ljava/io/File;

    move-result-object v4

    invoke-direct {v2, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_2f
    .catch Ljava/lang/Exception; {:try_start_23 .. :try_end_2f} :catch_30

    goto :goto_15

    .line 42
    :catch_30
    move-exception v2

    .line 43
    const-string v4, "KmPan"

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_15

    .line 49
    :cond_3b
    if-eqz v0, :cond_41

    sget v0, Lcom/gen5w/launcher/render/KmPan;->press:I

    if-nez v0, :cond_20

    .line 52
    :cond_41
    sget v0, Lcom/gen5w/launcher/render/KmPan;->press:I

    add-int/lit8 v2, v0, 0x1

    sput v2, Lcom/gen5w/launcher/render/KmPan;->press:I

    .line 53
    if-eqz p1, :cond_5c

    const-string v0, "\ube14\ub8e8\ud22c\uc2a4 \ud14c\ub354\ub9c1 \uc571\uc744 \ucf1c\ub294 \uc911\uc774\uc5d0\uc694"

    :goto_4b
    invoke-static {v3, v0}, Lcom/gen5w/launcher/render/KmPan;->say(Landroid/content/Context;Ljava/lang/String;)V

    .line 54
    new-instance v0, Lcom/gen5w/launcher/render/KmPan$1;

    const-string v4, "km-pan"

    invoke-direct {v0, v4, v2, v3, p1}, Lcom/gen5w/launcher/render/KmPan$1;-><init>(Ljava/lang/String;ILandroid/content/Context;Z)V

    .line 69
    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 70
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    goto :goto_20

    .line 53
    :cond_5c
    const-string v0, "\ube14\ub8e8\ud22c\uc2a4 \ud14c\ub354\ub9c1 \uc571\uc744 \ub044\ub294 \uc911\uc774\uc5d0\uc694"

    goto :goto_4b
.end method

.method static words(Ljava/lang/String;Z)Ljava/lang/String;
    .registers 3

    .prologue
    .line 74
    const-string v0, "none"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 75
    const-string v0, "\ube14\ub8e8\ud22c\uc2a4 \ud14c\ub354\ub9c1 \uc571\uc774 \uc124\uce58\ub3fc \uc788\uc9c0 \uc54a\uc544\uc694"

    .line 80
    :goto_a
    return-object v0

    .line 77
    :cond_b
    if-eqz p1, :cond_1a

    const-string v0, "on"

    :goto_f
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    .line 78
    if-eqz p1, :cond_1d

    const-string v0, "\ube14\ub8e8\ud22c\uc2a4 \ud14c\ub354\ub9c1 \uc571\uc744 \ucf30\uc5b4\uc694"

    goto :goto_a

    .line 77
    :cond_1a
    const-string v0, "off"

    goto :goto_f

    .line 78
    :cond_1d
    const-string v0, "\ube14\ub8e8\ud22c\uc2a4 \ud14c\ub354\ub9c1 \uc571\uc744 \uaed0\uc5b4\uc694"

    goto :goto_a

    .line 80
    :cond_20
    if-eqz p1, :cond_25

    const-string v0, "\uc9c0\uae08\uc740 \ucf1c\uc9c0 \ubabb\ud588\uc5b4\uc694. \ub9ac\uc14b\ud558\uba74 \ucf1c\uc838\uc694"

    goto :goto_a

    :cond_25
    const-string v0, "\uc9c0\uae08\uc740 \ub044\uc9c0 \ubabb\ud588\uc5b4\uc694. \ub9ac\uc14b\ud558\uba74 \uaebc\uc838\uc694"

    goto :goto_a
.end method

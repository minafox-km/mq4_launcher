.class final Lcom/gen5w/launcher/render/KmSoon;
.super Ljava/lang/Object;
.source "KmSoon.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    return-void
.end method

.method static on(Landroid/content/Context;)Z
    .registers 4

    .prologue
    .line 13
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "km_fast_off"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_13

    const/4 v0, 0x1

    :goto_12
    return v0

    :cond_13
    const/4 v0, 0x0

    goto :goto_12
.end method

.method static set(Landroid/content/Context;Z)V
    .registers 6

    .prologue
    .line 17
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "km_fast_off"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 18
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "km_fast_on"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 19
    if-eqz p1, :cond_22

    .line 20
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 21
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 22
    invoke-static {v1}, Lcom/gen5w/launcher/render/KmSoon;->touch(Ljava/io/File;)V

    .line 26
    :goto_21
    return-void

    .line 24
    :cond_22
    invoke-static {v0}, Lcom/gen5w/launcher/render/KmSoon;->touch(Ljava/io/File;)V

    goto :goto_21
.end method

.method private static touch(Ljava/io/File;)V
    .registers 3

    .prologue
    .line 30
    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_8} :catch_9

    .line 34
    :goto_8
    return-void

    .line 31
    :catch_9
    move-exception v0

    .line 32
    const-string v1, "KmSoon"

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_8
.end method

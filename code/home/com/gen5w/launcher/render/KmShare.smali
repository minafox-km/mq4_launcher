.class final Lcom/gen5w/launcher/render/KmShare;
.super Ljava/lang/Object;
.source "KmShare.java"


# static fields
.field static final NAME:Ljava/lang/String; = "km_share.xml"

.field private static last:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 9
    const/4 v0, -0x1

    sput v0, Lcom/gen5w/launcher/render/KmShare;->last:I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    return-void
.end method

.method static declared-synchronized map(Landroid/content/Context;)V
    .registers 10

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 16
    const-class v2, Lcom/gen5w/launcher/render/KmShare;

    monitor-enter v2

    :try_start_5
    const-string v3, "km_center_ring"

    const/4 v4, 0x0

    invoke-virtual {p0, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "map_kind"

    const/4 v5, 0x0

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 17
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmZoom;->step(Landroid/content/Context;)I

    move-result v4

    .line 18
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmStock;->auto(Landroid/content/Context;)Z

    move-result v5

    if-eqz v5, :cond_30

    .line 19
    :goto_1d
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmPaint;->say(Landroid/content/Context;)I

    move-result v1

    .line 20
    mul-int/lit16 v5, v1, 0x3e8

    mul-int/lit8 v6, v0, 0x64

    add-int/2addr v5, v6

    mul-int/lit8 v6, v3, 0xa

    add-int/2addr v5, v6

    add-int/2addr v5, v4

    .line 21
    sget v6, Lcom/gen5w/launcher/render/KmShare;->last:I
    :try_end_2c
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_2c} :catch_7f
    .catchall {:try_start_5 .. :try_end_2c} :catchall_99

    if-ne v5, v6, :cond_32

    .line 34
    :goto_2e
    monitor-exit v2

    return-void

    :cond_30
    move v0, v1

    .line 18
    goto :goto_1d

    .line 24
    :cond_32
    :try_start_32
    const-string v6, "km_share.xml"

    const/4 v7, 0x1

    invoke-virtual {p0, v6, v7}, Landroid/content/Context;->openFileOutput(Ljava/lang/String;I)Ljava/io/FileOutputStream;
    :try_end_38
    .catch Ljava/lang/Throwable; {:try_start_32 .. :try_end_38} :catch_7f
    .catchall {:try_start_32 .. :try_end_38} :catchall_99

    move-result-object v6

    .line 26
    :try_start_39
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "<map>\n    <int name=\"map_kind\" value=\""

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, "\" />\n    <int name=\"map_zoom\" value=\""

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\" />\n    <int name=\"map_guide\" value=\""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\" />\n    <int name=\"map_paint\" value=\""

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\" />\n</map>\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UTF-8"

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_79
    .catchall {:try_start_39 .. :try_end_79} :catchall_9c

    .line 28
    :try_start_79
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V

    .line 30
    sput v5, Lcom/gen5w/launcher/render/KmShare;->last:I
    :try_end_7e
    .catch Ljava/lang/Throwable; {:try_start_79 .. :try_end_7e} :catch_7f
    .catchall {:try_start_79 .. :try_end_7e} :catchall_99

    goto :goto_2e

    .line 31
    :catch_7f
    move-exception v0

    .line 32
    :try_start_80
    const-string v1, "KmShare"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "map: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_98
    .catchall {:try_start_80 .. :try_end_98} :catchall_99

    goto :goto_2e

    .line 16
    :catchall_99
    move-exception v0

    monitor-exit v2

    throw v0

    .line 28
    :catchall_9c
    move-exception v0

    :try_start_9d
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V

    .line 29
    throw v0
    :try_end_a1
    .catch Ljava/lang/Throwable; {:try_start_9d .. :try_end_a1} :catch_7f
    .catchall {:try_start_9d .. :try_end_a1} :catchall_99
.end method

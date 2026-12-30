.class public final Lcom/gen5w/launcher/render/ThemePackLoader;
.super Ljava/lang/Object;
.source "ThemePackLoader.java"


# static fields
.field public static final BUILT_IN_DIR:Ljava/lang/String; = "packs/mq4"

.field public static final BUILT_IN_ONLY:Z = true

.field public static final DEFAULT_LAYOUT_ASSET:Ljava/lang/String; = "packs/mq4/layout.json"

.field public static final PACK_PREF_SOURCE:Ljava/lang/String; = "theme_pack_source"

.field private static final USB_PREVIEW_DIRS:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const-string v0, "/storage/usb0/Gen5WLauncher/pack"

    const-string v1, "/storage/usb1/Gen5WLauncher/pack"

    const-string v2, "/storage/usb2/Gen5WLauncher/pack"

    .line 31
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/render/ThemePackLoader;->USB_PREVIEW_DIRS:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static buildEmergencyPack()Lcom/gen5w/launcher/model/ThemePack;
    .registers 3

    .line 127
    new-instance v0, Lcom/gen5w/launcher/model/ThemePack;

    invoke-direct {v0}, Lcom/gen5w/launcher/model/ThemePack;-><init>()V

    const-string v1, "emergency-fallback"

    .line 128
    iput-object v1, v0, Lcom/gen5w/launcher/model/ThemePack;->sourceLabel:Ljava/lang/String;

    .line 129
    iget-object v1, v0, Lcom/gen5w/launcher/model/ThemePack;->root:Lcom/gen5w/launcher/model/PanelSpec;

    const-string v2, "flex_col"

    iput-object v2, v1, Lcom/gen5w/launcher/model/PanelSpec;->layout:Ljava/lang/String;

    .line 130
    iget-object v1, v0, Lcom/gen5w/launcher/model/ThemePack;->root:Lcom/gen5w/launcher/model/PanelSpec;

    const/4 v2, 0x4

    new-array v2, v2, [I

    fill-array-data v2, :array_1a

    iput-object v2, v1, Lcom/gen5w/launcher/model/PanelSpec;->paddingPx:[I

    return-object v0

    :array_1a
    .array-data 4
        0x18
        0x18
        0x18
        0x18
    .end array-data
.end method

.method public static findUsbPreviewDir()Ljava/io/File;
    .registers 6

    .line 81
    sget-object v0, Lcom/gen5w/launcher/render/ThemePackLoader;->USB_PREVIEW_DIRS:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v1, :cond_24

    aget-object v3, v0, v2

    .line 82
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 83
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_21

    new-instance v3, Ljava/io/File;

    const-string v5, "layout.json"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_21

    return-object v4

    :cond_21
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_24
    const/4 v0, 0x0

    return-object v0
.end method

.method public static findUsbPreviewDir(Landroid/content/Context;)Ljava/io/File;
    .registers 3

    if-eqz p0, :cond_3c

    const-string v0, "gen5w_launcher_prefs"

    const/4 v1, 0x0

    .line 68
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "usb_preview_path"

    const-string v1, ""

    .line 69
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_3c

    const-string v0, "/storage/usb"

    .line 70
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3c

    const-string v0, ".."

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3c

    .line 71
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 72
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result p0

    if-eqz p0, :cond_3c

    new-instance p0, Ljava/io/File;

    const-string v1, "layout.json"

    invoke-direct {p0, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_3c

    return-object v0

    .line 77
    :cond_3c
    invoke-static {}, Lcom/gen5w/launcher/render/ThemePackLoader;->findUsbPreviewDir()Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method public static load(Landroid/content/Context;Ljava/lang/String;)Lcom/gen5w/launcher/model/ThemePack;
    .registers 4

    const-string p1, "default"

    const-string v0, "usb"

    .line 43
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 44
    invoke-static {p0}, Lcom/gen5w/launcher/render/ThemePackLoader;->tryLoadUsbPreview(Landroid/content/Context;)Lcom/gen5w/launcher/model/ThemePack;

    move-result-object v0

    if-eqz v0, :cond_11

    return-object v0

    :cond_11
    const-string v0, "default"

    .line 49
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3b

    .line 50
    invoke-static {p0}, Lcom/gen5w/launcher/render/ThemePackManager;->resolveActiveInternalDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_3b

    .line 52
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "installed:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/gen5w/launcher/render/ThemePackLoader;->tryLoadDirectory(Ljava/io/File;Ljava/lang/String;)Lcom/gen5w/launcher/model/ThemePack;

    move-result-object p1

    if-eqz p1, :cond_3b

    return-object p1

    .line 59
    :cond_3b
    :try_start_3b
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string p1, "packs/mq4/layout.json"

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    invoke-static {p0}, Lcom/gen5w/launcher/render/ThemePackLoader;->readStreamText(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "bundled:default"

    const-string v0, ""

    .line 60
    invoke-static {p0, p1, v0}, Lcom/gen5w/launcher/model/ThemePack;->fromJson(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/model/ThemePack;

    move-result-object p0
    :try_end_51
    .catch Ljava/lang/Throwable; {:try_start_3b .. :try_end_51} :catch_52

    return-object p0

    .line 62
    :catch_52
    invoke-static {}, Lcom/gen5w/launcher/render/ThemePackLoader;->buildEmergencyPack()Lcom/gen5w/launcher/model/ThemePack;

    move-result-object p0

    return-object p0
.end method

.method private static readStreamText(Ljava/io/InputStream;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 114
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x2000

    .line 115
    new-array v1, v1, [B

    .line 117
    :goto_9
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_14

    const/4 v3, 0x0

    .line 118
    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_9

    :cond_14
    const-string v1, "UTF-8"

    .line 120
    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_1a
    .catchall {:try_start_0 .. :try_end_1a} :catchall_1e

    .line 122
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    return-object v0

    :catchall_1e
    move-exception v0

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 123
    throw v0
.end method

.method private static tryLoadDirectory(Ljava/io/File;Ljava/lang/String;)Lcom/gen5w/launcher/model/ThemePack;
    .registers 6

    const/4 v0, 0x0

    if-eqz p0, :cond_4a

    .line 96
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_a

    goto :goto_4a

    .line 99
    :cond_a
    new-instance v1, Ljava/io/File;

    const-string v2, "layout.json"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 100
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_18

    return-object v0

    .line 104
    :cond_18
    :try_start_18
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-static {v2}, Lcom/gen5w/launcher/render/ThemePackLoader;->readStreamText(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v1

    .line 105
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, p1, v2}, Lcom/gen5w/launcher/model/ThemePack;->fromJson(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/model/ThemePack;

    move-result-object p1
    :try_end_29
    .catch Ljava/lang/Throwable; {:try_start_18 .. :try_end_29} :catch_2a

    return-object p1

    :catch_2a
    move-exception p1

    .line 107
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[Gen5WLauncher] failed loading ThemePack from "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ": "

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-object v0

    :cond_4a
    :goto_4a
    return-object v0
.end method

.method private static tryLoadUsbPreview(Landroid/content/Context;)Lcom/gen5w/launcher/model/ThemePack;
    .registers 3

    .line 91
    invoke-static {p0}, Lcom/gen5w/launcher/render/ThemePackLoader;->findUsbPreviewDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_8

    const/4 p0, 0x0

    goto :goto_21

    .line 92
    :cond_8
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "usb:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ThemePackLoader;->tryLoadDirectory(Ljava/io/File;Ljava/lang/String;)Lcom/gen5w/launcher/model/ThemePack;

    move-result-object p0

    :goto_21
    return-object p0
.end method

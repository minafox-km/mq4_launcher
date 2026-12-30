.class public final Lcom/gen5w/launcher/render/ThemePackManager;
.super Ljava/lang/Object;
.source "ThemePackManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;,
        Lcom/gen5w/launcher/render/ThemePackManager$SourceType;
    }
.end annotation


# static fields
.field public static final BUNDLED_ID:Ljava/lang/String; = "bundled:default"

.field public static final PREF_ACTIVE_PACK_ID:Ljava/lang/String; = "active_pack_id"

.field public static final PREF_BG_OVERRIDE:Ljava/lang/String; = "bg_override"

.field public static final PREF_NAME:Ljava/lang/String; = "gen5w_launcher_prefs"

.field public static final PREF_PACK_CHANGE_SEQ:Ljava/lang/String; = "pack_change_seq"

.field public static final PREF_USB_PREVIEW_PATH:Ljava/lang/String; = "usb_preview_path"

.field public static final STORE_META_FILE:Ljava/lang/String; = ".store_meta.json"

.field private static final USB_ROOTS:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const-string v0, "/storage/usb0/Gen5WLauncher"

    const-string v1, "/storage/usb1/Gen5WLauncher"

    const-string v2, "/storage/usb2/Gen5WLauncher"

    .line 40
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/render/ThemePackManager;->USB_ROOTS:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static bumpChangeSeq(Landroid/content/Context;)V
    .registers 3

    const-string v0, "gen5w_launcher_prefs"

    const/4 v1, 0x0

    .line 365
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "pack_change_seq"

    .line 366
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    .line 367
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "pack_change_seq"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private static copyDirectorySafe(Ljava/io/File;Ljava/io/File;Ljava/lang/String;I[J)V
    .registers 27
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v1, p1

    move/from16 v2, p3

    move-object/from16 v3, p4

    const/16 v4, 0x8

    if-gt v2, v4, :cond_11d

    if-eqz p0, :cond_11d

    .line 493
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-nez v5, :cond_14

    goto/16 :goto_11d

    .line 496
    :cond_14
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_37

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->mkdirs()Z

    move-result v5

    if-nez v5, :cond_37

    .line 497
    new-instance v2, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Cannot create dir: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 499
    :cond_37
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v4

    if-nez v4, :cond_3e

    return-void

    :cond_3e
    const/16 v5, 0x4000

    .line 503
    new-array v5, v5, [B

    .line 504
    array-length v6, v4

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_45
    if-ge v8, v6, :cond_11c

    aget-object v9, v4, v8

    .line 505
    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    const-string v11, "."

    .line 506
    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_112

    const-string v11, ".."

    invoke-virtual {v10, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_5f

    goto/16 :goto_112

    .line 509
    :cond_5f
    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_6f

    goto/16 :goto_112

    .line 512
    :cond_6f
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_79

    move-object/from16 v12, p2

    move-object v11, v10

    goto :goto_8f

    :cond_79
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v12, p2

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, "/"

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 513
    :goto_8f
    invoke-static {v11}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->shouldSkipJunkFile(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_97

    goto/16 :goto_114

    .line 516
    :cond_97
    new-instance v13, Ljava/io/File;

    invoke-direct {v13, v1, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 517
    invoke-virtual {v9}, Ljava/io/File;->isDirectory()Z

    move-result v10

    const/4 v14, 0x1

    if-eqz v10, :cond_a9

    add-int/lit8 v10, v2, 0x1

    .line 518
    invoke-static {v9, v13, v11, v10, v3}, Lcom/gen5w/launcher/render/ThemePackManager;->copyDirectorySafe(Ljava/io/File;Ljava/io/File;Ljava/lang/String;I[J)V

    goto :goto_114

    .line 519
    :cond_a9
    invoke-virtual {v9}, Ljava/io/File;->isFile()Z

    move-result v10

    if-eqz v10, :cond_114

    .line 520
    aget-wide v15, v3, v7

    const-wide/16 v17, 0x1

    add-long v19, v15, v17

    aput-wide v19, v3, v7

    .line 521
    aget-wide v15, v3, v7

    const-wide/16 v17, 0x9c4

    cmp-long v10, v15, v17

    if-lez v10, :cond_c7

    .line 522
    new-instance v1, Ljava/lang/SecurityException;

    const-string v2, "USB theme folder exceeds max 2500 files."

    invoke-direct {v1, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_c7
    move/from16 v21, v8

    .line 524
    invoke-virtual {v9}, Ljava/io/File;->length()J

    move-result-wide v7

    .line 525
    aget-wide v15, v3, v14

    add-long v17, v15, v7

    aput-wide v17, v3, v14

    .line 526
    aget-wide v14, v3, v14

    const-wide/32 v16, 0x9600000

    cmp-long v10, v14, v16

    if-lez v10, :cond_e4

    .line 527
    new-instance v1, Ljava/lang/SecurityException;

    const-string v2, "USB theme folder exceeds 150 MB total safety cap."

    invoke-direct {v1, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 529
    :cond_e4
    new-instance v10, Ljava/io/FileInputStream;

    invoke-direct {v10, v9}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-static {v11, v10, v7, v8}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->validateFolderFileAllowed(Ljava/lang/String;Ljava/io/InputStream;J)V

    .line 530
    new-instance v7, Ljava/io/FileInputStream;

    invoke-direct {v7, v9}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 531
    new-instance v8, Ljava/io/FileOutputStream;

    invoke-direct {v8, v13}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 534
    :goto_f6
    :try_start_f6
    invoke-virtual {v7, v5}, Ljava/io/FileInputStream;->read([B)I

    move-result v9

    if-lez v9, :cond_101

    const/4 v10, 0x0

    .line 535
    invoke-virtual {v8, v5, v10, v9}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_100
    .catchall {:try_start_f6 .. :try_end_100} :catchall_109

    goto :goto_f6

    :cond_101
    const/4 v10, 0x0

    .line 538
    invoke-virtual {v7}, Ljava/io/FileInputStream;->close()V

    .line 539
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V

    goto :goto_117

    :catchall_109
    move-exception v0

    move-object v1, v0

    .line 538
    invoke-virtual {v7}, Ljava/io/FileInputStream;->close()V

    .line 539
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V

    .line 540
    throw v1

    :cond_112
    :goto_112
    move-object/from16 v12, p2

    :cond_114
    :goto_114
    move/from16 v21, v8

    const/4 v10, 0x0

    :goto_117
    add-int/lit8 v8, v21, 0x1

    const/4 v7, 0x0

    goto/16 :goto_45

    :cond_11c
    return-void

    :cond_11d
    :goto_11d
    return-void
.end method

.method public static deleteInstalledPack(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 6

    const/4 v0, 0x0

    if-eqz p1, :cond_57

    const-string v1, "bundled:default"

    .line 346
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_57

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_16

    goto :goto_57

    .line 349
    :cond_16
    invoke-static {p1}, Lcom/gen5w/launcher/render/ThemePackManager;->sanitizeId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 350
    new-instance v2, Ljava/io/File;

    invoke-static {p0}, Lcom/gen5w/launcher/render/ThemePackManager;->getInternalPacksRoot(Landroid/content/Context;)Ljava/io/File;

    move-result-object v3

    invoke-direct {v2, v3, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 351
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-nez v3, :cond_2a

    return v0

    .line 354
    :cond_2a
    invoke-static {p0}, Lcom/gen5w/launcher/render/ThemePackManager;->getActivePackId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/gen5w/launcher/render/ThemePackManager;->sanitizeId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_42

    invoke-static {p0}, Lcom/gen5w/launcher/render/ThemePackManager;->getActivePackId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_43

    :cond_42
    const/4 v0, 0x1

    .line 355
    :cond_43
    invoke-static {v2}, Lcom/gen5w/launcher/render/ThemePackManager;->deleteTree(Ljava/io/File;)Z

    move-result p1

    if-eqz v0, :cond_51

    const-string v0, "bundled:default"

    const-string v1, "auto"

    .line 357
    invoke-static {p0, v0, v1}, Lcom/gen5w/launcher/render/ThemePackManager;->setActivePack(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_56

    :cond_51
    if-eqz p1, :cond_56

    .line 359
    invoke-static {p0}, Lcom/gen5w/launcher/render/ThemePackManager;->bumpChangeSeq(Landroid/content/Context;)V

    :cond_56
    :goto_56
    return p1

    :cond_57
    :goto_57
    return v0
.end method

.method private static deleteTree(Ljava/io/File;)Z
    .registers 5

    const/4 v0, 0x0

    if-eqz p0, :cond_26

    .line 546
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_a

    goto :goto_26

    .line 549
    :cond_a
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_21

    .line 550
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_21

    .line 552
    array-length v2, v1

    :goto_17
    if-ge v0, v2, :cond_21

    aget-object v3, v1, v0

    .line 553
    invoke-static {v3}, Lcom/gen5w/launcher/render/ThemePackManager;->deleteTree(Ljava/io/File;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_17

    .line 557
    :cond_21
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result p0

    return p0

    :cond_26
    :goto_26
    return v0
.end method

.method public static discoverAllPacks(Landroid/content/Context;)Ljava/util/List;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;",
            ">;"
        }
    .end annotation

    .line 202
    invoke-static {p0}, Lcom/gen5w/launcher/render/ThemePackManager;->discoverInstalledOnly(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    const-string v1, "gen5w_launcher_prefs"

    const/4 v2, 0x0

    .line 203
    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v3, "theme_pack_source"

    const-string v4, "auto"

    .line 204
    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "usb"

    .line 205
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-static {p0}, Lcom/gen5w/launcher/render/ThemePackLoader;->findUsbPreviewDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    goto :goto_21

    :cond_20
    const/4 p0, 0x0

    .line 208
    :goto_21
    sget-object v1, Lcom/gen5w/launcher/render/ThemePackManager;->USB_ROOTS:[Ljava/lang/String;

    array-length v3, v1

    const/4 v4, 0x0

    :goto_25
    if-ge v4, v3, :cond_d4

    aget-object v5, v1, v4

    .line 209
    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 210
    invoke-virtual {v6}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-nez v5, :cond_36

    goto/16 :goto_d0

    .line 212
    :cond_36
    new-instance v5, Ljava/io/File;

    const-string v7, "pack"

    invoke-direct {v5, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 213
    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v7

    const/4 v8, 0x1

    if-eqz v7, :cond_6f

    new-instance v7, Ljava/io/File;

    const-string v9, "layout.json"

    invoke-direct {v7, v5, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v7

    if-eqz v7, :cond_6f

    if-eqz p0, :cond_63

    .line 214
    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_63

    const/4 v7, 0x1

    goto :goto_64

    :cond_63
    const/4 v7, 0x0

    .line 215
    :goto_64
    sget-object v9, Lcom/gen5w/launcher/render/ThemePackManager$SourceType;->USB:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    invoke-static {v5, v9, v7}, Lcom/gen5w/launcher/render/ThemePackManager;->inspectDirectory(Ljava/io/File;Lcom/gen5w/launcher/render/ThemePackManager$SourceType;Z)Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;

    move-result-object v5

    if-eqz v5, :cond_6f

    .line 216
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 219
    :cond_6f
    invoke-static {v6, v0}, Lcom/gen5w/launcher/render/ThemePackManager;->scanZipFilesInDir(Ljava/io/File;Ljava/util/List;)V

    .line 221
    new-instance v5, Ljava/io/File;

    const-string v7, "packs"

    invoke-direct {v5, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 222
    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-eqz v6, :cond_d0

    .line 223
    invoke-virtual {v5}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v5

    if-eqz v5, :cond_d0

    .line 225
    invoke-static {v5}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 226
    array-length v6, v5

    const/4 v7, 0x0

    :goto_8a
    if-ge v7, v6, :cond_d0

    aget-object v9, v5, v7

    .line 227
    invoke-virtual {v9}, Ljava/io/File;->isDirectory()Z

    move-result v10

    if-eqz v10, :cond_c0

    new-instance v10, Ljava/io/File;

    const-string v11, "layout.json"

    invoke-direct {v10, v9, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v10}, Ljava/io/File;->isFile()Z

    move-result v10

    if-eqz v10, :cond_c0

    if-eqz p0, :cond_b3

    .line 228
    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_b3

    const/4 v10, 0x1

    goto :goto_b4

    :cond_b3
    const/4 v10, 0x0

    .line 229
    :goto_b4
    sget-object v11, Lcom/gen5w/launcher/render/ThemePackManager$SourceType;->USB:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    invoke-static {v9, v11, v10}, Lcom/gen5w/launcher/render/ThemePackManager;->inspectDirectory(Ljava/io/File;Lcom/gen5w/launcher/render/ThemePackManager$SourceType;Z)Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;

    move-result-object v9

    if-eqz v9, :cond_cd

    .line 230
    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_cd

    .line 231
    :cond_c0
    invoke-static {v9}, Lcom/gen5w/launcher/render/ThemePackManager;->isThemeZipFile(Ljava/io/File;)Z

    move-result v10

    if-eqz v10, :cond_cd

    .line 232
    invoke-static {v9}, Lcom/gen5w/launcher/render/ThemePackManager;->inspectZipFile(Ljava/io/File;)Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;

    move-result-object v9

    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_cd
    :goto_cd
    add-int/lit8 v7, v7, 0x1

    goto :goto_8a

    :cond_d0
    :goto_d0
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_25

    :cond_d4
    return-object v0
.end method

.method public static discoverInstalledOnly(Landroid/content/Context;)Ljava/util/List;
    .registers 28
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;",
            ">;"
        }
    .end annotation

    .line 162
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 163
    invoke-static/range {p0 .. p0}, Lcom/gen5w/launcher/render/ThemePackManager;->getActivePackId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "gen5w_launcher_prefs"

    const/4 v4, 0x0

    move-object/from16 v5, p0

    .line 164
    invoke-virtual {v5, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v6, "theme_pack_source"

    const-string v7, "auto"

    .line 165
    invoke-interface {v3, v6, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v6, 0x1

    .line 169
    :try_start_1b
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v7

    const-string v8, "packs/mq4/layout.json"

    invoke-virtual {v7, v8}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v7

    invoke-static {v7}, Lcom/gen5w/launcher/render/ThemePackManager;->readStreamText(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "bundled:default"

    const-string v9, ""

    .line 170
    invoke-static {v7, v8, v9}, Lcom/gen5w/launcher/model/ThemePack;->fromJson(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/model/ThemePack;

    move-result-object v7

    const-string v8, "default"

    .line 171
    invoke-virtual {v8, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_4d

    const-string v8, "usb"

    invoke-virtual {v8, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_4a

    const-string v8, "bundled:default"

    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4a

    goto :goto_4d

    :cond_4a
    const/16 v24, 0x0

    goto :goto_4f

    :cond_4d
    :goto_4d
    const/16 v24, 0x1

    .line 172
    :goto_4f
    new-instance v8, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;

    const-string v10, "bundled:default"

    const-string v11, "default"

    iget-object v12, v7, Lcom/gen5w/launcher/model/ThemePack;->name:Ljava/lang/String;

    iget-object v13, v7, Lcom/gen5w/launcher/model/ThemePack;->author:Ljava/lang/String;

    iget-object v14, v7, Lcom/gen5w/launcher/model/ThemePack;->version:Ljava/lang/String;

    const/4 v15, 0x1

    const-string v16, "Built-in"

    iget-object v9, v7, Lcom/gen5w/launcher/model/ThemePack;->description:Ljava/lang/String;

    iget v7, v7, Lcom/gen5w/launcher/model/ThemePack;->formatVersion:I

    sget-object v19, Lcom/gen5w/launcher/render/ThemePackManager$SourceType;->BUNDLED:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const-string v25, ""

    move-object/from16 v17, v9

    move-object v9, v8

    move/from16 v18, v7

    invoke-direct/range {v9 .. v25}, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILcom/gen5w/launcher/render/ThemePackManager$SourceType;Ljava/io/File;Ljava/io/File;Ljava/io/File;[BZLjava/lang/String;)V

    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_79
    .catch Ljava/lang/Throwable; {:try_start_1b .. :try_end_79} :catch_7a

    goto :goto_bb

    :catch_7a
    move-exception v0

    move-object v7, v0

    .line 176
    new-instance v15, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;

    const-string v9, "bundled:default"

    const-string v10, "default"

    const-string v11, "Default Built-in"

    const-string v12, "Gen5WLauncher"

    const-string v13, "-"

    const/4 v14, 0x1

    const-string v16, "Built-in"

    const-string v17, ""

    const/16 v18, 0x2

    sget-object v19, Lcom/gen5w/launcher/render/ThemePackManager$SourceType;->BUNDLED:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x1

    .line 178
    invoke-virtual {v7}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v7

    move-object v8, v15

    move-object v4, v15

    move-object/from16 v15, v16

    move-object/from16 v16, v17

    move/from16 v17, v18

    move-object/from16 v18, v19

    move-object/from16 v19, v20

    move-object/from16 v20, v21

    move-object/from16 v21, v22

    move-object/from16 v22, v23

    move/from16 v23, v24

    move-object/from16 v24, v7

    invoke-direct/range {v8 .. v24}, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILcom/gen5w/launcher/render/ThemePackManager$SourceType;Ljava/io/File;Ljava/io/File;Ljava/io/File;[BZLjava/lang/String;)V

    .line 176
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 182
    :goto_bb
    invoke-static/range {p0 .. p0}, Lcom/gen5w/launcher/render/ThemePackManager;->getInternalPacksRoot(Landroid/content/Context;)Ljava/io/File;

    move-result-object v4

    .line 183
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_116

    .line 184
    invoke-virtual {v4}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v4

    if-eqz v4, :cond_116

    .line 186
    invoke-static {v4}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 187
    array-length v5, v4

    const/4 v7, 0x0

    :goto_d0
    if-ge v7, v5, :cond_116

    aget-object v8, v4, v7

    .line 188
    invoke-virtual {v8}, Ljava/io/File;->isDirectory()Z

    move-result v9

    if-eqz v9, :cond_113

    new-instance v9, Ljava/io/File;

    const-string v10, "layout.json"

    invoke-direct {v9, v8, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/io/File;->isFile()Z

    move-result v9

    if-eqz v9, :cond_113

    const-string v9, "default"

    .line 189
    invoke-virtual {v9, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_107

    const-string v9, "usb"

    .line 190
    invoke-virtual {v9, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_107

    .line 191
    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-static {v2}, Lcom/gen5w/launcher/render/ThemePackManager;->sanitizeId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_107

    const/4 v9, 0x1

    goto :goto_108

    :cond_107
    const/4 v9, 0x0

    .line 192
    :goto_108
    sget-object v10, Lcom/gen5w/launcher/render/ThemePackManager$SourceType;->INSTALLED:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    invoke-static {v8, v10, v9}, Lcom/gen5w/launcher/render/ThemePackManager;->inspectDirectory(Ljava/io/File;Lcom/gen5w/launcher/render/ThemePackManager$SourceType;Z)Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;

    move-result-object v8

    if-eqz v8, :cond_113

    .line 193
    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_113
    add-int/lit8 v7, v7, 0x1

    goto :goto_d0

    :cond_116
    return-object v1
.end method

.method public static ensureSpaceForDownload(Landroid/content/Context;J)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x2

    mul-long p1, p1, v0

    const-wide/32 v0, 0x1800000

    add-long v2, p1, v0

    const-wide/32 p1, 0x2000000

    .line 268
    invoke-static {p1, p2, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    .line 269
    invoke-static {p0}, Lcom/gen5w/launcher/render/ThemePackManager;->getAvailableInternalBytes(Landroid/content/Context;)J

    move-result-wide v0

    cmp-long p0, v0, p1

    if-gez p0, :cond_41

    .line 271
    new-instance p0, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Not enough internal storage on unit ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/32 v3, 0x100000

    div-long/2addr v0, v3

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " MB free, need ~"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    div-long/2addr p1, v3

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " MB). Delete unused themes first."

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_41
    return-void
.end method

.method public static getActivePackId(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    const-string v0, "gen5w_launcher_prefs"

    const/4 v1, 0x0

    .line 114
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "active_pack_id"

    const-string v1, "bundled:default"

    .line 115
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getAvailableInternalBytes(Landroid/content/Context;)J
    .registers 6

    .line 256
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    .line 257
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_d

    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    .line 258
    :cond_d
    new-instance v0, Landroid/os/StatFs;

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    .line 259
    invoke-virtual {v0}, Landroid/os/StatFs;->getAvailableBlocks()I

    move-result p0

    int-to-long v1, p0

    .line 260
    invoke-virtual {v0}, Landroid/os/StatFs;->getBlockSize()I

    move-result p0
    :try_end_1f
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_1f} :catch_23

    int-to-long v3, p0

    mul-long v1, v1, v3

    return-wide v1

    :catch_23
    const-wide v0, 0x7fffffffffffffffL

    return-wide v0
.end method

.method public static getInternalPacksRoot(Landroid/content/Context;)Ljava/io/File;
    .registers 3

    .line 110
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "packs"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public static getPackChangeSeq(Landroid/content/Context;)I
    .registers 3

    const-string v0, "gen5w_launcher_prefs"

    const/4 v1, 0x0

    .line 119
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "pack_change_seq"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public static importFromUsbAndActivate(Landroid/content/Context;Ljava/io/File;)Lcom/gen5w/launcher/model/ThemePack;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-eqz p1, :cond_cb

    .line 318
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_a

    goto/16 :goto_cb

    .line 321
    :cond_a
    new-instance v0, Ljava/io/File;

    const-string v1, "layout.json"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 322
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_32

    .line 323
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Missing layout.json in "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 325
    :cond_32
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-static {v1}, Lcom/gen5w/launcher/render/ThemePackManager;->readStreamText(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0

    .line 326
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "usb:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/gen5w/launcher/model/ThemePack;->fromJson(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/model/ThemePack;

    move-result-object v0

    .line 328
    iget-object v1, v0, Lcom/gen5w/launcher/model/ThemePack;->id:Ljava/lang/String;

    if-eqz v1, :cond_6b

    iget-object v1, v0, Lcom/gen5w/launcher/model/ThemePack;->id:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6b

    iget-object v0, v0, Lcom/gen5w/launcher/model/ThemePack;->id:Ljava/lang/String;

    goto :goto_6f

    :cond_6b
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    .line 329
    :goto_6f
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/ThemePackManager;->sanitizeOrHashId(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 331
    new-instance v1, Ljava/io/File;

    invoke-static {p0}, Lcom/gen5w/launcher/render/ThemePackManager;->getInternalPacksRoot(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 332
    new-instance v2, Ljava/io/File;

    invoke-static {p0}, Lcom/gen5w/launcher/render/ThemePackManager;->getInternalPacksRoot(Landroid/content/Context;)Ljava/io/File;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ".staging"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 333
    invoke-static {v2}, Lcom/gen5w/launcher/render/ThemePackManager;->deleteTree(Ljava/io/File;)Z

    const/4 v3, 0x2

    .line 334
    new-array v4, v3, [J

    fill-array-data v4, :array_d4

    const-string v5, ""

    const/4 v6, 0x0

    .line 335
    invoke-static {p1, v2, v5, v6, v4}, Lcom/gen5w/launcher/render/ThemePackManager;->copyDirectorySafe(Ljava/io/File;Ljava/io/File;Ljava/lang/String;I[J)V

    .line 336
    invoke-static {v1}, Lcom/gen5w/launcher/render/ThemePackManager;->deleteTree(Ljava/io/File;)Z

    .line 337
    invoke-virtual {v2, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p1

    if-nez p1, :cond_bf

    const-string p1, ""

    .line 338
    new-array v3, v3, [J

    fill-array-data v3, :array_e0

    invoke-static {v2, v1, p1, v6, v3}, Lcom/gen5w/launcher/render/ThemePackManager;->copyDirectorySafe(Ljava/io/File;Ljava/io/File;Ljava/lang/String;I[J)V

    .line 339
    invoke-static {v2}, Lcom/gen5w/launcher/render/ThemePackManager;->deleteTree(Ljava/io/File;)Z

    :cond_bf
    const-string p1, "auto"

    .line 341
    invoke-static {p0, v0, p1}, Lcom/gen5w/launcher/render/ThemePackManager;->setActivePack(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "auto"

    .line 342
    invoke-static {p0, p1}, Lcom/gen5w/launcher/render/ThemePackLoader;->load(Landroid/content/Context;Ljava/lang/String;)Lcom/gen5w/launcher/model/ThemePack;

    move-result-object p0

    return-object p0

    .line 319
    :cond_cb
    :goto_cb
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "USB pack folder not found"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    nop

    :array_d4
    .array-data 8
        0x0
        0x0
    .end array-data

    :array_e0
    .array-data 8
        0x0
        0x0
    .end array-data
.end method

.method public static importFromUsbZipAndActivate(Landroid/content/Context;Ljava/io/File;)Lcom/gen5w/launcher/model/ThemePack;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-eqz p1, :cond_5b

    .line 301
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_5b

    .line 304
    :cond_9
    invoke-static {p1}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->inspectSummary(Ljava/io/File;)Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;

    move-result-object v0

    .line 305
    iget-object v1, v0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;->error:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1d

    .line 306
    new-instance p0, Ljava/lang/IllegalArgumentException;

    iget-object p1, v0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;->error:Ljava/lang/String;

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 308
    :cond_1d
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v1

    invoke-static {p0, v1, v2}, Lcom/gen5w/launcher/render/ThemePackManager;->ensureSpaceForDownload(Landroid/content/Context;J)V

    .line 309
    iget-object v1, v0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;->id:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2f

    iget-object v0, v0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;->id:Ljava/lang/String;

    goto :goto_3b

    :cond_2f
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\\.zip$"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 310
    :goto_3b
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/ThemePackManager;->sanitizeOrHashId(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 311
    new-instance v1, Ljava/io/File;

    invoke-static {p0}, Lcom/gen5w/launcher/render/ThemePackManager;->getInternalPacksRoot(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 312
    invoke-static {p1, v1}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->extractSafely(Ljava/io/File;Ljava/io/File;)Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ExtractResult;

    const-string p1, "auto"

    .line 313
    invoke-static {p0, v0, p1}, Lcom/gen5w/launcher/render/ThemePackManager;->setActivePack(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "auto"

    .line 314
    invoke-static {p0, p1}, Lcom/gen5w/launcher/render/ThemePackLoader;->load(Landroid/content/Context;Ljava/lang/String;)Lcom/gen5w/launcher/model/ThemePack;

    move-result-object p0

    return-object p0

    .line 302
    :cond_5b
    :goto_5b
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "USB theme .zip file not found"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static inspectDirectory(Ljava/io/File;Lcom/gen5w/launcher/render/ThemePackManager$SourceType;Z)Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;
    .registers 24

    move-object/from16 v15, p0

    .line 401
    :try_start_2
    new-instance v1, Ljava/io/FileInputStream;

    new-instance v2, Ljava/io/File;

    const-string v3, "layout.json"

    invoke-direct {v2, v15, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-static {v1}, Lcom/gen5w/launcher/render/ThemePackManager;->readStreamText(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v1

    .line 402
    invoke-virtual/range {p1 .. p1}, Lcom/gen5w/launcher/render/ThemePackManager$SourceType;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcom/gen5w/launcher/model/ThemePack;->fromJson(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/model/ThemePack;

    move-result-object v1

    .line 403
    sget-object v2, Lcom/gen5w/launcher/render/ThemePackManager$SourceType;->INSTALLED:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    move-object/from16 v14, p1

    if-ne v14, v2, :cond_29

    :goto_24
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    goto :goto_34

    :cond_29
    iget-object v2, v1, Lcom/gen5w/launcher/model/ThemePack;->id:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_32

    goto :goto_24

    :cond_32
    iget-object v2, v1, Lcom/gen5w/launcher/model/ThemePack;->id:Ljava/lang/String;

    .line 404
    :goto_34
    iget-object v3, v1, Lcom/gen5w/launcher/model/ThemePack;->id:Ljava/lang/String;

    if-nez v3, :cond_3b

    const-string v3, ""

    goto :goto_3d

    :cond_3b
    iget-object v3, v1, Lcom/gen5w/launcher/model/ThemePack;->id:Ljava/lang/String;

    .line 405
    :goto_3d
    iget-object v4, v1, Lcom/gen5w/launcher/model/ThemePack;->name:Ljava/lang/String;

    .line 406
    iget-object v5, v1, Lcom/gen5w/launcher/model/ThemePack;->author:Ljava/lang/String;

    .line 407
    iget-object v6, v1, Lcom/gen5w/launcher/model/ThemePack;->version:Ljava/lang/String;

    const-string v7, ""

    .line 410
    iget-object v8, v1, Lcom/gen5w/launcher/model/ThemePack;->description:Ljava/lang/String;

    if-nez v8, :cond_4c

    const-string v8, ""

    goto :goto_4e

    :cond_4c
    iget-object v8, v1, Lcom/gen5w/launcher/model/ThemePack;->description:Ljava/lang/String;

    .line 412
    :goto_4e
    new-instance v9, Ljava/io/File;

    const-string v10, "manifest.json"

    invoke-direct {v9, v15, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 413
    invoke-virtual {v9}, Ljava/io/File;->isFile()Z

    move-result v10
    :try_end_59
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_59} :catch_1a0

    const/4 v11, 0x1

    if-eqz v10, :cond_fb

    .line 415
    :try_start_5c
    new-instance v10, Lorg/json/JSONObject;

    new-instance v12, Ljava/io/FileInputStream;

    invoke-direct {v12, v9}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-static {v12}, Lcom/gen5w/launcher/render/ThemePackManager;->readStreamText(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v10, v9}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v9, "theme"

    invoke-virtual {v10, v9}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v9

    if-eqz v9, :cond_fb

    const-string v10, "id"

    const-string v12, ""

    .line 417
    invoke-virtual {v9, v10, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_87

    const-string v10, "id"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    move-object v3, v10

    :cond_87
    const-string v10, "name"

    const-string v12, ""

    .line 418
    invoke-virtual {v9, v10, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_9c

    const-string v10, "name"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    move-object v4, v10

    :cond_9c
    const-string v10, "author"

    const-string v12, ""

    .line 419
    invoke-virtual {v9, v10, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_b1

    const-string v10, "author"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    move-object v5, v10

    :cond_b1
    const-string v10, "version"

    const-string v12, ""

    .line 420
    invoke-virtual {v9, v10, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_c6

    const-string v10, "version"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    move-object v6, v10

    :cond_c6
    const-string v10, "category"

    const-string v12, ""

    .line 421
    invoke-virtual {v9, v10, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_db

    const-string v10, "category"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    move-object v7, v10

    :cond_db
    const-string v10, "description"

    const-string v12, ""

    .line 422
    invoke-virtual {v9, v10, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_f0

    const-string v10, "description"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    move-object v8, v10

    :cond_f0
    const-string v10, "revision"

    .line 423
    invoke-virtual {v9, v10, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    invoke-static {v11, v9}, Ljava/lang/Math;->max(II)I

    move-result v9
    :try_end_fa
    .catch Ljava/lang/Throwable; {:try_start_5c .. :try_end_fa} :catch_fb

    move v11, v9

    .line 428
    :catch_fb
    :cond_fb
    :try_start_fb
    new-instance v9, Ljava/io/File;

    const-string v10, ".store_meta.json"

    invoke-direct {v9, v15, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 429
    invoke-virtual {v9}, Ljava/io/File;->isFile()Z

    move-result v10
    :try_end_106
    .catch Ljava/lang/Throwable; {:try_start_fb .. :try_end_106} :catch_1a0

    if-eqz v10, :cond_166

    .line 431
    :try_start_108
    new-instance v10, Lorg/json/JSONObject;

    new-instance v12, Ljava/io/FileInputStream;

    invoke-direct {v12, v9}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-static {v12}, Lcom/gen5w/launcher/render/ThemePackManager;->readStreamText(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v10, v9}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v9, "storeId"

    const-string v12, ""

    .line 432
    invoke-virtual {v10, v9, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_12b

    const-string v9, "storeId"

    invoke-virtual {v10, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    move-object v3, v9

    :cond_12b
    const-string v9, "category"

    const-string v12, ""

    .line 433
    invoke-virtual {v10, v9, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_140

    const-string v9, "category"

    invoke-virtual {v10, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    move-object v7, v9

    :cond_140
    const-string v9, "description"

    const-string v12, ""

    .line 434
    invoke-virtual {v10, v9, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_155

    const-string v9, "description"

    invoke-virtual {v10, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    move-object v8, v9

    :cond_155
    const-string v9, "revision"

    .line 435
    invoke-virtual {v10, v9, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    invoke-static {v11, v9}, Ljava/lang/Math;->max(II)I

    move-result v9
    :try_end_15f
    .catch Ljava/lang/Throwable; {:try_start_108 .. :try_end_15f} :catch_166

    move-object/from16 v20, v8

    move-object v8, v7

    move v7, v9

    move-object/from16 v9, v20

    goto :goto_169

    :catch_166
    :cond_166
    move-object v9, v8

    move-object v8, v7

    move v7, v11

    .line 440
    :goto_169
    :try_start_169
    new-instance v10, Ljava/io/File;

    const-string v11, "thumbnail.png"

    invoke-direct {v10, v15, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 441
    invoke-virtual {v10}, Ljava/io/File;->isFile()Z

    move-result v11

    if-nez v11, :cond_185

    .line 442
    new-instance v10, Ljava/io/File;

    const-string v11, "thumbnail.jpg"

    invoke-direct {v10, v15, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 443
    invoke-virtual {v10}, Ljava/io/File;->isFile()Z

    move-result v11

    if-eqz v11, :cond_184

    goto :goto_185

    :cond_184
    const/4 v10, 0x0

    :cond_185
    :goto_185
    move-object/from16 v16, v10

    .line 445
    new-instance v18, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;

    iget v10, v1, Lcom/gen5w/launcher/model/ThemePack;->formatVersion:I

    const/4 v13, 0x0

    const/16 v17, 0x0

    const-string v19, ""

    move-object/from16 v1, v18

    move-object v11, v14

    move-object v12, v15

    move-object/from16 v14, v16

    move-object/from16 v15, v17

    move/from16 v16, p2

    move-object/from16 v17, v19

    invoke-direct/range {v1 .. v17}, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILcom/gen5w/launcher/render/ThemePackManager$SourceType;Ljava/io/File;Ljava/io/File;Ljava/io/File;[BZLjava/lang/String;)V
    :try_end_19f
    .catch Ljava/lang/Throwable; {:try_start_169 .. :try_end_19f} :catch_1a0

    return-object v18

    :catch_1a0
    move-exception v0

    move-object v1, v0

    .line 449
    new-instance v18, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;

    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, ""

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " (invalid)"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "-"

    const-string v6, "-"

    const/4 v7, 0x1

    const-string v8, ""

    const-string v9, ""

    const/4 v10, 0x1

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    .line 450
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v17

    move-object/from16 v1, v18

    move-object/from16 v11, p1

    move-object/from16 v12, p0

    move/from16 v16, p2

    invoke-direct/range {v1 .. v17}, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILcom/gen5w/launcher/render/ThemePackManager$SourceType;Ljava/io/File;Ljava/io/File;Ljava/io/File;[BZLjava/lang/String;)V

    return-object v18
.end method

.method private static inspectZipFile(Ljava/io/File;)Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;
    .registers 20

    const/4 v0, 0x0

    move-object/from16 v13, p0

    .line 392
    invoke-static {v13, v0}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->inspectSummary(Ljava/io/File;Z)Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;

    move-result-object v0

    .line 393
    iget-object v1, v0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;->id:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_13

    iget-object v1, v0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;->id:Ljava/lang/String;

    :goto_11
    move-object v2, v1

    goto :goto_18

    :cond_13
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    goto :goto_11

    .line 394
    :goto_18
    new-instance v18, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;

    iget-object v3, v0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;->id:Ljava/lang/String;

    iget-object v4, v0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;->name:Ljava/lang/String;

    iget-object v5, v0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;->author:Ljava/lang/String;

    iget-object v6, v0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;->version:Ljava/lang/String;

    iget v7, v0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;->revision:I

    iget-object v8, v0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;->category:Ljava/lang/String;

    iget-object v9, v0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;->description:Ljava/lang/String;

    iget v10, v0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;->formatVersion:I

    sget-object v11, Lcom/gen5w/launcher/render/ThemePackManager$SourceType;->USB_ZIP:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    const/4 v12, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    iget-object v0, v0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;->error:Ljava/lang/String;

    move-object/from16 v1, v18

    move-object/from16 v17, v0

    invoke-direct/range {v1 .. v17}, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILcom/gen5w/launcher/render/ThemePackManager$SourceType;Ljava/io/File;Ljava/io/File;Ljava/io/File;[BZLjava/lang/String;)V

    return-object v18
.end method

.method public static installDownloadedZip(Landroid/content/Context;Ljava/io/File;Lcom/gen5w/launcher/store/StoreThemeListing;Z)Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-eqz p2, :cond_19

    .line 281
    iget-object v0, p2, Lcom/gen5w/launcher/store/StoreThemeListing;->id:Ljava/lang/String;

    if-eqz v0, :cond_19

    iget-object v0, p2, Lcom/gen5w/launcher/store/StoreThemeListing;->id:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_19

    .line 282
    iget-object v0, p2, Lcom/gen5w/launcher/store/StoreThemeListing;->id:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_1f

    .line 283
    :cond_19
    invoke-static {p1}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->inspectSummary(Ljava/io/File;)Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;

    move-result-object v0

    iget-object v0, v0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;->id:Ljava/lang/String;

    :goto_1f
    if-eqz p2, :cond_24

    .line 284
    iget-object v1, p2, Lcom/gen5w/launcher/store/StoreThemeListing;->name:Ljava/lang/String;

    goto :goto_28

    :cond_24
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    :goto_28
    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/ThemePackManager;->sanitizeOrHashId(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 285
    new-instance v1, Ljava/io/File;

    invoke-static {p0}, Lcom/gen5w/launcher/render/ThemePackManager;->getInternalPacksRoot(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 287
    invoke-static {p1, v1}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->extractSafely(Ljava/io/File;Ljava/io/File;)Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ExtractResult;

    if-eqz p2, :cond_3d

    .line 289
    invoke-static {v1, p2}, Lcom/gen5w/launcher/render/ThemePackManager;->writeStoreMeta(Ljava/io/File;Lcom/gen5w/launcher/store/StoreThemeListing;)V

    :cond_3d
    if-eqz p3, :cond_45

    const-string p1, "auto"

    .line 292
    invoke-static {p0, v0, p1}, Lcom/gen5w/launcher/render/ThemePackManager;->setActivePack(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_48

    .line 294
    :cond_45
    invoke-static {p0}, Lcom/gen5w/launcher/render/ThemePackManager;->bumpChangeSeq(Landroid/content/Context;)V

    .line 296
    :goto_48
    invoke-static {p0}, Lcom/gen5w/launcher/render/ThemePackManager;->getActivePackId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gen5w/launcher/render/ThemePackManager;->sanitizeId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    .line 297
    sget-object p1, Lcom/gen5w/launcher/render/ThemePackManager$SourceType;->INSTALLED:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    invoke-static {v1, p1, p0}, Lcom/gen5w/launcher/render/ThemePackManager;->inspectDirectory(Ljava/io/File;Lcom/gen5w/launcher/render/ThemePackManager$SourceType;Z)Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;

    move-result-object p0

    return-object p0
.end method

.method private static isThemeZipFile(Ljava/io/File;)Z
    .registers 3

    if-eqz p0, :cond_28

    .line 387
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_28

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ".zip"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_28

    .line 388
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "."

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_28

    const/4 p0, 0x1

    goto :goto_29

    :cond_28
    const/4 p0, 0x0

    :goto_29
    return p0
.end method

.method public static mapInstalledByStoreOrPackId(Landroid/content/Context;)Ljava/util/Map;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;",
            ">;"
        }
    .end annotation

    .line 242
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 243
    invoke-static {p0}, Lcom/gen5w/launcher/render/ThemePackManager;->discoverInstalledOnly(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_d
    :goto_d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_40

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;

    .line 244
    iget-object v2, v1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->storeId:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2c

    .line 245
    iget-object v2, v1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->storeId:Ljava/lang/String;

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 247
    :cond_2c
    iget-object v2, v1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->id:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_d

    .line 248
    iget-object v2, v1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->id:Ljava/lang/String;

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_d

    :cond_40
    return-object v0
.end method

.method private static readStreamText(Ljava/io/InputStream;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 562
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x2000

    .line 563
    new-array v1, v1, [B

    .line 565
    :goto_9
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_14

    const/4 v3, 0x0

    .line 566
    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_9

    :cond_14
    const-string v1, "UTF-8"

    .line 568
    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_1a
    .catchall {:try_start_0 .. :try_end_1a} :catchall_1e

    .line 570
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    return-object v0

    :catchall_1e
    move-exception v0

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 571
    throw v0
.end method

.method public static resolveActiveInternalDir(Landroid/content/Context;)Ljava/io/File;
    .registers 5

    .line 149
    invoke-static {p0}, Lcom/gen5w/launcher/render/ThemePackManager;->getActivePackId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "bundled:default"

    .line 150
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_4e

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_18

    goto :goto_4e

    .line 153
    :cond_18
    new-instance v1, Ljava/io/File;

    invoke-static {p0}, Lcom/gen5w/launcher/render/ThemePackManager;->getInternalPacksRoot(Landroid/content/Context;)Ljava/io/File;

    move-result-object v3

    invoke-static {v0}, Lcom/gen5w/launcher/render/ThemePackManager;->sanitizeId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v3, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 154
    new-instance v0, Ljava/io/File;

    const-string v3, "layout.json"

    invoke-direct {v0, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_33

    return-object v1

    .line 157
    :cond_33
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lcom/gen5w/launcher/render/ThemePackManager;->getInternalPacksRoot(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    const-string v1, "active"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 158
    new-instance p0, Ljava/io/File;

    const-string v1, "layout.json"

    invoke-direct {p0, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_4c

    goto :goto_4d

    :cond_4c
    move-object v0, v2

    :goto_4d
    return-object v0

    :cond_4e
    :goto_4e
    return-object v2
.end method

.method public static sanitizeId(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    if-nez p0, :cond_5

    const-string p0, ""

    goto :goto_17

    .line 478
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "[^a-z0-9_-]"

    const-string v1, "_"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_17
    const-string v0, "_"

    .line 479
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_25

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_17

    .line 480
    :cond_25
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x30

    if-le v0, v1, :cond_32

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_32
    return-object p0
.end method

.method private static sanitizeOrHashId(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 484
    invoke-static {p0}, Lcom/gen5w/launcher/render/ThemePackManager;->sanitizeId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 485
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_12

    const-string v1, "default"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_39

    :cond_12
    if-eqz p0, :cond_1a

    .line 486
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_20

    :cond_1a
    if-nez p1, :cond_1f

    const-string p0, "theme"

    goto :goto_20

    :cond_1f
    move-object p0, p1

    .line 487
    :cond_20
    :goto_20
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "custom_"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Math;->abs(I)I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_39
    return-object v0
.end method

.method private static scanZipFilesInDir(Ljava/io/File;Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;",
            ">;)V"
        }
    .end annotation

    .line 371
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_7

    return-void

    .line 373
    :cond_7
    new-instance v0, Lcom/gen5w/launcher/render/ThemePackManager$1;

    invoke-direct {v0}, Lcom/gen5w/launcher/render/ThemePackManager$1;-><init>()V

    invoke-static {p0, v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 379
    array-length v0, p0

    const/4 v1, 0x0

    :goto_11
    if-ge v1, v0, :cond_25

    aget-object v2, p0, v1

    .line 380
    invoke-static {v2}, Lcom/gen5w/launcher/render/ThemePackManager;->isThemeZipFile(Ljava/io/File;)Z

    move-result v3

    if-eqz v3, :cond_22

    .line 381
    invoke-static {v2}, Lcom/gen5w/launcher/render/ThemePackManager;->inspectZipFile(Ljava/io/File;)Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_22
    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    :cond_25
    return-void
.end method

.method public static setActivePack(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    const-string v0, "gen5w_launcher_prefs"

    const/4 v1, 0x0

    .line 135
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "pack_change_seq"

    .line 136
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    .line 137
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "active_pack_id"

    if-eqz p1, :cond_1d

    .line 138
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1f

    :cond_1d
    const-string p1, "bundled:default"

    :cond_1f
    invoke-interface {p0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "theme_pack_source"

    if-nez p2, :cond_2a

    const-string v1, "auto"

    goto :goto_2b

    :cond_2a
    move-object v1, p2

    .line 139
    :goto_2b
    invoke-interface {p0, p1, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "bg_override"

    .line 140
    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "pack_change_seq"

    .line 141
    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "usb"

    .line 142
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_48

    const-string p1, "usb_preview_path"

    .line 143
    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 145
    :cond_48
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static setActiveUsbPreviewDir(Landroid/content/Context;Ljava/io/File;)V
    .registers 5

    const-string v0, "gen5w_launcher_prefs"

    const/4 v1, 0x0

    .line 123
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "pack_change_seq"

    .line 124
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    .line 125
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "active_pack_id"

    const-string v2, "bundled:default"

    .line 126
    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "theme_pack_source"

    const-string v2, "usb"

    .line 127
    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "usb_preview_path"

    if-nez p1, :cond_2a

    const-string p1, ""

    goto :goto_2e

    .line 128
    :cond_2a
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    :goto_2e
    invoke-interface {p0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "bg_override"

    .line 129
    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "pack_change_seq"

    .line 130
    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 131
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private static writeStoreMeta(Ljava/io/File;Lcom/gen5w/launcher/store/StoreThemeListing;)V
    .registers 5

    .line 456
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "storeId"

    .line 457
    iget-object v2, p1, Lcom/gen5w/launcher/store/StoreThemeListing;->id:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "name"

    .line 458
    iget-object v2, p1, Lcom/gen5w/launcher/store/StoreThemeListing;->name:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "author"

    .line 459
    iget-object v2, p1, Lcom/gen5w/launcher/store/StoreThemeListing;->author:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "version"

    .line 460
    iget-object v2, p1, Lcom/gen5w/launcher/store/StoreThemeListing;->version:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "revision"

    .line 461
    iget v2, p1, Lcom/gen5w/launcher/store/StoreThemeListing;->revision:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "category"

    .line 462
    iget-object v2, p1, Lcom/gen5w/launcher/store/StoreThemeListing;->category:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "description"

    .line 463
    iget-object v2, p1, Lcom/gen5w/launcher/store/StoreThemeListing;->description:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "minAppVersion"

    .line 464
    iget-object v2, p1, Lcom/gen5w/launcher/store/StoreThemeListing;->minAppVersion:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "sha256"

    .line 465
    iget-object v2, p1, Lcom/gen5w/launcher/store/StoreThemeListing;->sha256:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "updatedAt"

    .line 466
    iget-object p1, p1, Lcom/gen5w/launcher/store/StoreThemeListing;->updatedAt:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 467
    new-instance p1, Ljava/io/FileOutputStream;

    new-instance v1, Ljava/io/File;

    const-string v2, ".store_meta.json"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p1, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_57
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_57} :catch_6e

    const/4 p0, 0x2

    .line 469
    :try_start_58
    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object p0

    const-string v0, "UTF-8"

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_65
    .catchall {:try_start_58 .. :try_end_65} :catchall_69

    .line 471
    :try_start_65
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V

    goto :goto_6e

    :catchall_69
    move-exception p0

    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V

    .line 472
    throw p0
    :try_end_6e
    .catch Ljava/lang/Throwable; {:try_start_65 .. :try_end_6e} :catch_6e

    :catch_6e
    :goto_6e
    return-void
.end method

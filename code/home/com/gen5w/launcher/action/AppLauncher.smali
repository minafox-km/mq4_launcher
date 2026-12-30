.class public final Lcom/gen5w/launcher/action/AppLauncher;
.super Ljava/lang/Object;
.source "AppLauncher.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/action/AppLauncher$DrawerSections;,
        Lcom/gen5w/launcher/action/AppLauncher$AppEntry;
    }
.end annotation


# static fields
.field private static final DEFAULT_ICON_LOCK:Ljava/lang/Object;

.field private static final MOD_ICON_BMP_CACHE:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private static final SELF_HOME_COMPONENT:Ljava/lang/String; = "com.gen5w.launcher/com.gen5w.launcher.MainActivity"

.field private static final STOCK_ALL_MENU_URI:Landroid/net/Uri;

.field private static final SVG_BADGE_BMP_CACHE:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private static cachedDefaultConstantState:Landroid/graphics/drawable/Drawable$ConstantState;

.field private static cachedDefaultIconPixels:[I

.field private static defaultIconChecked:Z

.field public static volatile phoneAa:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-string v0, "content://com.hkmc.system.app.homesetting.provider/all_menu"

    .line 52
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/action/AppLauncher;->STOCK_ALL_MENU_URI:Landroid/net/Uri;

    .line 1169
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/action/AppLauncher;->DEFAULT_ICON_LOCK:Ljava/lang/Object;

    .line 1173
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/action/AppLauncher;->SVG_BADGE_BMP_CACHE:Ljava/util/Map;

    .line 1456
    new-instance v0, Landroid/util/LruCache;

    const/16 v1, 0x18

    invoke-direct {v0, v1}, Landroid/util/LruCache;-><init>(I)V

    sput-object v0, Lcom/gen5w/launcher/action/AppLauncher;->MOD_ICON_BMP_CACHE:Landroid/util/LruCache;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 122
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/gen5w/launcher/action/AppLauncher$AppEntry;)I
    .registers 1

    .line 49
    invoke-static {p0}, Lcom/gen5w/launcher/action/AppLauncher;->topRank(Lcom/gen5w/launcher/action/AppLauncher$AppEntry;)I

    move-result p0

    return p0
.end method

.method private static addFirstAvailableStockItem(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;[Ljava/lang/String;Ljava/util/Map;Z)V
    .registers 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/content/pm/PackageManager;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/gen5w/launcher/action/AppLauncher$AppEntry;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;",
            ">;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/gen5w/launcher/action/AppCatalogOverrides$OverrideEntry;",
            ">;Z)V"
        }
    .end annotation

    move-object/from16 v0, p6

    .line 988
    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v1, :cond_2c

    aget-object v3, v0, v2

    move-object/from16 v4, p4

    .line 989
    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object v8, v3

    check-cast v8, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    if-eqz v8, :cond_28

    move-object v3, p1

    .line 990
    invoke-virtual {v8, v3}, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->isTargetAvailable(Landroid/content/pm/PackageManager;)Z

    move-result v5

    if-eqz v5, :cond_29

    move-object v4, p0

    move-object v5, v3

    move-object v6, p2

    move-object v7, p3

    move-object/from16 v9, p5

    move-object/from16 v10, p7

    move/from16 v11, p8

    .line 991
    invoke-static/range {v4 .. v11}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V

    return-void

    :cond_28
    move-object v3, p1

    :cond_29
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_2c
    return-void
.end method

.method private static addHmgApiManagerIfInstalled(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Z)V
    .registers 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/content/pm/PackageManager;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/gen5w/launcher/action/AppLauncher$AppEntry;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/gen5w/launcher/action/AppCatalogOverrides$OverrideEntry;",
            ">;Z)V"
        }
    .end annotation

    move-object/from16 v0, p2

    const-string v5, "hmgapi.app"

    const-string v6, "hmgapi.app.MainActivity"

    .line 1029
    invoke-static {v5, v6}, Lcom/gen5w/launcher/action/AppLauncher;->componentKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 1030
    invoke-interface {v0, v15}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_31

    move-object/from16 v2, p1

    invoke-static {v2, v5}, Lcom/gen5w/launcher/action/StockMenuCatalog;->isPackageInstalled(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_19

    goto :goto_31

    :cond_19
    const-string v4, "HMG-API"

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x1

    const-string v12, "HMG-API"

    move-object/from16 v1, p0

    move-object v3, v15

    move-object/from16 v13, p3

    move/from16 v14, p4

    .line 1031
    invoke-static/range {v1 .. v14}, Lcom/gen5w/launcher/action/AppLauncher;->createConfiguredEntry(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;[BLcom/gen5w/launcher/action/StockMenuCatalog$StockItem;ZZLjava/lang/String;Ljava/util/Map;Z)Lcom/gen5w/launcher/action/AppLauncher$AppEntry;

    move-result-object v1

    invoke-interface {v0, v15, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_31
    :goto_31
    return-void
.end method

.method private static addModEntryToStockSection(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;Ljava/util/Map;Z)V
    .registers 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/content/pm/PackageManager;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/gen5w/launcher/action/AppLauncher$AppEntry;",
            ">;",
            "Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/gen5w/launcher/action/AppCatalogOverrides$OverrideEntry;",
            ">;Z)V"
        }
    .end annotation

    move-object/from16 v1, p1

    move-object/from16 v0, p3

    .line 1043
    iget-object v2, v0, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->packageName:Ljava/lang/String;

    iget-object v3, v0, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->className:Ljava/lang/String;

    invoke-static {v2, v3}, Lcom/gen5w/launcher/action/AppLauncher;->normalizeClassName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1044
    iget-object v2, v0, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->packageName:Ljava/lang/String;

    invoke-static {v2, v5}, Lcom/gen5w/launcher/action/AppLauncher;->componentKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const-string v2, "com.gen5w.launcher/com.gen5w.launcher.MainActivity"

    .line 1045
    invoke-virtual {v2, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1b

    return-void

    .line 1046
    :cond_1b
    iget-object v2, v0, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->packageName:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/gen5w/launcher/action/StockMenuCatalog;->isPackageInstalled(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_24

    return-void

    .line 1047
    :cond_24
    iget-object v2, v0, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->title:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_30

    iget-object v2, v0, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->title:Ljava/lang/String;

    :goto_2e
    move-object v3, v2

    goto :goto_39

    :cond_30
    iget-object v2, v0, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->packageName:Ljava/lang/String;

    iget-object v3, v0, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->modId:Ljava/lang/String;

    invoke-static {v1, v2, v5, v3}, Lcom/gen5w/launcher/action/AppLauncher;->loadActivityLabel(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_2e

    .line 1048
    :goto_39
    iget-object v4, v0, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->packageName:Ljava/lang/String;

    const/4 v6, 0x0

    iget-object v7, v0, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->iconBytes:[B

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x1

    const-string v11, "HMG-API"

    move-object v0, p0

    move-object v2, v14

    move-object/from16 v12, p4

    move/from16 v13, p5

    invoke-static/range {v0 .. v13}, Lcom/gen5w/launcher/action/AppLauncher;->createConfiguredEntry(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;[BLcom/gen5w/launcher/action/StockMenuCatalog$StockItem;ZZLjava/lang/String;Ljava/util/Map;Z)Lcom/gen5w/launcher/action/AppLauncher$AppEntry;

    move-result-object v0

    move-object/from16 v1, p2

    invoke-interface {v1, v14, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V
    .registers 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/content/pm/PackageManager;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/gen5w/launcher/action/AppLauncher$AppEntry;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;",
            ">;",
            "Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/gen5w/launcher/action/AppCatalogOverrides$OverrideEntry;",
            ">;Z)V"
        }
    .end annotation

    move-object/from16 v0, p2

    move-object/from16 v9, p4

    if-eqz v9, :cond_93

    move-object/from16 v2, p1

    .line 1006
    invoke-virtual {v9, v2}, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->isTargetAvailable(Landroid/content/pm/PackageManager;)Z

    move-result v1

    if-nez v1, :cond_10

    goto/16 :goto_93

    .line 1007
    :cond_10
    iget-object v1, v9, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->mode:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    sget-object v3, Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;->BROADCAST:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    if-ne v1, v3, :cond_2b

    .line 1008
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "bcast:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v9, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->id:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_29
    move-object v15, v1

    goto :goto_3a

    .line 1009
    :cond_2b
    iget-object v1, v9, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    iget-object v3, v9, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    iget-object v4, v9, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->cls:Ljava/lang/String;

    invoke-static {v3, v4}, Lcom/gen5w/launcher/action/AppLauncher;->normalizeClassName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/gen5w/launcher/action/AppLauncher;->componentKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_29

    .line 1010
    :goto_3a
    invoke-interface {v0, v15}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_41

    return-void

    .line 1011
    :cond_41
    iget-object v1, v9, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_62

    iget-object v1, v9, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->cls:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_62

    iget-object v1, v9, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    iget-object v3, v9, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->cls:Ljava/lang/String;

    invoke-static {v1, v3}, Lcom/gen5w/launcher/action/AppLauncher;->componentKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v3, p3

    invoke-interface {v3, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_62

    return-void

    :cond_62
    if-eqz p5, :cond_6d

    .line 1014
    invoke-virtual/range {p5 .. p5}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_6d

    move-object/from16 v4, p5

    goto :goto_74

    :cond_6d
    iget-object v1, v9, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->title:Ljava/lang/String;

    invoke-static {v1}, Lcom/gen5w/launcher/action/AppLauncher;->stripArrowDetails(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object v4, v1

    .line 1015
    :goto_74
    iget-object v1, v9, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    iget-object v3, v9, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->cls:Ljava/lang/String;

    invoke-static {v1, v3}, Lcom/gen5w/launcher/action/AppLauncher;->normalizeClassName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 1016
    iget-object v5, v9, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x0

    const-string v12, "STOCK"

    move-object/from16 v1, p0

    move-object v3, v15

    move-object/from16 v13, p6

    move/from16 v14, p7

    invoke-static/range {v1 .. v14}, Lcom/gen5w/launcher/action/AppLauncher;->createConfiguredEntry(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;[BLcom/gen5w/launcher/action/StockMenuCatalog$StockItem;ZZLjava/lang/String;Ljava/util/Map;Z)Lcom/gen5w/launcher/action/AppLauncher$AppEntry;

    move-result-object v1

    invoke-interface {v0, v15, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_93
    :goto_93
    return-void
.end method

.method public static buildBadgedSvgIcon(Landroid/content/Context;Ljava/lang/String;Z)Landroid/graphics/drawable/Drawable;
    .registers 11

    .line 1407
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p2, :cond_d

    const-string v1, "|hi"

    goto :goto_f

    :cond_d
    const-string v1, "|std"

    :goto_f
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1409
    sget-object v1, Lcom/gen5w/launcher/action/AppLauncher;->SVG_BADGE_BMP_CACHE:Ljava/util/Map;

    monitor-enter v1
    :try_end_19
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_19} :catch_e5

    .line 1410
    :try_start_19
    sget-object v2, Lcom/gen5w/launcher/action/AppLauncher;->SVG_BADGE_BMP_CACHE:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    .line 1411
    monitor-exit v1
    :try_end_22
    .catchall {:try_start_19 .. :try_end_22} :catchall_e2

    if-nez v2, :cond_d8

    .line 1413
    :try_start_24
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "packs/default/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    const/16 v1, 0x400

    .line 1414
    new-array v1, v1, [B

    .line 1415
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_46
    .catch Ljava/lang/Throwable; {:try_start_24 .. :try_end_46} :catch_e5

    .line 1418
    :goto_46
    :try_start_46
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_51

    const/4 v4, 0x0

    .line 1419
    invoke-virtual {v2, v1, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_50
    .catchall {:try_start_46 .. :try_end_50} :catchall_d3

    goto :goto_46

    .line 1422
    :cond_51
    :try_start_51
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    const-string p1, "UTF-8"

    .line 1424
    invoke-virtual {v2, p1}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->parse(Ljava/lang/String;)Lcom/gen5w/launcher/render/MiniSvgDrawable;

    move-result-object p1

    const/16 v1, 0x40

    .line 1426
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 1427
    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 1429
    new-instance v4, Landroid/graphics/Paint;

    const/4 v5, 0x1

    invoke-direct {v4, v5}, Landroid/graphics/Paint;-><init>(I)V

    if-eqz p2, :cond_77

    const v6, -0xeac7a6

    goto :goto_7a

    :cond_77
    const v6, -0xeed6bc

    .line 1430
    :goto_7a
    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 1431
    new-instance v6, Landroid/graphics/Paint;

    invoke-direct {v6, v5}, Landroid/graphics/Paint;-><init>(I)V

    .line 1432
    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v6, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v5, 0x40000000    # 2.0f

    .line 1433
    invoke-virtual {v6, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    if-eqz p2, :cond_92

    const v5, -0x33c74208    # -4.8429024E7f

    goto :goto_95

    :cond_92
    const v5, 0x7738bdf8

    .line 1434
    :goto_95
    invoke-virtual {v6, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1435
    new-instance v5, Landroid/graphics/RectF;

    int-to-float v1, v1

    const/high16 v7, 0x3f800000    # 1.0f

    sub-float/2addr v1, v7

    invoke-direct {v5, v7, v7, v1, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v1, 0x41700000    # 15.0f

    .line 1436
    invoke-virtual {v3, v5, v1, v1, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1437
    invoke-virtual {v3, v5, v1, v1, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1439
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    if-eqz p2, :cond_b1

    const p2, -0x822c04

    goto :goto_b4

    :cond_b1
    const p2, -0x1d0d01

    :goto_b4
    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, p2, v4}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    .line 1440
    invoke-virtual {p1, v1}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    const/16 p2, 0xe

    const/16 v1, 0x32

    .line 1442
    invoke-virtual {p1, p2, p2, v1, v1}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->setBounds(IIII)V

    .line 1443
    invoke-virtual {p1, v3}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->draw(Landroid/graphics/Canvas;)V

    .line 1445
    sget-object p1, Lcom/gen5w/launcher/action/AppLauncher;->SVG_BADGE_BMP_CACHE:Ljava/util/Map;

    monitor-enter p1
    :try_end_c9
    .catch Ljava/lang/Throwable; {:try_start_51 .. :try_end_c9} :catch_e5

    .line 1446
    :try_start_c9
    sget-object p2, Lcom/gen5w/launcher/action/AppLauncher;->SVG_BADGE_BMP_CACHE:Ljava/util/Map;

    invoke-interface {p2, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1447
    monitor-exit p1

    goto :goto_d8

    :catchall_d0
    move-exception p0

    monitor-exit p1
    :try_end_d2
    .catchall {:try_start_c9 .. :try_end_d2} :catchall_d0

    :try_start_d2
    throw p0

    :catchall_d3
    move-exception p0

    .line 1422
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 1423
    throw p0

    .line 1450
    :cond_d8
    :goto_d8
    new-instance p1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-direct {p1, p0, v2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V
    :try_end_e1
    .catch Ljava/lang/Throwable; {:try_start_d2 .. :try_end_e1} :catch_e5

    return-object p1

    :catchall_e2
    move-exception p0

    .line 1411
    :try_start_e3
    monitor-exit v1
    :try_end_e4
    .catchall {:try_start_e3 .. :try_end_e4} :catchall_e2

    :try_start_e4
    throw p0
    :try_end_e5
    .catch Ljava/lang/Throwable; {:try_start_e4 .. :try_end_e5} :catch_e5

    :catch_e5
    const/4 p0, 0x0

    return-object p0
.end method

.method private static cleanDisplayLabel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;)Ljava/lang/String;
    .registers 5

    if-nez p0, :cond_5

    const-string p0, ""

    goto :goto_9

    .line 1123
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    :goto_9
    if-eqz p3, :cond_34

    .line 1124
    iget-object v0, p3, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->title:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_34

    .line 1125
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2d

    invoke-virtual {p0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2d

    invoke-static {p0}, Lcom/gen5w/launcher/action/AppLauncher;->looksLikePackageName(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2d

    const-string v0, "HKMC_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_34

    .line 1126
    :cond_2d
    iget-object p0, p3, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->title:Ljava/lang/String;

    invoke-static {p0}, Lcom/gen5w/launcher/action/AppLauncher;->stripArrowDetails(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1128
    :cond_34
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_42

    invoke-static {p0}, Lcom/gen5w/launcher/action/AppLauncher;->looksLikePackageName(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_41

    goto :goto_42

    :cond_41
    return-object p0

    .line 1129
    :cond_42
    :goto_42
    invoke-static {p2}, Lcom/gen5w/launcher/action/AppLauncher;->shortClassName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gen5w/launcher/action/AppLauncher;->humanizeToken(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1130
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_59

    const-string p2, "Main"

    invoke-virtual {p2, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_59

    return-object p0

    .line 1131
    :cond_59
    invoke-static {p1}, Lcom/gen5w/launcher/action/AppLauncher;->lastSegment(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gen5w/launcher/action/AppLauncher;->humanizeToken(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1132
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_69

    const-string p0, "Application"

    :cond_69
    return-object p0
.end method

.method private static cleanSubtitle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Z)Ljava/lang/String;
    .registers 6

    if-nez p0, :cond_5

    const-string p0, ""

    goto :goto_b

    .line 1072
    :cond_5
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    :goto_b
    if-nez p1, :cond_10

    const-string p1, ""

    goto :goto_16

    .line 1073
    :cond_10
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    :goto_16
    if-nez p2, :cond_1b

    const-string p2, ""

    goto :goto_21

    .line 1074
    :cond_1b
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    :goto_21
    const-string v0, "nemesis"

    .line 1075
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_18f

    const-string v0, "nemesis"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_18f

    const-string v0, "nemesis"

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_3b

    goto/16 :goto_18f

    :cond_3b
    const-string p2, "hmgapi.app"

    .line 1078
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_18c

    const-string p2, "hmg-api"

    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4d

    goto/16 :goto_18c

    :cond_4d
    const-string p2, "com.gen5w.launcher"

    .line 1081
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_58

    const-string p0, "Themes & Store"

    return-object p0

    :cond_58
    if-eqz p4, :cond_5d

    const-string p0, "HMG-API Mod"

    return-object p0

    :cond_5d
    if-eqz p3, :cond_6e

    .line 1087
    iget-object p2, p3, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->category:Ljava/lang/String;

    if-eqz p2, :cond_6e

    iget-object p2, p3, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->category:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_6e

    .line 1088
    iget-object p0, p3, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->category:Ljava/lang/String;

    return-object p0

    :cond_6e
    const-string p2, "settings"

    .line 1090
    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_189

    const-string p2, "setting"

    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_189

    const-string p2, "setup"

    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_189

    const-string p0, "userprofile"

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_90

    goto/16 :goto_189

    :cond_90
    const-string p0, "climate"

    .line 1093
    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_186

    const-string p0, "ev"

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_186

    const-string p0, "hev"

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_186

    const-string p0, "pureair"

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_186

    const-string p0, "rear_care"

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_ba

    goto/16 :goto_186

    :cond_ba
    const-string p0, "navi"

    .line 1096
    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_183

    const-string p0, "dvrs"

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_183

    const-string p0, "iot"

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_183

    const-string p0, "vrm"

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_dc

    goto/16 :goto_183

    :cond_dc
    const-string p0, "radio"

    .line 1099
    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_180

    const-string p0, "media"

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_180

    const-string p0, "usbmusic"

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_180

    const-string p0, "usbvideo"

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_180

    const-string p0, "btaudio"

    .line 1100
    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_180

    const-string p0, "naturesound"

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_180

    const-string p0, "hddata"

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_180

    const-string p0, "soundhound"

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_11d

    goto :goto_180

    :cond_11d
    const-string p0, "bluetooth"

    .line 1103
    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_17d

    const-string p0, "dipo"

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_17d

    const-string p0, "projection"

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_17d

    const-string p0, "voicedialer"

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_17d

    const-string p0, "voicememo"

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_146

    goto :goto_17d

    :cond_146
    const-string p0, "com.android."

    .line 1106
    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_17a

    const-string p0, "com.hkmc."

    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_17a

    const-string p0, "com.daudio."

    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_17a

    const-string p0, "com.mobis."

    .line 1107
    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_17a

    const-string p0, "com.mnsoft."

    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_17a

    const-string p0, "android"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_177

    goto :goto_17a

    :cond_177
    const-string p0, "Installed App"

    return-object p0

    :cond_17a
    :goto_17a
    const-string p0, "OEM Vehicle App"

    return-object p0

    :cond_17d
    :goto_17d
    const-string p0, "Phone & Rear"

    return-object p0

    :cond_180
    :goto_180
    const-string p0, "Radio & Media"

    return-object p0

    :cond_183
    :goto_183
    const-string p0, "Navi & Vehicle"

    return-object p0

    :cond_186
    :goto_186
    const-string p0, "Climate & EV"

    return-object p0

    :cond_189
    :goto_189
    const-string p0, "System & Tools"

    return-object p0

    :cond_18c
    :goto_18c
    const-string p0, "Mod Platform"

    return-object p0

    :cond_18f
    :goto_18f
    const-string p0, "NEMESIS Installer"

    return-object p0
.end method

.method private static componentKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 1526
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-nez p0, :cond_a

    const-string v1, ""

    goto :goto_b

    :cond_a
    move-object v1, p0

    :goto_b
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0, p1}, Lcom/gen5w/launcher/action/AppLauncher;->normalizeClassName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static createConfiguredEntry(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;[BLcom/gen5w/launcher/action/StockMenuCatalog$StockItem;ZZLjava/lang/String;Ljava/util/Map;Z)Lcom/gen5w/launcher/action/AppLauncher$AppEntry;
    .registers 42
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/content/pm/PackageManager;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Landroid/graphics/drawable/Drawable;",
            "[B",
            "Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;",
            "ZZ",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/gen5w/launcher/action/AppCatalogOverrides$OverrideEntry;",
            ">;Z)",
            "Lcom/gen5w/launcher/action/AppLauncher$AppEntry;"
        }
    .end annotation

    move-object/from16 v1, p2

    move-object/from16 v0, p3

    move-object/from16 v15, p4

    move-object/from16 v14, p5

    move-object/from16 v13, p8

    move-object/from16 v2, p12

    if-eqz v13, :cond_11

    .line 880
    iget-object v3, v13, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->id:Ljava/lang/String;

    goto :goto_13

    :cond_11
    const-string v3, ""

    .line 881
    :goto_13
    invoke-static {v1, v15, v14, v3}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->resolveMeta(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/AppCatalogOverrides$CuratedMeta;

    move-result-object v12

    if-eqz p10, :cond_30

    if-eqz v0, :cond_30

    .line 884
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_30

    invoke-static/range {p3 .. p3}, Lcom/gen5w/launcher/action/AppLauncher;->looksLikePackageName(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_30

    .line 885
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_54

    :cond_30
    if-eqz v12, :cond_3d

    .line 886
    iget-object v3, v12, Lcom/gen5w/launcher/action/AppCatalogOverrides$CuratedMeta;->primaryName:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3d

    .line 887
    iget-object v0, v12, Lcom/gen5w/launcher/action/AppCatalogOverrides$CuratedMeta;->primaryName:Ljava/lang/String;

    goto :goto_54

    :cond_3d
    if-eqz v0, :cond_4e

    .line 888
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_4e

    .line 889
    invoke-static {v0, v15, v14, v13}, Lcom/gen5w/launcher/action/AppLauncher;->cleanDisplayLabel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;)Ljava/lang/String;

    move-result-object v0

    goto :goto_54

    :cond_4e
    const-string v0, ""

    .line 891
    invoke-static {v0, v15, v14, v13}, Lcom/gen5w/launcher/action/AppLauncher;->cleanDisplayLabel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;)Ljava/lang/String;

    move-result-object v0

    :goto_54
    if-eqz v2, :cond_5d

    .line 894
    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gen5w/launcher/action/AppCatalogOverrides$OverrideEntry;

    goto :goto_5e

    :cond_5d
    const/4 v2, 0x0

    :goto_5e
    if-eqz v2, :cond_64

    .line 895
    iget-object v3, v2, Lcom/gen5w/launcher/action/AppCatalogOverrides$OverrideEntry;->customLabel:Ljava/lang/String;

    :goto_62
    move-object v11, v3

    goto :goto_67

    :cond_64
    const-string v3, ""

    goto :goto_62

    .line 896
    :goto_67
    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_6f

    move-object v10, v11

    goto :goto_70

    :cond_6f
    move-object v10, v0

    :goto_70
    const/4 v3, 0x1

    const/16 v17, 0x0

    if-nez p10, :cond_80

    const-string v4, ""

    .line 897
    invoke-static {v10, v15, v14, v4}, Lcom/gen5w/launcher/action/AppLauncher;->isTopEcosystemEntry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_7e

    goto :goto_80

    :cond_7e
    const/4 v9, 0x0

    goto :goto_81

    :cond_80
    :goto_80
    const/4 v9, 0x1

    :goto_81
    if-eqz v9, :cond_88

    const-string v4, "HMG-API"

    :goto_85
    move-object/from16 v18, v4

    goto :goto_8f

    :cond_88
    if-nez p11, :cond_8d

    const-string v4, ""

    goto :goto_85

    :cond_8d
    move-object/from16 v18, p11

    :goto_8f
    if-eqz v2, :cond_9a

    .line 899
    iget-boolean v4, v2, Lcom/gen5w/launcher/action/AppCatalogOverrides$OverrideEntry;->hasHiddenOverride:Z

    if-eqz v4, :cond_9a

    iget-boolean v4, v2, Lcom/gen5w/launcher/action/AppCatalogOverrides$OverrideEntry;->hidden:Z

    move/from16 v19, v4

    goto :goto_a5

    :cond_9a
    if-eqz v12, :cond_a3

    iget-boolean v4, v12, Lcom/gen5w/launcher/action/AppCatalogOverrides$CuratedMeta;->defaultHidden:Z

    if-eqz v4, :cond_a3

    const/16 v19, 0x1

    goto :goto_a5

    :cond_a3
    const/16 v19, 0x0

    :goto_a5
    if-eqz v2, :cond_ac

    .line 901
    iget-object v2, v2, Lcom/gen5w/launcher/action/AppCatalogOverrides$OverrideEntry;->iconOverride:Ljava/lang/String;

    :goto_a9
    move-object/from16 v20, v2

    goto :goto_af

    :cond_ac
    const-string v2, ""

    goto :goto_a9

    :goto_af
    if-eqz v12, :cond_bc

    .line 902
    iget-object v2, v12, Lcom/gen5w/launcher/action/AppCatalogOverrides$CuratedMeta;->svgPath:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_bc

    .line 903
    iget-object v2, v12, Lcom/gen5w/launcher/action/AppCatalogOverrides$CuratedMeta;->svgPath:Ljava/lang/String;

    goto :goto_c0

    .line 904
    :cond_bc
    invoke-static {v10, v15, v14, v13, v9}, Lcom/gen5w/launcher/action/AppLauncher;->pickFallbackSvgPath(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Z)Ljava/lang/String;

    move-result-object v2

    :goto_c0
    move-object/from16 v21, v2

    .line 905
    new-array v8, v3, [Ljava/lang/String;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object v4, v15

    move-object v5, v14

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v22, v8

    move-object v8, v10

    move/from16 v23, v9

    move-object v9, v13

    move-object v1, v10

    move/from16 v10, v23

    move-object/from16 v24, v11

    move/from16 v11, p13

    move-object/from16 v25, v0

    move-object v0, v12

    move-object/from16 v12, v20

    move-object/from16 v26, v1

    move-object v1, v13

    move-object/from16 v13, v21

    move-object/from16 v14, v22

    .line 906
    invoke-static/range {v2 .. v14}, Lcom/gen5w/launcher/action/AppLauncher;->resolveAppIcon(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;[BLjava/lang/String;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;ZZLjava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v8

    if-eqz v0, :cond_103

    .line 910
    iget-object v2, v0, Lcom/gen5w/launcher/action/AppCatalogOverrides$CuratedMeta;->category:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_103

    move/from16 v10, v23

    if-nez v10, :cond_105

    .line 911
    iget-object v2, v0, Lcom/gen5w/launcher/action/AppCatalogOverrides$CuratedMeta;->category:Ljava/lang/String;

    move-object v5, v2

    move-object/from16 v2, v25

    move-object/from16 v11, v26

    :goto_100
    move-object/from16 v7, p5

    goto :goto_117

    :cond_103
    move/from16 v10, v23

    :cond_105
    if-eqz p10, :cond_10c

    const-string v2, "mod"

    :goto_109
    move-object/from16 v11, v26

    goto :goto_10f

    :cond_10c
    const-string v2, ""

    goto :goto_109

    .line 912
    :goto_10f
    invoke-static {v11, v15, v2, v1, v10}, Lcom/gen5w/launcher/action/AppLauncher;->cleanSubtitle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Z)Ljava/lang/String;

    move-result-object v2

    move-object v5, v2

    move-object/from16 v2, v25

    goto :goto_100

    .line 913
    :goto_117
    invoke-static {v2, v15, v7, v0}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->buildSuggestionsForEntry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/action/AppCatalogOverrides$CuratedMeta;)Ljava/util/List;

    move-result-object v16

    .line 914
    new-instance v21, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;

    aget-object v14, v22, v17

    move-object v3, v2

    move-object/from16 v0, v21

    move-object/from16 v1, p2

    move-object v2, v11

    move-object/from16 v4, v24

    move-object v6, v15

    move/from16 v9, p9

    move-object/from16 v11, v18

    move-object/from16 v12, p8

    move-object/from16 v13, v20

    move/from16 v15, v19

    invoke-direct/range {v0 .. v16}, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;ZZLjava/lang/String;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/lang/String;ZLjava/util/List;)V

    return-object v21
.end method

.method private static decodeBytesDrawable(Landroid/content/Context;Ljava/lang/String;[B)Landroid/graphics/drawable/Drawable;
    .registers 5

    .line 1486
    :try_start_0
    sget-object v0, Lcom/gen5w/launcher/action/AppLauncher;->MOD_ICON_BMP_CACHE:Landroid/util/LruCache;

    monitor-enter v0
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_38

    .line 1487
    :try_start_3
    sget-object v1, Lcom/gen5w/launcher/action/AppLauncher;->MOD_ICON_BMP_CACHE:Landroid/util/LruCache;

    invoke-virtual {v1, p1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    .line 1488
    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_35

    if-eqz v1, :cond_14

    .line 1489
    :try_start_e
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_29

    :cond_14
    const/16 v0, 0x80

    .line 1490
    invoke-static {p2, v0, v0}, Lcom/gen5w/launcher/render/AssetResolver;->decodeBitmapBounded([BII)Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_29

    .line 1492
    sget-object p2, Lcom/gen5w/launcher/action/AppLauncher;->MOD_ICON_BMP_CACHE:Landroid/util/LruCache;

    monitor-enter p2
    :try_end_1f
    .catch Ljava/lang/Throwable; {:try_start_e .. :try_end_1f} :catch_38

    .line 1493
    :try_start_1f
    sget-object v0, Lcom/gen5w/launcher/action/AppLauncher;->MOD_ICON_BMP_CACHE:Landroid/util/LruCache;

    invoke-virtual {v0, p1, v1}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1494
    monitor-exit p2

    goto :goto_29

    :catchall_26
    move-exception p0

    monitor-exit p2
    :try_end_28
    .catchall {:try_start_1f .. :try_end_28} :catchall_26

    :try_start_28
    throw p0

    :cond_29
    :goto_29
    if-eqz v1, :cond_38

    .line 1498
    new-instance p1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-direct {p1, p0, v1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V
    :try_end_34
    .catch Ljava/lang/Throwable; {:try_start_28 .. :try_end_34} :catch_38

    return-object p1

    :catchall_35
    move-exception p0

    .line 1488
    :try_start_36
    monitor-exit v0
    :try_end_37
    .catchall {:try_start_36 .. :try_end_37} :catchall_35

    :try_start_37
    throw p0
    :try_end_38
    .catch Ljava/lang/Throwable; {:try_start_37 .. :try_end_38} :catch_38

    :catch_38
    :cond_38
    const/4 p0, 0x0

    return-object p0
.end method

.method private static decodeBytesDrawable(Landroid/content/Context;[B)Landroid/graphics/drawable/Drawable;
    .registers 4

    if-eqz p1, :cond_29

    .line 1477
    array-length v0, p1

    if-nez v0, :cond_6

    goto :goto_29

    .line 1480
    :cond_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "bytes:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/util/Arrays;->hashCode([B)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v1, p1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, p1}, Lcom/gen5w/launcher/action/AppLauncher;->decodeBytesDrawable(Landroid/content/Context;Ljava/lang/String;[B)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0

    :cond_29
    :goto_29
    const/4 p0, 0x0

    return-object p0
.end method

.method private static hasCustomIconResource(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    const/4 v0, 0x0

    if-eqz p0, :cond_42

    if-eqz p1, :cond_42

    .line 1240
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_c

    goto :goto_42

    :cond_c
    const/4 v1, 0x1

    if-eqz p2, :cond_35

    .line 1242
    :try_start_f
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_35

    .line 1243
    new-instance v2, Landroid/content/ComponentName;

    invoke-static {p1, p2}, Lcom/gen5w/launcher/action/AppLauncher;->normalizeClassName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {v2, p1, p2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v2, v0}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;

    move-result-object p2

    if-eqz p2, :cond_35

    .line 1245
    iget p0, p2, Landroid/content/pm/ActivityInfo;->icon:I

    if-eqz p0, :cond_29

    return v1

    .line 1246
    :cond_29
    iget-object p0, p2, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz p0, :cond_34

    iget-object p0, p2, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget p0, p0, Landroid/content/pm/ApplicationInfo;->icon:I

    if-eqz p0, :cond_34

    return v1

    :cond_34
    return v0

    .line 1250
    :cond_35
    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    if-eqz p0, :cond_40

    .line 1251
    iget p0, p0, Landroid/content/pm/ApplicationInfo;->icon:I
    :try_end_3d
    .catch Ljava/lang/Throwable; {:try_start_f .. :try_end_3d} :catch_41

    if-eqz p0, :cond_40

    const/4 v0, 0x1

    :cond_40
    return v0

    :catch_41
    return v1

    :cond_42
    :goto_42
    return v0
.end method

.method private static humanizeToken(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    if-eqz p0, :cond_69

    .line 1155
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_69

    :cond_9
    const-string v0, "Activity"

    const-string v1, ""

    .line 1156
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Main"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x5f

    const/16 v2, 0x20

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 1157
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2c

    goto :goto_2d

    :cond_2c
    move-object p0, v0

    .line 1158
    :goto_2d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 1159
    :goto_33
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v1, v3, :cond_60

    .line 1160
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-lez v1, :cond_54

    .line 1161
    invoke-static {v3}, Ljava/lang/Character;->isUpperCase(C)Z

    move-result v4

    if-eqz v4, :cond_54

    add-int/lit8 v4, v1, -0x1

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v4

    if-eqz v4, :cond_54

    .line 1162
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_54
    if-nez v1, :cond_5a

    .line 1164
    invoke-static {v3}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v3

    :cond_5a
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_33

    .line 1166
    :cond_60
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_69
    :goto_69
    const-string p0, ""

    return-object p0
.end method

.method static humanizeTokenForUi(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 1151
    invoke-static {p0}, Lcom/gen5w/launcher/action/AppLauncher;->shortClassName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gen5w/launcher/action/AppLauncher;->humanizeToken(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static isComponentPresent(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    const/4 v0, 0x0

    if-eqz p1, :cond_34

    .line 555
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_34

    if-eqz p2, :cond_34

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_12

    goto :goto_34

    :cond_12
    :try_start_12
    const-string v1, "."

    .line 559
    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_29

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 560
    :cond_29
    new-instance v1, Landroid/content/ComponentName;

    invoke-direct {v1, p1, p2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v1, v0}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;
    :try_end_31
    .catch Ljava/lang/Throwable; {:try_start_12 .. :try_end_31} :catch_33

    const/4 p0, 0x1

    return p0

    :catch_33
    return v0

    :cond_34
    :goto_34
    return v0
.end method

.method private static isDefaultAndroidIcon(Landroid/content/pm/PackageManager;Landroid/graphics/drawable/Drawable;)Z
    .registers 11

    const/4 v0, 0x1

    if-eqz p0, :cond_9b

    if-nez p1, :cond_7

    goto/16 :goto_9b

    :cond_7
    const/4 v1, 0x0

    .line 1260
    :try_start_8
    sget-object v2, Lcom/gen5w/launcher/action/AppLauncher;->DEFAULT_ICON_LOCK:Ljava/lang/Object;

    monitor-enter v2
    :try_end_b
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_b} :catch_9a

    .line 1261
    :try_start_b
    sget-boolean v3, Lcom/gen5w/launcher/action/AppLauncher;->defaultIconChecked:Z

    if-nez v3, :cond_23

    .line 1262
    sput-boolean v0, Lcom/gen5w/launcher/action/AppLauncher;->defaultIconChecked:Z

    .line 1263
    invoke-virtual {p0}, Landroid/content/pm/PackageManager;->getDefaultActivityIcon()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    if-eqz p0, :cond_23

    .line 1265
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v3

    sput-object v3, Lcom/gen5w/launcher/action/AppLauncher;->cachedDefaultConstantState:Landroid/graphics/drawable/Drawable$ConstantState;

    .line 1266
    invoke-static {p0}, Lcom/gen5w/launcher/action/AppLauncher;->renderSample24x24(Landroid/graphics/drawable/Drawable;)[I

    move-result-object p0

    sput-object p0, Lcom/gen5w/launcher/action/AppLauncher;->cachedDefaultIconPixels:[I

    .line 1269
    :cond_23
    monitor-exit v2
    :try_end_24
    .catchall {:try_start_b .. :try_end_24} :catchall_97

    .line 1270
    :try_start_24
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object p0

    if-eqz p0, :cond_37

    .line 1271
    sget-object v2, Lcom/gen5w/launcher/action/AppLauncher;->cachedDefaultConstantState:Landroid/graphics/drawable/Drawable$ConstantState;

    if-eqz v2, :cond_37

    sget-object v2, Lcom/gen5w/launcher/action/AppLauncher;->cachedDefaultConstantState:Landroid/graphics/drawable/Drawable$ConstantState;

    invoke-virtual {p0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_37

    return v0

    .line 1274
    :cond_37
    sget-object p0, Lcom/gen5w/launcher/action/AppLauncher;->cachedDefaultIconPixels:[I

    if-nez p0, :cond_3c

    return v1

    .line 1275
    :cond_3c
    invoke-static {p1}, Lcom/gen5w/launcher/action/AppLauncher;->renderSample24x24(Landroid/graphics/drawable/Drawable;)[I

    move-result-object p0

    if-nez p0, :cond_43

    return v1

    :cond_43
    const/4 p1, 0x0

    const/4 v2, 0x0

    .line 1278
    :goto_45
    array-length v3, p0

    if-ge p1, v3, :cond_8d

    .line 1279
    sget-object v3, Lcom/gen5w/launcher/action/AppLauncher;->cachedDefaultIconPixels:[I

    aget v3, v3, p1

    .line 1280
    aget v4, p0, p1

    shr-int/lit8 v5, v3, 0x18

    and-int/lit16 v5, v5, 0xff

    shr-int/lit8 v6, v4, 0x18

    and-int/lit16 v6, v6, 0xff

    sub-int/2addr v5, v6

    .line 1281
    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    shr-int/lit8 v6, v3, 0x10

    and-int/lit16 v6, v6, 0xff

    shr-int/lit8 v7, v4, 0x10

    and-int/lit16 v7, v7, 0xff

    sub-int/2addr v6, v7

    .line 1282
    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v6

    shr-int/lit8 v7, v3, 0x8

    and-int/lit16 v7, v7, 0xff

    shr-int/lit8 v8, v4, 0x8

    and-int/lit16 v8, v8, 0xff

    sub-int/2addr v7, v8

    .line 1283
    invoke-static {v7}, Ljava/lang/Math;->abs(I)I

    move-result v7

    and-int/lit16 v3, v3, 0xff

    and-int/lit16 v4, v4, 0xff

    sub-int/2addr v3, v4

    .line 1284
    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    const/16 v4, 0x12

    if-gt v5, v4, :cond_8a

    if-gt v6, v4, :cond_8a

    if-gt v7, v4, :cond_8a

    if-gt v3, v4, :cond_8a

    add-int/lit8 v2, v2, 0x1

    :cond_8a
    add-int/lit8 p1, p1, 0x1

    goto :goto_45

    .line 1289
    :cond_8d
    array-length p0, p0

    mul-int/lit8 p0, p0, 0x5a

    div-int/lit8 p0, p0, 0x64
    :try_end_92
    .catch Ljava/lang/Throwable; {:try_start_24 .. :try_end_92} :catch_9a

    if-lt v2, p0, :cond_95

    goto :goto_96

    :cond_95
    const/4 v0, 0x0

    :goto_96
    return v0

    :catchall_97
    move-exception p0

    .line 1269
    :try_start_98
    monitor-exit v2
    :try_end_99
    .catchall {:try_start_98 .. :try_end_99} :catchall_97

    :try_start_99
    throw p0
    :try_end_9a
    .catch Ljava/lang/Throwable; {:try_start_99 .. :try_end_9a} :catch_9a

    :catch_9a
    return v1

    :cond_9b
    :goto_9b
    return v0
.end method

.method private static isTopEcosystemEntry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    .line 1065
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-nez p0, :cond_9

    const-string p0, ""

    :cond_9
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p1, :cond_16

    const-string p0, ""

    goto :goto_17

    :cond_16
    move-object p0, p1

    :goto_17
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p2, :cond_23

    const-string p2, ""

    .line 1066
    :cond_23
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p3, :cond_2f

    const-string p3, ""

    :cond_2f
    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object p2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, p2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string p2, "nemesis"

    .line 1067
    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_5f

    const-string p2, "hmgapi"

    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_5f

    const-string p2, "hmg-api"

    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_5f

    const-string p0, "com.gen5w.launcher"

    .line 1068
    invoke-virtual {p0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_5d

    goto :goto_5f

    :cond_5d
    const/4 p0, 0x0

    goto :goto_60

    :cond_5f
    :goto_5f
    const/4 p0, 0x1

    :goto_60
    return p0
.end method

.method private static lastSegment(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    if-eqz p0, :cond_1e

    .line 1145
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_1e

    :cond_9
    const/16 v0, 0x2e

    .line 1146
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-ltz v0, :cond_1d

    add-int/lit8 v0, v0, 0x1

    .line 1147
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_1d

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_1d
    return-object p0

    :cond_1e
    :goto_1e
    const-string p0, ""

    return-object p0
.end method

.method public static launchAction(Landroid/content/Context;Lcom/gen5w/launcher/model/ActionSpec;)Z
    .registers 11

    if-nez p1, :cond_4

    const/4 p0, 0x0

    return p0

    :cond_4
    const-string v0, "preset"

    .line 128
    iget-object v1, p1, Lcom/gen5w/launcher/model/ActionSpec;->type:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 129
    iget-object p1, p1, Lcom/gen5w/launcher/model/ActionSpec;->cmd:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/gen5w/launcher/action/AppLauncher;->launchPreset(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_15
    const-string v0, "launch_climate"

    .line 131
    iget-object v1, p1, Lcom/gen5w/launcher/model/ActionSpec;->type:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24

    .line 132
    invoke-static {p0}, Lcom/gen5w/launcher/action/AppLauncher;->launchClimate(Landroid/content/Context;)Z

    move-result p0

    return p0

    :cond_24
    const-string v0, "broadcast"

    .line 134
    iget-object v1, p1, Lcom/gen5w/launcher/model/ActionSpec;->type:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_33

    .line 135
    invoke-static {p0, p1}, Lcom/gen5w/launcher/action/AppLauncher;->sendActionBroadcast(Landroid/content/Context;Lcom/gen5w/launcher/model/ActionSpec;)Z

    move-result p0

    return p0

    :cond_33
    const-string v0, "root_broadcast"

    .line 137
    iget-object v1, p1, Lcom/gen5w/launcher/model/ActionSpec;->type:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_84

    const-string v0, "root_start"

    iget-object v1, p1, Lcom/gen5w/launcher/model/ActionSpec;->type:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_84

    const-string v0, "root_service"

    iget-object v1, p1, Lcom/gen5w/launcher/model/ActionSpec;->type:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_52

    goto :goto_84

    :cond_52
    const-string v0, "launch_projection"

    .line 158
    iget-object v1, p1, Lcom/gen5w/launcher/model/ActionSpec;->type:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_61

    .line 159
    invoke-static {p0, p1}, Lcom/gen5w/launcher/action/AppLauncher;->launchProjection(Landroid/content/Context;Lcom/gen5w/launcher/model/ActionSpec;)Z

    move-result p0

    return p0

    :cond_61
    const-string v0, "car_cmd"

    .line 161
    iget-object v1, p1, Lcom/gen5w/launcher/model/ActionSpec;->type:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_74

    .line 162
    iget-object v0, p1, Lcom/gen5w/launcher/model/ActionSpec;->cmd:Ljava/lang/String;

    iget-object p1, p1, Lcom/gen5w/launcher/model/ActionSpec;->extraVal:Ljava/lang/String;

    invoke-static {p0, v0, p1}, Lcom/gen5w/launcher/action/AppLauncher;->sendCarCommand(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 164
    :cond_74
    iget-object v1, p1, Lcom/gen5w/launcher/model/ActionSpec;->pkg:Ljava/lang/String;

    iget-object v2, p1, Lcom/gen5w/launcher/model/ActionSpec;->cls:Ljava/lang/String;

    iget-object v3, p1, Lcom/gen5w/launcher/model/ActionSpec;->actionName:Ljava/lang/String;

    iget-object v4, p1, Lcom/gen5w/launcher/model/ActionSpec;->fallbackPkg:Ljava/lang/String;

    iget-object v5, p1, Lcom/gen5w/launcher/model/ActionSpec;->fallbackCls:Ljava/lang/String;

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/action/AppLauncher;->launchComponentOrPackage(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_84
    :goto_84
    const-string v0, "root_broadcast"

    .line 138
    iget-object v1, p1, Lcom/gen5w/launcher/model/ActionSpec;->type:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_92

    const-string v0, "bcast"

    :goto_90
    move-object v1, v0

    goto :goto_a2

    :cond_92
    const-string v0, "root_service"

    .line 139
    iget-object v1, p1, Lcom/gen5w/launcher/model/ActionSpec;->type:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9f

    const-string v0, "service"

    goto :goto_90

    :cond_9f
    const-string v0, "start"

    goto :goto_90

    .line 140
    :goto_a2
    iget-object v2, p1, Lcom/gen5w/launcher/model/ActionSpec;->pkg:Ljava/lang/String;

    iget-object v3, p1, Lcom/gen5w/launcher/model/ActionSpec;->cls:Ljava/lang/String;

    iget-object v4, p1, Lcom/gen5w/launcher/model/ActionSpec;->actionName:Ljava/lang/String;

    iget-object v5, p1, Lcom/gen5w/launcher/model/ActionSpec;->extraKey:Ljava/lang/String;

    iget-object v6, p1, Lcom/gen5w/launcher/model/ActionSpec;->extraType:Ljava/lang/String;

    iget-object v7, p1, Lcom/gen5w/launcher/model/ActionSpec;->extraVal:Ljava/lang/String;

    new-instance v8, Lcom/gen5w/launcher/action/AppLauncher$1;

    invoke-direct {v8, p0}, Lcom/gen5w/launcher/action/AppLauncher$1;-><init>(Landroid/content/Context;)V

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/ipc/SwitcherClient;->runRootAmAsync(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/SwitcherClient$SimpleCallback;)V

    const/4 p0, 0x1

    return p0
.end method

.method public static launchClimate(Landroid/content/Context;)Z
    .registers 14

    const-string v0, "com.hkmc.telematics.service.apps.climate"

    const/4 v1, 0x3

    .line 422
    new-array v1, v1, [Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".activities.NewClimateControl"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ".activities.InteriorClimateNew"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x1

    aput-object v2, v1, v4

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ".activities.InteriorClimate"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x2

    aput-object v2, v1, v5

    .line 427
    array-length v2, v1

    const/4 v5, 0x0

    :goto_43
    if-ge v5, v2, :cond_6a

    aget-object v6, v1, v5

    .line 428
    new-instance v7, Landroid/content/Intent;

    const-string v8, "android.intent.action.MAIN"

    invoke-direct {v7, v8}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 429
    new-instance v8, Landroid/content/ComponentName;

    invoke-direct {v8, v0, v6}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v7, v8}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    const/high16 v6, 0x14000000

    .line 430
    invoke-virtual {v7, v6}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const-string v6, "CLIMATE_SHORT_KEY"

    .line 431
    invoke-virtual {v7, v6, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 432
    invoke-static {p0, v7}, Lcom/gen5w/launcher/action/AppLauncher;->tryStartIntent(Landroid/content/Context;Landroid/content/Intent;)Z

    move-result v6

    if-eqz v6, :cond_67

    return v4

    :cond_67
    add-int/lit8 v5, v5, 0x1

    goto :goto_43

    .line 436
    :cond_6a
    invoke-static {p0, v0}, Lcom/gen5w/launcher/action/AppLauncher;->tryLaunchPackage(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_71

    return v4

    :cond_71
    const-string v0, "com.hkmc.telematics.service.apps.climate.REQUEST_CLIMATE"

    const-string v1, "activityEntryPoint"

    .line 439
    invoke-static {p0, v0, v1, v3}, Lcom/gen5w/launcher/action/AppLauncher;->sendActionBroadcast(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)Z

    const-string v5, "bcast"

    const-string v6, ""

    const-string v7, ""

    const-string v8, "com.hkmc.telematics.service.apps.climate.REQUEST_CLIMATE"

    const-string v9, "activityEntryPoint"

    const-string v10, "int"

    const-string v11, "0"

    .line 440
    new-instance v12, Lcom/gen5w/launcher/action/AppLauncher$7;

    invoke-direct {v12, p0}, Lcom/gen5w/launcher/action/AppLauncher$7;-><init>(Landroid/content/Context;)V

    invoke-static/range {v5 .. v12}, Lcom/gen5w/launcher/ipc/SwitcherClient;->runRootAmAsync(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/SwitcherClient$SimpleCallback;)V

    return v4
.end method

.method public static launchComponentOrPackage(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 16

    const-string v0, "com.hkmc.telematics.service.apps.climate"

    .line 511
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d

    if-eqz p2, :cond_18

    .line 512
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_18

    const-string v0, ".UIClimate"

    invoke-virtual {p2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 513
    :cond_18
    invoke-static {p0}, Lcom/gen5w/launcher/action/AppLauncher;->launchClimate(Landroid/content/Context;)Z

    move-result p0

    return p0

    .line 515
    :cond_1d
    invoke-static {p0, p1, p2}, Lcom/gen5w/launcher/action/AppLauncher;->tryStartComponent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_25

    return v1

    :cond_25
    if-eqz p3, :cond_3e

    .line 518
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3e

    .line 519
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v2, 0x10000000

    .line 520
    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 521
    invoke-static {p0, v0}, Lcom/gen5w/launcher/action/AppLauncher;->tryStartIntent(Landroid/content/Context;Landroid/content/Intent;)Z

    move-result v0

    if-eqz v0, :cond_3e

    return v1

    .line 525
    :cond_3e
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    if-eqz p1, :cond_83

    .line 526
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_83

    if-eqz p2, :cond_83

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_83

    invoke-static {v0, p1, p2}, Lcom/gen5w/launcher/action/AppLauncher;->isComponentPresent(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_83

    const-string p4, "."

    .line 527
    invoke-virtual {p2, p4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p4

    if-eqz p4, :cond_6f

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :cond_6f
    move-object v4, p2

    const-string v2, "start"

    const-string v6, ""

    const-string v7, ""

    const-string v8, ""

    .line 529
    new-instance v9, Lcom/gen5w/launcher/action/AppLauncher$8;

    invoke-direct {v9, p0, p1}, Lcom/gen5w/launcher/action/AppLauncher$8;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    move-object v3, p1

    move-object v5, p3

    invoke-static/range {v2 .. v9}, Lcom/gen5w/launcher/ipc/SwitcherClient;->runRootAmAsync(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/SwitcherClient$SimpleCallback;)V

    return v1

    :cond_83
    if-eqz p1, :cond_92

    .line 540
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_92

    invoke-static {p0, p1}, Lcom/gen5w/launcher/action/AppLauncher;->tryLaunchPackage(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_92

    return v1

    .line 543
    :cond_92
    invoke-static {p0, p4, p5}, Lcom/gen5w/launcher/action/AppLauncher;->tryStartComponent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_99

    return v1

    :cond_99
    if-eqz p4, :cond_a8

    .line 546
    invoke-virtual {p4}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_a8

    invoke-static {p0, p4}, Lcom/gen5w/launcher/action/AppLauncher;->tryLaunchPackage(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_a8

    return v1

    :cond_a8
    if-eqz p1, :cond_b1

    .line 549
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_b1

    goto :goto_b2

    :cond_b1
    move-object p1, p3

    .line 550
    :goto_b2
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Not available on this car: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return p2
.end method

.method public static launchEntry(Landroid/content/Context;Lcom/gen5w/launcher/action/AppLauncher$AppEntry;)Z
    .registers 8

    if-nez p1, :cond_4

    const/4 p0, 0x0

    return p0

    .line 177
    :cond_4
    iget-object v0, p1, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->stockItem:Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    if-eqz v0, :cond_f

    .line 178
    iget-object p1, p1, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->stockItem:Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    invoke-static {p0, p1}, Lcom/gen5w/launcher/action/AppLauncher;->launchStockItem(Landroid/content/Context;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;)Z

    move-result p0

    return p0

    .line 180
    :cond_f
    iget-object v1, p1, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->packageName:Ljava/lang/String;

    iget-object v2, p1, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->className:Ljava/lang/String;

    const-string v3, ""

    const-string v4, ""

    const-string v5, ""

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/action/AppLauncher;->launchComponentOrPackage(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static launchFirstInstalledCandidate(Landroid/content/Context;Ljava/lang/String;[[Ljava/lang/String;)Z
    .registers 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 390
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    .line 391
    array-length v4, v2

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_d
    const/4 v7, 0x1

    if-ge v6, v4, :cond_3b

    aget-object v8, v2, v6

    .line 392
    aget-object v10, v8, v5

    .line 393
    aget-object v11, v8, v7

    .line 394
    invoke-static {v0, v10, v11}, Lcom/gen5w/launcher/action/AppLauncher;->tryStartComponent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_1d

    return v7

    .line 397
    :cond_1d
    invoke-static {v3, v10, v11}, Lcom/gen5w/launcher/action/AppLauncher;->isComponentPresent(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_38

    const-string v9, "start"

    const-string v12, ""

    const-string v13, ""

    const-string v14, ""

    const-string v15, ""

    .line 398
    new-instance v1, Lcom/gen5w/launcher/action/AppLauncher$6;

    invoke-direct {v1, v0}, Lcom/gen5w/launcher/action/AppLauncher$6;-><init>(Landroid/content/Context;)V

    move-object/from16 v16, v1

    invoke-static/range {v9 .. v16}, Lcom/gen5w/launcher/ipc/SwitcherClient;->runRootAmAsync(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/SwitcherClient$SimpleCallback;)V

    return v7

    :cond_38
    add-int/lit8 v6, v6, 0x1

    goto :goto_d

    .line 409
    :cond_3b
    array-length v3, v2

    const/4 v4, 0x0

    :goto_3d
    if-ge v4, v3, :cond_4d

    aget-object v6, v2, v4

    .line 410
    aget-object v6, v6, v5

    invoke-static {v0, v6}, Lcom/gen5w/launcher/action/AppLauncher;->tryLaunchPackage(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_4a

    return v7

    :cond_4a
    add-int/lit8 v4, v4, 0x1

    goto :goto_3d

    :cond_4d
    if-eqz v1, :cond_6d

    .line 414
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_6d

    .line 415
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " is not available on this car"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_6d
    return v5
.end method

.method private static launchNemesisEntry(Landroid/content/Context;)Z
    .registers 9

    .line 347
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 348
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.MAIN"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "android.intent.category.LAUNCHER"

    .line 349
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const/4 v2, 0x0

    .line 350
    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v1, :cond_85

    .line 352
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1c
    :goto_1c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_85

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/ResolveInfo;

    .line 353
    iget-object v4, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-nez v4, :cond_2d

    goto :goto_1c

    .line 354
    :cond_2d
    iget-object v4, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v4, v4, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    if-nez v4, :cond_36

    const-string v4, ""

    goto :goto_3a

    :cond_36
    iget-object v4, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v4, v4, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 355
    :goto_3a
    iget-object v5, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v5, v5, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    if-nez v5, :cond_43

    const-string v5, ""

    goto :goto_47

    :cond_43
    iget-object v5, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v5, v5, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    .line 356
    :goto_47
    invoke-virtual {v3, v0}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v3

    if-nez v3, :cond_50

    const-string v3, ""

    goto :goto_54

    .line 357
    :cond_50
    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    .line 358
    :goto_54
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v3, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    const-string v6, "nemesis"

    invoke-virtual {v3, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1c

    .line 359
    invoke-static {p0, v4, v5}, Lcom/gen5w/launcher/action/AppLauncher;->tryStartComponent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1c

    return v2

    .line 363
    :cond_85
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 364
    new-instance v1, Ljava/lang/Thread;

    new-instance v3, Lcom/gen5w/launcher/action/AppLauncher$5;

    invoke-direct {v3, v0, p0}, Lcom/gen5w/launcher/action/AppLauncher$5;-><init>(Landroid/os/Handler;Landroid/content/Context;)V

    const-string p0, "launch-nemesis"

    invoke-direct {v1, v3, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 384
    invoke-virtual {v1, v2}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 385
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return v2
.end method

.method public static launchPreset(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 9

    const-string v0, "ev"

    .line 184
    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v0, :cond_20f

    const-string v0, "energy_info"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_16

    goto/16 :goto_20f

    :cond_16
    const-string v0, "climate"

    .line 192
    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_23

    .line 193
    invoke-static {p0}, Lcom/gen5w/launcher/action/AppLauncher;->launchClimate(Landroid/content/Context;)Z

    move-result p0

    return p0

    :cond_23
    const-string v0, "seat_front"

    .line 195
    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1d0

    const-string v0, "seats"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_35

    goto/16 :goto_1d0

    :cond_35
    const-string v0, "seat_rear"

    .line 208
    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5a

    const-string p1, "Rear Seat Heat & Ventilation"

    .line 209
    new-array v0, v2, [[Ljava/lang/String;

    const-string v1, "com.hkmc.telematics.service.apps.climate"

    const-string v2, "com.hkmc.telematics.service.apps.climate.activities.RearSeatHeatVentControl"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v4

    const-string v1, "com.hkmc.telematics.service.apps.climate"

    const-string v2, "com.hkmc.telematics.service.apps.climate.activities.SeatHeatVentPopup"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v3

    invoke-static {p0, p1, v0}, Lcom/gen5w/launcher/action/AppLauncher;->launchFirstInstalledCandidate(Landroid/content/Context;Ljava/lang/String;[[Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_5a
    const-string v0, "projection"

    .line 214
    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_74

    .line 215
    new-instance p1, Lcom/gen5w/launcher/model/ActionSpec;

    invoke-direct {p1}, Lcom/gen5w/launcher/model/ActionSpec;-><init>()V

    const-string v0, "com.daudio.app.phoneprojection"

    .line 216
    iput-object v0, p1, Lcom/gen5w/launcher/model/ActionSpec;->pkg:Ljava/lang/String;

    const-string v0, "com.daudio.app.phoneprojection.settings.ui.DeviceConnectionSettings"

    .line 217
    iput-object v0, p1, Lcom/gen5w/launcher/model/ActionSpec;->cls:Ljava/lang/String;

    .line 218
    invoke-static {p0, p1}, Lcom/gen5w/launcher/action/AppLauncher;->launchProjection(Landroid/content/Context;Lcom/gen5w/launcher/model/ActionSpec;)Z

    move-result p0

    return p0

    :cond_74
    const-string v0, "stock_home"

    .line 220
    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_81

    .line 221
    invoke-static {p0}, Lcom/gen5w/launcher/action/AppLauncher;->launchStockHome(Landroid/content/Context;)Z

    move-result p0

    return p0

    :cond_81
    const-string v0, "radio"

    .line 223
    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1a9

    const-string v0, "sxm"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_93

    goto/16 :goto_1a9

    :cond_93
    const-string v0, "bluelink_settings"

    .line 230
    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b8

    const-string p1, "Connected Services Settings"

    .line 231
    new-array v0, v2, [[Ljava/lang/String;

    const-string v1, "com.hkmc.telematics.apps.Vrm.main"

    const-string v2, "com.hkmc.telematics.apps.Vrm.settings.ui.BluelinkUvoSettingsMenu"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v4

    const-string v1, "com.hkmc.telematics.apps.Vrm.main"

    const-string v2, "com.hkmc.telematics.apps.Vrm.settings.ui.SettingMenuUVO"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v3

    invoke-static {p0, p1, v0}, Lcom/gen5w/launcher/action/AppLauncher;->launchFirstInstalledCandidate(Landroid/content/Context;Ljava/lang/String;[[Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_b8
    const-string v0, "screen_saver"

    .line 236
    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_dd

    const-string p1, "Screen Saver"

    .line 237
    new-array v0, v2, [[Ljava/lang/String;

    const-string v1, "com.android.displaysettings"

    const-string v2, "com.android.displaysettings.WaitDisplay"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v4

    const-string v1, "com.android.themesettings"

    const-string v2, "com.android.themesettings.WaitDisplay"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v3

    invoke-static {p0, p1, v0}, Lcom/gen5w/launcher/action/AppLauncher;->launchFirstInstalledCandidate(Landroid/content/Context;Ljava/lang/String;[[Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_dd
    const-string v0, "dvrs_act"

    .line 242
    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_111

    .line 243
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    const-string v0, "com.daudio.app.dvrs"

    invoke-static {p1, v0}, Lcom/gen5w/launcher/action/StockMenuCatalog;->isPackageInstalled(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_fb

    const-string p1, "Built-in Dashcam is not installed on this car"

    .line 244
    invoke-static {p0, p1, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return v4

    :cond_fb
    const-string p1, "com.daudio.app.dvrs"

    const-string v0, "com.daudio.app.dvrs.ui.DvrsActivity"

    .line 247
    invoke-static {p0, p1, v0}, Lcom/gen5w/launcher/action/AppLauncher;->tryStartComponent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_106

    return v3

    :cond_106
    const-string p1, "dvrs_bcast"

    .line 250
    invoke-static {p1}, Lcom/gen5w/launcher/action/StockMenuCatalog;->findPresetItem(Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/gen5w/launcher/action/AppLauncher;->launchStockItem(Landroid/content/Context;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;)Z

    move-result p0

    return p0

    :cond_111
    const-string v0, "iot_act"

    .line 252
    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_145

    .line 253
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    const-string v0, "com.hkmc.telematics.apps.iot"

    invoke-static {p1, v0}, Lcom/gen5w/launcher/action/StockMenuCatalog;->isPackageInstalled(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_12f

    const-string p1, "Car-to-Home IoT is not installed on this car"

    .line 254
    invoke-static {p0, p1, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return v4

    :cond_12f
    const-string p1, "com.hkmc.telematics.apps.iot"

    const-string v0, "com.hkmc.telematics.apps.iot.MainActivity"

    .line 257
    invoke-static {p0, p1, v0}, Lcom/gen5w/launcher/action/AppLauncher;->tryStartComponent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_13a

    return v3

    :cond_13a
    const-string p1, "iot_bcast"

    .line 260
    invoke-static {p1}, Lcom/gen5w/launcher/action/StockMenuCatalog;->findPresetItem(Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/gen5w/launcher/action/AppLauncher;->launchStockItem(Landroid/content/Context;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;)Z

    move-result p0

    return p0

    :cond_145
    const-string v0, "nemesis"

    .line 262
    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_152

    .line 263
    invoke-static {p0}, Lcom/gen5w/launcher/action/AppLauncher;->launchNemesisEntry(Landroid/content/Context;)Z

    move-result p0

    return p0

    :cond_152
    const-string v0, "car_controls_popup"

    .line 265
    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_164

    const-string p1, "Open Live Car Controls from the Home launcher"

    .line 266
    invoke-static {p0, p1, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return v4

    :cond_164
    if-eqz p1, :cond_185

    .line 269
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "car_cmd:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_185

    const-string v0, "car_cmd:"

    .line 270
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const-string v0, ""

    invoke-static {p0, p1, v0}, Lcom/gen5w/launcher/action/AppLauncher;->sendCarCommand(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 273
    :cond_185
    invoke-static {p1}, Lcom/gen5w/launcher/action/StockMenuCatalog;->findPresetItem(Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v0

    if-nez v0, :cond_1a4

    .line 275
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unknown shortcut preset: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return v4

    .line 278
    :cond_1a4
    invoke-static {p0, v0}, Lcom/gen5w/launcher/action/AppLauncher;->launchStockItem(Landroid/content/Context;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;)Z

    move-result p0

    return p0

    :cond_1a9
    :goto_1a9
    const-string p1, "Radio"

    .line 224
    new-array v0, v1, [[Ljava/lang/String;

    const-string v1, "com.hkmc.av.app.radiona"

    const-string v5, "com.hkmc.av.app.radiona.RadioMainActivity"

    filled-new-array {v1, v5}, [Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v4

    const-string v1, "com.hkmc.av.app.radiodrm"

    const-string v4, "com.hkmc.av.app.radiodrm.RadioMainActivity"

    filled-new-array {v1, v4}, [Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v3

    const-string v1, "com.hkmc.av.app.radioge"

    const-string v3, "com.hkmc.av.app.radioge.RadioMainActivity"

    filled-new-array {v1, v3}, [Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v2

    invoke-static {p0, p1, v0}, Lcom/gen5w/launcher/action/AppLauncher;->launchFirstInstalledCandidate(Landroid/content/Context;Ljava/lang/String;[[Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_1d0
    :goto_1d0
    const/4 p1, 0x0

    .line 196
    new-array v0, v2, [[Ljava/lang/String;

    const-string v1, "com.hkmc.telematics.service.apps.climate"

    const-string v2, "com.hkmc.telematics.service.apps.climate.activities.SWRCFrontSeatHeatVentControl"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v4

    const-string v1, "com.hkmc.telematics.service.apps.climate"

    const-string v2, "com.hkmc.telematics.service.apps.climate.activities.SeatHeatVentPopup"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v3

    invoke-static {p0, p1, v0}, Lcom/gen5w/launcher/action/AppLauncher;->launchFirstInstalledCandidate(Landroid/content/Context;Ljava/lang/String;[[Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1ee

    return v3

    .line 202
    :cond_1ee
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    const-string v0, "com.hkmc.telematics.service.apps.climate"

    invoke-static {p1, v0}, Lcom/gen5w/launcher/action/StockMenuCatalog;->isPackageInstalled(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_205

    const-string p1, "seat_front_bcast"

    .line 203
    invoke-static {p1}, Lcom/gen5w/launcher/action/StockMenuCatalog;->findPresetItem(Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/gen5w/launcher/action/AppLauncher;->launchStockItem(Landroid/content/Context;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;)Z

    move-result p0

    return p0

    :cond_205
    const-string p1, "Seat heat/vent control is not available on this car"

    .line 205
    invoke-static {p0, p1, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return v4

    :cond_20f
    :goto_20f
    const-string p1, "EV / Hybrid Info"

    const/4 v0, 0x4

    .line 185
    new-array v0, v0, [[Ljava/lang/String;

    const-string v5, "com.hkmc.daudio.app.ev3"

    const-string v6, "com.hkmc.daudio.app.ev3.MainActivity"

    filled-new-array {v5, v6}, [Ljava/lang/String;

    move-result-object v5

    aput-object v5, v0, v4

    const-string v4, "com.hkmc.daudio.app.ev"

    const-string v5, "com.hkmc.daudio.app.ev.IgnCheckActivity"

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v4

    aput-object v4, v0, v3

    const-string v3, "com.hkmc.daudio.app.hev2"

    const-string v4, "com.hkmc.daudio.app.hev2.ui.IgnCheckActivity"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v2

    const-string v2, "com.hkmc.daudio.app.phev2"

    const-string v3, "com.hkmc.daudio.app.phev2.IgnCheckActivity"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    invoke-static {p0, p1, v0}, Lcom/gen5w/launcher/action/AppLauncher;->launchFirstInstalledCandidate(Landroid/content/Context;Ljava/lang/String;[[Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static launchProjection(Landroid/content/Context;Lcom/gen5w/launcher/model/ActionSpec;)Z
    .registers 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "com.google.android.projection.sink"

    const-string v3, ".ui.MainActivity"

    .line 573
    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "com.daudio.app.dipo"

    const-string v4, ".ui.DipoActivity"

    .line 574
    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    const-string v4, "com.daudio.app.phoneprojection"

    const-string v5, "com.daudio.app.phoneprojection.settings.ui.DeviceConnectionSettings"

    .line 575
    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v4

    .line 577
    invoke-static {}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->lastProjectionSource()Ljava/lang/String;

    move-result-object v5

    const-string v6, "connected"

    .line 579
    sget-object v7, Lcom/gen5w/launcher/action/AppLauncher;->phoneAa:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    const/4 v7, 0x3

    const/4 v8, 0x2

    const/4 v9, 0x1

    const/4 v10, 0x0

    if-eqz v6, :cond_37

    .line 581
    new-array v1, v7, [[Ljava/lang/String;

    aput-object v2, v1, v10

    aput-object v3, v1, v9

    aput-object v4, v1, v8

    goto :goto_6a

    :cond_37
    const-string v6, "carplay"

    .line 582
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_48

    .line 583
    new-array v1, v7, [[Ljava/lang/String;

    aput-object v3, v1, v10

    aput-object v2, v1, v9

    aput-object v4, v1, v8

    goto :goto_6a

    :cond_48
    const-string v6, "aa"

    .line 584
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_59

    .line 585
    new-array v1, v7, [[Ljava/lang/String;

    aput-object v2, v1, v10

    aput-object v3, v1, v9

    aput-object v4, v1, v8

    goto :goto_6a

    .line 588
    :cond_59
    new-array v3, v8, [[Ljava/lang/String;

    aput-object v4, v3, v10

    new-array v4, v8, [Ljava/lang/String;

    iget-object v5, v1, Lcom/gen5w/launcher/model/ActionSpec;->pkg:Ljava/lang/String;

    aput-object v5, v4, v10

    iget-object v1, v1, Lcom/gen5w/launcher/model/ActionSpec;->cls:Ljava/lang/String;

    aput-object v1, v4, v9

    aput-object v4, v3, v9

    move-object v1, v3

    .line 590
    :goto_6a
    aget-object v3, v1, v10

    if-ne v3, v2, :cond_87

    const-string v11, "start"

    .line 594
    aget-object v12, v2, v10

    aget-object v13, v2, v9

    const-string v14, "android.intent.action.MAIN"

    const-string v15, ""

    const-string v16, ""

    const-string v17, ""

    new-instance v1, Lcom/gen5w/launcher/action/AppLauncher$9;

    invoke-direct {v1, v0}, Lcom/gen5w/launcher/action/AppLauncher$9;-><init>(Landroid/content/Context;)V

    move-object/from16 v18, v1

    invoke-static/range {v11 .. v18}, Lcom/gen5w/launcher/ipc/SwitcherClient;->runRootAmAsync(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/SwitcherClient$SimpleCallback;)V

    return v9

    .line 605
    :cond_87
    array-length v2, v1

    const/4 v3, 0x0

    :goto_89
    if-ge v3, v2, :cond_bc

    aget-object v4, v1, v3

    .line 606
    aget-object v5, v4, v10

    if-eqz v5, :cond_b9

    aget-object v5, v4, v10

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_b9

    .line 607
    aget-object v5, v4, v9

    if-eqz v5, :cond_b0

    aget-object v5, v4, v9

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_b0

    aget-object v5, v4, v10

    aget-object v6, v4, v9

    invoke-static {v0, v5, v6}, Lcom/gen5w/launcher/action/AppLauncher;->tryStartComponent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_b0

    return v9

    .line 610
    :cond_b0
    aget-object v4, v4, v10

    invoke-static {v0, v4}, Lcom/gen5w/launcher/action/AppLauncher;->tryLaunchPackage(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_b9

    return v9

    :cond_b9
    add-int/lit8 v3, v3, 0x1

    goto :goto_89

    :cond_bc
    const-string v1, "Connect phone or open Device Connections"

    .line 615
    invoke-static {v0, v1, v10}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return v10
.end method

.method public static launchStockHome(Landroid/content/Context;)Z
    .registers 4

    const-string v0, "com.android.launcher3"

    const-string v1, "com.android.launcher3.view.Launcher"

    .line 494
    invoke-static {p0, v0, v1}, Lcom/gen5w/launcher/action/AppLauncher;->tryStartComponent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_12

    const-string v0, "com.android.launcher"

    const-string v1, "com.android.launcher2.view.Launcher"

    .line 496
    invoke-static {p0, v0, v1}, Lcom/gen5w/launcher/action/AppLauncher;->tryStartComponent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    :cond_12
    if-nez v0, :cond_1e

    const-string v1, "Stock launcher activity unavailable"

    const/4 v2, 0x0

    .line 499
    invoke-static {p0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_1e
    return v0
.end method

.method public static launchStockItem(Landroid/content/Context;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;)Z
    .registers 7

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 300
    :cond_4
    iget-object v1, p1, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->mode:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    sget-object v2, Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;->CLIMATE_SMART:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    if-ne v1, v2, :cond_f

    .line 301
    invoke-static {p0}, Lcom/gen5w/launcher/action/AppLauncher;->launchClimate(Landroid/content/Context;)Z

    move-result p0

    return p0

    .line 303
    :cond_f
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 304
    iget-object v2, p1, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->mode:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    sget-object v3, Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;->BROADCAST:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    const/4 v4, 0x1

    if-ne v2, v3, :cond_4e

    .line 305
    iget-object v2, p1, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_45

    iget-object v2, p1, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/gen5w/launcher/action/StockMenuCatalog;->isPackageInstalled(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_45

    .line 306
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p1, p1, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->title:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " is not available on this car"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return v0

    .line 309
    :cond_45
    new-instance v0, Lcom/gen5w/launcher/action/AppLauncher$3;

    invoke-direct {v0, p0, p1}, Lcom/gen5w/launcher/action/AppLauncher$3;-><init>(Landroid/content/Context;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;)V

    invoke-virtual {p1, v0}, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->triggerViaRoot(Lcom/gen5w/launcher/ipc/SwitcherClient$SimpleCallback;)V

    return v4

    .line 320
    :cond_4e
    invoke-virtual {p1, p0}, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->triggerViaApp(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "OK:"

    .line 321
    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5b

    return v4

    .line 324
    :cond_5b
    iget-object v2, p1, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_86

    iget-object v2, p1, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/gen5w/launcher/action/StockMenuCatalog;->isPackageInstalled(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_86

    .line 325
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p1, p1, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->title:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " is not installed on this car"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return v0

    .line 328
    :cond_86
    invoke-virtual {p1, v1}, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->isTargetAvailable(Landroid/content/pm/PackageManager;)Z

    move-result v1

    if-nez v1, :cond_b8

    .line 329
    iget-object v1, p1, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_9d

    iget-object v1, p1, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    invoke-static {p0, v1}, Lcom/gen5w/launcher/action/AppLauncher;->tryLaunchPackage(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_9d

    return v4

    .line 332
    :cond_9d
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p1, p1, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->title:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " is not supported on this car"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return v0

    .line 335
    :cond_b8
    new-instance v0, Lcom/gen5w/launcher/action/AppLauncher$4;

    invoke-direct {v0, p0, p1}, Lcom/gen5w/launcher/action/AppLauncher$4;-><init>(Landroid/content/Context;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;)V

    invoke-virtual {p1, v0}, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->triggerViaRoot(Lcom/gen5w/launcher/ipc/SwitcherClient$SimpleCallback;)V

    return v4
.end method

.method private static loadActivityLabel(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    const/4 v0, 0x0

    .line 1507
    :try_start_1
    new-instance v1, Landroid/content/ComponentName;

    invoke-static {p1, p2}, Lcom/gen5w/launcher/action/AppLauncher;->normalizeClassName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {v1, p1, p2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v1, v0}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;

    move-result-object p2

    .line 1508
    invoke-virtual {p2, p0}, Landroid/content/pm/ActivityInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object p2

    if-eqz p2, :cond_1f

    .line 1509
    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_1f

    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2
    :try_end_1e
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1e} :catch_1f

    return-object p2

    .line 1513
    :catch_1f
    :cond_1f
    :try_start_1f
    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p2

    invoke-virtual {p0, p2}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object p0

    if-eqz p0, :cond_34

    .line 1514
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result p2

    if-lez p2, :cond_34

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_33
    .catch Ljava/lang/Throwable; {:try_start_1f .. :try_end_33} :catch_34

    return-object p0

    :catch_34
    :cond_34
    if-eqz p3, :cond_3d

    .line 1517
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_3d

    move-object p1, p3

    :cond_3d
    return-object p1
.end method

.method public static loadAllApps(Landroid/content/Context;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/action/AppLauncher$AppEntry;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 620
    invoke-static {p0, v0, v1}, Lcom/gen5w/launcher/action/AppLauncher;->loadDrawerSections(Landroid/content/Context;Ljava/util/List;Z)Lcom/gen5w/launcher/action/AppLauncher$DrawerSections;

    move-result-object p0

    .line 621
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/gen5w/launcher/action/AppLauncher$DrawerSections;->stockAndHmgApi:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iget-object v2, p0, Lcom/gen5w/launcher/action/AppLauncher$DrawerSections;->allApps:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/2addr v1, v2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 622
    iget-object v1, p0, Lcom/gen5w/launcher/action/AppLauncher$DrawerSections;->stockAndHmgApi:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 623
    iget-object p0, p0, Lcom/gen5w/launcher/action/AppLauncher$DrawerSections;->allApps:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-object v0
.end method

.method private static loadComponentIcon(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;[B)Landroid/graphics/drawable/Drawable;
    .registers 7

    if-eqz p0, :cond_2a

    if-eqz p4, :cond_2a

    .line 1459
    array-length v0, p4

    if-lez v0, :cond_2a

    .line 1460
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p2, p3}, Lcom/gen5w/launcher/action/AppLauncher;->componentKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "@"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p4}, Ljava/util/Arrays;->hashCode([B)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, p4}, Lcom/gen5w/launcher/action/AppLauncher;->decodeBytesDrawable(Landroid/content/Context;Ljava/lang/String;[B)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    if-eqz p0, :cond_2a

    return-object p0

    :cond_2a
    if-eqz p3, :cond_40

    .line 1464
    :try_start_2c
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_40

    .line 1465
    new-instance p0, Landroid/content/ComponentName;

    invoke-static {p2, p3}, Lcom/gen5w/launcher/action/AppLauncher;->normalizeClassName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p2, p3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Landroid/content/pm/PackageManager;->getActivityIcon(Landroid/content/ComponentName;)Landroid/graphics/drawable/Drawable;

    move-result-object p0
    :try_end_3f
    .catch Ljava/lang/Throwable; {:try_start_2c .. :try_end_3f} :catch_40

    return-object p0

    .line 1470
    :catch_40
    :cond_40
    :try_start_40
    invoke-virtual {p1, p2}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p0
    :try_end_44
    .catch Ljava/lang/Throwable; {:try_start_40 .. :try_end_44} :catch_45

    return-object p0

    :catch_45
    const/4 p0, 0x0

    return-object p0
.end method

.method public static loadDrawerSections(Landroid/content/Context;Ljava/util/List;)Lcom/gen5w/launcher/action/AppLauncher$DrawerSections;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;",
            ">;)",
            "Lcom/gen5w/launcher/action/AppLauncher$DrawerSections;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 628
    invoke-static {p0, p1, v0}, Lcom/gen5w/launcher/action/AppLauncher;->loadDrawerSections(Landroid/content/Context;Ljava/util/List;Z)Lcom/gen5w/launcher/action/AppLauncher$DrawerSections;

    move-result-object p0

    return-object p0
.end method

.method public static loadDrawerSections(Landroid/content/Context;Ljava/util/List;Z)Lcom/gen5w/launcher/action/AppLauncher$DrawerSections;
    .registers 40
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;",
            ">;Z)",
            "Lcom/gen5w/launcher/action/AppLauncher$DrawerSections;"
        }
    .end annotation

    .line 635
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v15

    .line 636
    invoke-static/range {p0 .. p0}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->loadOverrides(Landroid/content/Context;)Ljava/util/Map;

    move-result-object v14

    .line 637
    invoke-static/range {p0 .. p0}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->isPreferSvgIcons(Landroid/content/Context;)Z

    move-result v13

    .line 639
    invoke-static {}, Lcom/gen5w/launcher/action/StockMenuCatalog;->buildAll()Ljava/util/List;

    move-result-object v12

    .line 640
    new-instance v11, Ljava/util/LinkedHashMap;

    invoke-direct {v11}, Ljava/util/LinkedHashMap;-><init>()V

    .line 641
    new-instance v10, Ljava/util/LinkedHashMap;

    invoke-direct {v10}, Ljava/util/LinkedHashMap;-><init>()V

    .line 642
    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1e
    :goto_1e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    .line 643
    iget-object v3, v2, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->id:Ljava/lang/String;

    invoke-interface {v10, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 644
    iget-object v3, v2, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1e

    iget-object v3, v2, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->cls:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1e

    .line 645
    iget-object v3, v2, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    iget-object v4, v2, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->cls:Ljava/lang/String;

    invoke-static {v3, v4}, Lcom/gen5w/launcher/action/AppLauncher;->componentKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v11, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1e

    .line 649
    :cond_4b
    new-instance v9, Ljava/util/LinkedHashMap;

    invoke-direct {v9}, Ljava/util/LinkedHashMap;-><init>()V

    if-eqz p1, :cond_8a

    .line 651
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_56
    :goto_56
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;

    if-eqz v2, :cond_56

    .line 652
    iget-object v3, v2, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->packageName:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_56

    iget-object v3, v2, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->className:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_75

    goto :goto_56

    .line 653
    :cond_75
    iget-object v3, v2, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->packageName:Ljava/lang/String;

    iget-object v4, v2, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->className:Ljava/lang/String;

    invoke-static {v3, v4}, Lcom/gen5w/launcher/action/AppLauncher;->componentKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "com.gen5w.launcher/com.gen5w.launcher.MainActivity"

    .line 654
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_86

    goto :goto_56

    .line 655
    :cond_86
    invoke-interface {v9, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_56

    .line 660
    :cond_8a
    new-instance v8, Ljava/util/LinkedHashMap;

    invoke-direct {v8}, Ljava/util/LinkedHashMap;-><init>()V

    move-object/from16 v1, p0

    move-object v2, v15

    move-object v3, v11

    move-object v4, v9

    move-object v5, v8

    move-object v6, v14

    move v7, v13

    .line 663
    invoke-static/range {v1 .. v7}, Lcom/gen5w/launcher/action/AppLauncher;->readSavedStockHomeMenu(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Z)V

    const-string v6, "EV & Energy"

    const-string v1, "ev3_main"

    const-string v2, "ev1_ign"

    const-string v3, "hev_ign"

    const-string v4, "phev_ign"

    .line 666
    filled-new-array {v1, v2, v3, v4}, [Ljava/lang/String;

    move-result-object v7

    move-object/from16 v1, p0

    move-object v2, v15

    move-object v3, v8

    move-object v4, v9

    move-object v5, v10

    move-object/from16 v16, v8

    move-object v8, v14

    move-object/from16 v17, v9

    move v9, v13

    invoke-static/range {v1 .. v9}, Lcom/gen5w/launcher/action/AppLauncher;->addFirstAvailableStockItem(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;[Ljava/lang/String;Ljava/util/Map;Z)V

    const-string v1, "navi_app"

    .line 668
    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    const-string v6, "Navigation"

    move-object/from16 v1, p0

    move-object/from16 v3, v16

    move-object/from16 v4, v17

    move-object v7, v14

    move v8, v13

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V

    const-string v1, "map_app"

    .line 669
    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    const-string v6, "Map"

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V

    const-string v1, "climate_smart"

    .line 670
    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    const-string v6, "Climate"

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V

    const-string v1, "seat_front_ctrl"

    .line 671
    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    const-string v6, "Seats & Steering"

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V

    const-string v1, "seat_rear_ctrl"

    .line 672
    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    const-string v6, "Rear Seats"

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V

    const-string v1, "com.hkmc.telematics.service.apps.climate"

    .line 673
    invoke-static {v15, v1}, Lcom/gen5w/launcher/action/StockMenuCatalog;->isPackageInstalled(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_12c

    const-string v1, "climate_rear_req"

    .line 674
    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    const-string v6, "Rear Climate"

    move-object/from16 v1, p0

    move-object v2, v15

    move-object/from16 v3, v16

    move-object/from16 v4, v17

    move-object v7, v14

    move v8, v13

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V

    :cond_12c
    const-string v6, "Radio / SiriusXM"

    const-string v1, "radio_na"

    const-string v2, "radio_drm"

    const-string v3, "radio_ge"

    .line 676
    filled-new-array {v1, v2, v3}, [Ljava/lang/String;

    move-result-object v7

    move-object/from16 v1, p0

    move-object v2, v15

    move-object/from16 v3, v16

    move-object/from16 v4, v17

    move-object v5, v10

    move-object v8, v14

    move v9, v13

    invoke-static/range {v1 .. v9}, Lcom/gen5w/launcher/action/AppLauncher;->addFirstAvailableStockItem(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;[Ljava/lang/String;Ljava/util/Map;Z)V

    const-string v1, "media_gate"

    .line 678
    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    const-string v6, "Media"

    move-object/from16 v1, p0

    move-object v7, v14

    move v8, v13

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V

    const-string v1, "bt_audio"

    .line 679
    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    const-string v6, "Bluetooth Audio"

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V

    const-string v1, "usb_music"

    .line 680
    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    const-string v6, "USB Music"

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V

    const-string v1, "usb_video"

    .line 681
    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    const-string v6, "USB Video"

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V

    const-string v1, "nature_sound"

    .line 682
    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    const-string v6, "Sounds of Nature"

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V

    const-string v1, "bt_dial"

    .line 683
    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    const-string v6, "Bluetooth Phone"

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V

    const-string v1, "carplay_dipo"

    .line 684
    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    const-string v6, "Apple CarPlay"

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V

    const-string v1, "android_auto"

    .line 685
    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    const-string v6, "Android Auto"

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V

    const-string v1, "phone_proj_conn"

    .line 686
    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    const-string v6, "Phone Projection"

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V

    const-string v1, "voice_memo"

    .line 687
    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    const-string v6, "Voice Memo"

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V

    const-string v1, "drvm"

    .line 688
    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    const-string v6, "Rear Camera"

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V

    const-string v1, "quiet_mode"

    .line 689
    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    const-string v6, "Quiet Mode"

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V

    const-string v1, "passenger_talk"

    .line 690
    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    const-string v6, "Passenger Talk"

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V

    const-string v1, "bluelink"

    .line 691
    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    const-string v6, "BlueLink / Connect"

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V

    const-string v1, "driving_info"

    .line 692
    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    const-string v6, "Driving Info"

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V

    const-string v1, "valet_mode"

    .line 693
    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    const-string v6, "Valet Mode"

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V

    const-string v1, "notifications"

    .line 694
    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    const-string v6, "Notifications"

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V

    const-string v1, "hd_data"

    .line 695
    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    const-string v6, "HD Radio Data"

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V

    const-string v1, "doppler_radar"

    .line 696
    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    const-string v6, "Weather Radar"

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V

    const-string v1, "soundhound"

    .line 697
    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    const-string v6, "SoundHound"

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V

    const-string v1, "smart_pure_air"

    .line 698
    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    const-string v6, "Smart Pure Air"

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V

    const-string v1, "n_mode"

    .line 699
    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    const-string v6, "N Mode"

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V

    const-string v1, "dvrs_act"

    .line 700
    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    const-string v6, "Dashcam (DVRS)"

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V

    const-string v1, "iot_act"

    .line 701
    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    const-string v6, "Car to Home (IoT)"

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V

    const-string v1, "com.mnsoft.navi"

    .line 702
    invoke-static {v15, v1}, Lcom/gen5w/launcher/action/StockMenuCatalog;->isPackageInstalled(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2e6

    const-string v1, "carpay"

    .line 703
    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    const-string v6, "CarPay"

    move-object/from16 v1, p0

    move-object v2, v15

    move-object/from16 v3, v16

    move-object/from16 v4, v17

    move-object v7, v14

    move v8, v13

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V

    :cond_2e6
    const-string v1, "veh_settings"

    .line 705
    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    const-string v6, "Vehicle Settings"

    move-object/from16 v1, p0

    move-object v2, v15

    move-object/from16 v3, v16

    move-object/from16 v4, v17

    move-object v7, v14

    move v8, v13

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V

    const-string v1, "seat_arrangement"

    .line 706
    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    const-string v6, "Seat Memory"

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V

    const-string v1, "sound_settings"

    .line 707
    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    const-string v6, "Sound Settings"

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V

    const-string v1, "display_settings"

    .line 708
    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    const-string v6, "Display Settings"

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V

    const-string v1, "general_settings"

    .line 709
    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    const-string v6, "General Settings"

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V

    const-string v1, "bt_settings"

    .line 710
    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    const-string v6, "Bluetooth Settings"

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V

    const-string v1, "wifi_settings"

    .line 711
    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    const-string v6, "Wi-Fi Settings"

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V

    const-string v1, "button_settings"

    .line 712
    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    const-string v6, "Button Settings"

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V

    const-string v1, "user_profile"

    .line 713
    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    const-string v6, "User Profile"

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V

    const-string v1, "theme_settings"

    .line 714
    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    const-string v6, "Screen Themes"

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V

    const-string v1, "my_menu"

    .line 715
    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    const-string v6, "My Menu"

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V

    const-string v1, "manual_tip"

    .line 716
    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    const-string v6, "Web Manual"

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V

    const-string v1, "setup_settings"

    .line 717
    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    const-string v6, "Setup"

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V

    const-string v1, "edit_stock_home"

    .line 718
    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    const-string v6, "Edit Stock Home"

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V

    move-object/from16 v10, p0

    move-object/from16 v9, v16

    .line 721
    invoke-static {v10, v15, v9, v14, v13}, Lcom/gen5w/launcher/action/AppLauncher;->addHmgApiManagerIfInstalled(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Z)V

    move-object/from16 v8, v17

    .line 722
    invoke-interface {v8}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_3de
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3f4

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;

    move-object v1, v10

    move-object v2, v15

    move-object v3, v9

    move-object v5, v14

    move v6, v13

    .line 723
    invoke-static/range {v1 .. v6}, Lcom/gen5w/launcher/action/AppLauncher;->addModEntryToStockSection(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;Ljava/util/Map;Z)V

    goto :goto_3de

    .line 727
    :cond_3f4
    new-instance v7, Ljava/util/LinkedHashMap;

    invoke-direct {v7}, Ljava/util/LinkedHashMap;-><init>()V

    .line 728
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.MAIN"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "android.intent.category.LAUNCHER"

    .line 729
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const/4 v6, 0x0

    .line 730
    invoke-virtual {v15, v1, v6}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v1

    .line 731
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    if-eqz v1, :cond_607

    .line 733
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_415
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_481

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/ResolveInfo;

    .line 734
    iget-object v6, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-nez v6, :cond_427

    :goto_425
    const/4 v6, 0x0

    goto :goto_415

    .line 735
    :cond_427
    iget-object v6, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v6, v6, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    iget-object v4, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v4, v4, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-static {v6, v4}, Lcom/gen5w/launcher/action/AppLauncher;->componentKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v6, "com.gen5w.launcher/com.gen5w.launcher.MainActivity"

    .line 736
    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_43c

    goto :goto_425

    .line 737
    :cond_43c
    invoke-virtual {v3, v15}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v4

    if-eqz v4, :cond_44d

    .line 738
    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v6

    if-lez v6, :cond_44d

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_451

    :cond_44d
    iget-object v4, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v4, v4, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 739
    :goto_451
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v3, v3, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "|"

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 740
    invoke-interface {v5, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    if-nez v4, :cond_473

    const/4 v4, 0x1

    goto :goto_479

    .line 741
    :cond_473
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v6, 0x1

    add-int/2addr v4, v6

    :goto_479
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v5, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_425

    .line 743
    :cond_481
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_485
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_607

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/ResolveInfo;

    .line 744
    iget-object v2, v1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-nez v2, :cond_496

    goto :goto_485

    .line 745
    :cond_496
    iget-object v2, v1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v4, v2, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 746
    iget-object v2, v1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v2, v2, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-static {v4, v2}, Lcom/gen5w/launcher/action/AppLauncher;->normalizeClassName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 747
    invoke-static {v4, v3}, Lcom/gen5w/launcher/action/AppLauncher;->componentKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v20, v6

    const-string v6, "com.gen5w.launcher/com.gen5w.launcher.MainActivity"

    .line 748
    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_5f9

    invoke-interface {v7, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4b9

    move-object/from16 v6, v20

    goto :goto_485

    .line 751
    :cond_4b9
    invoke-virtual {v1, v15}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v6

    if-eqz v6, :cond_4ca

    .line 752
    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v16

    if-lez v16, :cond_4ca

    invoke-interface {v6}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_4cb

    :cond_4ca
    move-object v6, v4

    .line 753
    :goto_4cb
    invoke-interface {v11, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v21, v9

    move-object/from16 v9, v16

    check-cast v9, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-object/from16 v22, v7

    .line 754
    invoke-static {v6, v4, v3, v9}, Lcom/gen5w/launcher/action/AppLauncher;->cleanDisplayLabel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;)Ljava/lang/String;

    move-result-object v7

    move-object/from16 v23, v11

    .line 755
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v24, v12

    const-string v12, "|"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    if-eqz v6, :cond_54c

    .line 756
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    const/4 v11, 0x1

    if-le v6, v11, :cond_54c

    if-eqz v9, :cond_513

    .line 757
    iget-object v6, v9, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->title:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_513

    .line 758
    iget-object v6, v9, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->title:Ljava/lang/String;

    invoke-static {v6}, Lcom/gen5w/launcher/action/AppLauncher;->stripArrowDetails(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    goto :goto_54c

    .line 760
    :cond_513
    invoke-static {v3}, Lcom/gen5w/launcher/action/AppLauncher;->shortClassName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/gen5w/launcher/action/AppLauncher;->humanizeToken(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 761
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_54c

    sget-object v12, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v7, v12}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v12

    sget-object v11, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v6, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v12, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_54c

    .line 762
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " ("

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ")"

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    :cond_54c
    :goto_54c
    const/4 v6, 0x0

    .line 768
    :try_start_54d
    invoke-virtual {v1, v15}, Landroid/content/pm/ResolveInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v1
    :try_end_551
    .catch Ljava/lang/Throwable; {:try_start_54d .. :try_end_551} :catch_553

    move-object v11, v1

    goto :goto_554

    :catch_553
    move-object v11, v6

    .line 771
    :goto_554
    invoke-interface {v8, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;

    if-eqz v1, :cond_566

    .line 772
    iget-object v12, v1, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->title:Ljava/lang/String;

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_566

    .line 773
    iget-object v7, v1, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->title:Ljava/lang/String;

    :cond_566
    if-eqz v1, :cond_573

    .line 775
    iget-object v12, v1, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->iconBytes:[B

    if-eqz v12, :cond_573

    iget-object v12, v1, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->iconBytes:[B

    array-length v12, v12

    if-lez v12, :cond_573

    iget-object v6, v1, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->iconBytes:[B

    :cond_573
    move-object v12, v6

    if-nez v1, :cond_582

    const-string v1, ""

    .line 776
    invoke-static {v7, v4, v3, v1}, Lcom/gen5w/launcher/action/AppLauncher;->isTopEcosystemEntry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_57f

    goto :goto_582

    :cond_57f
    const/16 v16, 0x0

    goto :goto_584

    :cond_582
    :goto_582
    const/16 v16, 0x1

    :goto_584
    if-eqz v9, :cond_589

    const/16 v17, 0x1

    goto :goto_58b

    :cond_589
    const/16 v17, 0x0

    :goto_58b
    if-eqz v16, :cond_592

    const-string v1, "HMG-API"

    :goto_58f
    move-object/from16 v19, v1

    goto :goto_595

    :cond_592
    const-string v1, ""

    goto :goto_58f

    :goto_595
    move-object v1, v10

    move-object v6, v2

    move-object v2, v15

    move-object/from16 v26, v3

    move-object v3, v6

    move-object/from16 v25, v4

    const/16 v27, 0x1

    move-object v4, v7

    move-object/from16 v28, v5

    move-object/from16 v5, v25

    move-object v7, v6

    move-object/from16 v18, v20

    const/16 v20, 0x0

    move-object/from16 v6, v26

    move-object/from16 v29, v15

    move-object/from16 v0, v22

    move-object v15, v7

    move-object v7, v11

    move-object v11, v8

    move-object v8, v12

    move-object/from16 v12, v21

    move/from16 v10, v17

    move-object/from16 v30, v11

    move-object/from16 v17, v23

    move/from16 v11, v16

    move-object/from16 v32, v12

    move-object/from16 v31, v24

    move-object/from16 v12, v19

    move/from16 v16, v13

    move-object v13, v14

    move-object/from16 v19, v14

    move/from16 v14, v16

    .line 777
    invoke-static/range {v1 .. v14}, Lcom/gen5w/launcher/action/AppLauncher;->createConfiguredEntry(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;[BLcom/gen5w/launcher/action/StockMenuCatalog$StockItem;ZZLjava/lang/String;Ljava/util/Map;Z)Lcom/gen5w/launcher/action/AppLauncher$AppEntry;

    move-result-object v1

    .line 781
    invoke-interface {v0, v15, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 783
    iget-boolean v2, v1, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->isHmgApi:Z

    if-eqz v2, :cond_5e1

    move-object/from16 v14, v32

    invoke-interface {v14, v15}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5e3

    .line 784
    invoke-interface {v14, v15, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5e3

    :cond_5e1
    move-object/from16 v14, v32

    :cond_5e3
    :goto_5e3
    move-object/from16 v10, p0

    move-object v7, v0

    move-object v9, v14

    move/from16 v13, v16

    move-object/from16 v11, v17

    move-object/from16 v6, v18

    move-object/from16 v14, v19

    move-object/from16 v5, v28

    move-object/from16 v15, v29

    move-object/from16 v8, v30

    move-object/from16 v12, v31

    goto/16 :goto_485

    :cond_5f9
    move-object/from16 v19, v14

    move-object/from16 v18, v20

    const/16 v20, 0x0

    const/16 v27, 0x1

    move-object/from16 v10, p0

    move-object/from16 v6, v18

    goto/16 :goto_485

    :cond_607
    move-object v0, v7

    move-object/from16 v31, v12

    move/from16 v16, v13

    move-object/from16 v19, v14

    move-object/from16 v29, v15

    const/16 v20, 0x0

    move-object v14, v9

    move-object v1, v8

    .line 790
    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_61c
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_69a

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;

    .line 791
    iget-object v2, v1, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->packageName:Ljava/lang/String;

    iget-object v3, v1, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->className:Ljava/lang/String;

    invoke-static {v2, v3}, Lcom/gen5w/launcher/action/AppLauncher;->componentKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const-string v2, "com.gen5w.launcher/com.gen5w.launcher.MainActivity"

    .line 792
    invoke-virtual {v2, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_697

    invoke-interface {v0, v13}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_63f

    goto :goto_61c

    .line 793
    :cond_63f
    iget-object v2, v1, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->packageName:Ljava/lang/String;

    iget-object v3, v1, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->className:Ljava/lang/String;

    move-object/from16 v12, v29

    invoke-static {v12, v2, v3}, Lcom/gen5w/launcher/action/AppLauncher;->isComponentPresent(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_64e

    move-object/from16 v29, v12

    goto :goto_61c

    .line 794
    :cond_64e
    iget-object v2, v1, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->title:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_65a

    iget-object v2, v1, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->title:Ljava/lang/String;

    :goto_658
    move-object v4, v2

    goto :goto_665

    :cond_65a
    iget-object v2, v1, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->packageName:Ljava/lang/String;

    iget-object v3, v1, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->className:Ljava/lang/String;

    iget-object v4, v1, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->modId:Ljava/lang/String;

    invoke-static {v12, v2, v3, v4}, Lcom/gen5w/launcher/action/AppLauncher;->loadActivityLabel(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_658

    .line 795
    :goto_665
    iget-object v2, v1, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->packageName:Ljava/lang/String;

    iget-object v3, v1, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->className:Ljava/lang/String;

    invoke-static {v2, v3}, Lcom/gen5w/launcher/action/AppLauncher;->normalizeClassName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 796
    iget-object v5, v1, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->packageName:Ljava/lang/String;

    const/4 v7, 0x0

    iget-object v8, v1, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->iconBytes:[B

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x1

    const-string v17, "HMG-API"

    move-object/from16 v1, p0

    move-object v2, v12

    move-object v3, v13

    move-object/from16 v33, v12

    move-object/from16 v12, v17

    move-object/from16 v34, v13

    move-object/from16 v13, v19

    move-object/from16 v35, v15

    move-object v15, v14

    move/from16 v14, v16

    invoke-static/range {v1 .. v14}, Lcom/gen5w/launcher/action/AppLauncher;->createConfiguredEntry(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;[BLcom/gen5w/launcher/action/StockMenuCatalog$StockItem;ZZLjava/lang/String;Ljava/util/Map;Z)Lcom/gen5w/launcher/action/AppLauncher$AppEntry;

    move-result-object v1

    move-object/from16 v2, v34

    .line 799
    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v14, v15

    move-object/from16 v29, v33

    move-object/from16 v15, v35

    goto :goto_61c

    :cond_697
    move-object/from16 v35, v15

    goto :goto_61c

    :cond_69a
    move-object v15, v14

    move-object/from16 v33, v29

    move-object/from16 v1, v31

    .line 801
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :cond_6a3
    :goto_6a3
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_72b

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    .line 802
    iget-object v1, v9, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->mode:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    sget-object v2, Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;->BROADCAST:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    if-eq v1, v2, :cond_6a3

    iget-object v1, v9, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6a3

    iget-object v1, v9, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->cls:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_6c7

    goto :goto_6a3

    .line 803
    :cond_6c7
    iget-object v1, v9, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    iget-object v2, v9, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->cls:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/gen5w/launcher/action/AppLauncher;->normalizeClassName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 804
    iget-object v1, v9, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    invoke-static {v1, v6}, Lcom/gen5w/launcher/action/AppLauncher;->componentKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const-string v1, "com.gen5w.launcher/com.gen5w.launcher.MainActivity"

    .line 805
    invoke-virtual {v1, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6a3

    invoke-interface {v0, v13}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6e4

    goto :goto_6a3

    :cond_6e4
    move-object/from16 v12, v33

    .line 806
    invoke-virtual {v9, v12}, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->isTargetAvailable(Landroid/content/pm/PackageManager;)Z

    move-result v1

    if-nez v1, :cond_6ef

    move-object/from16 v33, v12

    goto :goto_6a3

    .line 807
    :cond_6ef
    iget-object v1, v9, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->title:Ljava/lang/String;

    invoke-static {v1}, Lcom/gen5w/launcher/action/AppLauncher;->stripArrowDetails(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 808
    iget-object v1, v9, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    const-string v2, ""

    invoke-static {v4, v1, v6, v2}, Lcom/gen5w/launcher/action/AppLauncher;->isTopEcosystemEntry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v11

    .line 809
    iget-object v5, v9, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x1

    if-eqz v11, :cond_709

    const-string v1, "HMG-API"

    :goto_706
    move-object/from16 v17, v1

    goto :goto_70c

    :cond_709
    const-string v1, ""

    goto :goto_706

    :goto_70c
    move-object/from16 v1, p0

    move-object v2, v12

    move-object v3, v13

    move-object/from16 v18, v12

    move-object/from16 v12, v17

    move-object/from16 v36, v13

    move-object/from16 v13, v19

    move-object/from16 v17, v14

    move/from16 v14, v16

    invoke-static/range {v1 .. v14}, Lcom/gen5w/launcher/action/AppLauncher;->createConfiguredEntry(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;[BLcom/gen5w/launcher/action/StockMenuCatalog$StockItem;ZZLjava/lang/String;Ljava/util/Map;Z)Lcom/gen5w/launcher/action/AppLauncher$AppEntry;

    move-result-object v1

    move-object/from16 v2, v36

    .line 812
    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v14, v17

    move-object/from16 v33, v18

    goto/16 :goto_6a3

    .line 815
    :cond_72b
    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    .line 816
    invoke-interface {v15}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_738
    :goto_738
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_74e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;

    .line 817
    iget-boolean v4, v3, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->hidden:Z

    if-eqz v4, :cond_738

    iget-object v3, v3, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->entryKey:Ljava/lang/String;

    invoke-interface {v1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_738

    .line 819
    :cond_74e
    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_756
    :goto_756
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_76c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;

    .line 820
    iget-boolean v4, v3, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->hidden:Z

    if-eqz v4, :cond_756

    iget-object v3, v3, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->entryKey:Ljava/lang/String;

    invoke-interface {v1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_756

    .line 823
    :cond_76c
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 824
    invoke-interface {v15}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_779
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_791

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;

    move-object v5, v0

    if-nez p2, :cond_78c

    .line 825
    iget-boolean v6, v4, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->hidden:Z

    if-nez v6, :cond_78f

    .line 826
    :cond_78c
    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_78f
    move-object v0, v5

    goto :goto_779

    :cond_791
    move-object v5, v0

    .line 830
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    const/4 v4, 0x0

    .line 831
    :goto_798
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v6

    if-ge v4, v6, :cond_7ae

    .line 832
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v3, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v4, v4, 0x1

    goto :goto_798

    .line 834
    :cond_7ae
    new-instance v4, Lcom/gen5w/launcher/action/AppLauncher$10;

    invoke-direct {v4, v3}, Lcom/gen5w/launcher/action/AppLauncher$10;-><init>(Ljava/util/Map;)V

    invoke-static {v2, v4}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 847
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 848
    invoke-interface {v5}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_7c3
    :goto_7c3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7d9

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;

    if-nez p2, :cond_7d5

    .line 849
    iget-boolean v6, v5, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->hidden:Z

    if-nez v6, :cond_7c3

    .line 850
    :cond_7d5
    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_7c3

    .line 853
    :cond_7d9
    new-instance v0, Lcom/gen5w/launcher/action/AppLauncher$11;

    invoke-direct {v0}, Lcom/gen5w/launcher/action/AppLauncher$11;-><init>()V

    invoke-static {v3, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 862
    new-instance v0, Lcom/gen5w/launcher/action/AppLauncher$DrawerSections;

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    invoke-direct {v0, v2, v3, v1}, Lcom/gen5w/launcher/action/AppLauncher$DrawerSections;-><init>(Ljava/util/List;Ljava/util/List;I)V

    return-object v0
.end method

.method private static looksLikePackageName(Ljava/lang/String;)Z
    .registers 3

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 1139
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "com."

    .line 1140
    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_36

    const-string v1, "org."

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_36

    const-string v1, "net."

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_36

    const-string v1, "android."

    .line 1141
    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_36

    const-string v1, "hmgapi."

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_37

    :cond_36
    const/4 v0, 0x1

    :cond_37
    return v0
.end method

.method private static normalizeClassName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    if-eqz p1, :cond_21

    .line 1521
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_21

    :cond_9
    const-string v0, "."

    .line 1522
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_20

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_20
    return-object p1

    :cond_21
    :goto_21
    const-string p0, ""

    return-object p0
.end method

.method private static pickFallbackSvgPath(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Z)Ljava/lang/String;
    .registers 6

    .line 1321
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-nez p0, :cond_9

    const-string p0, ""

    :cond_9
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p1, :cond_15

    const-string p1, ""

    :cond_15
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p2, :cond_21

    const-string p2, ""

    .line 1322
    :cond_21
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p3, :cond_2e

    const-string p0, ""

    goto :goto_30

    :cond_2e
    iget-object p0, p3, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->id:Ljava/lang/String;

    :goto_30
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "nemesis"

    .line 1323
    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_383

    const-string p1, "hmgapi"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_383

    const-string p1, "hmg-api"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_57

    goto/16 :goto_383

    :cond_57
    const-string p1, "gen5w.launcher"

    .line 1326
    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_380

    const-string p1, "themer"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_380

    const-string p1, "store"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_71

    goto/16 :goto_380

    :cond_71
    const-string p1, "seat"

    .line 1329
    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_37d

    const-string p1, "swrc"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_83

    goto/16 :goto_37d

    :cond_83
    const-string p1, "steering"

    .line 1332
    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_37a

    const-string p1, "buttonsettings"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_95

    goto/16 :goto_37a

    :cond_95
    const-string p1, "battery"

    .line 1335
    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_377

    const-string p1, "precondition"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_377

    const-string p1, "12v"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_af

    goto/16 :goto_377

    :cond_af
    const-string p1, ".ev"

    .line 1338
    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_374

    const-string p1, "ev3"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_374

    const-string p1, "hev"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_374

    const-string p1, "phev"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_374

    const-string p1, "energy"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_d9

    goto/16 :goto_374

    :cond_d9
    const-string p1, "climate"

    .line 1341
    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_371

    const-string p1, "hvac"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_371

    const-string p1, "pureair"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_371

    const-string p1, "pure air"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_fb

    goto/16 :goto_371

    :cond_fb
    const-string p1, "defrost"

    .line 1344
    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_36e

    const-string p1, "defogger"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_10d

    goto/16 :goto_36e

    :cond_10d
    const-string p1, "camera"

    .line 1347
    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_36b

    const-string p1, "drvm"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_36b

    const-string p1, "dvrs"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_36b

    const-string p1, "dashcam"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_12f

    goto/16 :goto_36b

    :cond_12f
    const-string p1, "navi"

    .line 1350
    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_368

    const-string p1, "map_app"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_368

    const-string p1, ".map"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_368

    const-string p1, "radar"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_151

    goto/16 :goto_368

    :cond_151
    const-string p1, "bluetooth"

    .line 1353
    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_365

    const-string p1, "btsettings"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_365

    const-string p1, "btaudio"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_16b

    goto/16 :goto_365

    :cond_16b
    const-string p1, "phone"

    .line 1356
    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_362

    const-string p1, "dialer"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_362

    const-string p1, "contacts"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_362

    const-string p1, "siri"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_362

    const-string p1, "voicehandler"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_195

    goto/16 :goto_362

    :cond_195
    const-string p1, "wifi"

    .line 1359
    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_35f

    const-string p1, "bluelink"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_35f

    const-string p1, "connect"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_35f

    const-string p1, "vrm"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1b7

    goto/16 :goto_35f

    :cond_1b7
    const-string p1, "sound"

    .line 1362
    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_35c

    const-string p1, "volume"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_35c

    const-string p1, "quiet"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_35c

    const-string p1, "rear_care"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1d9

    goto/16 :goto_35c

    :cond_1d9
    const-string p1, "music"

    .line 1365
    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_359

    const-string p1, "naturesound"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_359

    const-string p1, "soundhound"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1f3

    goto/16 :goto_359

    :cond_1f3
    const-string p1, "radio"

    .line 1368
    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_356

    const-string p1, "hddata"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_205

    goto/16 :goto_356

    :cond_205
    const-string p1, "mediagate"

    .line 1371
    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_353

    const-string p1, "media"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_353

    const-string p1, "video"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_353

    const-string p1, "voicememo"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_227

    goto/16 :goto_353

    :cond_227
    const-string p1, "dipo"

    .line 1374
    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_350

    const-string p1, "carplay"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_350

    const-string p1, "projection"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_350

    const-string p1, "android_auto"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_350

    const-string p1, "android auto"

    .line 1375
    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_350

    const-string p1, "carlife"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_350

    const-string p1, "mirrorlink"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_261

    goto/16 :goto_350

    :cond_261
    const-string p1, "userprofile"

    .line 1378
    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_34d

    const-string p1, "profile"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_34d

    const-string p1, "passenger"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_27b

    goto/16 :goto_34d

    :cond_27b
    const-string p1, "vehicle"

    .line 1381
    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_34a

    const-string p1, "driving_info"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_34a

    const-string p1, "n_mode"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_34a

    const-string p1, "n mode"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_29d

    goto/16 :goto_34a

    :cond_29d
    const-string p1, "development"

    .line 1384
    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_347

    const-string p1, "micom"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_347

    const-string p1, "maintenance"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2b7

    goto/16 :goto_347

    :cond_2b7
    const-string p1, "valet"

    .line 1387
    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_344

    const-string p1, "carpay"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_344

    const-string p1, "security"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2d1

    goto/16 :goto_344

    :cond_2d1
    const-string p1, "launcher3"

    .line 1390
    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_341

    const-string p1, "homesetting"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_341

    const-string p1, "stock home"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_341

    const-string p1, "iot"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_341

    const-string p1, "home"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2fa

    goto :goto_341

    :cond_2fa
    const-string p1, "power"

    .line 1393
    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_305

    const-string p0, "icons/power.svg"

    return-object p0

    :cond_305
    const-string p1, "setting"

    .line 1396
    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_33e

    const-string p1, "setup"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_33e

    const-string p1, "storage"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_33e

    const-string p1, "theme"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_33e

    const-string p1, "locale"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_33e

    const-string p1, "display"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_336

    goto :goto_33e

    :cond_336
    if-eqz p4, :cond_33b

    const-string p0, "icons/shield.svg"

    return-object p0

    :cond_33b
    const-string p0, "icons/apps.svg"

    return-object p0

    :cond_33e
    :goto_33e
    const-string p0, "icons/settings.svg"

    return-object p0

    :cond_341
    :goto_341
    const-string p0, "icons/home.svg"

    return-object p0

    :cond_344
    :goto_344
    const-string p0, "icons/shield.svg"

    return-object p0

    :cond_347
    :goto_347
    const-string p0, "icons/wrench.svg"

    return-object p0

    :cond_34a
    :goto_34a
    const-string p0, "icons/car.svg"

    return-object p0

    :cond_34d
    :goto_34d
    const-string p0, "icons/user.svg"

    return-object p0

    :cond_350
    :goto_350
    const-string p0, "icons/projection.svg"

    return-object p0

    :cond_353
    :goto_353
    const-string p0, "icons/media.svg"

    return-object p0

    :cond_356
    :goto_356
    const-string p0, "icons/radio.svg"

    return-object p0

    :cond_359
    :goto_359
    const-string p0, "icons/music.svg"

    return-object p0

    :cond_35c
    :goto_35c
    const-string p0, "icons/volume.svg"

    return-object p0

    :cond_35f
    :goto_35f
    const-string p0, "icons/wifi.svg"

    return-object p0

    :cond_362
    :goto_362
    const-string p0, "icons/phone.svg"

    return-object p0

    :cond_365
    :goto_365
    const-string p0, "icons/bluetooth.svg"

    return-object p0

    :cond_368
    :goto_368
    const-string p0, "icons/navi.svg"

    return-object p0

    :cond_36b
    :goto_36b
    const-string p0, "icons/camera.svg"

    return-object p0

    :cond_36e
    :goto_36e
    const-string p0, "icons/defrost.svg"

    return-object p0

    :cond_371
    :goto_371
    const-string p0, "icons/climate.svg"

    return-object p0

    :cond_374
    :goto_374
    const-string p0, "icons/ev.svg"

    return-object p0

    :cond_377
    :goto_377
    const-string p0, "icons/battery.svg"

    return-object p0

    :cond_37a
    :goto_37a
    const-string p0, "icons/steering.svg"

    return-object p0

    :cond_37d
    :goto_37d
    const-string p0, "icons/seat.svg"

    return-object p0

    :cond_380
    :goto_380
    const-string p0, "icons/store.svg"

    return-object p0

    :cond_383
    :goto_383
    const-string p0, "icons/shield.svg"

    return-object p0
.end method

.method private static readSavedStockHomeMenu(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Z)V
    .registers 31
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/content/pm/PackageManager;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/gen5w/launcher/action/AppLauncher$AppEntry;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/gen5w/launcher/action/AppCatalogOverrides$OverrideEntry;",
            ">;Z)V"
        }
    .end annotation

    move-object/from16 v15, p1

    move-object/from16 v14, p4

    const/4 v13, 0x0

    .line 930
    :try_start_5
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Lcom/gen5w/launcher/action/AppLauncher;->STOCK_ALL_MENU_URI:Landroid/net/Uri;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v12
    :try_end_13
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_13} :catch_17f
    .catchall {:try_start_5 .. :try_end_13} :catchall_173

    if-nez v12, :cond_1b

    if-eqz v12, :cond_1a

    .line 973
    :try_start_17
    invoke-interface {v12}, Landroid/database/Cursor;->close()V
    :try_end_1a
    .catch Ljava/lang/Throwable; {:try_start_17 .. :try_end_1a} :catch_1a

    :catch_1a
    :cond_1a
    return-void

    :cond_1b
    :try_start_1b
    const-string v1, "menu_items"

    .line 932
    invoke-interface {v12, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v11
    :try_end_21
    .catch Ljava/lang/Throwable; {:try_start_1b .. :try_end_21} :catch_171
    .catchall {:try_start_1b .. :try_end_21} :catchall_16d

    if-gez v11, :cond_29

    if-eqz v12, :cond_28

    .line 973
    :try_start_25
    invoke-interface {v12}, Landroid/database/Cursor;->close()V
    :try_end_28
    .catch Ljava/lang/Throwable; {:try_start_25 .. :try_end_28} :catch_28

    :catch_28
    :cond_28
    return-void

    .line 934
    :cond_29
    :goto_29
    :try_start_29
    invoke-interface {v12}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1
    :try_end_2d
    .catch Ljava/lang/Throwable; {:try_start_29 .. :try_end_2d} :catch_171
    .catchall {:try_start_29 .. :try_end_2d} :catchall_16d

    if-eqz v1, :cond_166

    .line 935
    :try_start_2f
    invoke-interface {v12, v11}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_15b

    .line 936
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3c

    goto :goto_29

    .line 937
    :cond_3c
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v1, "menuItems"

    .line 938
    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10

    if-eqz v10, :cond_15b

    .line 939
    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_50

    goto :goto_29

    :cond_50
    const/4 v1, 0x0

    const/4 v9, 0x0

    .line 940
    :goto_52
    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v9, v1, :cond_13b

    .line 941
    invoke-virtual {v10, v9}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_6b

    :cond_5e
    :goto_5e
    move/from16 v16, v9

    move-object/from16 v17, v10

    move/from16 v18, v11

    move-object/from16 v22, v12

    move-object/from16 v19, v13

    move-object v15, v14

    goto/16 :goto_12c

    :cond_6b
    const-string v2, "packageName"

    const-string v3, ""

    .line 943
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    const-string v2, "className"

    const-string v3, ""

    .line 944
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 945
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5e

    const-string v2, "Empty view"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5e

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_98

    goto :goto_5e

    .line 946
    :cond_98
    invoke-static {v5, v1}, Lcom/gen5w/launcher/action/AppLauncher;->normalizeClassName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 947
    invoke-static {v5, v6}, Lcom/gen5w/launcher/action/AppLauncher;->componentKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v1, "com.gen5w.launcher/com.gen5w.launcher.MainActivity"

    .line 948
    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5e

    invoke-interface {v14, v8}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_af

    goto :goto_5e

    :cond_af
    move-object/from16 v7, p3

    .line 950
    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;
    :try_end_b8
    .catch Ljava/lang/Throwable; {:try_start_2f .. :try_end_b8} :catch_163
    .catchall {:try_start_2f .. :try_end_b8} :catchall_15f

    if-eqz v4, :cond_c9

    move-object/from16 v1, p0

    move-object v2, v15

    move-object v3, v14

    move-object/from16 v5, p5

    move/from16 v6, p6

    .line 952
    :try_start_c2
    invoke-static/range {v1 .. v6}, Lcom/gen5w/launcher/action/AppLauncher;->addModEntryToStockSection(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;Ljava/util/Map;Z)V
    :try_end_c5
    .catch Ljava/lang/Throwable; {:try_start_c2 .. :try_end_c5} :catch_183
    .catchall {:try_start_c2 .. :try_end_c5} :catchall_c6

    goto :goto_5e

    :catchall_c6
    move-exception v0

    goto/16 :goto_16f

    :cond_c9
    move-object/from16 v4, p2

    .line 955
    :try_start_cb
    invoke-interface {v4, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;
    :try_end_d2
    .catch Ljava/lang/Throwable; {:try_start_cb .. :try_end_d2} :catch_163
    .catchall {:try_start_cb .. :try_end_d2} :catchall_15f

    if-eqz v3, :cond_e5

    .line 957
    :try_start_d4
    iget-object v6, v3, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->title:Ljava/lang/String;

    move-object/from16 v1, p0

    move-object v2, v15

    move-object v5, v3

    move-object v3, v14

    move-object v4, v7

    move-object/from16 v7, p5

    move/from16 v8, p6

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->addStockItemIfAvailable(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;Ljava/util/Map;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/util/Map;Z)V
    :try_end_e3
    .catch Ljava/lang/Throwable; {:try_start_d4 .. :try_end_e3} :catch_183
    .catchall {:try_start_d4 .. :try_end_e3} :catchall_c6

    goto/16 :goto_5e

    .line 960
    :cond_e5
    :try_start_e5
    invoke-static {v15, v5, v6}, Lcom/gen5w/launcher/action/AppLauncher;->isComponentPresent(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_ed

    goto/16 :goto_5e

    .line 961
    :cond_ed
    invoke-static {v6}, Lcom/gen5w/launcher/action/AppLauncher;->shortClassName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v15, v5, v6, v1}, Lcom/gen5w/launcher/action/AppLauncher;->loadActivityLabel(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v5, v6, v13}, Lcom/gen5w/launcher/action/AppLauncher;->cleanDisplayLabel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;)Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x1

    const/16 v19, 0x0

    const-string v20, "STOCK"
    :try_end_104
    .catch Ljava/lang/Throwable; {:try_start_e5 .. :try_end_104} :catch_163
    .catchall {:try_start_e5 .. :try_end_104} :catchall_15f

    move-object/from16 v1, p0

    move-object v2, v15

    move-object v3, v8

    move-object/from16 v21, v8

    move-object/from16 v8, v16

    move/from16 v16, v9

    move-object/from16 v9, v17

    move-object/from16 v17, v10

    move/from16 v10, v18

    move/from16 v18, v11

    move/from16 v11, v19

    move-object/from16 v22, v12

    move-object/from16 v12, v20

    move-object/from16 v19, v13

    move-object/from16 v13, p5

    move-object v15, v14

    move/from16 v14, p6

    .line 962
    :try_start_123
    invoke-static/range {v1 .. v14}, Lcom/gen5w/launcher/action/AppLauncher;->createConfiguredEntry(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;[BLcom/gen5w/launcher/action/StockMenuCatalog$StockItem;ZZLjava/lang/String;Ljava/util/Map;Z)Lcom/gen5w/launcher/action/AppLauncher$AppEntry;

    move-result-object v1

    move-object/from16 v2, v21

    invoke-interface {v15, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_12c
    add-int/lit8 v9, v16, 0x1

    move-object v14, v15

    move-object/from16 v10, v17

    move/from16 v11, v18

    move-object/from16 v13, v19

    move-object/from16 v12, v22

    move-object/from16 v15, p1

    goto/16 :goto_52

    :cond_13b
    move/from16 v18, v11

    move-object/from16 v22, v12

    move-object/from16 v19, v13

    move-object v15, v14

    .line 966
    invoke-interface/range {p4 .. p4}, Ljava/util/Map;->isEmpty()Z

    move-result v1
    :try_end_146
    .catch Ljava/lang/Throwable; {:try_start_123 .. :try_end_146} :catch_158
    .catchall {:try_start_123 .. :try_end_146} :catchall_153

    if-nez v1, :cond_14b

    move-object/from16 v1, v22

    goto :goto_167

    :cond_14b
    move-object v14, v15

    move/from16 v11, v18

    move-object/from16 v13, v19

    move-object/from16 v12, v22

    goto :goto_15b

    :catchall_153
    move-exception v0

    move-object v1, v0

    move-object/from16 v12, v22

    goto :goto_179

    :catch_158
    move-object/from16 v12, v22

    goto :goto_183

    :cond_15b
    :goto_15b
    move-object/from16 v15, p1

    goto/16 :goto_29

    :catchall_15f
    move-exception v0

    move-object/from16 v22, v12

    goto :goto_16f

    :catch_163
    move-object/from16 v22, v12

    goto :goto_183

    :cond_166
    move-object v1, v12

    :goto_167
    if-eqz v1, :cond_188

    .line 973
    :try_start_169
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_16c
    .catch Ljava/lang/Throwable; {:try_start_169 .. :try_end_16c} :catch_188

    goto :goto_188

    :catchall_16d
    move-exception v0

    move-object v1, v12

    :goto_16f
    move-object v1, v0

    goto :goto_179

    :catch_171
    move-object v1, v12

    goto :goto_183

    :catchall_173
    move-exception v0

    move-object/from16 v19, v13

    move-object v1, v0

    move-object/from16 v12, v19

    :goto_179
    if-eqz v12, :cond_17e

    :try_start_17b
    invoke-interface {v12}, Landroid/database/Cursor;->close()V
    :try_end_17e
    .catch Ljava/lang/Throwable; {:try_start_17b .. :try_end_17e} :catch_17e

    .line 975
    :catch_17e
    :cond_17e
    throw v1

    :catch_17f
    move-object/from16 v19, v13

    move-object/from16 v12, v19

    :catch_183
    :goto_183
    if-eqz v12, :cond_188

    .line 973
    :try_start_185
    invoke-interface {v12}, Landroid/database/Cursor;->close()V
    :try_end_188
    .catch Ljava/lang/Throwable; {:try_start_185 .. :try_end_188} :catch_188

    :catch_188
    :cond_188
    :goto_188
    return-void
.end method

.method private static renderSample24x24(Landroid/graphics/drawable/Drawable;)[I
    .registers 12

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 1299
    :cond_4
    :try_start_4
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v2, 0x18

    invoke-static {v2, v2, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1
    :try_end_c
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_c} :catch_46
    .catchall {:try_start_4 .. :try_end_c} :catchall_3e

    .line 1300
    :try_start_c
    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 1301
    new-instance v4, Landroid/graphics/Rect;

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    const/4 v5, 0x0

    .line 1302
    invoke-virtual {p0, v5, v5, v2, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 1303
    invoke-virtual {p0, v3}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 1304
    invoke-virtual {p0, v4}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    const/16 p0, 0x240

    .line 1305
    new-array p0, p0, [I

    const/4 v5, 0x0

    const/16 v6, 0x18

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v9, 0x18

    const/16 v10, 0x18

    move-object v3, v1

    move-object v4, p0

    .line 1306
    invoke-virtual/range {v3 .. v10}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V
    :try_end_36
    .catch Ljava/lang/Throwable; {:try_start_c .. :try_end_36} :catch_47
    .catchall {:try_start_c .. :try_end_36} :catchall_3c

    if-eqz v1, :cond_3b

    .line 1311
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    :cond_3b
    return-object p0

    :catchall_3c
    move-exception p0

    goto :goto_40

    :catchall_3e
    move-exception p0

    move-object v1, v0

    :goto_40
    if-eqz v1, :cond_45

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 1312
    :cond_45
    throw p0

    :catch_46
    move-object v1, v0

    :catch_47
    if-eqz v1, :cond_4c

    .line 1311
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    :cond_4c
    return-object v0
.end method

.method private static resolveAppIcon(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;[BLjava/lang/String;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;ZZLjava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .registers 14

    const-string p6, "apk"

    .line 1189
    invoke-virtual {p6, p10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p6

    const/4 p7, 0x0

    if-eqz p0, :cond_1c

    if-nez p6, :cond_1c

    if-eqz p10, :cond_1c

    .line 1191
    invoke-virtual {p10}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1c

    .line 1192
    invoke-static {p0, p10, p8}, Lcom/gen5w/launcher/action/AppLauncher;->buildBadgedSvgIcon(Landroid/content/Context;Ljava/lang/String;Z)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_1c

    .line 1194
    aput-object p10, p12, p7

    return-object v0

    :cond_1c
    if-eqz p0, :cond_2a

    if-eqz p5, :cond_2a

    .line 1199
    array-length p10, p5

    if-lez p10, :cond_2a

    .line 1200
    invoke-static {p0, p5}, Lcom/gen5w/launcher/action/AppLauncher;->decodeBytesDrawable(Landroid/content/Context;[B)Landroid/graphics/drawable/Drawable;

    move-result-object p5

    if-eqz p5, :cond_2a

    return-object p5

    :cond_2a
    if-eqz p0, :cond_41

    if-eqz p9, :cond_41

    if-nez p6, :cond_41

    if-eqz p11, :cond_41

    .line 1204
    invoke-virtual {p11}, Ljava/lang/String;->isEmpty()Z

    move-result p5

    if-nez p5, :cond_41

    .line 1205
    invoke-static {p0, p11, p8}, Lcom/gen5w/launcher/action/AppLauncher;->buildBadgedSvgIcon(Landroid/content/Context;Ljava/lang/String;Z)Landroid/graphics/drawable/Drawable;

    move-result-object p5

    if-eqz p5, :cond_41

    .line 1207
    aput-object p11, p12, p7

    return-object p5

    :cond_41
    const/4 p5, 0x0

    if-nez p4, :cond_50

    if-eqz p2, :cond_50

    .line 1213
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p9

    if-nez p9, :cond_50

    .line 1214
    invoke-static {p0, p1, p2, p3, p5}, Lcom/gen5w/launcher/action/AppLauncher;->loadComponentIcon(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;[B)Landroid/graphics/drawable/Drawable;

    move-result-object p4

    :cond_50
    if-eqz p6, :cond_59

    if-eqz p4, :cond_59

    const-string p0, ""

    .line 1218
    aput-object p0, p12, p7

    return-object p4

    :cond_59
    if-eqz p4, :cond_6a

    .line 1222
    invoke-static {p1, p2, p3}, Lcom/gen5w/launcher/action/AppLauncher;->hasCustomIconResource(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_6a

    invoke-static {p1, p4}, Lcom/gen5w/launcher/action/AppLauncher;->isDefaultAndroidIcon(Landroid/content/pm/PackageManager;Landroid/graphics/drawable/Drawable;)Z

    move-result p1

    if-eqz p1, :cond_68

    goto :goto_6a

    :cond_68
    const/4 p1, 0x0

    goto :goto_6b

    :cond_6a
    :goto_6a
    const/4 p1, 0x1

    :goto_6b
    if-nez p1, :cond_72

    const-string p0, ""

    .line 1224
    aput-object p0, p12, p7

    return-object p4

    :cond_72
    if-eqz p0, :cond_88

    if-eqz p11, :cond_7d

    .line 1229
    invoke-virtual {p11}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_7d

    goto :goto_7f

    :cond_7d
    const-string p11, "icons/apps.svg"

    .line 1230
    :goto_7f
    invoke-static {p0, p11, p8}, Lcom/gen5w/launcher/action/AppLauncher;->buildBadgedSvgIcon(Landroid/content/Context;Ljava/lang/String;Z)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    if-eqz p0, :cond_88

    .line 1232
    aput-object p11, p12, p7

    return-object p0

    :cond_88
    return-object p5
.end method

.method public static sendActionBroadcast(Landroid/content/Context;Lcom/gen5w/launcher/model/ActionSpec;)Z
    .registers 7

    const/4 v0, 0x0

    if-eqz p1, :cond_5a

    .line 455
    iget-object v1, p1, Lcom/gen5w/launcher/model/ActionSpec;->actionName:Ljava/lang/String;

    if-eqz v1, :cond_5a

    iget-object v1, p1, Lcom/gen5w/launcher/model/ActionSpec;->actionName:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_10

    goto :goto_5a

    .line 459
    :cond_10
    :try_start_10
    new-instance v1, Landroid/content/Intent;

    iget-object v2, p1, Lcom/gen5w/launcher/model/ActionSpec;->actionName:Ljava/lang/String;

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v2, 0x10000000

    .line 460
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 461
    iget-object v2, p1, Lcom/gen5w/launcher/model/ActionSpec;->pkg:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_29

    .line 462
    iget-object v2, p1, Lcom/gen5w/launcher/model/ActionSpec;->pkg:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 464
    :cond_29
    iget-object v2, p1, Lcom/gen5w/launcher/model/ActionSpec;->extraKey:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_3a

    .line 465
    iget-object v2, p1, Lcom/gen5w/launcher/model/ActionSpec;->extraKey:Ljava/lang/String;

    iget-object v3, p1, Lcom/gen5w/launcher/model/ActionSpec;->extraType:Ljava/lang/String;

    iget-object v4, p1, Lcom/gen5w/launcher/model/ActionSpec;->extraVal:Ljava/lang/String;

    invoke-static {v1, v2, v3, v4}, Lcom/gen5w/launcher/action/StockMenuCatalog;->applyIntentExtra(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 467
    :cond_3a
    invoke-virtual {p0, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V
    :try_end_3d
    .catch Ljava/lang/Throwable; {:try_start_10 .. :try_end_3d} :catch_3f

    const/4 p0, 0x1

    return p0

    .line 470
    :catch_3f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unable to send "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Lcom/gen5w/launcher/model/ActionSpec;->actionName:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return v0

    :cond_5a
    :goto_5a
    return v0
.end method

.method public static sendActionBroadcast(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)Z
    .registers 7

    const/4 v0, 0x0

    if-eqz p1, :cond_3d

    .line 476
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_3d

    .line 480
    :cond_a
    :try_start_a
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v2, 0x10000000

    .line 481
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    if-eqz p2, :cond_1f

    .line 482
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1f

    .line 483
    invoke-virtual {v1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 485
    :cond_1f
    invoke-virtual {p0, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V
    :try_end_22
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_22} :catch_24

    const/4 p0, 0x1

    return p0

    .line 488
    :catch_24
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Unable to send "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return v0

    :cond_3d
    :goto_3d
    return v0
.end method

.method private static sendCarCommand(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    if-eqz p1, :cond_1f

    .line 282
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_1f

    .line 285
    :cond_d
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    if-nez p2, :cond_15

    const-string p2, ""

    :cond_15
    new-instance v0, Lcom/gen5w/launcher/action/AppLauncher$2;

    invoke-direct {v0, p0}, Lcom/gen5w/launcher/action/AppLauncher$2;-><init>(Landroid/content/Context;)V

    invoke-static {p1, p2, v0}, Lcom/gen5w/launcher/ipc/SwitcherClient;->sendCarCommandAsync(Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/SwitcherClient$SimpleCallback;)V

    const/4 p0, 0x1

    return p0

    :cond_1f
    :goto_1f
    const/4 p0, 0x0

    return p0
.end method

.method private static shortClassName(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    if-eqz p0, :cond_1e

    .line 1530
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_1e

    :cond_9
    const/16 v0, 0x2e

    .line 1531
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-ltz v0, :cond_1d

    add-int/lit8 v0, v0, 0x1

    .line 1532
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_1d

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_1d
    return-object p0

    :cond_1e
    :goto_1e
    const-string p0, ""

    return-object p0
.end method

.method private static stripArrowDetails(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    :cond_5
    const-string v0, "->"

    .line 1115
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_17

    const/4 v1, 0x0

    .line 1117
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_17
    return-object p0
.end method

.method private static topRank(Lcom/gen5w/launcher/action/AppLauncher$AppEntry;)I
    .registers 5

    .line 1054
    iget-object v0, p0, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->label:Ljava/lang/String;

    if-nez v0, :cond_7

    const-string v0, ""

    goto :goto_9

    :cond_7
    iget-object v0, p0, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->label:Ljava/lang/String;

    :goto_9
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 1055
    iget-object v1, p0, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->packageName:Ljava/lang/String;

    if-nez v1, :cond_16

    const-string v1, ""

    goto :goto_18

    :cond_16
    iget-object v1, p0, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->packageName:Ljava/lang/String;

    :goto_18
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 1056
    iget-object v2, p0, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->className:Ljava/lang/String;

    if-nez v2, :cond_25

    const-string v2, ""

    goto :goto_27

    :cond_25
    iget-object v2, p0, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->className:Ljava/lang/String;

    :goto_27
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "nemesis"

    .line 1057
    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_73

    const-string v3, "nemesis"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_73

    const-string v3, "nemesis"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_46

    goto :goto_73

    :cond_46
    const-string v2, "hmgapi.app"

    .line 1058
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_71

    const-string v2, "hmg-api"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_71

    const-string v0, "hmgapi."

    invoke-virtual {v1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5f

    goto :goto_71

    :cond_5f
    const-string v0, "com.gen5w.launcher"

    .line 1059
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_69

    const/4 p0, 0x2

    return p0

    .line 1060
    :cond_69
    iget-boolean p0, p0, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->isHmgApi:Z

    if-eqz p0, :cond_6f

    const/4 p0, 0x3

    return p0

    :cond_6f
    const/4 p0, 0x4

    return p0

    :cond_71
    :goto_71
    const/4 p0, 0x1

    return p0

    :cond_73
    :goto_73
    const/4 p0, 0x0

    return p0
.end method

.method private static tryLaunchPackage(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 4

    const/4 v0, 0x0

    if-eqz p1, :cond_1f

    .line 1547
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_1f

    .line 1550
    :cond_a
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    if-nez p1, :cond_15

    return v0

    :cond_15
    const/high16 v0, 0x10000000

    .line 1554
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1555
    invoke-static {p0, p1}, Lcom/gen5w/launcher/action/AppLauncher;->tryStartIntent(Landroid/content/Context;Landroid/content/Intent;)Z

    move-result p0

    return p0

    :cond_1f
    :goto_1f
    return v0
.end method

.method private static tryStartComponent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    if-eqz p1, :cond_41

    .line 1536
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_41

    if-eqz p2, :cond_41

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_41

    :cond_11
    const-string v0, "."

    .line 1539
    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_28

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1540
    :cond_28
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MAIN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1541
    new-instance v1, Landroid/content/ComponentName;

    invoke-direct {v1, p1, p2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    const/high16 p1, 0x10000000

    .line 1542
    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1543
    invoke-static {p0, v0}, Lcom/gen5w/launcher/action/AppLauncher;->tryStartIntent(Landroid/content/Context;Landroid/content/Intent;)Z

    move-result p0

    return p0

    :cond_41
    :goto_41
    const/4 p0, 0x0

    return p0
.end method

.method private static tryStartIntent(Landroid/content/Context;Landroid/content/Intent;)Z
    .registers 2

    .line 1560
    :try_start_0
    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_5

    const/4 p0, 0x1

    return p0

    :catch_5
    const/4 p0, 0x0

    return p0
.end method

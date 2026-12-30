.class public final Lcom/gen5w/launcher/action/StockMenuCatalog;
.super Ljava/lang/Object;
.source "StockMenuCatalog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;,
        Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;
    }
.end annotation


# static fields
.field public static final CAT_CLIMATE_EV:Ljava/lang/String; = "Climate & EV"

.field public static final CAT_MEDIA_RADIO:Ljava/lang/String; = "Radio & Media"

.field public static final CAT_NAVI_VEH:Ljava/lang/String; = "Navi & Vehicle"

.field public static final CAT_PHONE_REAR:Ljava/lang/String; = "Phone & Rear"

.field public static final CAT_SYSTEM:Ljava/lang/String; = "System & Tools"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 282
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;
    .registers 19

    .line 295
    new-instance v12, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    sget-object v5, Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;->ACTIVITY:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    const-string v8, ""

    const-string v9, ""

    const-string v10, ""

    const-string v11, ""

    move-object v0, v12

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object/from16 v4, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    invoke-direct/range {v0 .. v11}, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v12
.end method

.method private static actExtra(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;
    .registers 22

    .line 300
    new-instance v12, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    sget-object v5, Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;->ACTIVITY:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    const-string v8, ""

    move-object v0, v12

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object/from16 v4, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move-object/from16 v9, p6

    move-object/from16 v10, p7

    move-object/from16 v11, p8

    invoke-direct/range {v0 .. v11}, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v12
.end method

.method public static applyIntentExtra(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    if-eqz p0, :cond_53

    if-eqz p1, :cond_53

    .line 203
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_53

    :cond_b
    const-string v0, "int"

    .line 206
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    if-eqz p3, :cond_30

    .line 207
    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_20

    goto :goto_30

    .line 211
    :cond_20
    :try_start_20
    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->decode(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    :try_end_2f
    .catch Ljava/lang/NumberFormatException; {:try_start_20 .. :try_end_2f} :catch_52

    goto :goto_52

    :cond_30
    :goto_30
    return-void

    :cond_31
    const-string v0, "bool"

    .line 214
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_43

    const-string p2, "true"

    .line 215
    invoke-virtual {p2, p3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    invoke-virtual {p0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    goto :goto_52

    :cond_43
    const-string v0, "str"

    .line 216
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_52

    if-nez p3, :cond_4f

    const-string p3, ""

    .line 217
    :cond_4f
    invoke-virtual {p0, p1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :catch_52
    :cond_52
    :goto_52
    return-void

    :cond_53
    :goto_53
    return-void
.end method

.method private static bcast(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;
    .registers 18

    .line 304
    new-instance v12, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    sget-object v5, Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;->BROADCAST:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    const-string v6, ""

    const-string v7, ""

    const-string v9, ""

    const-string v10, ""

    const-string v11, ""

    move-object v0, v12

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object/from16 v4, p3

    move-object/from16 v8, p4

    invoke-direct/range {v0 .. v11}, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v12
.end method

.method private static bcastInt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;
    .registers 20

    .line 308
    new-instance v12, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    sget-object v5, Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;->BROADCAST:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    const-string v6, ""

    const-string v7, ""

    const-string v10, "int"

    invoke-static/range {p6 .. p6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v11

    move-object v0, v12

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object/from16 v4, p3

    move-object/from16 v8, p4

    move-object/from16 v9, p5

    invoke-direct/range {v0 .. v11}, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v12
.end method

.method public static buildAll()Ljava/util/List;
    .registers 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;",
            ">;"
        }
    .end annotation

    .line 316
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 319
    new-instance v13, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    const-string v2, "climate_smart"

    const-string v3, "Climate & EV"

    const-string v4, "Climate (Auto Fallback Chain)"

    const-string v5, "HomeTile"

    sget-object v6, Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;->CLIMATE_SMART:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    const-string v7, "com.hkmc.telematics.service.apps.climate"

    const-string v8, ".activities.NewClimateControl"

    const-string v9, "com.hkmc.telematics.service.apps.climate.REQUEST_CLIMATE"

    const-string v10, "activityEntryPoint"

    const-string v11, "int"

    const-string v12, "0"

    move-object v1, v13

    invoke-direct/range {v1 .. v12}, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v14, "climate_new_ctrl"

    const-string v15, "Climate & EV"

    const-string v16, "Climate -> NewClimateControl"

    const-string v17, "ClimateManager.ac"

    const-string v18, "com.hkmc.telematics.service.apps.climate"

    const-string v19, ".activities.NewClimateControl"

    const-string v20, "CLIMATE_SHORT_KEY"

    const-string v21, "bool"

    const-string v22, "false"

    .line 323
    invoke-static/range {v14 .. v22}, Lcom/gen5w/launcher/action/StockMenuCatalog;->actExtra(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "climate_interior_new"

    const-string v3, "Climate & EV"

    const-string v4, "Climate -> InteriorClimateNew"

    const-string v5, "HKMC_Climate"

    const-string v6, "com.hkmc.telematics.service.apps.climate"

    const-string v7, ".activities.InteriorClimateNew"

    .line 326
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "climate_interior"

    const-string v3, "Climate & EV"

    const-string v4, "Climate -> InteriorClimate"

    const-string v5, "HKMC_Climate"

    const-string v6, "com.hkmc.telematics.service.apps.climate"

    const-string v7, ".activities.InteriorClimate"

    .line 329
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "climate_req"

    const-string v3, "Climate & EV"

    const-string v4, "Climate -> REQUEST_CLIMATE (ep=0)"

    const-string v5, "G.smali"

    const-string v6, "com.hkmc.telematics.service.apps.climate.REQUEST_CLIMATE"

    const-string v7, "activityEntryPoint"

    const/4 v8, 0x0

    .line 332
    invoke-static/range {v2 .. v8}, Lcom/gen5w/launcher/action/StockMenuCatalog;->bcastInt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "climate_req1"

    const-string v3, "Climate & EV"

    const-string v4, "Climate -> REQUEST_CLIMATE (ep=1)"

    const-string v5, "G.smali"

    const-string v6, "com.hkmc.telematics.service.apps.climate.REQUEST_CLIMATE"

    const-string v7, "activityEntryPoint"

    const/4 v8, 0x1

    .line 335
    invoke-static/range {v2 .. v8}, Lcom/gen5w/launcher/action/StockMenuCatalog;->bcastInt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "climate_rear_req"

    const-string v2, "Climate & EV"

    const-string v3, "Rear Climate -> REQUEST_REAR_CLIMATE"

    const-string v4, "at.smali"

    const-string v5, "com.hkmc.telematics.service.apps.climate.REQUEST_REAR_CLIMATE"

    .line 338
    invoke-static {v1, v2, v3, v4, v5}, Lcom/gen5w/launcher/action/StockMenuCatalog;->bcast(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "climate_rear_act"

    const-string v3, "Climate & EV"

    const-string v4, "Rear Climate -> UIRareClimate"

    const-string v5, "ac.1.smali"

    const-string v6, "com.hkmc.telematics.service.apps.climate"

    const-string v7, ".activities.UIRareClimate"

    .line 340
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "seat_front_ctrl"

    const-string v3, "Climate & EV"

    const-string v4, "Front Seat Heat & Ventilation"

    const-string v5, "ag.1.smali"

    const-string v6, "com.hkmc.telematics.service.apps.climate"

    const-string v7, ".activities.SWRCFrontSeatHeatVentControl"

    .line 343
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "seat_rear_ctrl"

    const-string v3, "Climate & EV"

    const-string v4, "Rear Seat Heat & Ventilation"

    const-string v5, "Recon"

    const-string v6, "com.hkmc.telematics.service.apps.climate"

    const-string v7, ".activities.RearSeatHeatVentControl"

    .line 346
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "seat_popup"

    const-string v3, "Climate & EV"

    const-string v4, "Seat Heat & Vent Popup"

    const-string v5, "Recon"

    const-string v6, "com.hkmc.telematics.service.apps.climate"

    const-string v7, ".activities.SeatHeatVentPopup"

    .line 349
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "seat_front_bcast"

    const-string v2, "Climate & EV"

    const-string v3, "Front Seat Heat/Vent (REQUEST_FRONT_SHVU)"

    const-string v4, "B.smali"

    const-string v5, "com.hkmc.telematics.service.apps.climate.REQUEST_FRONT_SHVU"

    .line 352
    invoke-static {v1, v2, v3, v4, v5}, Lcom/gen5w/launcher/action/StockMenuCatalog;->bcast(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "ev3_main"

    const-string v3, "Climate & EV"

    const-string v4, "EV (MainActivity)"

    const-string v5, "EV3"

    const-string v6, "com.hkmc.daudio.app.ev3"

    const-string v7, ".MainActivity"

    .line 354
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "ev3_ign"

    const-string v3, "Climate & EV"

    const-string v4, "EV (IgnCheckActivity)"

    const-string v5, "F.smali"

    const-string v6, "com.hkmc.daudio.app.ev3"

    const-string v7, ".IgnCheckActivity"

    .line 356
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "ev1_ign"

    const-string v3, "Climate & EV"

    const-string v4, "EV Legacy (app.ev.IgnCheckActivity)"

    const-string v5, "F.smali"

    const-string v6, "com.hkmc.daudio.app.ev"

    const-string v7, ".IgnCheckActivity"

    .line 358
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "hev_ign"

    const-string v3, "Climate & EV"

    const-string v4, "HEV (hev2.IgnCheckActivity)"

    const-string v5, "T.smali"

    const-string v6, "com.hkmc.daudio.app.hev2"

    const-string v7, ".ui.IgnCheckActivity"

    .line 360
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "phev_ign"

    const-string v3, "Climate & EV"

    const-string v4, "PHEV (phev2.IgnCheckActivity)"

    const-string v5, "ah.smali"

    const-string v6, "com.hkmc.daudio.app.phev2"

    const-string v7, ".IgnCheckActivity"

    .line 362
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "smart_pure_air"

    const-string v3, "Climate & EV"

    const-string v4, "Smart Pure Air"

    const-string v5, "ax.smali"

    const-string v6, "com.hkmc.app.smartpureair"

    const-string v7, ".MainActivity"

    .line 364
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "navi_app"

    const-string v3, "Navi & Vehicle"

    const-string v4, "Navigation (NaviApp)"

    const-string v5, "l.1.smali"

    const-string v6, "com.mnsoft.navi"

    const-string v7, ".NaviApp"

    .line 368
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "map_app"

    const-string v3, "Navi & Vehicle"

    const-string v4, "Map (MapApp)"

    const-string v5, "b.1.smali"

    const-string v6, "com.mnsoft.navi"

    const-string v7, ".MapApp"

    .line 370
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "navi_curpos"

    const-string v2, "Navi & Vehicle"

    const-string v3, "Navi Current Position (Broadcast)"

    const-string v4, "s.1.smali"

    const-string v5, "com.hkmc.intent.action.ACTION_NAVI_CURRENTPOS"

    .line 372
    invoke-static {v1, v2, v3, v4, v5}, Lcom/gen5w/launcher/action/StockMenuCatalog;->bcast(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "navi_menu"

    const-string v2, "Navi & Vehicle"

    const-string v3, "Navi Menu (Broadcast)"

    const-string v4, "w.1.smali"

    const-string v5, "com.hkmc.intent.action.ACTION_NAVI_MENU"

    .line 374
    invoke-static {v1, v2, v3, v4, v5}, Lcom/gen5w/launcher/action/StockMenuCatalog;->bcast(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "bluelink"

    const-string v3, "Navi & Vehicle"

    const-string v4, "BlueLink / Kia Connect Menu"

    const-string v5, "aI.1.smali"

    const-string v6, "com.hkmc.telematics.apps.Vrm.main"

    const-string v7, ".BluelinkUvoMenu"

    .line 376
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "bluelink_settings"

    const-string v3, "Navi & Vehicle"

    const-string v4, "BlueLink / Kia Connect Settings"

    const-string v5, "Recon"

    const-string v6, "com.hkmc.telematics.apps.Vrm.main"

    const-string v7, "com.hkmc.telematics.apps.Vrm.settings.ui.BluelinkUvoSettingsMenu"

    .line 378
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "maintenance"

    const-string v3, "Navi & Vehicle"

    const-string v4, "Maintenance & Service"

    const-string v5, "Recon"

    const-string v6, "com.hkmc.telematics.apps.Vrm.main"

    const-string v7, "com.hkmc.telematics.apps.Vrm.vehicleInfo.ui.MaintenanceWeb"

    .line 381
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "driving_info"

    const-string v3, "Navi & Vehicle"

    const-string v4, "Driving Info (Eco Driving)"

    const-string v5, "d.1.smali"

    const-string v6, "com.hkmc.telematics.apps.Vrm.main"

    const-string v7, "com.hkmc.telematics.apps.Vrm.ecoDriving.ui.DrivingInfo"

    .line 384
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "veh_settings"

    const-string v3, "Navi & Vehicle"

    const-string v4, "Vehicle Settings"

    const-string v5, "VehicleSetting"

    const-string v6, "com.android.vehiclesettings"

    const-string v7, ".VehicleSetting"

    .line 387
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "seat_arrangement"

    const-string v3, "Navi & Vehicle"

    const-string v4, "Seat Arrangement / Memory Settings"

    const-string v5, "ak.1.smali"

    const-string v6, "com.android.vehiclesettings"

    const-string v7, ".seatsteering.SeatArrangementSettings"

    .line 389
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "n_mode"

    const-string v3, "Navi & Vehicle"

    const-string v4, "N Mode"

    const-string v5, "X.smali"

    const-string v6, "com.hkmc.app.nmode.ui"

    const-string v7, ".NMode_MainActivity"

    .line 392
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "drvm"

    const-string v2, "Navi & Vehicle"

    const-string v3, "DRVM (Driving Rear View Monitor)"

    const-string v4, "aJ.smali"

    const-string v5, "com.hkmc.intent.action.DRVM_SHORTCUT"

    .line 394
    invoke-static {v1, v2, v3, v4, v5}, Lcom/gen5w/launcher/action/StockMenuCatalog;->bcast(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "valet_mode"

    const-string v3, "Navi & Vehicle"

    const-string v4, "Valet Mode (LAUNCH_APPLICATION 0xb7)"

    const-string v5, "m.1.smali"

    const-string v6, "com.hkmc.intent.action.LAUNCH_APPLICATION"

    const-string v7, "global.mode"

    const/16 v8, 0xb7

    .line 396
    invoke-static/range {v2 .. v8}, Lcom/gen5w/launcher/action/StockMenuCatalog;->bcastInt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "notifications"

    const-string v3, "Navi & Vehicle"

    const-string v4, "Notifications (LAUNCH_APPLICATION 0xdd)"

    const-string v5, "A.smali"

    const-string v6, "com.hkmc.intent.action.LAUNCH_APPLICATION"

    const-string v7, "global.mode"

    const/16 v8, 0xdd

    .line 398
    invoke-static/range {v2 .. v8}, Lcom/gen5w/launcher/action/StockMenuCatalog;->bcastInt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "carpay"

    const-string v2, "Navi & Vehicle"

    const-string v3, "In-Car Payment (Carpay)"

    const-string v4, "e.1.smali"

    const-string v5, "com.hkmc.intent.action.ACTION_NAVI_GCARPAY_LIST"

    .line 400
    invoke-static {v1, v2, v3, v4, v5}, Lcom/gen5w/launcher/action/StockMenuCatalog;->bcast(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "dvrs_act"

    const-string v3, "Navi & Vehicle"

    const-string v4, "DVRS Dashcam (Activity)"

    const-string v5, "W.smali"

    const-string v6, "com.daudio.app.dvrs"

    const-string v7, ".ui.DvrsActivity"

    .line 402
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "dvrs_bcast"

    const-string v2, "Navi & Vehicle"

    const-string v3, "DVRS Dashcam (startDVRS Broadcast)"

    const-string v4, "ai.smali"

    const-string v5, "com.daudio.app.dvrs.startDVRS"

    .line 404
    invoke-static {v1, v2, v3, v4, v5}, Lcom/gen5w/launcher/action/StockMenuCatalog;->bcast(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "iot_act"

    const-string v3, "Navi & Vehicle"

    const-string v4, "Car to Home / IoT (Activity)"

    const-string v5, "c.1.smali"

    const-string v6, "com.hkmc.telematics.apps.iot"

    const-string v7, ".MainActivity"

    .line 406
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "iot_bcast"

    const-string v2, "Navi & Vehicle"

    const-string v3, "Car to Home / IoT (Broadcast)"

    const-string v4, "o.1.smali"

    const-string v5, "com.hkmc.telematics.iot.launch"

    .line 408
    invoke-static {v1, v2, v3, v4, v5}, Lcom/gen5w/launcher/action/StockMenuCatalog;->bcast(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "radio_na"

    const-string v3, "Radio & Media"

    const-string v4, "Radio NA (RadioMainActivity)"

    const-string v5, "aj.1.smali"

    const-string v6, "com.hkmc.av.app.radiona"

    const-string v7, ".RadioMainActivity"

    .line 412
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "radio_drm"

    const-string v3, "Radio & Media"

    const-string v4, "Radio DRM (RadioMainActivity)"

    const-string v5, "aj.1.smali"

    const-string v6, "com.hkmc.av.app.radiodrm"

    const-string v7, ".RadioMainActivity"

    .line 414
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "radio_ge"

    const-string v3, "Radio & Media"

    const-string v4, "Radio GE (RadioMainActivity)"

    const-string v5, "aj.1.smali"

    const-string v6, "com.hkmc.av.app.radioge"

    const-string v7, ".RadioMainActivity"

    .line 416
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "media_gate"

    const-string v3, "Radio & Media"

    const-string v4, "Media Gate (Activity)"

    const-string v5, "MediaGate"

    const-string v6, "com.hkmc.av.app.mediagate"

    const-string v7, ".MediaGateActivity"

    .line 418
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "bt_audio"

    const-string v3, "Radio & Media"

    const-string v4, "Bluetooth Audio"

    const-string v5, "Recon"

    const-string v6, "com.daudio.av.app.btaudio.ui"

    const-string v7, ".BtMusicMainActivity"

    .line 420
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "mediagate_shortcut"

    const-string v2, "Radio & Media"

    const-string v3, "Media Shortcut (MEDIAGATE_SHORTCUT)"

    const-string v4, "M.smali"

    const-string v5, "com.mobis.intent.action.MEDIAGATE_SHORTCUT"

    .line 422
    invoke-static {v1, v2, v3, v4, v5}, Lcom/gen5w/launcher/action/StockMenuCatalog;->bcast(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "usb_music"

    const-string v3, "Radio & Media"

    const-string v4, "USB Music (MusicActivity)"

    const-string v5, "M.smali"

    const-string v6, "com.daudio.av.app.usbmusic"

    const-string v7, ".ui.MusicActivity"

    .line 424
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "usb_video"

    const-string v3, "Radio & Media"

    const-string v4, "USB Video (VideoActivity)"

    const-string v5, "z.1.smali"

    const-string v6, "com.daudio.av.app.usbvideo"

    const-string v7, ".ui.VideoActivity"

    .line 426
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "nature_sound"

    const-string v3, "Radio & Media"

    const-string v4, "Sounds of Nature"

    const-string v5, "J.smali"

    const-string v6, "com.hkmc.av.app.naturesound"

    const-string v7, ".ui.NatureSoundActivity"

    .line 428
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "hd_data"

    const-string v3, "Radio & Media"

    const-string v4, "HD Radio Data"

    const-string v5, "E.smali"

    const-string v6, "com.hkmc.av.app.hddata"

    const-string v7, ".HDDataMainActivity"

    .line 430
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "doppler_radar"

    const-string v3, "Radio & Media"

    const-string v4, "Weather Doppler Radar"

    const-string v5, "Recon"

    const-string v6, "com.hkmc.av.app.hddata"

    const-string v7, ".DopplerRadarActivity"

    .line 432
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "soundhound"

    const-string v3, "Radio & Media"

    const-string v4, "SoundHound"

    const-string v5, "Recon"

    const-string v6, "com.SoundHound"

    const-string v7, "com.SoundHound.page.SoundHoundActivity"

    .line 434
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "driver_watch"

    const-string v3, "Radio & Media"

    const-string v4, "Driver Watch"

    const-string v5, "h.1.smali"

    const-string v6, "com.hkmc.av.app.driverwatch"

    const-string v7, ".DriverWatchMainActivity"

    .line 436
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "global_mode_bc"

    const-string v3, "Radio & Media"

    const-string v4, "Online/Streaming Mode (LAUNCH 0xbc)"

    const-string v5, "P.smali"

    const-string v6, "com.hkmc.intent.action.LAUNCH_APPLICATION"

    const-string v7, "global.mode"

    const/16 v8, 0xbc

    .line 438
    invoke-static/range {v2 .. v8}, Lcom/gen5w/launcher/action/StockMenuCatalog;->bcastInt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "dmb"

    const-string v3, "Radio & Media"

    const-string v4, "DMB TV"

    const-string v5, "am.1.smali"

    const-string v6, "com.daudio.av.app.dmb"

    const-string v7, ".ui.DMBActivity"

    .line 440
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "bt_dial"

    const-string v3, "Phone & Rear"

    const-string v4, "Bluetooth Phone (DialtactsActivity)"

    const-string v5, "aA.smali"

    const-string v6, "com.hkmc.bluetooth"

    const-string v7, "com.android.contacts.DialtactsActivity"

    .line 444
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "voice_dialer"

    const-string v3, "Phone & Rear"

    const-string v4, "Voice Dialer"

    const-string v5, "Recon"

    const-string v6, "com.android.voicedialer"

    const-string v7, ".VoiceDialerActivity"

    .line 446
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "bt_shortcut"

    const-string v3, "Phone & Rear"

    const-string v4, "BT Phone Service Shortcut (PHONE_SHORTCUT)"

    const-string v5, "O.smali"

    const-string v6, "com.hkmc.bluetooth"

    const-string v7, "com.android.phone.services.BTHFPManager"

    const-string v8, "com.hkmc.intent.action.PHONE_SHORTCUT"

    .line 448
    invoke-static/range {v2 .. v8}, Lcom/gen5w/launcher/action/StockMenuCatalog;->svc(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "carplay_dipo"

    const-string v3, "Phone & Rear"

    const-string v4, "Apple CarPlay (DiPO)"

    const-string v5, "as.smali"

    const-string v6, "com.daudio.app.dipo"

    const-string v7, ".ui.DipoActivity"

    .line 451
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "android_auto"

    const-string v3, "Phone & Rear"

    const-string v4, "Android Auto (GPM)"

    const-string v5, "i.1.smali"

    const-string v6, "com.google.android.projection.sink"

    const-string v7, ".ui.MainActivity"

    .line 453
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "phone_proj_conn"

    const-string v3, "Phone & Rear"

    const-string v4, "Phone Projection Device Connections"

    const-string v5, "DevConn"

    const-string v6, "com.daudio.app.phoneprojection"

    const-string v7, ".settings.ui.DeviceConnectionSettings"

    .line 455
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "micom_proj_popup"

    const-string v3, "Phone & Rear"

    const-string v4, "Phone Projection Popup (Micom)"

    const-string v5, "S.smali"

    const-string v6, "com.mobis.system"

    const-string v7, ".MicomSystemPopup"

    .line 458
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "quiet_mode"

    const-string v3, "Phone & Rear"

    const-string v4, "Quiet Mode"

    const-string v5, "aw.smali"

    const-string v6, "com.android.rear_care"

    const-string v7, ".RearCareModeMainActivity"

    const-string v8, "launch_by_menu_key"

    const-string v9, "bool"

    const-string v10, "true"

    .line 460
    invoke-static/range {v2 .. v10}, Lcom/gen5w/launcher/action/StockMenuCatalog;->actExtra(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "passenger_talk"

    const-string v3, "Phone & Rear"

    const-string v4, "Passenger Talk (Type1)"

    const-string v5, "I.smali"

    const-string v6, "com.android.rear_care"

    const-string v7, ".rear_talk.RearTalkType1Activity"

    .line 463
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "voice_memo"

    const-string v3, "Phone & Rear"

    const-string v4, "Voice Memo"

    const-string v5, "az.smali"

    const-string v6, "com.daudio.app.voicememo"

    const-string v7, ".MainActivity"

    .line 465
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "carlife"

    const-string v3, "Phone & Rear"

    const-string v4, "Baidu CarLife"

    const-string v5, "n.1.smali"

    const-string v6, "com.baidu.carlifevehicle"

    const-string v7, ".CarlifeActivity"

    .line 467
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "mirrorlink"

    const-string v3, "Phone & Rear"

    const-string v4, "MirrorLink"

    const-string v5, "N.smali"

    const-string v6, "com.daudio.app.mirrorlink"

    const-string v7, ".ui.MirrorLinkActivity"

    .line 469
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "setup_settings"

    const-string v3, "System & Tools"

    const-string v4, "Setup (System Settings)"

    const-string v5, "v.1.smali"

    const-string v6, "com.android.settings"

    const-string v7, ".Settings"

    .line 473
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "sound_settings"

    const-string v3, "System & Tools"

    const-string v4, "Sound Settings"

    const-string v5, "Recon"

    const-string v6, "com.android.soundsettings"

    const-string v7, ".SoundSetting"

    .line 475
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "display_settings"

    const-string v3, "System & Tools"

    const-string v4, "Display Settings"

    const-string v5, "Recon"

    const-string v6, "com.android.displaysettings"

    const-string v7, ".DisplaySetting"

    .line 477
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "screen_saver"

    const-string v3, "System & Tools"

    const-string v4, "Screen Saver"

    const-string v5, "Recon"

    const-string v6, "com.android.displaysettings"

    const-string v7, ".WaitDisplay"

    .line 479
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "button_settings"

    const-string v3, "System & Tools"

    const-string v4, "Steering / Button Settings"

    const-string v5, "Recon"

    const-string v6, "com.android.buttonsettings"

    const-string v7, ".ButtonSettings"

    .line 481
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "general_settings"

    const-string v3, "System & Tools"

    const-string v4, "General Settings"

    const-string v5, "Recon"

    const-string v6, "com.android.generalsettings"

    const-string v7, ".GeneralSettings"

    .line 483
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "storage_settings"

    const-string v3, "System & Tools"

    const-string v4, "Storage & Memory"

    const-string v5, "Recon"

    const-string v6, "com.android.generalsettings"

    const-string v7, ".deviceinfo.StorageMemory"

    .line 485
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "bt_settings"

    const-string v3, "System & Tools"

    const-string v4, "Bluetooth Settings"

    const-string v5, "Recon"

    const-string v6, "com.android.btsettings"

    const-string v7, "com.android.settings2.bluetooth.BluetoothSettings"

    .line 487
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "wifi_settings"

    const-string v3, "System & Tools"

    const-string v4, "Wi-Fi / Network Settings"

    const-string v5, "Recon"

    const-string v6, "com.hkmc.wifisettings"

    const-string v7, ".settings.ui.NetworkConnectionSettings"

    .line 489
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "user_profile"

    const-string v3, "System & Tools"

    const-string v4, "User Profile"

    const-string v5, "Recon"

    const-string v6, "com.hkmc.system.app.userprofile"

    const-string v7, ".UserProfileMainActivity"

    .line 491
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "theme_settings"

    const-string v3, "System & Tools"

    const-string v4, "Screen Theme Settings"

    const-string v5, "Recon"

    const-string v6, "com.android.themesettings"

    const-string v7, ".MainActivity"

    .line 493
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "edit_stock_home"

    const-string v3, "System & Tools"

    const-string v4, "Edit Home Icons"

    const-string v5, "Recon"

    const-string v6, "com.hkmc.system.app.homesetting"

    const-string v7, ".MainListActivity"

    .line 495
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "manual_tip"

    const-string v3, "System & Tools"

    const-string v4, "Web Manual / Driving Tip"

    const-string v5, "aq.smali"

    const-string v6, "com.android.settings"

    const-string v7, ".customviews.ManualAndDrivingTip"

    .line 497
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "driving_tip_only"

    const-string v3, "System & Tools"

    const-string v4, "Driving Tip Activity"

    const-string v5, "aq.smali"

    const-string v6, "com.android.settings"

    const-string v7, ".customviews.DrivingTip"

    .line 499
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "my_menu"

    const-string v3, "System & Tools"

    const-string v4, "My Menu"

    const-string v5, "C.smali"

    const-string v6, "com.hkmc.system.app.mymenu"

    const-string v7, ".MyMenuActivity"

    .line 501
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "sml_check"

    const-string v3, "System & Tools"

    const-string v4, "SML (SMLActivityStartCheck)"

    const-string v5, "U.smali"

    const-string v6, "com.android.sml"

    const-string v7, ".SMLActivityStartCheck"

    .line 503
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "stock_apps_menu"

    const-string v3, "System & Tools"

    const-string v4, "Stock All Menus (Launcher AppsMenu)"

    const-string v5, "ao.smali"

    const-string v6, "com.android.launcher3"

    const-string v7, ".view.AppsMenu"

    .line 505
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "stock_home"

    const-string v3, "System & Tools"

    const-string v4, "Stock Home (Launcher3)"

    const-string v5, "Stock"

    const-string v6, "com.android.launcher3"

    const-string v7, ".view.Launcher"

    .line 507
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "hmgapi_mgr"

    const-string v3, "System & Tools"

    const-string v4, "HMG-API Manager"

    const-string v5, "HMG-API"

    const-string v6, "hmgapi.app"

    const-string v7, ".MainActivity"

    .line 509
    invoke-static/range {v2 .. v7}, Lcom/gen5w/launcher/action/StockMenuCatalog;->act(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 512
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public static findPresetItem(Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;
    .registers 5

    const/4 v0, 0x0

    if-eqz p0, :cond_318

    .line 222
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_f

    goto/16 :goto_318

    .line 225
    :cond_f
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    const-string v1, "ev"

    .line 226
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_23

    const-string p0, "ev3_main"

    goto/16 :goto_2fa

    :cond_23
    const-string v1, "climate"

    .line 227
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2f

    const-string p0, "climate_smart"

    goto/16 :goto_2fa

    :cond_2f
    const-string v1, "seat_front"

    .line 228
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2f8

    const-string v1, "seats"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_41

    goto/16 :goto_2f8

    :cond_41
    const-string v1, "seat_rear"

    .line 229
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4d

    const-string p0, "seat_rear_ctrl"

    goto/16 :goto_2fa

    :cond_4d
    const-string v1, "rear_climate"

    .line 230
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_59

    const-string p0, "climate_rear_req"

    goto/16 :goto_2fa

    :cond_59
    const-string v1, "radio"

    .line 231
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2f5

    const-string v1, "sxm"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6b

    goto/16 :goto_2f5

    :cond_6b
    const-string v1, "media"

    .line 232
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2f2

    const-string v1, "mediagate"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7d

    goto/16 :goto_2f2

    :cond_7d
    const-string v1, "bt_audio"

    .line 233
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2ef

    const-string v1, "bluetooth_audio"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8f

    goto/16 :goto_2ef

    :cond_8f
    const-string v1, "soundhound"

    .line 234
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9b

    const-string p0, "soundhound"

    goto/16 :goto_2fa

    :cond_9b
    const-string v1, "doppler_radar"

    .line 235
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a7

    const-string p0, "doppler_radar"

    goto/16 :goto_2fa

    :cond_a7
    const-string v1, "usb_music"

    .line 236
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2ec

    const-string v1, "music"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b9

    goto/16 :goto_2ec

    :cond_b9
    const-string v1, "usb_video"

    .line 237
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2e9

    const-string v1, "video"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_cb

    goto/16 :goto_2e9

    :cond_cb
    const-string v1, "nature_sound"

    .line 238
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2e6

    const-string v1, "nature"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_dd

    goto/16 :goto_2e6

    :cond_dd
    const-string v1, "navi"

    .line 239
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2e3

    const-string v1, "navigation"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_ef

    goto/16 :goto_2e3

    :cond_ef
    const-string v1, "map"

    .line 240
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_fb

    const-string p0, "map_app"

    goto/16 :goto_2fa

    :cond_fb
    const-string v1, "bluelink"

    .line 241
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2e0

    const-string v1, "uvo"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10d

    goto/16 :goto_2e0

    :cond_10d
    const-string v1, "bluelink_settings"

    .line 242
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_119

    const-string p0, "bluelink_settings"

    goto/16 :goto_2fa

    :cond_119
    const-string v1, "maintenance"

    .line 243
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_125

    const-string p0, "maintenance"

    goto/16 :goto_2fa

    :cond_125
    const-string v1, "driving_info"

    .line 244
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2dd

    const-string v1, "eco"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_137

    goto/16 :goto_2dd

    :cond_137
    const-string v1, "phone"

    .line 245
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2da

    const-string v1, "bluetooth"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_149

    goto/16 :goto_2da

    :cond_149
    const-string v1, "voice_dialer"

    .line 246
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_155

    const-string p0, "voice_dialer"

    goto/16 :goto_2fa

    :cond_155
    const-string v1, "carplay"

    .line 247
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_161

    const-string p0, "carplay_dipo"

    goto/16 :goto_2fa

    :cond_161
    const-string v1, "android_auto"

    .line 248
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d7

    const-string v1, "aa"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_173

    goto/16 :goto_2d7

    :cond_173
    const-string v1, "projection"

    .line 249
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d4

    const-string v1, "device_connections"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_185

    goto/16 :goto_2d4

    :cond_185
    const-string v1, "drvm"

    .line 250
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d1

    const-string v1, "camera"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_197

    goto/16 :goto_2d1

    :cond_197
    const-string v1, "quiet_mode"

    .line 251
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2ce

    const-string v1, "quiet"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1a9

    goto/16 :goto_2ce

    :cond_1a9
    const-string v1, "passenger_talk"

    .line 252
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b5

    const-string p0, "passenger_talk"

    goto/16 :goto_2fa

    :cond_1b5
    const-string v1, "voice_memo"

    .line 253
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1c1

    const-string p0, "voice_memo"

    goto/16 :goto_2fa

    :cond_1c1
    const-string v1, "valet_mode"

    .line 254
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2cb

    const-string v1, "valet"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1d3

    goto/16 :goto_2cb

    :cond_1d3
    const-string v1, "notifications"

    .line 255
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2c8

    const-string v1, "notif"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1e5

    goto/16 :goto_2c8

    :cond_1e5
    const-string v1, "vehicle_settings"

    .line 256
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2c5

    const-string v1, "car_settings"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1f7

    goto/16 :goto_2c5

    :cond_1f7
    const-string v1, "seat_settings"

    .line 257
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_203

    const-string p0, "seat_arrangement"

    goto/16 :goto_2fa

    :cond_203
    const-string v1, "sound_settings"

    .line 258
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_20f

    const-string p0, "sound_settings"

    goto/16 :goto_2fa

    :cond_20f
    const-string v1, "display_settings"

    .line 259
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_21b

    const-string p0, "display_settings"

    goto/16 :goto_2fa

    :cond_21b
    const-string v1, "screen_saver"

    .line 260
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_227

    const-string p0, "screen_saver"

    goto/16 :goto_2fa

    :cond_227
    const-string v1, "button_settings"

    .line 261
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_233

    const-string p0, "button_settings"

    goto/16 :goto_2fa

    :cond_233
    const-string v1, "general_settings"

    .line 262
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_23f

    const-string p0, "general_settings"

    goto/16 :goto_2fa

    :cond_23f
    const-string v1, "storage_settings"

    .line 263
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_24b

    const-string p0, "storage_settings"

    goto/16 :goto_2fa

    :cond_24b
    const-string v1, "bt_settings"

    .line 264
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_257

    const-string p0, "bt_settings"

    goto/16 :goto_2fa

    :cond_257
    const-string v1, "wifi_settings"

    .line 265
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_263

    const-string p0, "wifi_settings"

    goto/16 :goto_2fa

    :cond_263
    const-string v1, "user_profile"

    .line 266
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_26f

    const-string p0, "user_profile"

    goto/16 :goto_2fa

    :cond_26f
    const-string v1, "theme_settings"

    .line 267
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_27b

    const-string p0, "theme_settings"

    goto/16 :goto_2fa

    :cond_27b
    const-string v1, "edit_stock_home"

    .line 268
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_287

    const-string p0, "edit_stock_home"

    goto/16 :goto_2fa

    :cond_287
    const-string v1, "setup"

    .line 269
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2c2

    const-string v1, "settings"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_298

    goto :goto_2c2

    :cond_298
    const-string v1, "manual"

    .line 270
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2bf

    const-string v1, "web_manual"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2a9

    goto :goto_2bf

    :cond_2a9
    const-string v1, "hmgapi"

    .line 271
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2b4

    const-string p0, "hmgapi_mgr"

    goto :goto_2fa

    :cond_2b4
    const-string v1, "stock_home"

    .line 272
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2fa

    const-string p0, "stock_home"

    goto :goto_2fa

    :cond_2bf
    :goto_2bf
    const-string p0, "manual_tip"

    goto :goto_2fa

    :cond_2c2
    :goto_2c2
    const-string p0, "setup_settings"

    goto :goto_2fa

    :cond_2c5
    :goto_2c5
    const-string p0, "veh_settings"

    goto :goto_2fa

    :cond_2c8
    :goto_2c8
    const-string p0, "notifications"

    goto :goto_2fa

    :cond_2cb
    :goto_2cb
    const-string p0, "valet_mode"

    goto :goto_2fa

    :cond_2ce
    :goto_2ce
    const-string p0, "quiet_mode"

    goto :goto_2fa

    :cond_2d1
    :goto_2d1
    const-string p0, "drvm"

    goto :goto_2fa

    :cond_2d4
    :goto_2d4
    const-string p0, "phone_proj_conn"

    goto :goto_2fa

    :cond_2d7
    :goto_2d7
    const-string p0, "android_auto"

    goto :goto_2fa

    :cond_2da
    :goto_2da
    const-string p0, "bt_dial"

    goto :goto_2fa

    :cond_2dd
    :goto_2dd
    const-string p0, "driving_info"

    goto :goto_2fa

    :cond_2e0
    :goto_2e0
    const-string p0, "bluelink"

    goto :goto_2fa

    :cond_2e3
    :goto_2e3
    const-string p0, "navi_app"

    goto :goto_2fa

    :cond_2e6
    :goto_2e6
    const-string p0, "nature_sound"

    goto :goto_2fa

    :cond_2e9
    :goto_2e9
    const-string p0, "usb_video"

    goto :goto_2fa

    :cond_2ec
    :goto_2ec
    const-string p0, "usb_music"

    goto :goto_2fa

    :cond_2ef
    :goto_2ef
    const-string p0, "bt_audio"

    goto :goto_2fa

    :cond_2f2
    :goto_2f2
    const-string p0, "media_gate"

    goto :goto_2fa

    :cond_2f5
    :goto_2f5
    const-string p0, "radio_na"

    goto :goto_2fa

    :cond_2f8
    :goto_2f8
    const-string p0, "seat_front_ctrl"

    .line 274
    :cond_2fa
    :goto_2fa
    invoke-static {}, Lcom/gen5w/launcher/action/StockMenuCatalog;->buildAll()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_302
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_317

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    .line 275
    iget-object v3, v2, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->id:Ljava/lang/String;

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_302

    return-object v2

    :cond_317
    return-object v0

    :cond_318
    :goto_318
    return-object v0
.end method

.method public static isPackageInstalled(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z
    .registers 4

    const/4 v0, 0x0

    if-eqz p1, :cond_10

    .line 285
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_10

    .line 287
    :cond_a
    :try_start_a
    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_d
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_a .. :try_end_d} :catch_f

    const/4 p0, 0x1

    return p0

    :catch_f
    return v0

    :cond_10
    :goto_10
    return v0
.end method

.method private static svc(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;
    .registers 20

    .line 312
    new-instance v12, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    sget-object v5, Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;->SERVICE:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    const-string v9, ""

    const-string v10, ""

    const-string v11, ""

    move-object v0, v12

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object/from16 v4, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    invoke-direct/range {v0 .. v11}, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v12
.end method

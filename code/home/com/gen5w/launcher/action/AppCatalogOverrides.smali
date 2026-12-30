.class public final Lcom/gen5w/launcher/action/AppCatalogOverrides;
.super Ljava/lang/Object;
.source "AppCatalogOverrides.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/action/AppCatalogOverrides$OverrideEntry;,
        Lcom/gen5w/launcher/action/AppCatalogOverrides$CuratedMeta;,
        Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;
    }
.end annotation


# static fields
.field private static final ICON_CHOICES:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;",
            ">;"
        }
    .end annotation
.end field

.field public static final ICON_MODE_APK:Ljava/lang/String; = "apk"

.field public static final ICON_MODE_AUTO:Ljava/lang/String; = ""

.field private static final KEY_OVERRIDES_JSON:Ljava/lang/String; = "overrides_json"

.field private static final KEY_PREFER_SVG:Ljava/lang/String; = "prefer_svg_icons"

.field private static final KNOWN_COMPONENTS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/gen5w/launcher/action/AppCatalogOverrides$CuratedMeta;",
            ">;"
        }
    .end annotation
.end field

.field private static final KNOWN_PACKAGES:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/gen5w/launcher/action/AppCatalogOverrides$CuratedMeta;",
            ">;"
        }
    .end annotation
.end field

.field private static final KNOWN_STOCK_IDS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/gen5w/launcher/action/AppCatalogOverrides$CuratedMeta;",
            ">;"
        }
    .end annotation
.end field

.field private static final PREFS_NAME:Ljava/lang/String; = "gen5w_app_overrides_v1"


# direct methods
.method static constructor <clinit>()V
    .registers 13

    const/16 v0, 0x1c

    .line 64
    new-array v0, v0, [Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;

    new-instance v1, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;

    const-string v2, "icons/ev.svg"

    const-string v3, "EV / Bolt"

    invoke-direct {v1, v2, v3}, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    new-instance v1, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;

    const-string v2, "icons/battery.svg"

    const-string v3, "Battery"

    invoke-direct {v1, v2, v3}, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    new-instance v1, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;

    const-string v2, "icons/climate.svg"

    const-string v3, "Climate"

    invoke-direct {v1, v2, v3}, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x2

    aput-object v1, v0, v2

    new-instance v1, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;

    const-string v2, "icons/fan.svg"

    const-string v3, "Fan"

    invoke-direct {v1, v2, v3}, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x3

    aput-object v1, v0, v2

    new-instance v1, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;

    const-string v2, "icons/temp.svg"

    const-string v3, "Temp"

    invoke-direct {v1, v2, v3}, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x4

    aput-object v1, v0, v2

    new-instance v1, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;

    const-string v2, "icons/defrost.svg"

    const-string v3, "Defrost"

    invoke-direct {v1, v2, v3}, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x5

    aput-object v1, v0, v2

    new-instance v1, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;

    const-string v2, "icons/seat.svg"

    const-string v3, "Seat"

    invoke-direct {v1, v2, v3}, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x6

    aput-object v1, v0, v2

    new-instance v1, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;

    const-string v2, "icons/steering.svg"

    const-string v3, "Steering"

    invoke-direct {v1, v2, v3}, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x7

    aput-object v1, v0, v2

    new-instance v1, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;

    const-string v2, "icons/car.svg"

    const-string v3, "Car"

    invoke-direct {v1, v2, v3}, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x8

    aput-object v1, v0, v2

    new-instance v1, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;

    const-string v2, "icons/navi.svg"

    const-string v3, "Navigation"

    invoke-direct {v1, v2, v3}, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x9

    aput-object v1, v0, v2

    new-instance v1, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;

    const-string v2, "icons/camera.svg"

    const-string v3, "Camera"

    invoke-direct {v1, v2, v3}, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0xa

    aput-object v1, v0, v2

    new-instance v1, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;

    const-string v2, "icons/radio.svg"

    const-string v3, "Radio"

    invoke-direct {v1, v2, v3}, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0xb

    aput-object v1, v0, v2

    new-instance v1, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;

    const-string v2, "icons/media.svg"

    const-string v3, "Media"

    invoke-direct {v1, v2, v3}, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0xc

    aput-object v1, v0, v2

    new-instance v1, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;

    const-string v2, "icons/music.svg"

    const-string v3, "Music"

    invoke-direct {v1, v2, v3}, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0xd

    aput-object v1, v0, v2

    new-instance v1, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;

    const-string v2, "icons/volume.svg"

    const-string v3, "Volume"

    invoke-direct {v1, v2, v3}, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0xe

    aput-object v1, v0, v2

    new-instance v1, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;

    const-string v2, "icons/projection.svg"

    const-string v3, "Projection"

    invoke-direct {v1, v2, v3}, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0xf

    aput-object v1, v0, v2

    new-instance v1, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;

    const-string v2, "icons/bluetooth.svg"

    const-string v3, "Bluetooth"

    invoke-direct {v1, v2, v3}, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x10

    aput-object v1, v0, v2

    new-instance v1, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;

    const-string v2, "icons/phone.svg"

    const-string v3, "Phone"

    invoke-direct {v1, v2, v3}, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x11

    aput-object v1, v0, v2

    new-instance v1, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;

    const-string v2, "icons/wifi.svg"

    const-string v3, "Wi-Fi"

    invoke-direct {v1, v2, v3}, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x12

    aput-object v1, v0, v2

    new-instance v1, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;

    const-string v2, "icons/user.svg"

    const-string v3, "Profile"

    invoke-direct {v1, v2, v3}, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x13

    aput-object v1, v0, v2

    new-instance v1, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;

    const-string v2, "icons/settings.svg"

    const-string v3, "Settings"

    invoke-direct {v1, v2, v3}, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x14

    aput-object v1, v0, v2

    new-instance v1, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;

    const-string v2, "icons/wrench.svg"

    const-string v3, "Tools"

    invoke-direct {v1, v2, v3}, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x15

    aput-object v1, v0, v2

    new-instance v1, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;

    const-string v2, "icons/shield.svg"

    const-string v3, "Security"

    invoke-direct {v1, v2, v3}, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x16

    aput-object v1, v0, v2

    new-instance v1, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;

    const-string v2, "icons/store.svg"

    const-string v3, "Store"

    invoke-direct {v1, v2, v3}, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x17

    aput-object v1, v0, v2

    new-instance v1, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;

    const-string v2, "icons/apps.svg"

    const-string v3, "Apps"

    invoke-direct {v1, v2, v3}, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x18

    aput-object v1, v0, v2

    new-instance v1, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;

    const-string v2, "icons/home.svg"

    const-string v3, "Home"

    invoke-direct {v1, v2, v3}, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x19

    aput-object v1, v0, v2

    new-instance v1, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;

    const-string v2, "icons/stock.svg"

    const-string v3, "Stock"

    invoke-direct {v1, v2, v3}, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x1a

    aput-object v1, v0, v2

    new-instance v1, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;

    const-string v2, "icons/power.svg"

    const-string v3, "Power"

    invoke-direct {v1, v2, v3}, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x1b

    aput-object v1, v0, v2

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/action/AppCatalogOverrides;->ICON_CHOICES:Ljava/util/List;

    .line 95
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/action/AppCatalogOverrides;->KNOWN_COMPONENTS:Ljava/util/Map;

    .line 96
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/action/AppCatalogOverrides;->KNOWN_PACKAGES:Ljava/util/Map;

    .line 97
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/action/AppCatalogOverrides;->KNOWN_STOCK_IDS:Ljava/util/Map;

    const-string v1, "hmgapi.app/hmgapi.app.MainActivity"

    const-string v2, "HMG-API"

    const-string v0, "HMG-API"

    const-string v3, "HMG-API Manager"

    const-string v4, "Mod Platform"

    .line 101
    filled-new-array {v0, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    const-string v4, "icons/shield.svg"

    const-string v5, "Mod Platform"

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v7, "com.nemesis.batterywatchdog/com.nemesis.batterywatchdog.MainActivity"

    const-string v8, "Battery Watchdog"

    const-string v0, "Battery Watchdog"

    const-string v1, "12V Guard"

    const-string v2, "Battery Monitor"

    .line 104
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v9

    const-string v10, "icons/battery.svg"

    const-string v11, "HMG-API Mod"

    const/4 v12, 0x0

    invoke-static/range {v7 .. v12}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "com.plexnemesis.app/com.plexnemesis.app.MainActivity"

    const-string v1, "Plex Nemesis"

    const-string v2, "Plex Nemesis"

    const-string v3, "NEMESIS Hub"

    const-string v4, "Car Tweaks"

    .line 107
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "icons/shield.svg"

    const-string v4, "NEMESIS Installer"

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v6, "com.gen5w.themer/com.gen5w.themer.MainActivity"

    const-string v7, "Gen5W Themer"

    const-string v0, "Gen5W Themer"

    const-string v1, "Theme Manager"

    const-string v2, "Themes"

    .line 110
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "icons/store.svg"

    const-string v10, "Themes & Store"

    const/4 v11, 0x0

    invoke-static/range {v6 .. v11}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "com.gen5w.launcher/com.gen5w.launcher.ThemeManagerActivity"

    const-string v1, "Gen5W Themes"

    const-string v2, "Gen5W Themes"

    const-string v3, "Theme Store"

    const-string v4, "Launcher Themes"

    .line 113
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "icons/store.svg"

    const-string v4, "Themes & Store"

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v6, "com.paytondev.precondition/com.paytondev.launchpad.MainActivity"

    const-string v7, "Precondition"

    const-string v0, "Precondition"

    const-string v1, "Battery Preconditioning"

    const-string v2, "EV Warmup"

    .line 116
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "icons/battery.svg"

    const-string v10, "Climate & EV"

    invoke-static/range {v6 .. v11}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "com.hkmc.daudio.app.ev3/com.hkmc.daudio.app.ev3.MainActivity"

    const-string v1, "EV & Energy"

    const-string v2, "EV & Energy"

    const-string v3, "EV Charge"

    const-string v4, "Battery & Range"

    .line 121
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "icons/ev.svg"

    const-string v4, "Climate & EV"

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v6, "com.hkmc.daudio.app.ev3/com.hkmc.daudio.app.ev3.IgnCheckActivity"

    const-string v7, "EV & Energy (Ign)"

    const-string v0, "EV & Energy"

    const-string v1, "EV Ignition Check"

    const-string v2, "EV Charge"

    .line 124
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "icons/ev.svg"

    const-string v10, "Climate & EV"

    const/4 v11, 0x1

    invoke-static/range {v6 .. v11}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "com.hkmc.daudio.app.ev3/com.hkmc.daudio.app.ev3.drivemode.DriveModeVCUCheckActivity"

    const-string v1, "Drive Mode Check"

    const-string v2, "Drive Mode Check"

    const-string v3, "EV VCU Check"

    const-string v4, "Drive Mode"

    .line 127
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "icons/car.svg"

    const-string v4, "Climate & EV"

    const/4 v5, 0x1

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v6, "com.hkmc.daudio.app.ev"

    const-string v7, "EV & Energy"

    const-string v0, "EV & Energy"

    const-string v1, "Electric"

    const-string v2, "Charge Status"

    .line 130
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "icons/ev.svg"

    const-string v10, "Climate & EV"

    const/4 v11, 0x0

    invoke-static/range {v6 .. v11}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->pkg(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "com.hkmc.daudio.app.hev2"

    const-string v1, "Hybrid Info"

    const-string v2, "Hybrid Info"

    const-string v3, "HEV Energy"

    const-string v4, "Hybrid"

    .line 133
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "icons/ev.svg"

    const-string v4, "Climate & EV"

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->pkg(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v6, "com.hkmc.daudio.app.phev2"

    const-string v7, "Plug-In Hybrid"

    const-string v0, "Plug-In Hybrid"

    const-string v1, "PHEV"

    const-string v2, "EV & Energy"

    .line 136
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "icons/ev.svg"

    const-string v10, "Climate & EV"

    invoke-static/range {v6 .. v11}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->pkg(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "com.hkmc.app.nmode.ui/com.hkmc.app.nmode.ui.NMode_MainActivity"

    const-string v1, "N Mode"

    const-string v2, "N Mode"

    const-string v3, "Track Performance"

    const-string v4, "Sport Cluster"

    .line 139
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "icons/car.svg"

    const-string v4, "Climate & EV"

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v6, "com.hkmc.app.smartpureair/com.hkmc.app.smartpureair.MainActivity"

    const-string v7, "Smart Pure Air"

    const-string v0, "Smart Pure Air"

    const-string v1, "Air Purifier"

    const-string v2, "Cabin Filter"

    .line 142
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "icons/fan.svg"

    const-string v10, "Climate & EV"

    invoke-static/range {v6 .. v11}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "com.hkmc.telematics.service.apps.climate/com.hkmc.telematics.service.apps.climate.activities.UIRareClimate"

    const-string v1, "Rear Climate UI"

    const-string v2, "Rear Climate UI"

    const-string v3, "Rear HVAC"

    const-string v4, "Back Cabin"

    .line 145
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "icons/climate.svg"

    const-string v4, "Climate & EV"

    const/4 v5, 0x1

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v6, "com.hkmc.telematics.service.apps.climate/com.hkmc.telematics.service.apps.climate.activities.NewClimateControl"

    const-string v7, "Climate Control"

    const-string v0, "Climate Control"

    const-string v1, "Climate"

    const-string v2, "HVAC"

    .line 150
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "icons/climate.svg"

    const-string v10, "Climate & EV"

    invoke-static/range {v6 .. v11}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "com.hkmc.telematics.service.apps.climate/com.hkmc.telematics.service.apps.climate.activities.UIClimate"

    const-string v1, "Climate (Classic UI)"

    const-string v2, "Climate Classic"

    const-string v3, "Climate UI"

    const-string v4, "HVAC Legacy"

    .line 153
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "icons/climate.svg"

    const-string v4, "Climate & EV"

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v6, "com.hkmc.telematics.service.apps.climate/com.hkmc.telematics.service.apps.climate.activities.InteriorClimate"

    const-string v7, "Cabin Climate"

    const-string v0, "Cabin Climate"

    const-string v1, "Interior Climate"

    const-string v2, "Climate"

    .line 156
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "icons/climate.svg"

    const-string v10, "Climate & EV"

    const/4 v11, 0x1

    invoke-static/range {v6 .. v11}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "com.hkmc.telematics.service.apps.climate/com.hkmc.telematics.service.apps.climate.activities.InteriorClimateNew"

    const-string v1, "Interior Climate"

    const-string v2, "Interior Climate"

    const-string v3, "Rear Climate"

    const-string v4, "Cabin HVAC"

    .line 159
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "icons/climate.svg"

    const-string v4, "Climate & EV"

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v6, "com.hkmc.telematics.service.apps.climate/com.hkmc.telematics.service.apps.climate.activities.SWRCFrontSeatHeatVentControl"

    const-string v7, "Seats & Steering"

    const-string v0, "Seats & Steering"

    const-string v1, "Heated Seats"

    const-string v2, "Seat Warmer"

    .line 162
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "icons/seat.svg"

    const-string v10, "Climate & EV"

    const/4 v11, 0x0

    invoke-static/range {v6 .. v11}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "com.hkmc.telematics.service.apps.climate/com.hkmc.telematics.service.apps.climate.activities.RearSeatHeatVentControl"

    const-string v1, "Rear Seats"

    const-string v2, "Rear Seats"

    const-string v3, "Back Seat Heat"

    const-string v4, "Rear Comfort"

    .line 165
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "icons/seat.svg"

    const-string v4, "Climate & EV"

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v6, "com.hkmc.telematics.service.apps.climate/com.hkmc.telematics.service.apps.climate.activities.SeatHeatVentPopup"

    const-string v7, "Seat Climate Popup"

    const-string v0, "Seat Popup"

    const-string v1, "Seat Warmer Popup"

    const-string v2, "Seats"

    .line 168
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "icons/seat.svg"

    const-string v10, "Climate & EV"

    const/4 v11, 0x1

    invoke-static/range {v6 .. v11}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "com.hkmc.telematics.service.apps.climate/com.hkmc.telematics.service.apps.climate.activities.DialogActivity"

    const-string v1, "Climate Dialog"

    const-string v2, "Climate Dialog"

    const-string v3, "Climate Popup"

    const-string v4, "HVAC Alert"

    .line 171
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "icons/climate.svg"

    const-string v4, "Climate & EV"

    const/4 v5, 0x1

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v6, "com.mnsoft.navi/com.mnsoft.navi.NaviApp"

    const-string v7, "Navigation"

    const-string v0, "Navigation"

    const-string v1, "Maps"

    const-string v2, "GPS"

    .line 176
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "icons/navi.svg"

    const-string v10, "Navi & Vehicle"

    const/4 v11, 0x0

    invoke-static/range {v6 .. v11}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "com.mnsoft.navi/com.mnsoft.navi.MapApp"

    const-string v1, "Map"

    const-string v2, "Map"

    const-string v3, "Split Map"

    const-string v4, "GPS Map"

    .line 179
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "icons/navi.svg"

    const-string v4, "Navi & Vehicle"

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v6, "com.hkmc.telematics.apps.Vrm.main/com.hkmc.telematics.apps.Vrm.ecoDriving.ui.DrivingInfo"

    const-string v7, "Driving Info"

    const-string v0, "Driving Info"

    const-string v1, "Trip Efficiency"

    const-string v2, "Energy History"

    .line 182
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "icons/car.svg"

    const-string v10, "Navi & Vehicle"

    invoke-static/range {v6 .. v11}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "com.android.vehiclesettings/com.android.vehiclesettings.seatsteering.SeatArrangementSettings"

    const-string v1, "Seat Memory"

    const-string v2, "Seat Memory"

    const-string v3, "Seat Position"

    const-string v4, "Relaxation"

    .line 185
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "icons/seat.svg"

    const-string v4, "Climate & EV"

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v6, "com.hkmc.telematics.apps.Vrm.main/com.hkmc.telematics.apps.Vrm.main.BluelinkUvoMenu"

    const-string v7, "BlueLink / Connect"

    const-string v0, "BlueLink / Connect"

    const-string v1, "Kia Connect"

    const-string v2, "Connected Services"

    .line 188
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "icons/wifi.svg"

    const-string v10, "Navi & Vehicle"

    invoke-static/range {v6 .. v11}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "com.hkmc.telematics.apps.Vrm.main/com.hkmc.telematics.apps.Vrm.settings.ui.BluelinkUvoSettingsMenu"

    const-string v1, "Connected Settings"

    const-string v2, "Connected Settings"

    const-string v3, "BlueLink Settings"

    const-string v4, "Connect Setup"

    .line 191
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "icons/wifi.svg"

    const-string v4, "System & Tools"

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v6, "com.hkmc.telematics.apps.Vrm.main/com.hkmc.telematics.apps.Vrm.settings.ui.SettingMenuUVO"

    const-string v7, "UVO Settings"

    const-string v0, "UVO Settings"

    const-string v1, "BlueLink Setup"

    const-string v2, "Telematics"

    .line 194
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "icons/wifi.svg"

    const-string v10, "System & Tools"

    const/4 v11, 0x1

    invoke-static/range {v6 .. v11}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "com.hkmc.telematics.apps.Vrm.main/com.hkmc.telematics.apps.Vrm.vehicleInfo.ui.MaintenanceWeb"

    const-string v1, "Maintenance"

    const-string v2, "Maintenance"

    const-string v3, "Service Schedule"

    const-string v4, "Vehicle Care"

    .line 197
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "icons/wrench.svg"

    const-string v4, "Navi & Vehicle"

    const/4 v5, 0x1

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v6, "com.hkmc.av.app.radiona/com.hkmc.av.app.radiona.RadioMainActivity"

    const-string v7, "Radio / SiriusXM"

    const-string v0, "Radio / SiriusXM"

    const-string v1, "Radio"

    const-string v2, "FM / AM / SXM"

    .line 202
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "icons/radio.svg"

    const-string v10, "Radio & Media"

    const/4 v11, 0x0

    invoke-static/range {v6 .. v11}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "com.hkmc.av.app.radiodrm"

    const-string v1, "Radio"

    const-string v2, "Radio"

    const-string v3, "FM / AM"

    const-string v4, "Digital Radio"

    .line 205
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "icons/radio.svg"

    const-string v4, "Radio & Media"

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->pkg(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v6, "com.hkmc.av.app.radioge"

    const-string v7, "Radio"

    const-string v0, "Radio"

    const-string v1, "DAB / FM"

    const-string v2, "Tuner"

    .line 208
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "icons/radio.svg"

    const-string v10, "Radio & Media"

    invoke-static/range {v6 .. v11}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->pkg(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "com.hkmc.av.app.mediagate/com.hkmc.av.app.mediagate.MediaGateActivity"

    const-string v1, "Media Sources"

    const-string v2, "Media Sources"

    const-string v3, "Media"

    const-string v4, "Audio Hub"

    .line 211
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "icons/media.svg"

    const-string v4, "Radio & Media"

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v6, "com.daudio.av.app.btaudio.ui/com.daudio.av.app.btaudio.ui.BtMusicMainActivity"

    const-string v7, "Bluetooth Audio"

    const-string v0, "Bluetooth Audio"

    const-string v1, "BT Music"

    const-string v2, "Streaming"

    .line 214
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "icons/bluetooth.svg"

    const-string v10, "Radio & Media"

    invoke-static/range {v6 .. v11}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "com.daudio.av.app.usbmusic/com.daudio.av.app.usbmusic.ui.MusicActivity"

    const-string v1, "USB Music"

    const-string v2, "USB Music"

    const-string v3, "USB Audio"

    const-string v4, "Music Player"

    .line 217
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "icons/music.svg"

    const-string v4, "Radio & Media"

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v6, "com.daudio.av.app.usbvideo"

    const-string v7, "USB Video"

    const-string v0, "USB Video"

    const-string v1, "Video Player"

    const-string v2, "Movies"

    .line 220
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "icons/media.svg"

    const-string v10, "Radio & Media"

    invoke-static/range {v6 .. v11}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->pkg(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "com.hkmc.av.app.naturesound/com.hkmc.av.app.naturesound.ui.NatureSoundActivity"

    const-string v1, "Sounds of Nature"

    const-string v2, "Sounds of Nature"

    const-string v3, "Ambient Audio"

    const-string v4, "Relax"

    .line 223
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "icons/music.svg"

    const-string v4, "Radio & Media"

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v6, "com.SoundHound/com.SoundHound.page.SoundHoundActivity"

    const-string v7, "SoundHound"

    const-string v0, "SoundHound"

    const-string v1, "Song ID"

    const-string v2, "Music Search"

    .line 226
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "icons/music.svg"

    const-string v10, "Radio & Media"

    invoke-static/range {v6 .. v11}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "com.hkmc.av.app.hddata/com.hkmc.av.app.hddata.HDDataMainActivity"

    const-string v1, "HD Radio Data"

    const-string v2, "HD Radio Data"

    const-string v3, "HD Traffic"

    const-string v4, "HD Weather"

    .line 229
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "icons/radio.svg"

    const-string v4, "Radio & Media"

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v6, "com.hkmc.av.app.hddata/com.hkmc.av.app.hddata.DopplerRadarActivity"

    const-string v7, "Weather Radar"

    const-string v0, "Weather Radar"

    const-string v1, "Doppler Radar"

    const-string v2, "Live Weather"

    .line 232
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "icons/navi.svg"

    const-string v10, "Navi & Vehicle"

    invoke-static/range {v6 .. v11}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "com.hkmc.av.app.hddata/com.hkmc.av.app.hddata.DataServicesPopUpActivity"

    const-string v1, "HD Data Popup"

    const-string v2, "HD Data Popup"

    const-string v3, "HD Radio Alert"

    const-string v4, "Data Services"

    .line 235
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "icons/radio.svg"

    const-string v4, "Radio & Media"

    const/4 v5, 0x1

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v6, "com.hkmc.bluetooth/com.android.contacts.DialtactsActivity"

    const-string v7, "Bluetooth Phone"

    const-string v0, "Bluetooth Phone"

    const-string v1, "Phone"

    const-string v2, "Dialer & Contacts"

    .line 240
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "icons/phone.svg"

    const-string v10, "Phone & Rear"

    invoke-static/range {v6 .. v11}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "com.daudio.app.dipo/com.daudio.app.dipo.ui.DipoActivity"

    const-string v1, "Apple CarPlay"

    const-string v2, "Apple CarPlay"

    const-string v3, "CarPlay"

    const-string v4, "iPhone Projection"

    .line 243
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "icons/projection.svg"

    const-string v4, "Phone & Rear"

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v6, "com.google.android.projection.sink/com.google.android.projection.sink.ui.MainActivity"

    const-string v7, "Android Auto"

    const-string v0, "Android Auto"

    const-string v1, "Android Projection"

    const-string v2, "AA"

    .line 246
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "icons/projection.svg"

    const-string v10, "Phone & Rear"

    invoke-static/range {v6 .. v11}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "com.daudio.app.phoneprojection/com.daudio.app.phoneprojection.settings.ui.DeviceConnectionSettings"

    const-string v1, "Phone Projection"

    const-string v2, "Phone Projection"

    const-string v3, "Device Connections"

    const-string v4, "CarPlay & AA Setup"

    .line 249
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "icons/projection.svg"

    const-string v4, "Phone & Rear"

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v6, "com.android.rear_care/com.android.rear_care.RearCareModeMainActivity"

    const-string v7, "Rear Seat Features"

    const-string v0, "Rear Seat Features"

    const-string v1, "Quiet Mode & Talk"

    const-string v2, "Rear Cabin"

    .line 252
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "icons/volume.svg"

    const-string v10, "Phone & Rear"

    invoke-static/range {v6 .. v11}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "com.daudio.app.voicememo/com.daudio.app.voicememo.MainActivity"

    const-string v1, "Voice Memo"

    const-string v2, "Voice Memo"

    const-string v3, "Audio Recorder"

    const-string v4, "Voice Notes"

    .line 255
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "icons/media.svg"

    const-string v4, "Phone & Rear"

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v6, "com.daudio.app.voicememo/com.daudio.app.voicememo.StorageFullPopUpActivity"

    const-string v7, "Voice Memo Storage"

    const-string v0, "Voice Memo Storage"

    const-string v1, "Recorder Alert"

    const-string v2, "Memo Alert"

    .line 258
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "icons/media.svg"

    const-string v10, "Phone & Rear"

    const/4 v11, 0x1

    invoke-static/range {v6 .. v11}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "com.daudio.app.voicememo/com.daudio.app.voicememo.VoiceMemoActivityPopup"

    const-string v1, "Voice Memo Popup"

    const-string v2, "Voice Memo Popup"

    const-string v3, "Quick Memo"

    const-string v4, "Voice Notes"

    .line 261
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "icons/media.svg"

    const-string v4, "Phone & Rear"

    const/4 v5, 0x1

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v6, "com.hkmc.mediazen.siri/com.hkmc.mediazen.siri.MainActivity"

    const-string v7, "Siri Eyes Free"

    const-string v0, "Siri Eyes Free"

    const-string v1, "Apple Voice"

    const-string v2, "Siri"

    .line 264
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "icons/phone.svg"

    const-string v10, "Phone & Rear"

    invoke-static/range {v6 .. v11}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "com.mobis.voicehandler/com.mobis.voicehandler.MainActivity"

    const-string v1, "Voice Assistant"

    const-string v2, "Voice Assistant"

    const-string v3, "Voice Commands"

    const-string v4, "Speech"

    .line 267
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "icons/phone.svg"

    const-string v4, "Phone & Rear"

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v6, "com.android.voicedialer/com.android.voicedialer.VoiceDialerActivity"

    const-string v7, "Voice Dialer"

    const-string v0, "Voice Dialer"

    const-string v1, "Voice Call"

    const-string v2, "Handsfree Dial"

    .line 270
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "icons/phone.svg"

    const-string v10, "Phone & Rear"

    invoke-static/range {v6 .. v11}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "com.android.vehiclesettings/com.android.vehiclesettings.VehicleSetting"

    const-string v1, "Vehicle Settings"

    const-string v2, "Vehicle Settings"

    const-string v3, "Car Settings"

    const-string v4, "Driver Assistance"

    .line 275
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "icons/car.svg"

    const-string v4, "System & Tools"

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v6, "com.android.soundsettings/com.android.soundsettings.SoundSetting"

    const-string v7, "Sound Settings"

    const-string v0, "Sound Settings"

    const-string v1, "Audio & EQ"

    const-string v2, "Volume & Chimes"

    .line 278
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "icons/volume.svg"

    const-string v10, "System & Tools"

    const/4 v11, 0x0

    invoke-static/range {v6 .. v11}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "com.android.displaysettings/com.android.displaysettings.DisplaySetting"

    const-string v1, "Display Settings"

    const-string v2, "Display Settings"

    const-string v3, "Screen Brightness"

    const-string v4, "Display"

    .line 281
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "icons/settings.svg"

    const-string v4, "System & Tools"

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v6, "com.android.displaysettings/com.android.displaysettings.WaitDisplay"

    const-string v7, "Screen Saver"

    const-string v0, "Screen Saver"

    const-string v1, "Clock Standby"

    const-string v2, "Screen Off"

    .line 284
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "icons/settings.svg"

    const-string v10, "System & Tools"

    const/4 v11, 0x1

    invoke-static/range {v6 .. v11}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "com.android.generalsettings/com.android.generalsettings.GeneralSettings"

    const-string v1, "General Settings"

    const-string v2, "General Settings"

    const-string v3, "Date & Units"

    const-string v4, "System Setup"

    .line 287
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "icons/settings.svg"

    const-string v4, "System & Tools"

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v6, "com.android.generalsettings/com.android.generalsettings.LocalePickerCheckActivity"

    const-string v7, "Language & Locale"

    const-string v0, "Language & Locale"

    const-string v1, "Region"

    const-string v2, "Language"

    .line 290
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "icons/settings.svg"

    const-string v10, "System & Tools"

    invoke-static/range {v6 .. v11}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "com.android.generalsettings/com.android.generalsettings.deviceinfo.StorageMemory"

    const-string v1, "Storage & Memory"

    const-string v2, "Storage & Memory"

    const-string v3, "System Storage"

    const-string v4, "Memory"

    .line 293
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "icons/settings.svg"

    const-string v4, "System & Tools"

    const/4 v5, 0x1

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v6, "com.android.btsettings/com.android.settings2.bluetooth.BluetoothSettings"

    const-string v7, "Bluetooth Settings"

    const-string v0, "Bluetooth Settings"

    const-string v1, "Pair Phone"

    const-string v2, "Bluetooth"

    .line 296
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "icons/bluetooth.svg"

    const-string v10, "System & Tools"

    const/4 v11, 0x0

    invoke-static/range {v6 .. v11}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "com.hkmc.wifisettings/com.hkmc.wifisettings.settings.ui.NetworkConnectionSettings"

    const-string v1, "Wi-Fi Settings"

    const-string v2, "Wi-Fi Settings"

    const-string v3, "Network"

    const-string v4, "Wi-Fi"

    .line 299
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "icons/wifi.svg"

    const-string v4, "System & Tools"

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v6, "com.android.buttonsettings/com.android.buttonsettings.ButtonSettings"

    const-string v7, "Button Settings"

    const-string v0, "Button Settings"

    const-string v1, "Star Button"

    const-string v2, "Wheel Controls"

    .line 302
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "icons/steering.svg"

    const-string v10, "System & Tools"

    invoke-static/range {v6 .. v11}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "com.hkmc.system.app.userprofile/com.hkmc.system.app.userprofile.UserProfileMainActivity"

    const-string v1, "User Profile"

    const-string v2, "User Profile"

    const-string v3, "Driver Account"

    const-string v4, "Profile"

    .line 305
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "icons/user.svg"

    const-string v4, "System & Tools"

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v6, "com.android.themesettings/com.android.themesettings.MainActivity"

    const-string v7, "Screen Themes"

    const-string v0, "Screen Themes"

    const-string v1, "Cluster Style"

    const-string v2, "Layout Settings"

    .line 308
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "icons/settings.svg"

    const-string v10, "System & Tools"

    invoke-static/range {v6 .. v11}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "com.android.themesettings/com.android.themesettings.WaitDisplay"

    const-string v1, "Theme Screen Saver"

    const-string v2, "Theme Screen Saver"

    const-string v3, "Standby Screen"

    const-string v4, "Clock Off"

    .line 311
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "icons/settings.svg"

    const-string v4, "System & Tools"

    const/4 v5, 0x1

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v6, "com.android.settings/com.android.settings.Settings"

    const-string v7, "Setup"

    const-string v0, "Setup"

    const-string v1, "All Settings"

    const-string v2, "System Setup"

    .line 314
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "icons/settings.svg"

    const-string v10, "System & Tools"

    invoke-static/range {v6 .. v11}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "com.hkmc.system.app.homesetting/com.hkmc.system.app.homesetting.MainListActivity"

    const-string v1, "Edit Stock Home"

    const-string v2, "Edit Stock Home"

    const-string v3, "Stock Icons"

    const-string v4, "Stock Layout"

    .line 317
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "icons/home.svg"

    const-string v4, "System & Tools"

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v6, "com.android.development/com.android.development.Development"

    const-string v7, "Dev Tools"

    const-string v0, "Dev Tools"

    const-string v1, "Android Debug"

    const-string v2, "Developer"

    .line 320
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "icons/wrench.svg"

    const-string v10, "System & Tools"

    const/4 v11, 0x1

    invoke-static/range {v6 .. v11}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "com.mobis.system/com.mobis.system.MicomSystemPopup"

    const-string v1, "Micom System Popup"

    const-string v2, "Micom Popup"

    const-string v3, "System Dialog"

    const-string v4, "Micom"

    .line 323
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "icons/wrench.svg"

    const-string v4, "System & Tools"

    const/4 v5, 0x1

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v6, "com.daudio.app.dvrs"

    const-string v7, "Dashcam (DVRS)"

    const-string v0, "Dashcam (DVRS)"

    const-string v1, "Drive Recorder"

    const-string v2, "Built-In Cam"

    .line 326
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "icons/camera.svg"

    const-string v10, "Navi & Vehicle"

    const/4 v11, 0x0

    invoke-static/range {v6 .. v11}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->pkg(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "com.hkmc.telematics.apps.iot"

    const-string v1, "Car to Home (IoT)"

    const-string v2, "Car to Home (IoT)"

    const-string v3, "Smart Home"

    const-string v4, "IoT"

    .line 329
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "icons/home.svg"

    const-string v4, "Navi & Vehicle"

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->pkg(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v6, "drvm"

    const-string v7, "Rear Camera"

    const-string v0, "Rear Camera"

    const-string v1, "Backup View"

    const-string v2, "DRVM"

    .line 334
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "icons/camera.svg"

    const-string v10, "Navi & Vehicle"

    invoke-static/range {v6 .. v11}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->stock(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "quiet_mode"

    const-string v1, "Quiet Mode"

    const-string v2, "Quiet Mode"

    const-string v3, "Rear Mute"

    const-string v4, "Audio Sleep"

    .line 335
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "icons/volume.svg"

    const-string v4, "Phone & Rear"

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->stock(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v6, "passenger_talk"

    const-string v7, "Passenger Talk"

    const-string v0, "Passenger Talk"

    const-string v1, "Driver Mic"

    const-string v2, "Cabin Mic"

    .line 336
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "icons/user.svg"

    const-string v10, "Phone & Rear"

    invoke-static/range {v6 .. v11}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->stock(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "valet_mode"

    const-string v1, "Valet Mode"

    const-string v2, "Valet Mode"

    const-string v3, "Privacy Lock"

    const-string v4, "Security"

    .line 337
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "icons/shield.svg"

    const-string v4, "Navi & Vehicle"

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->stock(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v6, "climate_rear_req"

    const-string v7, "Rear Climate"

    const-string v0, "Rear Climate"

    const-string v1, "Back HVAC"

    const-string v2, "Cabin Climate"

    .line 338
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "icons/climate.svg"

    const-string v10, "Climate & EV"

    invoke-static/range {v6 .. v11}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->stock(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "seat_arrangement"

    const-string v1, "Seat Memory"

    const-string v2, "Seat Memory"

    const-string v3, "Seat Position"

    const-string v4, "Relaxation"

    .line 339
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "icons/seat.svg"

    const-string v4, "Climate & EV"

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->stock(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v6, "smart_pure_air"

    const-string v7, "Smart Pure Air"

    const-string v0, "Smart Pure Air"

    const-string v1, "Air Purifier"

    const-string v2, "Cabin Filter"

    .line 340
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "icons/fan.svg"

    const-string v10, "Climate & EV"

    invoke-static/range {v6 .. v11}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->stock(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "n_mode"

    const-string v1, "N Mode"

    const-string v2, "N Mode"

    const-string v3, "Track Performance"

    const-string v4, "Sport Cluster"

    .line 341
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "icons/car.svg"

    const-string v4, "Climate & EV"

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->stock(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v6, "driving_info"

    const-string v7, "Driving Info"

    const-string v0, "Driving Info"

    const-string v1, "Trip Efficiency"

    const-string v2, "Energy History"

    .line 342
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "icons/car.svg"

    const-string v10, "Navi & Vehicle"

    invoke-static/range {v6 .. v11}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->stock(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "notifications"

    const-string v1, "Notifications"

    const-string v2, "Notifications"

    const-string v3, "Messages"

    const-string v4, "Alerts"

    .line 343
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "icons/apps.svg"

    const-string v4, "System & Tools"

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->stock(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v6, "my_menu"

    const-string v7, "My Menu"

    const-string v0, "My Menu"

    const-string v1, "Favorites"

    const-string v2, "Shortcuts"

    .line 344
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "icons/apps.svg"

    const-string v10, "System & Tools"

    invoke-static/range {v6 .. v11}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->stock(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "manual_tip"

    const-string v1, "Web Manual"

    const-string v2, "Web Manual"

    const-string v3, "Owner Guide"

    const-string v4, "QR Manual"

    .line 345
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "icons/apps.svg"

    const-string v4, "System & Tools"

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->stock(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v6, "carpay"

    const-string v7, "CarPay"

    const-string v0, "CarPay"

    const-string v1, "In-Car Pay"

    const-string v2, "Parking Pay"

    .line 346
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "icons/shield.svg"

    const-string v10, "Navi & Vehicle"

    invoke-static/range {v6 .. v11}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->stock(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "map_app"

    const-string v1, "Map"

    const-string v2, "Map"

    const-string v3, "Split Map"

    const-string v4, "GPS Map"

    .line 347
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "icons/navi.svg"

    const-string v4, "Navi & Vehicle"

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->stock(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 362
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addUniqueSuggestion(Ljava/util/List;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    if-nez p1, :cond_3

    return-void

    .line 529
    :cond_3
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 530
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    return-void

    .line 533
    :cond_e
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_12
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_25

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 534
    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_12

    return-void

    .line 538
    :cond_25
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static buildSuggestionsForEntry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/action/AppCatalogOverrides$CuratedMeta;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/gen5w/launcher/action/AppCatalogOverrides$CuratedMeta;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 503
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 504
    invoke-static {v0, p0}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->addUniqueSuggestion(Ljava/util/List;Ljava/lang/String;)V

    if-eqz p3, :cond_25

    .line 506
    iget-object p0, p3, Lcom/gen5w/launcher/action/AppCatalogOverrides$CuratedMeta;->primaryName:Ljava/lang/String;

    invoke-static {v0, p0}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->addUniqueSuggestion(Ljava/util/List;Ljava/lang/String;)V

    .line 507
    iget-object p0, p3, Lcom/gen5w/launcher/action/AppCatalogOverrides$CuratedMeta;->suggestions:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_15
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_25

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    .line 508
    invoke-static {v0, p3}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->addUniqueSuggestion(Ljava/util/List;Ljava/lang/String;)V

    goto :goto_15

    :cond_25
    if-eqz p2, :cond_34

    .line 511
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_34

    .line 512
    invoke-static {p2}, Lcom/gen5w/launcher/action/AppLauncher;->humanizeTokenForUi(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 513
    invoke-static {v0, p0}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->addUniqueSuggestion(Ljava/util/List;Ljava/lang/String;)V

    :cond_34
    if-eqz p1, :cond_6f

    .line 515
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_6f

    const/16 p0, 0x2e

    .line 516
    invoke-virtual {p1, p0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result p0

    if-ltz p0, :cond_50

    add-int/lit8 p0, p0, 0x1

    .line 517
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-ge p0, p2, :cond_50

    invoke-virtual {p1, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    :cond_50
    const-string p0, "app"

    .line 518
    invoke-virtual {p0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_6f

    const-string p0, "main"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_6f

    const-string p0, "ui"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_6f

    .line 519
    invoke-static {p1}, Lcom/gen5w/launcher/action/AppLauncher;->humanizeTokenForUi(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->addUniqueSuggestion(Ljava/util/List;Ljava/lang/String;)V

    :cond_6f
    return-object v0
.end method

.method public static declared-synchronized clearEntryOverride(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4

    const-class v0, Lcom/gen5w/launcher/action/AppCatalogOverrides;

    monitor-enter v0

    if-eqz p0, :cond_20

    if-eqz p1, :cond_20

    .line 482
    :try_start_7
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_e

    goto :goto_20

    .line 485
    :cond_e
    invoke-static {p0}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->loadOverrides(Landroid/content/Context;)Ljava/util/Map;

    move-result-object v1

    .line 486
    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_1b

    .line 487
    invoke-static {p0, v1}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->saveOverrides(Landroid/content/Context;Ljava/util/Map;)V
    :try_end_1b
    .catchall {:try_start_7 .. :try_end_1b} :catchall_1d

    .line 489
    :cond_1b
    monitor-exit v0

    return-void

    :catchall_1d
    move-exception p0

    .line 481
    monitor-exit v0

    throw p0

    .line 483
    :cond_20
    :goto_20
    monitor-exit v0

    return-void
.end method

.method private static comp(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 14

    .line 351
    sget-object v0, Lcom/gen5w/launcher/action/AppCatalogOverrides;->KNOWN_COMPONENTS:Ljava/util/Map;

    new-instance v7, Lcom/gen5w/launcher/action/AppCatalogOverrides$CuratedMeta;

    move-object v1, v7

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/gen5w/launcher/action/AppCatalogOverrides$CuratedMeta;-><init>(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-interface {v0, p0, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static friendlyIconName(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    if-eqz p0, :cond_4e

    .line 570
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_4e

    :cond_9
    const-string v0, "apk"

    .line 573
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    const-string p0, "Original APK"

    return-object p0

    .line 576
    :cond_14
    sget-object v0, Lcom/gen5w/launcher/action/AppCatalogOverrides;->ICON_CHOICES:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_31

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;

    .line 577
    iget-object v2, v1, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;->svgPath:Ljava/lang/String;

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1a

    .line 578
    iget-object p0, v1, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;->label:Ljava/lang/String;

    return-object p0

    :cond_31
    const/16 v0, 0x2f

    .line 581
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-ltz v0, :cond_3f

    add-int/lit8 v0, v0, 0x1

    .line 582
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_3f
    const-string v0, ".svg"

    const-string v1, ""

    .line 583
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_4e
    :goto_4e
    const-string p0, "Auto"

    return-object p0
.end method

.method public static getIconChoices()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;",
            ">;"
        }
    .end annotation

    .line 366
    sget-object v0, Lcom/gen5w/launcher/action/AppCatalogOverrides;->ICON_CHOICES:Ljava/util/List;

    return-object v0
.end method

.method public static isPreferSvgIcons(Landroid/content/Context;)Z
    .registers 3

    const/4 v0, 0x1

    if-nez p0, :cond_4

    return v0

    .line 402
    :cond_4
    invoke-static {p0}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "prefer_svg_icons"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static declared-synchronized loadOverrides(Landroid/content/Context;)Ljava/util/Map;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/gen5w/launcher/action/AppCatalogOverrides$OverrideEntry;",
            ">;"
        }
    .end annotation

    const-class v0, Lcom/gen5w/launcher/action/AppCatalogOverrides;

    monitor-enter v0

    .line 413
    :try_start_3
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V
    :try_end_8
    .catchall {:try_start_3 .. :try_end_8} :catchall_7a

    if-nez p0, :cond_c

    .line 415
    monitor-exit v0

    return-object v1

    .line 418
    :cond_c
    :try_start_c
    invoke-static {p0}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v2, "overrides_json"

    const-string v3, ""

    invoke-interface {p0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_76

    .line 419
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_21

    goto :goto_76

    .line 422
    :cond_21
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 423
    invoke-virtual {v2}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object p0

    .line 424
    :goto_2a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_78

    .line 425
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 426
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    if-nez v4, :cond_3d

    goto :goto_2a

    .line 430
    :cond_3d
    new-instance v5, Lcom/gen5w/launcher/action/AppCatalogOverrides$OverrideEntry;

    invoke-direct {v5}, Lcom/gen5w/launcher/action/AppCatalogOverrides$OverrideEntry;-><init>()V

    const-string v6, "hidden"

    .line 431
    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_56

    const/4 v6, 0x1

    .line 432
    iput-boolean v6, v5, Lcom/gen5w/launcher/action/AppCatalogOverrides$OverrideEntry;->hasHiddenOverride:Z

    const-string v6, "hidden"

    const/4 v7, 0x0

    .line 433
    invoke-virtual {v4, v6, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v6

    iput-boolean v6, v5, Lcom/gen5w/launcher/action/AppCatalogOverrides$OverrideEntry;->hidden:Z

    :cond_56
    const-string v6, "label"

    const-string v7, ""

    .line 435
    invoke-virtual {v4, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/gen5w/launcher/action/AppCatalogOverrides$OverrideEntry;->customLabel:Ljava/lang/String;

    const-string v6, "icon"

    const-string v7, ""

    .line 436
    invoke-virtual {v4, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v5, Lcom/gen5w/launcher/action/AppCatalogOverrides$OverrideEntry;->iconOverride:Ljava/lang/String;

    .line 437
    invoke-interface {v1, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_75
    .catch Ljava/lang/Throwable; {:try_start_c .. :try_end_75} :catch_78
    .catchall {:try_start_c .. :try_end_75} :catchall_7a

    goto :goto_2a

    .line 420
    :cond_76
    :goto_76
    monitor-exit v0

    return-object v1

    .line 441
    :catch_78
    :cond_78
    monitor-exit v0

    return-object v1

    :catchall_7a
    move-exception p0

    .line 412
    monitor-exit v0

    throw p0
.end method

.method private static pkg(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 14

    .line 355
    sget-object v0, Lcom/gen5w/launcher/action/AppCatalogOverrides;->KNOWN_PACKAGES:Ljava/util/Map;

    new-instance v7, Lcom/gen5w/launcher/action/AppCatalogOverrides$CuratedMeta;

    move-object v1, v7

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/gen5w/launcher/action/AppCatalogOverrides$CuratedMeta;-><init>(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-interface {v0, p0, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    const-string v0, "gen5w_app_overrides_v1"

    const/4 v1, 0x0

    .line 587
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static declared-synchronized resetAllOverrides(Landroid/content/Context;)V
    .registers 4

    const-class v0, Lcom/gen5w/launcher/action/AppCatalogOverrides;

    monitor-enter v0

    if-nez p0, :cond_7

    .line 493
    monitor-exit v0

    return-void

    .line 495
    :cond_7
    :try_start_7
    invoke-static {p0}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "overrides_json"

    invoke-interface {p0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "prefer_svg_icons"

    const/4 v2, 0x1

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_1f
    .catchall {:try_start_7 .. :try_end_1f} :catchall_21

    .line 496
    monitor-exit v0

    return-void

    :catchall_21
    move-exception p0

    .line 491
    monitor-exit v0

    throw p0
.end method

.method public static resolveMeta(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/action/AppCatalogOverrides$CuratedMeta;
    .registers 6

    if-eqz p0, :cond_d

    .line 371
    sget-object v0, Lcom/gen5w/launcher/action/AppCatalogOverrides;->KNOWN_COMPONENTS:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/gen5w/launcher/action/AppCatalogOverrides$CuratedMeta;

    if-eqz p0, :cond_d

    return-object p0

    :cond_d
    if-eqz p1, :cond_53

    if-eqz p2, :cond_53

    .line 376
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_53

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_53

    const-string p0, "."

    .line 377
    invoke-virtual {p2, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_34

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 378
    :cond_34
    sget-object p0, Lcom/gen5w/launcher/action/AppCatalogOverrides;->KNOWN_COMPONENTS:Ljava/util/Map;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/gen5w/launcher/action/AppCatalogOverrides$CuratedMeta;

    if-eqz p0, :cond_53

    return-object p0

    :cond_53
    if-eqz p3, :cond_66

    .line 383
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_66

    .line 384
    sget-object p0, Lcom/gen5w/launcher/action/AppCatalogOverrides;->KNOWN_STOCK_IDS:Ljava/util/Map;

    invoke-interface {p0, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/gen5w/launcher/action/AppCatalogOverrides$CuratedMeta;

    if-eqz p0, :cond_66

    return-object p0

    :cond_66
    if-eqz p1, :cond_79

    .line 389
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_79

    .line 390
    sget-object p0, Lcom/gen5w/launcher/action/AppCatalogOverrides;->KNOWN_PACKAGES:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/gen5w/launcher/action/AppCatalogOverrides$CuratedMeta;

    if-eqz p0, :cond_79

    return-object p0

    :cond_79
    const/4 p0, 0x0

    return-object p0
.end method

.method private static saveOverrides(Landroid/content/Context;Ljava/util/Map;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/gen5w/launcher/action/AppCatalogOverrides$OverrideEntry;",
            ">;)V"
        }
    .end annotation

    .line 543
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 544
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 545
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gen5w/launcher/action/AppCatalogOverrides$OverrideEntry;

    if-nez v2, :cond_22

    goto :goto_d

    .line 549
    :cond_22
    iget-boolean v3, v2, Lcom/gen5w/launcher/action/AppCatalogOverrides$OverrideEntry;->hasHiddenOverride:Z

    if-nez v3, :cond_37

    iget-object v3, v2, Lcom/gen5w/launcher/action/AppCatalogOverrides$OverrideEntry;->customLabel:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_37

    iget-object v3, v2, Lcom/gen5w/launcher/action/AppCatalogOverrides$OverrideEntry;->iconOverride:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_37

    goto :goto_d

    .line 552
    :cond_37
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 553
    iget-boolean v4, v2, Lcom/gen5w/launcher/action/AppCatalogOverrides$OverrideEntry;->hasHiddenOverride:Z

    if-eqz v4, :cond_47

    const-string v4, "hidden"

    .line 554
    iget-boolean v5, v2, Lcom/gen5w/launcher/action/AppCatalogOverrides$OverrideEntry;->hidden:Z

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 556
    :cond_47
    iget-object v4, v2, Lcom/gen5w/launcher/action/AppCatalogOverrides$OverrideEntry;->customLabel:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_56

    const-string v4, "label"

    .line 557
    iget-object v5, v2, Lcom/gen5w/launcher/action/AppCatalogOverrides$OverrideEntry;->customLabel:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 559
    :cond_56
    iget-object v4, v2, Lcom/gen5w/launcher/action/AppCatalogOverrides$OverrideEntry;->iconOverride:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_65

    const-string v4, "icon"

    .line 560
    iget-object v2, v2, Lcom/gen5w/launcher/action/AppCatalogOverrides$OverrideEntry;->iconOverride:Ljava/lang/String;

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 562
    :cond_65
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_d

    .line 564
    :cond_6f
    invoke-static {p0}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "overrides_json"

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_84
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_84} :catch_84

    :catch_84
    return-void
.end method

.method public static declared-synchronized setCustomization(Landroid/content/Context;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)V
    .registers 8

    const-class v0, Lcom/gen5w/launcher/action/AppCatalogOverrides;

    monitor-enter v0

    if-eqz p0, :cond_45

    if-eqz p1, :cond_45

    .line 465
    :try_start_7
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_e

    goto :goto_45

    .line 468
    :cond_e
    invoke-static {p0}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->loadOverrides(Landroid/content/Context;)Ljava/util/Map;

    move-result-object v1

    .line 469
    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gen5w/launcher/action/AppCatalogOverrides$OverrideEntry;

    if-nez v2, :cond_22

    .line 471
    new-instance v2, Lcom/gen5w/launcher/action/AppCatalogOverrides$OverrideEntry;

    invoke-direct {v2}, Lcom/gen5w/launcher/action/AppCatalogOverrides$OverrideEntry;-><init>()V

    .line 472
    invoke-interface {v1, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_22
    const/4 p1, 0x1

    .line 474
    iput-boolean p1, v2, Lcom/gen5w/launcher/action/AppCatalogOverrides$OverrideEntry;->hasHiddenOverride:Z

    .line 475
    iput-boolean p2, v2, Lcom/gen5w/launcher/action/AppCatalogOverrides$OverrideEntry;->hidden:Z

    if-nez p3, :cond_2c

    const-string p1, ""

    goto :goto_30

    .line 476
    :cond_2c
    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    :goto_30
    iput-object p1, v2, Lcom/gen5w/launcher/action/AppCatalogOverrides$OverrideEntry;->customLabel:Ljava/lang/String;

    if-nez p4, :cond_37

    const-string p1, ""

    goto :goto_3b

    .line 477
    :cond_37
    invoke-virtual {p4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    :goto_3b
    iput-object p1, v2, Lcom/gen5w/launcher/action/AppCatalogOverrides$OverrideEntry;->iconOverride:Ljava/lang/String;

    .line 478
    invoke-static {p0, v1}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->saveOverrides(Landroid/content/Context;Ljava/util/Map;)V
    :try_end_40
    .catchall {:try_start_7 .. :try_end_40} :catchall_42

    .line 479
    monitor-exit v0

    return-void

    :catchall_42
    move-exception p0

    .line 464
    monitor-exit v0

    throw p0

    .line 466
    :cond_45
    :goto_45
    monitor-exit v0

    return-void
.end method

.method public static declared-synchronized setHidden(Landroid/content/Context;Ljava/lang/String;Z)V
    .registers 6

    const-class v0, Lcom/gen5w/launcher/action/AppCatalogOverrides;

    monitor-enter v0

    if-eqz p0, :cond_2f

    if-eqz p1, :cond_2f

    .line 445
    :try_start_7
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_e

    goto :goto_2f

    .line 448
    :cond_e
    invoke-static {p0}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->loadOverrides(Landroid/content/Context;)Ljava/util/Map;

    move-result-object v1

    .line 449
    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gen5w/launcher/action/AppCatalogOverrides$OverrideEntry;

    if-nez v2, :cond_22

    .line 451
    new-instance v2, Lcom/gen5w/launcher/action/AppCatalogOverrides$OverrideEntry;

    invoke-direct {v2}, Lcom/gen5w/launcher/action/AppCatalogOverrides$OverrideEntry;-><init>()V

    .line 452
    invoke-interface {v1, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_22
    const/4 p1, 0x1

    .line 454
    iput-boolean p1, v2, Lcom/gen5w/launcher/action/AppCatalogOverrides$OverrideEntry;->hasHiddenOverride:Z

    .line 455
    iput-boolean p2, v2, Lcom/gen5w/launcher/action/AppCatalogOverrides$OverrideEntry;->hidden:Z

    .line 456
    invoke-static {p0, v1}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->saveOverrides(Landroid/content/Context;Ljava/util/Map;)V
    :try_end_2a
    .catchall {:try_start_7 .. :try_end_2a} :catchall_2c

    .line 457
    monitor-exit v0

    return-void

    :catchall_2c
    move-exception p0

    .line 444
    monitor-exit v0

    throw p0

    .line 446
    :cond_2f
    :goto_2f
    monitor-exit v0

    return-void
.end method

.method public static setPreferSvgIcons(Landroid/content/Context;Z)V
    .registers 3

    if-nez p0, :cond_3

    return-void

    .line 409
    :cond_3
    invoke-static {p0}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "prefer_svg_icons"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private static stock(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 14

    .line 359
    sget-object v0, Lcom/gen5w/launcher/action/AppCatalogOverrides;->KNOWN_STOCK_IDS:Ljava/util/Map;

    new-instance v7, Lcom/gen5w/launcher/action/AppCatalogOverrides$CuratedMeta;

    move-object v1, v7

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/gen5w/launcher/action/AppCatalogOverrides$CuratedMeta;-><init>(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-interface {v0, p0, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

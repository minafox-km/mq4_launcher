.class final Lcom/gen5w/launcher/ThemedSettingsLabOverlay;
.super Landroid/widget/FrameLayout;
.source "ThemedSettingsLabOverlay.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/ThemedSettingsLabOverlay$ExtractedResult;,
        Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;,
        Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;,
        Lcom/gen5w/launcher/ThemedSettingsLabOverlay$Listener;
    }
.end annotation


# static fields
.field private static final ALL_MENU_ENTRIES:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;",
            ">;"
        }
    .end annotation
.end field

.field private static final CARD_GLASS:I = 0x0

.field private static final CARD_OUTLINE:I = 0x1

.field private static final CARD_PILL:I = 0x2

.field private static final SETUP_ENTRIES:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;",
            ">;"
        }
    .end annotation
.end field

.field private static final SOURCE_ALL_MENUS:I = 0x1

.field private static final SOURCE_SETUP:I = 0x0

.field private static final TINT_FLAT_SRC_IN:I = 0x1

.field private static final TINT_OEM_ORIGINAL:I = 0x2

.field private static final TINT_SHADED_CM:I


# instance fields
.field private activeThemePack:Lcom/gen5w/launcher/model/ThemePack;

.field private cardStyle:I

.field private final cardStyleBtn:Landroid/widget/TextView;

.field private final fixedPresets:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;",
            ">;"
        }
    .end annotation
.end field

.field private forceRootAm:Z

.field private final gridHost:Landroid/widget/LinearLayout;

.field private final launchLogView:Landroid/widget/TextView;

.field private final launchModeBtn:Landroid/widget/TextView;

.field private final listener:Lcom/gen5w/launcher/ThemedSettingsLabOverlay$Listener;

.field private final paletteBtn:Landroid/widget/TextView;

.field private paletteIdx:I

.field private final resCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/content/res/Resources;",
            ">;"
        }
    .end annotation
.end field

.field private final sound:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

.field private final sourceBtn:Landroid/widget/TextView;

.field private sourceMode:I

.field private final statsView:Landroid/widget/TextView;

.field private final tintBtn:Landroid/widget/TextView;

.field private tintMode:I


# direct methods
.method static constructor <clinit>()V
    .registers 21

    .line 105
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->SETUP_ENTRIES:Ljava/util/List;

    .line 106
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->ALL_MENU_ENTRIES:Ljava/util/List;

    const-string v0, "com.android.settings"

    .line 110
    sget-object v10, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->SETUP_ENTRIES:Ljava/util/List;

    new-instance v11, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;

    const-string v2, "veh"

    const-string v4, "hom_usersettings_66"

    const-string v5, "vehicle_settings"

    const-string v6, "Vehicle"

    const-string v7, "veh_settings"

    const-string v8, "com.android.vehiclesettings"

    const-string v9, ".VehicleSetting"

    move-object v1, v11

    move-object v3, v0

    invoke-direct/range {v1 .. v9}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 112
    sget-object v10, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->SETUP_ENTRIES:Ljava/util/List;

    new-instance v11, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;

    const-string v2, "ev"

    const-string v4, "hom_ev_setting_66"

    const-string v5, "ev_setting"

    const-string v6, "EV"

    const-string v7, "ev3_main"

    const-string v8, "com.hkmc.daudio.app.ev3"

    const-string v9, ".MainActivity"

    move-object v1, v11

    invoke-direct/range {v1 .. v9}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 114
    sget-object v10, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->SETUP_ENTRIES:Ljava/util/List;

    new-instance v11, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;

    const-string v2, "navi"

    const-string v4, "hom_navi_66"

    const-string v5, "nevi_settings_title"

    const-string v6, "Navigation"

    const-string v7, "navi_app"

    const-string v8, "com.mnsoft.navi"

    const-string v9, ".NaviApp"

    move-object v1, v11

    invoke-direct/range {v1 .. v9}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 116
    sget-object v10, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->SETUP_ENTRIES:Ljava/util/List;

    new-instance v11, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;

    const-string v2, "sound"

    const-string v4, "hom_sound_66"

    const-string v5, "sound_setting_title"

    const-string v6, "Sound"

    const-string v7, "sound_settings"

    const-string v8, "com.android.soundsettings"

    const-string v9, ".SoundSetting"

    move-object v1, v11

    invoke-direct/range {v1 .. v9}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 118
    sget-object v10, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->SETUP_ENTRIES:Ljava/util/List;

    new-instance v11, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;

    const-string v2, "devconn"

    const-string v4, "hom_set_dv_connect_66"

    const-string v5, "device_connection_main"

    const-string v6, "Device Connections"

    const-string v7, "phone_proj_conn"

    const-string v8, "com.daudio.app.phoneprojection"

    const-string v9, ".settings.ui.DeviceConnectionSettings"

    move-object v1, v11

    invoke-direct/range {v1 .. v9}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 120
    sget-object v10, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->SETUP_ENTRIES:Ljava/util/List;

    new-instance v11, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;

    const-string v2, "profile"

    const-string v4, "hom_userprofile_66"

    const-string v5, "user_profile"

    const-string v6, "User Profile"

    const-string v7, "user_profile"

    const-string v8, "com.hkmc.system.app.userprofile"

    const-string v9, ".UserProfileMainActivity"

    move-object v1, v11

    invoke-direct/range {v1 .. v9}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 122
    sget-object v10, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->SETUP_ENTRIES:Ljava/util/List;

    new-instance v11, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;

    const-string v2, "voice"

    const-string v4, "hom_vr_66"

    const-string v5, "voice_settings_title"

    const-string v6, "Voice Recognition"

    const-string v7, ""

    const-string v8, "com.mobis.voicehandler"

    const-string v9, ""

    move-object v1, v11

    invoke-direct/range {v1 .. v9}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 124
    sget-object v10, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->SETUP_ENTRIES:Ljava/util/List;

    new-instance v11, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;

    const-string v2, "layout"

    const-string v4, "hom_theme_layout_66"

    const-string v5, "screen_layout_title"

    const-string v6, "Screen Layout"

    const-string v7, "theme_settings"

    const-string v8, "com.android.themesettings"

    const-string v9, ".MainActivity"

    move-object v1, v11

    invoke-direct/range {v1 .. v9}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 126
    sget-object v10, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->SETUP_ENTRIES:Ljava/util/List;

    new-instance v11, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;

    const-string v2, "display"

    const-string v4, "hom_display_66"

    const-string v5, "display_setting_new_title"

    const-string v6, "Display"

    const-string v7, "display_settings"

    const-string v8, "com.android.displaysettings"

    const-string v9, ".DisplaySetting"

    move-object v1, v11

    invoke-direct/range {v1 .. v9}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 128
    sget-object v10, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->SETUP_ENTRIES:Ljava/util/List;

    new-instance v11, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;

    const-string v2, "button"

    const-string v4, "hom_set_button_66"

    const-string v5, "button_settings_title"

    const-string v6, "Button"

    const-string v7, "button_settings"

    const-string v8, "com.android.buttonsettings"

    const-string v9, ".ButtonSettings"

    move-object v1, v11

    invoke-direct/range {v1 .. v9}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 130
    sget-object v10, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->SETUP_ENTRIES:Ljava/util/List;

    new-instance v11, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;

    const-string v2, "bluelink"

    const-string v4, "hom_blulink_set_66"

    const-string v5, "connected_services"

    const-string v6, "Bluelink"

    const-string v7, "bluelink_settings"

    const-string v8, "com.hkmc.telematics.apps.Vrm.main"

    const-string v9, "com.hkmc.telematics.apps.Vrm.settings.ui.BluelinkUvoSettingsMenu"

    move-object v1, v11

    invoke-direct/range {v1 .. v9}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 133
    sget-object v10, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->SETUP_ENTRIES:Ljava/util/List;

    new-instance v11, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;

    const-string v2, "general"

    const-string v4, "hom_set_general_66"

    const-string v5, "general_sett"

    const-string v6, "General"

    const-string v7, "general_settings"

    const-string v8, "com.android.generalsettings"

    const-string v9, ".GeneralSettings"

    move-object v1, v11

    invoke-direct/range {v1 .. v9}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 135
    sget-object v10, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->SETUP_ENTRIES:Ljava/util/List;

    new-instance v11, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;

    const-string v2, "wifi"

    const-string v4, "hom_network_66"

    const-string v5, "wifi"

    const-string v6, "Wi-Fi"

    const-string v7, "wifi_settings"

    const-string v8, "com.hkmc.wifisettings"

    const-string v9, ".settings.ui.NetworkConnectionSettings"

    move-object v1, v11

    invoke-direct/range {v1 .. v9}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 137
    sget-object v10, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->SETUP_ENTRIES:Ljava/util/List;

    new-instance v11, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;

    const-string v2, "bt"

    const-string v4, "hom_indi_mode_66"

    const-string v5, "bluetooth_setting_title"

    const-string v6, "Bluetooth"

    const-string v7, "bt_settings"

    const-string v8, "com.android.btsettings"

    const-string v9, "com.android.settings2.bluetooth.BluetoothSettings"

    move-object v1, v11

    invoke-direct/range {v1 .. v9}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 139
    sget-object v10, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->SETUP_ENTRIES:Ljava/util/List;

    new-instance v11, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;

    const-string v2, "stock"

    const-string v4, "hom_set_66"

    const-string v5, "setting_title"

    const-string v6, "Original Stock Setup"

    const-string v7, "setup_settings"

    const-string v8, "com.android.settings"

    const-string v9, ".Settings"

    move-object v1, v11

    invoke-direct/range {v1 .. v9}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v0, "com.hkmc.system.app.homesetting"

    .line 143
    sget-object v1, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->ALL_MENU_ENTRIES:Ljava/util/List;

    new-instance v2, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;

    const-string v13, "m_ev"

    const-string v15, "hom_ev_66"

    const-string v16, "ev_setting"

    const-string v17, "EV"

    const-string v18, "ev3_main"

    const-string v19, "com.hkmc.daudio.app.ev3"

    const-string v20, ".MainActivity"

    move-object v12, v2

    move-object v14, v0

    invoke-direct/range {v12 .. v20}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 145
    sget-object v1, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->ALL_MENU_ENTRIES:Ljava/util/List;

    new-instance v2, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;

    const-string v13, "m_clim"

    const-string v15, "hom_climate_66"

    const-string v16, "generalsetting_home_display_app_list_6"

    const-string v17, "Climate"

    const-string v18, "climate_smart"

    const-string v19, "com.hkmc.telematics.service.apps.climate"

    const-string v20, ".activities.NewClimateControl"

    move-object v12, v2

    invoke-direct/range {v12 .. v20}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 147
    sget-object v1, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->ALL_MENU_ENTRIES:Ljava/util/List;

    new-instance v2, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;

    const-string v13, "m_seat"

    const-string v15, "hom_climate_seat_handle_heat_66"

    const-string v16, ""

    const-string v17, "Seat Warmer / Vent"

    const-string v18, "seat_front_ctrl"

    const-string v19, "com.hkmc.telematics.service.apps.climate"

    const-string v20, ".activities.SWRCFrontSeatHeatVentControl"

    move-object v12, v2

    invoke-direct/range {v12 .. v20}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 149
    sget-object v1, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->ALL_MENU_ENTRIES:Ljava/util/List;

    new-instance v2, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;

    const-string v13, "m_map"

    const-string v15, "hom_map_66"

    const-string v16, "nevi_settings_title"

    const-string v17, "Map"

    const-string v18, "map_app"

    const-string v19, "com.mnsoft.navi"

    const-string v20, ".MapApp"

    move-object v12, v2

    invoke-direct/range {v12 .. v20}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 151
    sget-object v1, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->ALL_MENU_ENTRIES:Ljava/util/List;

    new-instance v2, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;

    const-string v13, "m_media"

    const-string v15, "hom_media_66"

    const-string v16, "general_media"

    const-string v17, "Media"

    const-string v18, "media_gate"

    const-string v19, "com.hkmc.av.app.mediagate"

    const-string v20, ".MediaGateActivity"

    move-object v12, v2

    invoke-direct/range {v12 .. v20}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 153
    sget-object v1, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->ALL_MENU_ENTRIES:Ljava/util/List;

    new-instance v2, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;

    const-string v13, "m_cp"

    const-string v15, "hom_carplay_66"

    const-string v16, ""

    const-string v17, "Apple CarPlay"

    const-string v18, "carplay_dipo"

    const-string v19, "com.daudio.app.dipo"

    const-string v20, ".ui.DipoActivity"

    move-object v12, v2

    invoke-direct/range {v12 .. v20}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 155
    sget-object v1, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->ALL_MENU_ENTRIES:Ljava/util/List;

    new-instance v2, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;

    const-string v13, "m_aa"

    const-string v15, "hom_android_66"

    const-string v16, ""

    const-string v17, "Android Auto"

    const-string v18, "android_auto"

    const-string v19, "com.google.android.projection.sink"

    const-string v20, ".ui.MainActivity"

    move-object v12, v2

    invoke-direct/range {v12 .. v20}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 157
    sget-object v1, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->ALL_MENU_ENTRIES:Ljava/util/List;

    new-instance v2, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;

    const-string v13, "m_bl"

    const-string v15, "hom_bluelink_66"

    const-string v16, "connected_services"

    const-string v17, "Bluelink"

    const-string v18, "bluelink"

    const-string v19, "com.hkmc.telematics.apps.Vrm.main"

    const-string v20, ".BluelinkUvoMenu"

    move-object v12, v2

    invoke-direct/range {v12 .. v20}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 159
    sget-object v1, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->ALL_MENU_ENTRIES:Ljava/util/List;

    new-instance v2, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;

    const-string v13, "m_pt"

    const-string v15, "hom_driver_talk_66"

    const-string v16, ""

    const-string v17, "Passenger Talk"

    const-string v18, "passenger_talk"

    const-string v19, "com.android.rear_care"

    const-string v20, ".rear_talk.RearTalkType1Activity"

    move-object v12, v2

    invoke-direct/range {v12 .. v20}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 161
    sget-object v1, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->ALL_MENU_ENTRIES:Ljava/util/List;

    new-instance v2, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;

    const-string v13, "m_di"

    const-string v15, "hom_driv_info_66"

    const-string v16, ""

    const-string v17, "Driving Info"

    const-string v18, "driving_info"

    const-string v19, "com.hkmc.telematics.apps.Vrm.main"

    const-string v20, "com.hkmc.telematics.apps.Vrm.ecoDriving.ui.DrivingInfo"

    move-object v12, v2

    invoke-direct/range {v12 .. v20}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 163
    sget-object v1, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->ALL_MENU_ENTRIES:Ljava/util/List;

    new-instance v2, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;

    const-string v13, "m_air"

    const-string v15, "hom_aircleaner_66"

    const-string v16, ""

    const-string v17, "Air Cleaning"

    const-string v18, "smart_pure_air"

    const-string v19, "com.hkmc.app.smartpureair"

    const-string v20, ".MainActivity"

    move-object v12, v2

    invoke-direct/range {v12 .. v20}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 165
    sget-object v1, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->ALL_MENU_ENTRIES:Ljava/util/List;

    new-instance v2, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;

    const-string v13, "m_man"

    const-string v15, "hom_menual_66"

    const-string v16, ""

    const-string v17, "Web Manual"

    const-string v18, "manual_tip"

    const-string v19, "com.android.settings"

    const-string v20, ".customviews.ManualAndDrivingTip"

    move-object v12, v2

    invoke-direct/range {v12 .. v20}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 167
    sget-object v1, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->ALL_MENU_ENTRIES:Ljava/util/List;

    new-instance v2, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;

    const-string v13, "m_drvm"

    const-string v15, "hom_drvm_66"

    const-string v16, ""

    const-string v17, "Rear View Monitor"

    const-string v18, "drvm"

    const-string v19, "com.hkmc.system.app.rearcamera"

    const-string v20, ""

    move-object v12, v2

    invoke-direct/range {v12 .. v20}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 169
    sget-object v1, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->ALL_MENU_ENTRIES:Ljava/util/List;

    new-instance v2, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;

    const-string v13, "m_hd"

    const-string v15, "hom_hddata_66"

    const-string v16, ""

    const-string v17, "HD Radio Data"

    const-string v18, "hd_data"

    const-string v19, "com.hkmc.av.app.hddata"

    const-string v20, ".HDDataMainActivity"

    move-object v12, v2

    invoke-direct/range {v12 .. v20}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 171
    sget-object v1, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->ALL_MENU_ENTRIES:Ljava/util/List;

    new-instance v2, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;

    const-string v13, "m_edit"

    const-string v15, "hom_set_66"

    const-string v16, "setting_title"

    const-string v17, "Edit Home Icons"

    const-string v18, "edit_stock_home"

    const-string v19, "com.hkmc.system.app.homesetting"

    const-string v20, ".MainListActivity"

    move-object v12, v2

    invoke-direct/range {v12 .. v20}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;Lcom/gen5w/launcher/ThemedSettingsLabOverlay$Listener;)V
    .registers 16

    .line 197
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 187
    iput v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->sourceMode:I

    .line 188
    iput v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->paletteIdx:I

    .line 189
    iput v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->tintMode:I

    .line 190
    iput v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->cardStyle:I

    .line 191
    iput-boolean v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->forceRootAm:Z

    .line 193
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->fixedPresets:Ljava/util/List;

    .line 194
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->resCache:Ljava/util/Map;

    .line 198
    iput-object p2, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->sound:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    .line 199
    iput-object p3, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->listener:Lcom/gen5w/launcher/ThemedSettingsLabOverlay$Listener;

    .line 200
    invoke-direct {p0}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->initPresets()V

    const/4 p2, 0x1

    .line 202
    invoke-virtual {p0, p2}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->setClickable(Z)V

    .line 203
    new-instance p3, Landroid/widget/LinearLayout;

    invoke-direct {p3, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 204
    invoke-virtual {p3, p2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x1c

    const/16 v2, 0x10

    .line 205
    invoke-virtual {p3, v1, v2, v1, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 206
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v1, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p3, v1}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 209
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 210
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 211
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v2, 0xa

    .line 212
    invoke-virtual {v1, v0, v0, v0, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 214
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 215
    invoke-virtual {v2, p2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 216
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v5, "OEM Settings Extraction & Theme Lab"

    .line 217
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 218
    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 219
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v5, 0x41c00000    # 24.0f

    .line 220
    invoke-virtual {v4, v0, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 221
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 223
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->statsView:Landroid/widget/TextView;

    .line 224
    iget-object v4, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->statsView:Landroid/widget/TextView;

    const v5, -0x6b5c48

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 225
    iget-object v4, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->statsView:Landroid/widget/TextView;

    const/high16 v5, 0x41500000    # 13.0f

    invoke-virtual {v4, v0, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 226
    iget-object v4, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->statsView:Landroid/widget/TextView;

    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 227
    iget-object v4, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->statsView:Landroid/widget/TextView;

    sget-object v6, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 228
    iget-object v4, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->statsView:Landroid/widget/TextView;

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 229
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, -0x2

    invoke-direct {v4, v0, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v2, "Source"

    .line 231
    invoke-static {p1, v2}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->makeToolbarBtn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->sourceBtn:Landroid/widget/TextView;

    .line 232
    iget-object v2, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->sourceBtn:Landroid/widget/TextView;

    new-instance v4, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$1;

    invoke-direct {v4, p0}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$1;-><init>(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 240
    iget-object v2, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->sourceBtn:Landroid/widget/TextView;

    const/16 v4, 0x8

    invoke-static {v4}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->marginRight(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v1, v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v2, "Palette"

    .line 242
    invoke-static {p1, v2}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->makeToolbarBtn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->paletteBtn:Landroid/widget/TextView;

    .line 243
    iget-object v2, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->paletteBtn:Landroid/widget/TextView;

    new-instance v8, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$2;

    invoke-direct {v8, p0}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$2;-><init>(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;)V

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 251
    iget-object v2, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->paletteBtn:Landroid/widget/TextView;

    invoke-static {v4}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->marginRight(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v1, v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v2, "Tint"

    .line 253
    invoke-static {p1, v2}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->makeToolbarBtn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->tintBtn:Landroid/widget/TextView;

    .line 254
    iget-object v2, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->tintBtn:Landroid/widget/TextView;

    new-instance v8, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$3;

    invoke-direct {v8, p0}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$3;-><init>(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;)V

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 262
    iget-object v2, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->tintBtn:Landroid/widget/TextView;

    invoke-static {v4}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->marginRight(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v1, v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v2, "Card"

    .line 264
    invoke-static {p1, v2}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->makeToolbarBtn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->cardStyleBtn:Landroid/widget/TextView;

    .line 265
    iget-object v2, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->cardStyleBtn:Landroid/widget/TextView;

    new-instance v8, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$4;

    invoke-direct {v8, p0}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$4;-><init>(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;)V

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 273
    iget-object v2, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->cardStyleBtn:Landroid/widget/TextView;

    invoke-static {v4}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->marginRight(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v1, v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v2, "Launch"

    .line 275
    invoke-static {p1, v2}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->makeToolbarBtn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->launchModeBtn:Landroid/widget/TextView;

    .line 276
    iget-object v2, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->launchModeBtn:Landroid/widget/TextView;

    new-instance v8, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$5;

    invoke-direct {v8, p0}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$5;-><init>(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;)V

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 284
    iget-object v2, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->launchModeBtn:Landroid/widget/TextView;

    invoke-static {v4}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->marginRight(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v1, v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v2, "Close"

    .line 286
    invoke-static {p1, v2}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->makeToolbarBtn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    const/high16 v8, 0x41200000    # 10.0f

    const v9, -0xe1d6c5

    const v10, -0x9b8b75

    const/4 v11, 0x2

    .line 287
    invoke-static {v2, v9, v10, v8, v11}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->stylePill(Landroid/view/View;IIFI)V

    .line 288
    new-instance v9, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$6;

    invoke-direct {v9, p0}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$6;-><init>(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;)V

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 297
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 298
    invoke-virtual {p3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 301
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->launchLogView:Landroid/widget/TextView;

    .line 302
    iget-object v1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->launchLogView:Landroid/widget/TextView;

    const-string v2, "Tap any tile to test live OEM icon/label extraction & launch shortcut back to the stock screen."

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 303
    iget-object v1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->launchLogView:Landroid/widget/TextView;

    const v2, -0x1d1710

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 304
    iget-object v1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->launchLogView:Landroid/widget/TextView;

    sget-object v2, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 305
    iget-object v1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->launchLogView:Landroid/widget/TextView;

    invoke-virtual {v1, v0, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 306
    iget-object v1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->launchLogView:Landroid/widget/TextView;

    const/16 v2, 0xe

    invoke-virtual {v1, v2, v4, v2, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 307
    iget-object v1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->launchLogView:Landroid/widget/TextView;

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 308
    iget-object v1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->launchLogView:Landroid/widget/TextView;

    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 309
    iget-object v1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->launchLogView:Landroid/widget/TextView;

    const v2, -0x33f2e8d9    # -3.6986012E7f

    const v4, 0x5538bdf8

    invoke-static {v1, v2, v4, v8, p2}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->stylePill(Landroid/view/View;IIFI)V

    .line 310
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0xc

    .line 312
    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 313
    iget-object v2, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->launchLogView:Landroid/widget/TextView;

    invoke-virtual {p3, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 315
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 316
    invoke-virtual {v1, v0}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 317
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->gridHost:Landroid/widget/LinearLayout;

    .line 318
    iget-object p1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->gridHost:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 319
    iget-object p1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->gridHost:Landroid/widget/LinearLayout;

    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p2, v3, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, p1, p2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 321
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v3, v0, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p3, v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 324
    invoke-virtual {p0}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->reload()V

    return-void
.end method

.method static synthetic access$000(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;)Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;
    .registers 1

    .line 43
    iget-object p0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->sound:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    return-object p0
.end method

.method static synthetic access$100(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;)I
    .registers 1

    .line 43
    iget p0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->sourceMode:I

    return p0
.end method

.method static synthetic access$102(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;I)I
    .registers 2

    .line 43
    iput p1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->sourceMode:I

    return p1
.end method

.method static synthetic access$1100(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;Ljava/lang/String;)V
    .registers 3

    .line 43
    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->launchEntry(Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1200(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;)Landroid/widget/TextView;
    .registers 1

    .line 43
    iget-object p0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->launchLogView:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$200(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;)I
    .registers 1

    .line 43
    iget p0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->paletteIdx:I

    return p0
.end method

.method static synthetic access$202(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;I)I
    .registers 2

    .line 43
    iput p1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->paletteIdx:I

    return p1
.end method

.method static synthetic access$300(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;)Ljava/util/List;
    .registers 1

    .line 43
    iget-object p0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->fixedPresets:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$400(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;)I
    .registers 1

    .line 43
    iget p0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->tintMode:I

    return p0
.end method

.method static synthetic access$402(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;I)I
    .registers 2

    .line 43
    iput p1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->tintMode:I

    return p1
.end method

.method static synthetic access$500(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;)I
    .registers 1

    .line 43
    iget p0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->cardStyle:I

    return p0
.end method

.method static synthetic access$502(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;I)I
    .registers 2

    .line 43
    iput p1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->cardStyle:I

    return p1
.end method

.method static synthetic access$600(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;)Z
    .registers 1

    .line 43
    iget-boolean p0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->forceRootAm:Z

    return p0
.end method

.method static synthetic access$602(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;Z)Z
    .registers 2

    .line 43
    iput-boolean p1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->forceRootAm:Z

    return p1
.end method

.method static synthetic access$700(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;)Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;
    .registers 1

    .line 43
    invoke-direct {p0}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->resolveCurrentPalette()Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$800(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;)V
    .registers 2

    .line 43
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->updateToolbarLabels(Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;)V

    return-void
.end method

.method static synthetic access$900(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;)Lcom/gen5w/launcher/ThemedSettingsLabOverlay$Listener;
    .registers 1

    .line 43
    iget-object p0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->listener:Lcom/gen5w/launcher/ThemedSettingsLabOverlay$Listener;

    return-object p0
.end method

.method private applyIconTint(Landroid/graphics/drawable/Drawable;I)V
    .registers 14

    if-nez p1, :cond_3

    return-void

    .line 602
    :cond_3
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->clearColorFilter()V

    .line 603
    iget v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->tintMode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_c

    return-void

    .line 606
    :cond_c
    iget v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->tintMode:I

    const/4 v2, 0x1

    if-ne v0, v2, :cond_17

    .line 607
    sget-object v0, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p1, p2, v0}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    return-void

    .line 611
    :cond_17
    invoke-static {p2}, Landroid/graphics/Color;->red(I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v3, 0x437f0000    # 255.0f

    div-float/2addr v0, v3

    .line 612
    invoke-static {p2}, Landroid/graphics/Color;->green(I)I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v3

    .line 613
    invoke-static {p2}, Landroid/graphics/Color;->blue(I)I

    move-result p2

    int-to-float p2, p2

    div-float/2addr p2, v3

    const v3, 0x3e353f7d    # 0.177f

    const v5, 0x3f2624dd    # 0.649f

    const v6, 0x3eb53f7d    # 0.354f

    .line 617
    new-instance v7, Landroid/graphics/ColorMatrix;

    const/16 v8, 0x14

    new-array v8, v8, [F

    const/4 v9, 0x0

    mul-float v10, v0, v3

    aput v10, v8, v9

    mul-float v9, v0, v5

    aput v9, v8, v2

    mul-float v2, v0, v6

    aput v2, v8, v1

    const/4 v1, 0x3

    const/4 v2, 0x0

    aput v2, v8, v1

    const/4 v1, 0x4

    const/high16 v9, 0x41200000    # 10.0f

    mul-float v0, v0, v9

    aput v0, v8, v1

    const/4 v0, 0x5

    mul-float v1, v4, v3

    aput v1, v8, v0

    const/4 v0, 0x6

    mul-float v1, v4, v5

    aput v1, v8, v0

    const/4 v0, 0x7

    mul-float v1, v4, v6

    aput v1, v8, v0

    const/16 v0, 0x8

    aput v2, v8, v0

    const/16 v0, 0x9

    mul-float v4, v4, v9

    aput v4, v8, v0

    const/16 v0, 0xa

    mul-float v3, v3, p2

    aput v3, v8, v0

    const/16 v0, 0xb

    mul-float v5, v5, p2

    aput v5, v8, v0

    const/16 v0, 0xc

    mul-float v6, v6, p2

    aput v6, v8, v0

    const/16 v0, 0xd

    aput v2, v8, v0

    const/16 v0, 0xe

    mul-float p2, p2, v9

    aput p2, v8, v0

    const/16 p2, 0xf

    aput v2, v8, p2

    const/16 p2, 0x10

    aput v2, v8, p2

    const/16 p2, 0x11

    aput v2, v8, p2

    const/16 p2, 0x12

    const/high16 v0, 0x3f800000    # 1.0f

    aput v0, v8, p2

    const/16 p2, 0x13

    aput v2, v8, p2

    invoke-direct {v7, v8}, Landroid/graphics/ColorMatrix;-><init>([F)V

    .line 623
    new-instance p2, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {p2, v7}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    return-void
.end method

.method private buildTile(Landroid/content/Context;Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;Lcom/gen5w/launcher/ThemedSettingsLabOverlay$ExtractedResult;Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;)Landroid/view/View;
    .registers 16

    .line 525
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 526
    iget v1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->cardStyle:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x2

    if-ne v1, v4, :cond_e

    const/4 v1, 0x0

    goto :goto_f

    :cond_e
    const/4 v1, 0x1

    :goto_f
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x11

    .line 527
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v5, 0xa

    const/16 v6, 0xc

    .line 528
    invoke-virtual {v0, v6, v5, v6, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 530
    iget v5, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->cardStyle:I

    const/4 v7, 0x3

    if-nez v5, :cond_2e

    .line 531
    iget v5, p4, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;->cardFill:I

    iget v8, p4, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;->cardBorder:I

    iget v9, p4, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;->radiusPx:I

    int-to-float v9, v9

    invoke-static {v0, v5, v8, v9, v4}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->stylePill(Landroid/view/View;IIFI)V

    goto :goto_46

    .line 532
    :cond_2e
    iget v5, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->cardStyle:I

    if-ne v5, v2, :cond_3d

    const/high16 v5, 0x22000000

    .line 533
    iget v8, p4, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;->accent:I

    iget v9, p4, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;->radiusPx:I

    int-to-float v9, v9

    invoke-static {v0, v5, v8, v9, v7}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->stylePill(Landroid/view/View;IIFI)V

    goto :goto_46

    .line 535
    :cond_3d
    iget v5, p4, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;->cardFill:I

    iget v8, p4, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;->cardBorder:I

    const/high16 v9, 0x42000000    # 32.0f

    invoke-static {v0, v5, v8, v9, v4}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->stylePill(Landroid/view/View;IIFI)V

    .line 538
    :goto_46
    new-instance v5, Landroid/widget/ImageView;

    invoke-direct {v5, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 539
    iget-object v8, p3, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$ExtractedResult;->icon:Landroid/graphics/drawable/Drawable;

    const/16 v9, 0x3e

    if-eqz v8, :cond_5e

    .line 540
    iget-object v8, p3, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$ExtractedResult;->icon:Landroid/graphics/drawable/Drawable;

    iget v10, p4, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;->accent:I

    invoke-direct {p0, v8, v10}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->applyIconTint(Landroid/graphics/drawable/Drawable;I)V

    .line 541
    iget-object v8, p3, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$ExtractedResult;->icon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v5, v8}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_95

    .line 543
    :cond_5e
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 544
    iget-object v8, p3, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$ExtractedResult;->label:Ljava/lang/String;

    iget-object v10, p3, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$ExtractedResult;->label:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    invoke-static {v4, v10}, Ljava/lang/Math;->min(II)I

    move-result v10

    invoke-virtual {v8, v3, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 545
    iget v8, p4, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;->accent:I

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 546
    sget-object v8, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v8, 0x41b00000    # 22.0f

    .line 547
    invoke-virtual {v5, v3, v8}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 548
    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 549
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v5, 0x0

    :goto_95
    if-eqz v5, :cond_a9

    .line 553
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 554
    iget v9, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->cardStyle:I

    if-ne v9, v4, :cond_a3

    .line 555
    iput v6, v8, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    goto :goto_a6

    :cond_a3
    const/4 v6, 0x6

    .line 557
    iput v6, v8, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 559
    :goto_a6
    invoke-virtual {v0, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 562
    :cond_a9
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 563
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 564
    iget v6, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->cardStyle:I

    if-ne v6, v4, :cond_b8

    const/16 v6, 0x13

    goto :goto_ba

    :cond_b8
    const/16 v6, 0x11

    :goto_ba
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 566
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 567
    iget-object v8, p3, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$ExtractedResult;->label:Ljava/lang/String;

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 568
    iget v8, p4, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;->titleColor:I

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 569
    sget-object v8, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v8, 0x41880000    # 17.0f

    .line 570
    invoke-virtual {v6, v3, v8}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 571
    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 572
    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 573
    iget v8, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->cardStyle:I

    if-ne v8, v4, :cond_e4

    const/4 v8, 0x3

    goto :goto_e6

    :cond_e4
    const/16 v8, 0x11

    :goto_e6
    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 574
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 576
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 577
    iget-object p1, p3, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$ExtractedResult;->sourceNote:Ljava/lang/String;

    invoke-virtual {v6, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 578
    iget p1, p4, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;->subColor:I

    invoke-virtual {v6, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41300000    # 11.0f

    .line 579
    invoke-virtual {v6, v3, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 580
    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 581
    sget-object p1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, p1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 582
    iget p1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->cardStyle:I

    if-ne p1, v4, :cond_10d

    const/4 v1, 0x3

    :cond_10d
    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 583
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 585
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    .line 586
    iget p4, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->cardStyle:I

    if-ne p4, v4, :cond_11a

    goto :goto_11b

    :cond_11a
    const/4 v3, -0x1

    :goto_11b
    const/4 p4, -0x2

    .line 588
    iget v1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->cardStyle:I

    if-ne v1, v4, :cond_123

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_124

    :cond_123
    const/4 v1, 0x0

    :goto_124
    invoke-direct {p1, v3, p4, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 585
    invoke-virtual {v0, v5, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 590
    new-instance p1, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$7;

    invoke-direct {p1, p0, p2, p3}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$7;-><init>(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;Lcom/gen5w/launcher/ThemedSettingsLabOverlay$ExtractedResult;)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private extractEntry(Landroid/content/pm/PackageManager;Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;)Lcom/gen5w/launcher/ThemedSettingsLabOverlay$ExtractedResult;
    .registers 10

    .line 428
    new-instance v0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$ExtractedResult;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$ExtractedResult;-><init>(Lcom/gen5w/launcher/ThemedSettingsLabOverlay$1;)V

    .line 429
    iget-object v1, p2, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;->resPkg:Ljava/lang/String;

    invoke-direct {p0, p1, v1}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->getAppResources(Landroid/content/pm/PackageManager;Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v1, :cond_3b

    .line 432
    iget-object v3, p2, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;->drawableName:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3b

    .line 433
    iget-object v3, p2, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;->drawableName:Ljava/lang/String;

    const-string v4, "drawable"

    iget-object v5, p2, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;->resPkg:Ljava/lang/String;

    invoke-virtual {v1, v3, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_3b

    .line 436
    :try_start_23
    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    if-eqz v3, :cond_3b

    .line 438
    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v4

    if-eqz v4, :cond_33

    .line 439
    invoke-virtual {v4, v1}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable(Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    :cond_33
    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    iput-object v3, v0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$ExtractedResult;->icon:Landroid/graphics/drawable/Drawable;

    .line 440
    iput-boolean v2, v0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$ExtractedResult;->fromOemDrawable:Z
    :try_end_3b
    .catch Ljava/lang/Throwable; {:try_start_23 .. :try_end_3b} :catch_3b

    .line 446
    :catch_3b
    :cond_3b
    iget-object v3, v0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$ExtractedResult;->icon:Landroid/graphics/drawable/Drawable;

    if-nez v3, :cond_82

    const-string v3, "com.android.settings"

    iget-object v4, p2, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;->resPkg:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_82

    const-string v3, "com.android.settings"

    .line 447
    invoke-direct {p0, p1, v3}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->getAppResources(Landroid/content/pm/PackageManager;Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v3

    if-eqz v3, :cond_82

    .line 448
    iget-object v4, p2, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;->drawableName:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_82

    .line 449
    iget-object v4, p2, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;->drawableName:Ljava/lang/String;

    const-string v5, "drawable"

    const-string v6, "com.android.settings"

    invoke-virtual {v3, v4, v5, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    if-eqz v4, :cond_82

    .line 452
    :try_start_65
    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    if-eqz v4, :cond_82

    .line 454
    invoke-virtual {v4}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v5

    if-eqz v5, :cond_7a

    .line 455
    invoke-virtual {v5, v3}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable(Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    goto :goto_7e

    :cond_7a
    invoke-virtual {v4}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    :goto_7e
    iput-object v3, v0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$ExtractedResult;->icon:Landroid/graphics/drawable/Drawable;

    .line 456
    iput-boolean v2, v0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$ExtractedResult;->fromOemDrawable:Z
    :try_end_82
    .catch Ljava/lang/Throwable; {:try_start_65 .. :try_end_82} :catch_82

    .line 462
    :catch_82
    :cond_82
    iget-object v3, v0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$ExtractedResult;->icon:Landroid/graphics/drawable/Drawable;

    if-nez v3, :cond_99

    .line 464
    :try_start_86
    iget-object v3, p2, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;->targetPkg:Ljava/lang/String;

    const/4 v4, 0x0

    invoke-virtual {p1, v3, v4}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v3

    .line 465
    invoke-virtual {p1, v3}, Landroid/content/pm/PackageManager;->getApplicationIcon(Landroid/content/pm/ApplicationInfo;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    if-eqz v3, :cond_99

    .line 467
    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    iput-object v3, v0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$ExtractedResult;->icon:Landroid/graphics/drawable/Drawable;
    :try_end_99
    .catch Ljava/lang/Throwable; {:try_start_86 .. :try_end_99} :catch_99

    :catch_99
    :cond_99
    if-eqz v1, :cond_c7

    .line 473
    iget-object v3, p2, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;->stringName:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_c7

    .line 474
    iget-object v3, p2, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;->stringName:Ljava/lang/String;

    const-string v4, "string"

    iget-object v5, p2, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;->resPkg:Ljava/lang/String;

    invoke-virtual {v1, v3, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_c7

    .line 477
    :try_start_af
    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_c7

    .line 478
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_c7

    .line 479
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$ExtractedResult;->label:Ljava/lang/String;

    .line 480
    iput-boolean v2, v0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$ExtractedResult;->fromOemString:Z
    :try_end_c7
    .catch Ljava/lang/Throwable; {:try_start_af .. :try_end_c7} :catch_c7

    .line 485
    :catch_c7
    :cond_c7
    iget-object v1, v0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$ExtractedResult;->label:Ljava/lang/String;

    if-nez v1, :cond_109

    const-string v1, "com.android.settings"

    iget-object v3, p2, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;->resPkg:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_109

    iget-object v1, p2, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;->stringName:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_109

    const-string v1, "com.android.settings"

    .line 486
    invoke-direct {p0, p1, v1}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->getAppResources(Landroid/content/pm/PackageManager;Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object p1

    if-eqz p1, :cond_109

    .line 488
    iget-object v1, p2, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;->stringName:Ljava/lang/String;

    const-string v3, "string"

    const-string v4, "com.android.settings"

    invoke-virtual {p1, v1, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_109

    .line 491
    :try_start_f1
    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_109

    .line 492
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_109

    .line 493
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$ExtractedResult;->label:Ljava/lang/String;

    .line 494
    iput-boolean v2, v0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$ExtractedResult;->fromOemString:Z
    :try_end_109
    .catch Ljava/lang/Throwable; {:try_start_f1 .. :try_end_109} :catch_109

    .line 500
    :catch_109
    :cond_109
    iget-object p1, v0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$ExtractedResult;->label:Ljava/lang/String;

    if-nez p1, :cond_111

    .line 501
    iget-object p1, p2, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;->fallbackTitle:Ljava/lang/String;

    iput-object p1, v0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$ExtractedResult;->label:Ljava/lang/String;

    .line 504
    :cond_111
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean p2, v0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$ExtractedResult;->fromOemDrawable:Z

    if-eqz p2, :cond_11d

    const-string p2, "OEM PNG"

    goto :goto_11f

    :cond_11d
    const-string p2, "Fallback Icon"

    :goto_11f
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " | "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 505
    iget-boolean p2, v0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$ExtractedResult;->fromOemString:Z

    if-eqz p2, :cond_12e

    const-string p2, "OEM Str"

    goto :goto_130

    :cond_12e
    const-string p2, "Catalog"

    :goto_130
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$ExtractedResult;->sourceNote:Ljava/lang/String;

    return-object v0
.end method

.method private getAppResources(Landroid/content/pm/PackageManager;Ljava/lang/String;)Landroid/content/res/Resources;
    .registers 5

    const/4 v0, 0x0

    if-eqz p2, :cond_2b

    .line 510
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_2b

    .line 511
    :cond_a
    iget-object v1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->resCache:Ljava/util/Map;

    invoke-interface {v1, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b

    .line 512
    iget-object p1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->resCache:Ljava/util/Map;

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/res/Resources;

    return-object p1

    .line 515
    :cond_1b
    :try_start_1b
    invoke-virtual {p1, p2}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object p1

    .line 516
    iget-object v1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->resCache:Ljava/util/Map;

    invoke-interface {v1, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_24
    .catch Ljava/lang/Throwable; {:try_start_1b .. :try_end_24} :catch_25

    return-object p1

    .line 519
    :catch_25
    iget-object p1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->resCache:Ljava/util/Map;

    invoke-interface {p1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0

    :cond_2b
    :goto_2b
    return-object v0
.end method

.method private initPresets()V
    .registers 12

    .line 328
    iget-object v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->fixedPresets:Ljava/util/List;

    new-instance v10, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;

    const-string v2, "Cobalt Cyan"

    const v3, -0x11f9f2e6

    const v4, -0x2befe2d0

    const v5, -0x77c74208

    const v6, -0xc74208

    const v7, -0x70504

    const v8, -0x822c04

    const/16 v9, 0x10

    move-object v1, v10

    invoke-direct/range {v1 .. v9}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;-><init>(Ljava/lang/String;IIIIIII)V

    invoke-interface {v0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 329
    iget-object v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->fixedPresets:Ljava/util/List;

    new-instance v10, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;

    const-string v2, "Amber Sunset"

    const v3, -0x11e7f4fc

    const v4, -0x2bd5ecf9

    const v5, -0x770a61f5

    const v6, -0x75ac8

    const/16 v7, -0x415

    const v8, -0x32cb3

    const/16 v9, 0x12

    move-object v1, v10

    invoke-direct/range {v1 .. v9}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;-><init>(Ljava/lang/String;IIIIIII)V

    invoke-interface {v0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 330
    iget-object v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->fixedPresets:Ljava/util/List;

    new-instance v10, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;

    const-string v2, "Emerald EV"

    const v3, -0x11fbebf0

    const v4, -0x2bf7dde4

    const v5, -0x77ef467f

    const v6, -0xef467f

    const v7, -0x13020b

    const v8, -0x911849

    const/16 v9, 0x10

    move-object v1, v10

    invoke-direct/range {v1 .. v9}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;-><init>(Ljava/lang/String;IIIIIII)V

    invoke-interface {v0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 331
    iget-object v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->fixedPresets:Ljava/util/List;

    new-instance v10, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;

    const-string v2, "Crimson Sport"

    const v3, -0x11e8f9f7

    const v4, -0x2bd9f4f0

    const v5, -0x7710bbbc

    const v6, -0x10bbbc

    const v7, -0x10d0e

    const v8, -0x35a5b

    const/16 v9, 0xc

    move-object v1, v10

    invoke-direct/range {v1 .. v9}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;-><init>(Ljava/lang/String;IIIIIII)V

    invoke-interface {v0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 332
    iget-object v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->fixedPresets:Ljava/util/List;

    new-instance v10, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;

    const-string v2, "Violet Neon"

    const v3, -0x11f2f8e6

    const v4, -0x2be5f0ce

    const v5, -0x7757aa09

    const v6, -0x57aa09

    const v7, -0x50a01

    const v8, -0x274b02

    const/16 v9, 0x14

    move-object v1, v10

    invoke-direct/range {v1 .. v9}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;-><init>(Ljava/lang/String;IIIIIII)V

    invoke-interface {v0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 333
    iget-object v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->fixedPresets:Ljava/util/List;

    new-instance v10, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;

    const-string v2, "Stealth Mono"

    const v3, -0x11f6f4f2

    const v4, -0x2bebe7e1

    const v5, -0x776b5c48

    const v6, -0x1d1710

    const/4 v7, -0x1

    const v8, -0x6b5c48

    const/16 v9, 0xa

    move-object v1, v10

    invoke-direct/range {v1 .. v9}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;-><init>(Ljava/lang/String;IIIIIII)V

    invoke-interface {v0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private launchEntry(Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;Ljava/lang/String;)V
    .registers 12

    .line 627
    iget-object v0, p1, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;->stockCatalogId:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_f

    .line 628
    iget-object v0, p1, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;->stockCatalogId:Ljava/lang/String;

    invoke-static {v0}, Lcom/gen5w/launcher/action/StockMenuCatalog;->findPresetItem(Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    move-result-object v0

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    .line 631
    :goto_10
    iget-boolean v1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->forceRootAm:Z

    if-eqz v1, :cond_40

    if-eqz v0, :cond_40

    iget-object v1, v0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->mode:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    sget-object v2, Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;->CLIMATE_SMART:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    if-eq v1, v2, :cond_40

    .line 632
    iget-object p1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->launchLogView:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Launching "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " via [ROOT am]..."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 633
    new-instance p1, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$8;

    invoke-direct {p1, p0, p2}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$8;-><init>(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->triggerViaRoot(Lcom/gen5w/launcher/ipc/SwitcherClient$SimpleCallback;)V

    return-void

    .line 642
    :cond_40
    iget-boolean v1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->forceRootAm:Z

    if-eqz v1, :cond_b8

    iget-object v1, p1, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;->targetPkg:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_b8

    iget-object v1, p1, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;->targetCls:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_b8

    .line 643
    iget-object v0, p1, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;->targetCls:Ljava/lang/String;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_73

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p1, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;->targetPkg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;->targetCls:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_71
    move-object v3, v0

    goto :goto_76

    :cond_73
    iget-object v0, p1, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;->targetCls:Ljava/lang/String;

    goto :goto_71

    .line 644
    :goto_76
    iget-object v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->launchLogView:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Launching "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " via [ROOT am] "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;->targetPkg:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "..."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v1, "start"

    .line 645
    iget-object v2, p1, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;->targetPkg:Ljava/lang/String;

    const-string v4, ""

    const-string v5, ""

    const-string v6, ""

    const-string v7, ""

    new-instance v8, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$9;

    invoke-direct {v8, p0, p2}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$9;-><init>(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;Ljava/lang/String;)V

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/ipc/SwitcherClient;->runRootAmAsync(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/SwitcherClient$SimpleCallback;)V

    return-void

    :cond_b8
    if-eqz v0, :cond_c3

    .line 657
    invoke-virtual {p0}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/gen5w/launcher/action/AppLauncher;->launchStockItem(Landroid/content/Context;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;)Z

    move-result v0

    goto :goto_d5

    .line 659
    :cond_c3
    invoke-virtual {p0}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p1, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;->targetPkg:Ljava/lang/String;

    iget-object v3, p1, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;->targetCls:Ljava/lang/String;

    const-string v4, ""

    const-string v5, ""

    const-string v6, ""

    invoke-static/range {v1 .. v6}, Lcom/gen5w/launcher/action/AppLauncher;->launchComponentOrPackage(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 661
    :goto_d5
    iget-object v1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->launchLogView:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " -> [AUTO] "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v0, :cond_fa

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Launched "

    :goto_ed
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;->targetPkg:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_102

    :cond_fa
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unavailable: "

    goto :goto_ed

    :goto_102
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-nez v0, :cond_12b

    .line 663
    invoke-virtual {p0}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->getContext()Landroid/content/Context;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " not available on this device"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_12b
    return-void
.end method

.method private static makeToolbarBtn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;
    .registers 3

    .line 668
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 669
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p0, -0x1

    .line 670
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 671
    sget-object p0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p0, 0x0

    const/high16 p1, 0x41500000    # 13.0f

    .line 672
    invoke-virtual {v0, p0, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 p0, 0x8

    const/16 p1, 0xc

    .line 673
    invoke-virtual {v0, p1, p0, p1, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    const/4 p0, 0x1

    .line 674
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setSingleLine(Z)V

    return-object v0
.end method

.method private static marginRight(I)Landroid/widget/LinearLayout$LayoutParams;
    .registers 3

    .line 679
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 681
    iput p0, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    return-object v0
.end method

.method private resolveCurrentPalette()Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;
    .registers 12

    .line 344
    iget v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->paletteIdx:I

    if-nez v0, :cond_a6

    iget-object v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->activeThemePack:Lcom/gen5w/launcher/model/ThemePack;

    if-eqz v0, :cond_a6

    .line 345
    iget-object v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->activeThemePack:Lcom/gen5w/launcher/model/ThemePack;

    iget-object v0, v0, Lcom/gen5w/launcher/model/ThemePack;->tokens:Lcom/gen5w/launcher/model/ThemeTokens;

    if-eqz v0, :cond_16

    iget-object v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->activeThemePack:Lcom/gen5w/launcher/model/ThemePack;

    iget-object v0, v0, Lcom/gen5w/launcher/model/ThemePack;->tokens:Lcom/gen5w/launcher/model/ThemeTokens;

    iget v0, v0, Lcom/gen5w/launcher/model/ThemeTokens;->accentColor:I

    move v8, v0

    goto :goto_1c

    :cond_16
    const v0, -0xc74208

    const v8, -0xc74208

    .line 346
    :goto_1c
    iget-object v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->activeThemePack:Lcom/gen5w/launcher/model/ThemePack;

    iget-object v0, v0, Lcom/gen5w/launcher/model/ThemePack;->background:Lcom/gen5w/launcher/model/BackgroundSpec;

    if-eqz v0, :cond_29

    iget-object v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->activeThemePack:Lcom/gen5w/launcher/model/ThemePack;

    iget-object v0, v0, Lcom/gen5w/launcher/model/ThemePack;->background:Lcom/gen5w/launcher/model/BackgroundSpec;

    iget v0, v0, Lcom/gen5w/launcher/model/BackgroundSpec;->primaryColor:I

    goto :goto_2c

    :cond_29
    const v0, -0xf8f3ec

    :goto_2c
    const v1, 0xffffff

    and-int/2addr v0, v1

    const/high16 v2, -0x12000000

    or-int v3, v0, v2

    .line 348
    iget-object v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->activeThemePack:Lcom/gen5w/launcher/model/ThemePack;

    iget-object v0, v0, Lcom/gen5w/launcher/model/ThemePack;->background:Lcom/gen5w/launcher/model/BackgroundSpec;

    if-eqz v0, :cond_41

    iget-object v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->activeThemePack:Lcom/gen5w/launcher/model/ThemePack;

    iget-object v0, v0, Lcom/gen5w/launcher/model/ThemePack;->background:Lcom/gen5w/launcher/model/BackgroundSpec;

    iget v0, v0, Lcom/gen5w/launcher/model/BackgroundSpec;->secondaryColor:I

    goto :goto_44

    :cond_41
    const v0, -0xf0dfc8

    :goto_44
    and-int/2addr v0, v1

    const/high16 v2, -0x2c000000

    or-int v4, v0, v2

    and-int v0, v8, v1

    const/high16 v1, -0x78000000

    or-int v5, v0, v1

    .line 351
    iget-object v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->activeThemePack:Lcom/gen5w/launcher/model/ThemePack;

    iget-object v0, v0, Lcom/gen5w/launcher/model/ThemePack;->tokens:Lcom/gen5w/launcher/model/ThemeTokens;

    if-eqz v0, :cond_69

    const/16 v0, 0x8

    const/16 v1, 0x1a

    iget-object v2, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->activeThemePack:Lcom/gen5w/launcher/model/ThemePack;

    iget-object v2, v2, Lcom/gen5w/launcher/model/ThemePack;->tokens:Lcom/gen5w/launcher/model/ThemeTokens;

    iget v2, v2, Lcom/gen5w/launcher/model/ThemeTokens;->cornerRadiusPx:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    move v9, v0

    goto :goto_6d

    :cond_69
    const/16 v0, 0x10

    const/16 v9, 0x10

    .line 352
    :goto_6d
    iget-object v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->activeThemePack:Lcom/gen5w/launcher/model/ThemePack;

    iget-object v0, v0, Lcom/gen5w/launcher/model/ThemePack;->name:Ljava/lang/String;

    if-eqz v0, :cond_83

    iget-object v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->activeThemePack:Lcom/gen5w/launcher/model/ThemePack;

    iget-object v0, v0, Lcom/gen5w/launcher/model/ThemePack;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7e

    goto :goto_83

    :cond_7e
    iget-object v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->activeThemePack:Lcom/gen5w/launcher/model/ThemePack;

    iget-object v0, v0, Lcom/gen5w/launcher/model/ThemePack;->name:Ljava/lang/String;

    goto :goto_85

    :cond_83
    :goto_83
    const-string v0, "ThemePack"

    .line 353
    :goto_85
    new-instance v10, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Auto ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v7, -0x70504

    move-object v1, v10

    move v6, v8

    invoke-direct/range {v1 .. v9}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;-><init>(Ljava/lang/String;IIIIIII)V

    return-object v10

    .line 355
    :cond_a6
    iget v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->paletteIdx:I

    if-nez v0, :cond_ac

    const/4 v0, 0x0

    goto :goto_bc

    :cond_ac
    iget-object v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->fixedPresets:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    iget v1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->paletteIdx:I

    add-int/lit8 v1, v1, -0x1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 356
    :goto_bc
    iget-object v1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->fixedPresets:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;

    return-object v0
.end method

.method private static stylePill(Landroid/view/View;IIFI)V
    .registers 6

    .line 686
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 687
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 688
    invoke-virtual {v0, p3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 689
    invoke-virtual {v0, p4, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 690
    invoke-virtual {p0, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private updateToolbarLabels(Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;)V
    .registers 7

    .line 360
    iget-object v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->sourceBtn:Landroid/widget/TextView;

    iget v1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->sourceMode:I

    if-nez v1, :cond_9

    const-string v1, "Source: Setup (15)"

    goto :goto_b

    :cond_9
    const-string v1, "Source: All Menus (15)"

    :goto_b
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 361
    iget-object v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->paletteBtn:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Palette: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 362
    iget-object v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->tintBtn:Landroid/widget/TextView;

    iget v1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->tintMode:I

    const/4 v2, 0x1

    if-nez v1, :cond_30

    const-string v1, "Icon: 3D Shaded"

    goto :goto_39

    .line 363
    :cond_30
    iget v1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->tintMode:I

    if-ne v1, v2, :cond_37

    const-string v1, "Icon: Flat SRC_IN"

    goto :goto_39

    :cond_37
    const-string v1, "Icon: Original OEM"

    .line 362
    :goto_39
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 364
    iget-object v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->cardStyleBtn:Landroid/widget/TextView;

    iget v1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->cardStyle:I

    if-nez v1, :cond_45

    const-string v1, "Card: Glass"

    goto :goto_4e

    .line 365
    :cond_45
    iget v1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->cardStyle:I

    if-ne v1, v2, :cond_4c

    const-string v1, "Card: Outline"

    goto :goto_4e

    :cond_4c
    const-string v1, "Card: Pill"

    .line 364
    :goto_4e
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 366
    iget-object v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->launchModeBtn:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->forceRootAm:Z

    if-eqz v1, :cond_5a

    const-string v1, "Launch: Force Root am"

    goto :goto_5c

    :cond_5a
    const-string v1, "Launch: Auto"

    :goto_5c
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 368
    iget-object v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->sourceBtn:Landroid/widget/TextView;

    const v1, -0xf3d2b8

    iget v2, p1, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;->accent:I

    const/4 v3, 0x2

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v0, v1, v2, v4, v3}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->stylePill(Landroid/view/View;IIFI)V

    .line 369
    iget-object v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->paletteBtn:Landroid/widget/TextView;

    iget v1, p1, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;->accent:I

    const v2, -0xecdcc8

    invoke-static {v0, v2, v1, v4, v3}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->stylePill(Landroid/view/View;IIFI)V

    .line 370
    iget-object v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->tintBtn:Landroid/widget/TextView;

    iget p1, p1, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;->accent:I

    invoke-static {v0, v2, p1, v4, v3}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->stylePill(Landroid/view/View;IIFI)V

    .line 371
    iget-object p1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->cardStyleBtn:Landroid/widget/TextView;

    const v0, -0xb8aa97

    invoke-static {p1, v2, v0, v4, v3}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->stylePill(Landroid/view/View;IIFI)V

    .line 372
    iget-object p1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->launchModeBtn:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->forceRootAm:Z

    if-eqz v1, :cond_8e

    const v2, -0xcee4b2

    :cond_8e
    iget-boolean v1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->forceRootAm:Z

    if-eqz v1, :cond_95

    const v0, -0x587406

    :cond_95
    invoke-static {p1, v2, v0, v4, v3}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->stylePill(Landroid/view/View;IIFI)V

    return-void
.end method


# virtual methods
.method reload()V
    .registers 18

    move-object/from16 v0, p0

    .line 376
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .line 377
    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->getContext()Landroid/content/Context;

    move-result-object v3

    .line 378
    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    .line 379
    invoke-direct/range {p0 .. p0}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->resolveCurrentPalette()Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;

    move-result-object v5

    .line 381
    iget v6, v5, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;->bgColor:I

    invoke-virtual {v0, v6}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->setBackgroundColor(I)V

    .line 382
    invoke-direct {v0, v5}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->updateToolbarLabels(Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;)V

    .line 383
    iget-object v6, v0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->gridHost:Landroid/widget/LinearLayout;

    invoke-virtual {v6}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 385
    iget v6, v0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->sourceMode:I

    if-nez v6, :cond_26

    sget-object v6, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->SETUP_ENTRIES:Ljava/util/List;

    goto :goto_28

    :cond_26
    sget-object v6, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->ALL_MENU_ENTRIES:Ljava/util/List;

    :goto_28
    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v11, v7

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    .line 391
    :goto_2e
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v12

    if-ge v7, v12, :cond_86

    .line 392
    rem-int/lit8 v12, v7, 0x5

    const/16 v13, 0xc

    if-nez v12, :cond_50

    .line 393
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 394
    invoke-virtual {v11, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 395
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v15, -0x1

    const/4 v8, -0x2

    invoke-direct {v14, v15, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 397
    iput v13, v14, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 398
    iget-object v8, v0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->gridHost:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v11, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 400
    :cond_50
    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;

    .line 401
    invoke-direct {v0, v4, v8}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->extractEntry(Landroid/content/pm/PackageManager;Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;)Lcom/gen5w/launcher/ThemedSettingsLabOverlay$ExtractedResult;

    move-result-object v14

    .line 402
    iget-boolean v15, v14, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$ExtractedResult;->fromOemDrawable:Z

    if-eqz v15, :cond_60

    add-int/lit8 v9, v9, 0x1

    .line 403
    :cond_60
    iget-boolean v15, v14, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$ExtractedResult;->fromOemString:Z

    if-eqz v15, :cond_66

    add-int/lit8 v10, v10, 0x1

    .line 405
    :cond_66
    invoke-direct {v0, v3, v8, v14, v5}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->buildTile(Landroid/content/Context;Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;Lcom/gen5w/launcher/ThemedSettingsLabOverlay$ExtractedResult;Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;)Landroid/view/View;

    move-result-object v8

    .line 406
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v15, 0x92

    const/high16 v13, 0x3f800000    # 1.0f

    move-object/from16 v16, v3

    const/4 v3, 0x0

    invoke-direct {v14, v3, v15, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/4 v13, 0x4

    if-ge v12, v13, :cond_7d

    const/16 v12, 0xc

    .line 408
    iput v12, v14, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 410
    :cond_7d
    invoke-virtual {v11, v8, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v7, v7, 0x1

    move-object/from16 v3, v16

    const/4 v8, 0x0

    goto :goto_2e

    .line 413
    :cond_86
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    sub-long v7, v3, v1

    .line 414
    iget v1, v0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->sourceMode:I

    if-nez v1, :cond_93

    const-string v1, "com.android.settings"

    goto :goto_95

    :cond_93
    const-string v1, "com.hkmc.system.app.homesetting"

    .line 415
    :goto_95
    iget-object v2, v0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->statsView:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Extracted "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " OEM icons & "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 416
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " OEM strings from "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " in "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " ms"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 415
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method updateActiveThemePack(Lcom/gen5w/launcher/model/ThemePack;)V
    .registers 2

    .line 337
    iput-object p1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->activeThemePack:Lcom/gen5w/launcher/model/ThemePack;

    .line 338
    iget p1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->paletteIdx:I

    if-nez p1, :cond_9

    .line 339
    invoke-virtual {p0}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->reload()V

    :cond_9
    return-void
.end method

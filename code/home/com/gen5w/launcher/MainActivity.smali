.class public final Lcom/gen5w/launcher/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"

# interfaces
.implements Lcom/gen5w/launcher/ipc/TelemetryModel$Listener;


# static fields
.field private static final PREFS:Ljava/lang/String; = "gen5w_launcher_prefs"

.field private static final PREF_BAR_PACK_DEFAULT:Ljava/lang/String; = "show_system_bar_pack_default"

.field private static final PREF_BAR_PACK_KEY:Ljava/lang/String; = "show_system_bar_pack_key"

.field private static final PREF_BG_OVERRIDE:Ljava/lang/String; = "bg_override"

.field private static final PREF_SHOW_BAR:Ljava/lang/String; = "show_system_bar"

.field private static final PREF_SOUND_MODE:Ljava/lang/String; = "sound_mode"

.field private static bootPaletteDone:Z

.field private static lastDriveMode:Ljava/lang/String;


# instance fields
.field private appDrawer:Lcom/gen5w/launcher/AppDrawerOverlay;

.field private appliedSystemBar:Z

.field private assets:Lcom/gen5w/launcher/render/AssetResolver;

.field private backgroundHost:Lcom/gen5w/launcher/render/BackgroundHostView;

.field private bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

.field private carControlDialog:Lcom/gen5w/launcher/CarControlOverlayDialog;

.field private currentPack:Lcom/gen5w/launcher/model/ThemePack;

.field private deadmanBanner:Landroid/widget/LinearLayout;

.field private deadmanText:Landroid/widget/TextView;

.field private engineAwaitingReply:Z

.field private engineLed:Lcom/gen5w/launcher/EngineRemote$Led;

.field private final engineNoReply:Ljava/lang/Runnable;

.field private engineOn:Z

.field private enginePanel:Lcom/gen5w/launcher/EngineRemote$Panel;

.field private final engineStateReceiver:Landroid/content/BroadcastReceiver;

.field private lastLayoutH:I

.field private lastLayoutW:I

.field private latestSwitcherStatus:Lcom/gen5w/launcher/ipc/SwitcherClient$Status;

.field private loadedPackChangeSeq:I

.field private final mainHandler:Landroid/os/Handler;

.field private mediaInfoReceiver:Landroid/content/BroadcastReceiver;

.field private packLayer:Landroid/widget/FrameLayout;

.field private final periodicTicker:Ljava/lang/Runnable;

.field private prefs:Landroid/content/SharedPreferences;

.field private recreatePending:Z

.field private resumed:Z

.field private rootFrame:Landroid/widget/FrameLayout;

.field private shortcutEditor:Landroid/widget/FrameLayout;

.field private showSystemBar:Z

.field private soundPlayer:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

.field private stockButtonsOverlay:Lcom/gen5w/launcher/StockButtonsOverlay;

.field private switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;

.field private final telemetry:Lcom/gen5w/launcher/ipc/TelemetryModel;

.field private themedSettingsLab:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 56
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 64
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/gen5w/launcher/MainActivity;->mainHandler:Landroid/os/Handler;

    .line 65
    new-instance v0, Lcom/gen5w/launcher/ipc/TelemetryModel;

    invoke-direct {v0}, Lcom/gen5w/launcher/ipc/TelemetryModel;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/MainActivity;->telemetry:Lcom/gen5w/launcher/ipc/TelemetryModel;

    const/4 v0, 0x1

    .line 72
    iput-boolean v0, p0, Lcom/gen5w/launcher/MainActivity;->showSystemBar:Z

    .line 73
    iput-boolean v0, p0, Lcom/gen5w/launcher/MainActivity;->appliedSystemBar:Z

    const/4 v0, 0x0

    .line 74
    iput-boolean v0, p0, Lcom/gen5w/launcher/MainActivity;->recreatePending:Z

    .line 92
    new-instance v1, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;

    invoke-direct {v1}, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;-><init>()V

    iput-object v1, p0, Lcom/gen5w/launcher/MainActivity;->latestSwitcherStatus:Lcom/gen5w/launcher/ipc/SwitcherClient$Status;

    .line 93
    iput v0, p0, Lcom/gen5w/launcher/MainActivity;->lastLayoutW:I

    .line 94
    iput v0, p0, Lcom/gen5w/launcher/MainActivity;->lastLayoutH:I

    const/4 v1, -0x1

    .line 95
    iput v1, p0, Lcom/gen5w/launcher/MainActivity;->loadedPackChangeSeq:I

    .line 96
    iput-boolean v0, p0, Lcom/gen5w/launcher/MainActivity;->resumed:Z

    .line 101
    iput-boolean v0, p0, Lcom/gen5w/launcher/MainActivity;->engineOn:Z

    .line 102
    iput-boolean v0, p0, Lcom/gen5w/launcher/MainActivity;->engineAwaitingReply:Z

    .line 103
    new-instance v0, Lcom/gen5w/launcher/MainActivity$1;

    invoke-direct {v0, p0}, Lcom/gen5w/launcher/MainActivity$1;-><init>(Lcom/gen5w/launcher/MainActivity;)V

    iput-object v0, p0, Lcom/gen5w/launcher/MainActivity;->engineNoReply:Ljava/lang/Runnable;

    .line 110
    new-instance v0, Lcom/gen5w/launcher/MainActivity$2;

    invoke-direct {v0, p0}, Lcom/gen5w/launcher/MainActivity$2;-><init>(Lcom/gen5w/launcher/MainActivity;)V

    iput-object v0, p0, Lcom/gen5w/launcher/MainActivity;->engineStateReceiver:Landroid/content/BroadcastReceiver;

    .line 125
    new-instance v0, Lcom/gen5w/launcher/MainActivity$3;

    invoke-direct {v0, p0}, Lcom/gen5w/launcher/MainActivity$3;-><init>(Lcom/gen5w/launcher/MainActivity;)V

    iput-object v0, p0, Lcom/gen5w/launcher/MainActivity;->periodicTicker:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lcom/gen5w/launcher/MainActivity;)Z
    .registers 1

    .line 56
    iget-boolean p0, p0, Lcom/gen5w/launcher/MainActivity;->engineAwaitingReply:Z

    return p0
.end method

.method static synthetic access$002(Lcom/gen5w/launcher/MainActivity;Z)Z
    .registers 2

    .line 56
    iput-boolean p1, p0, Lcom/gen5w/launcher/MainActivity;->engineAwaitingReply:Z

    return p1
.end method

.method static synthetic access$100(Lcom/gen5w/launcher/MainActivity;)Z
    .registers 1

    .line 56
    iget-boolean p0, p0, Lcom/gen5w/launcher/MainActivity;->engineOn:Z

    return p0
.end method

.method static synthetic access$1000(Lcom/gen5w/launcher/MainActivity;Ljava/lang/String;)V
    .registers 2

    .line 56
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/MainActivity;->applyDriveModePalette(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$102(Lcom/gen5w/launcher/MainActivity;Z)Z
    .registers 2

    .line 56
    iput-boolean p1, p0, Lcom/gen5w/launcher/MainActivity;->engineOn:Z

    return p1
.end method

.method static synthetic access$1100(Lcom/gen5w/launcher/MainActivity;)I
    .registers 1

    .line 56
    iget p0, p0, Lcom/gen5w/launcher/MainActivity;->lastLayoutW:I

    return p0
.end method

.method static synthetic access$1200(Lcom/gen5w/launcher/MainActivity;)I
    .registers 1

    .line 56
    iget p0, p0, Lcom/gen5w/launcher/MainActivity;->lastLayoutH:I

    return p0
.end method

.method static synthetic access$1300(Lcom/gen5w/launcher/MainActivity;II)V
    .registers 3

    .line 56
    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/MainActivity;->rebuildPackView(II)V

    return-void
.end method

.method static synthetic access$1400(Lcom/gen5w/launcher/MainActivity;Landroid/view/View;Lcom/gen5w/launcher/model/ActionSpec;)V
    .registers 3

    .line 56
    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/MainActivity;->handleWidgetAction(Landroid/view/View;Lcom/gen5w/launcher/model/ActionSpec;)V

    return-void
.end method

.method static synthetic access$1500(Lcom/gen5w/launcher/MainActivity;)Landroid/widget/FrameLayout;
    .registers 1

    .line 56
    iget-object p0, p0, Lcom/gen5w/launcher/MainActivity;->packLayer:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$1600(Lcom/gen5w/launcher/MainActivity;)Landroid/widget/FrameLayout;
    .registers 1

    .line 56
    iget-object p0, p0, Lcom/gen5w/launcher/MainActivity;->rootFrame:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$1700(Lcom/gen5w/launcher/MainActivity;)V
    .registers 1

    .line 56
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->syncHomeAnimationsAndOverlayState()V

    return-void
.end method

.method static synthetic access$1800(Lcom/gen5w/launcher/MainActivity;Z)V
    .registers 2

    .line 56
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/MainActivity;->closeShortcutEditor(Z)V

    return-void
.end method

.method static synthetic access$1900(Lcom/gen5w/launcher/MainActivity;)Lcom/gen5w/launcher/model/ThemePack;
    .registers 1

    .line 56
    iget-object p0, p0, Lcom/gen5w/launcher/MainActivity;->currentPack:Lcom/gen5w/launcher/model/ThemePack;

    return-object p0
.end method

.method static synthetic access$200(Lcom/gen5w/launcher/MainActivity;)Lcom/gen5w/launcher/EngineRemote$Led;
    .registers 1

    .line 56
    iget-object p0, p0, Lcom/gen5w/launcher/MainActivity;->engineLed:Lcom/gen5w/launcher/EngineRemote$Led;

    return-object p0
.end method

.method static synthetic access$2002(Lcom/gen5w/launcher/MainActivity;Z)Z
    .registers 2

    .line 56
    iput-boolean p1, p0, Lcom/gen5w/launcher/MainActivity;->recreatePending:Z

    return p1
.end method

.method static synthetic access$2100(Lcom/gen5w/launcher/MainActivity;)Lcom/gen5w/launcher/AppDrawerOverlay;
    .registers 1

    .line 56
    iget-object p0, p0, Lcom/gen5w/launcher/MainActivity;->appDrawer:Lcom/gen5w/launcher/AppDrawerOverlay;

    return-object p0
.end method

.method static synthetic access$2200(Lcom/gen5w/launcher/MainActivity;)V
    .registers 1

    .line 56
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->openCarControlOverlay()V

    return-void
.end method

.method static synthetic access$2300(Lcom/gen5w/launcher/MainActivity;)V
    .registers 1

    .line 56
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->openThemedSettingsLabOverlay()V

    return-void
.end method

.method static synthetic access$2400(Lcom/gen5w/launcher/MainActivity;)Landroid/content/SharedPreferences;
    .registers 1

    .line 56
    iget-object p0, p0, Lcom/gen5w/launcher/MainActivity;->prefs:Landroid/content/SharedPreferences;

    return-object p0
.end method

.method static synthetic access$2500(Lcom/gen5w/launcher/MainActivity;)V
    .registers 1

    .line 56
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->reloadThemePack()V

    return-void
.end method

.method static synthetic access$2600(Lcom/gen5w/launcher/MainActivity;)Lcom/gen5w/launcher/SwitcherOverlayDialog;
    .registers 1

    .line 56
    iget-object p0, p0, Lcom/gen5w/launcher/MainActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;

    return-object p0
.end method

.method static synthetic access$2700(Lcom/gen5w/launcher/MainActivity;)Lcom/gen5w/launcher/ipc/SwitcherClient$Status;
    .registers 1

    .line 56
    iget-object p0, p0, Lcom/gen5w/launcher/MainActivity;->latestSwitcherStatus:Lcom/gen5w/launcher/ipc/SwitcherClient$Status;

    return-object p0
.end method

.method static synthetic access$2702(Lcom/gen5w/launcher/MainActivity;Lcom/gen5w/launcher/ipc/SwitcherClient$Status;)Lcom/gen5w/launcher/ipc/SwitcherClient$Status;
    .registers 2

    .line 56
    iput-object p1, p0, Lcom/gen5w/launcher/MainActivity;->latestSwitcherStatus:Lcom/gen5w/launcher/ipc/SwitcherClient$Status;

    return-object p1
.end method

.method static synthetic access$2800(Lcom/gen5w/launcher/MainActivity;)Lcom/gen5w/launcher/ipc/TelemetryModel;
    .registers 1

    .line 56
    iget-object p0, p0, Lcom/gen5w/launcher/MainActivity;->telemetry:Lcom/gen5w/launcher/ipc/TelemetryModel;

    return-object p0
.end method

.method static synthetic access$2900(Lcom/gen5w/launcher/MainActivity;)V
    .registers 1

    .line 56
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->openStockTesterOverlay()V

    return-void
.end method

.method static synthetic access$300(Lcom/gen5w/launcher/MainActivity;)Lcom/gen5w/launcher/EngineRemote$Panel;
    .registers 1

    .line 56
    iget-object p0, p0, Lcom/gen5w/launcher/MainActivity;->enginePanel:Lcom/gen5w/launcher/EngineRemote$Panel;

    return-object p0
.end method

.method static synthetic access$3000(Lcom/gen5w/launcher/MainActivity;)Lcom/gen5w/launcher/StockButtonsOverlay;
    .registers 1

    .line 56
    iget-object p0, p0, Lcom/gen5w/launcher/MainActivity;->stockButtonsOverlay:Lcom/gen5w/launcher/StockButtonsOverlay;

    return-object p0
.end method

.method static synthetic access$3100(Lcom/gen5w/launcher/MainActivity;)Lcom/gen5w/launcher/ThemedSettingsLabOverlay;
    .registers 1

    .line 56
    iget-object p0, p0, Lcom/gen5w/launcher/MainActivity;->themedSettingsLab:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    return-object p0
.end method

.method static synthetic access$3200(Lcom/gen5w/launcher/MainActivity;)Lcom/gen5w/launcher/CarControlOverlayDialog;
    .registers 1

    .line 56
    iget-object p0, p0, Lcom/gen5w/launcher/MainActivity;->carControlDialog:Lcom/gen5w/launcher/CarControlOverlayDialog;

    return-object p0
.end method

.method static synthetic access$3300(Lcom/gen5w/launcher/MainActivity;Lcom/gen5w/launcher/ipc/SwitcherClient$Status;)V
    .registers 2

    .line 56
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/MainActivity;->updateDeadmanBanner(Lcom/gen5w/launcher/ipc/SwitcherClient$Status;)V

    return-void
.end method

.method static synthetic access$3400(Lcom/gen5w/launcher/MainActivity;)Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;
    .registers 1

    .line 56
    iget-object p0, p0, Lcom/gen5w/launcher/MainActivity;->soundPlayer:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    return-object p0
.end method

.method static synthetic access$400(Lcom/gen5w/launcher/MainActivity;)Ljava/lang/Runnable;
    .registers 1

    .line 56
    iget-object p0, p0, Lcom/gen5w/launcher/MainActivity;->engineNoReply:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$500(Lcom/gen5w/launcher/MainActivity;)Landroid/os/Handler;
    .registers 1

    .line 56
    iget-object p0, p0, Lcom/gen5w/launcher/MainActivity;->mainHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$600(Lcom/gen5w/launcher/MainActivity;)Z
    .registers 1

    .line 56
    iget-boolean p0, p0, Lcom/gen5w/launcher/MainActivity;->resumed:Z

    return p0
.end method

.method static synthetic access$700(Lcom/gen5w/launcher/MainActivity;)Lcom/gen5w/launcher/render/LayoutEngine$Bindings;
    .registers 1

    .line 56
    iget-object p0, p0, Lcom/gen5w/launcher/MainActivity;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    return-object p0
.end method

.method static synthetic access$800(Lcom/gen5w/launcher/MainActivity;Ljava/lang/String;)V
    .registers 2

    .line 56
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/MainActivity;->pollSwitcher(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$900()Z
    .registers 1

    .line 56
    invoke-static {}, Lcom/gen5w/launcher/MainActivity;->wantLiveEq()Z

    move-result v0

    return v0
.end method

.method private addEngineLed(II)V
    .registers 7

    return-void
.end method

.method private applyBackgroundSpec()V
    .registers 4

    .line 366
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->backgroundHost:Lcom/gen5w/launcher/render/BackgroundHostView;

    if-eqz v0, :cond_2c

    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->currentPack:Lcom/gen5w/launcher/model/ThemePack;

    if-eqz v0, :cond_2c

    .line 367
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->backgroundHost:Lcom/gen5w/launcher/render/BackgroundHostView;

    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->currentPack:Lcom/gen5w/launcher/model/ThemePack;

    iget-object v1, v1, Lcom/gen5w/launcher/model/ThemePack;->background:Lcom/gen5w/launcher/model/BackgroundSpec;

    iget-object v2, p0, Lcom/gen5w/launcher/MainActivity;->assets:Lcom/gen5w/launcher/render/AssetResolver;

    invoke-virtual {v0, v1, v2}, Lcom/gen5w/launcher/render/BackgroundHostView;->setSpec(Lcom/gen5w/launcher/model/BackgroundSpec;Lcom/gen5w/launcher/render/AssetResolver;)V

    .line 368
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->backgroundHost:Lcom/gen5w/launcher/render/BackgroundHostView;

    iget-boolean v1, p0, Lcom/gen5w/launcher/MainActivity;->resumed:Z

    if-eqz v1, :cond_28

    const-string v1, "none"

    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->resolveActiveOverlayName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_26

    goto :goto_28

    :cond_26
    const/4 v1, 0x0

    goto :goto_29

    :cond_28
    :goto_28
    const/4 v1, 0x1

    :goto_29
    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/render/BackgroundHostView;->setPaused(Z)V

    :cond_2c
    return-void
.end method

.method private applyDriveModePalette(Ljava/lang/String;)V
    .registers 2

    # KM: in place, without a new activity (KmMode)
    invoke-static {p0, p1}, Lcom/gen5w/launcher/render/KmMode;->apply(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method private applySystemBarMode()V
    .registers 6

    .line 839
    invoke-virtual {p0}, Lcom/gen5w/launcher/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 840
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    .line 841
    iget-boolean v2, p0, Lcom/gen5w/launcher/MainActivity;->showSystemBar:Z

    const/16 v3, 0x500

    const/4 v4, 0x0

    if-eqz v2, :cond_1b

    const/16 v2, 0x800

    .line 842
    invoke-virtual {v0, v2}, Landroid/view/Window;->addFlags(I)V

    .line 843
    invoke-virtual {v0, v3}, Landroid/view/Window;->clearFlags(I)V

    .line 846
    invoke-virtual {v1, v4}, Landroid/view/View;->setSystemUiVisibility(I)V

    goto :goto_29

    :cond_1b
    const v2, 0x10800

    .line 851
    invoke-virtual {v0, v2}, Landroid/view/Window;->clearFlags(I)V

    .line 854
    invoke-virtual {v0, v3}, Landroid/view/Window;->addFlags(I)V

    const/16 v0, 0x404

    .line 857
    invoke-virtual {v1, v0}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 861
    :goto_29
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->rootFrame:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_37

    .line 862
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->rootFrame:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v4, v4, v4, v4}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 863
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->rootFrame:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->requestLayout()V

    :cond_37
    return-void
.end method

.method private buildDeadmanBanner()V
    .registers 8

    .line 1137
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/gen5w/launcher/MainActivity;->deadmanBanner:Landroid/widget/LinearLayout;

    .line 1138
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->deadmanBanner:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1139
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->deadmanBanner:Landroid/widget/LinearLayout;

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1140
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->deadmanBanner:Landroid/widget/LinearLayout;

    const/16 v2, 0x18

    const/16 v3, 0xe

    invoke-virtual {v0, v2, v3, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1141
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->deadmanBanner:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1143
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v2, -0xfe3ebf8

    .line 1144
    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v2, 0x41900000    # 18.0f

    .line 1145
    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v2, 0x3

    const v4, -0xa61f5

    .line 1146
    invoke-virtual {v0, v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1147
    iget-object v2, p0, Lcom/gen5w/launcher/MainActivity;->deadmanBanner:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1149
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/gen5w/launcher/MainActivity;->deadmanText:Landroid/widget/TextView;

    .line 1150
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->deadmanText:Landroid/widget/TextView;

    const v2, -0x21976

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1151
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->deadmanText:Landroid/widget/TextView;

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1152
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->deadmanText:Landroid/widget/TextView;

    const/high16 v2, 0x41a80000    # 21.0f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1153
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->deadmanBanner:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/gen5w/launcher/MainActivity;->deadmanText:Landroid/widget/TextView;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v4, v1, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v0, "CONFIRM CUSTOM HOME"

    const v2, -0xfa6997

    const v4, -0xcb2c67

    .line 1156
    invoke-direct {p0, v0, v2, v4}, Lcom/gen5w/launcher/MainActivity;->makeBannerBtn(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    .line 1157
    new-instance v2, Lcom/gen5w/launcher/MainActivity$22;

    invoke-direct {v2, p0}, Lcom/gen5w/launcher/MainActivity$22;-><init>(Lcom/gen5w/launcher/MainActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1164
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1166
    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1167
    iget-object v3, p0, Lcom/gen5w/launcher/MainActivity;->deadmanBanner:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v0, "REVERT TO STOCK"

    const v2, -0x46e3e4

    const v3, -0x78e8f

    .line 1169
    invoke-direct {p0, v0, v2, v3}, Lcom/gen5w/launcher/MainActivity;->makeBannerBtn(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    .line 1170
    new-instance v2, Lcom/gen5w/launcher/MainActivity$23;

    invoke-direct {v2, p0}, Lcom/gen5w/launcher/MainActivity$23;-><init>(Lcom/gen5w/launcher/MainActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1177
    iget-object v2, p0, Lcom/gen5w/launcher/MainActivity;->deadmanBanner:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1179
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    const/16 v3, 0x50

    invoke-direct {v0, v2, v5, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/16 v2, 0x1c

    const/16 v3, 0x14

    .line 1181
    invoke-virtual {v0, v2, v1, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 1182
    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->rootFrame:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/gen5w/launcher/MainActivity;->deadmanBanner:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private closeOverlays()Z
    .registers 5

    .line 1084
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->appDrawer:Lcom/gen5w/launcher/AppDrawerOverlay;

    const/4 v1, 0x1

    const/16 v2, 0x8

    if-eqz v0, :cond_16

    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->appDrawer:Lcom/gen5w/launcher/AppDrawerOverlay;

    invoke-virtual {v0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getVisibility()I

    move-result v0

    if-nez v0, :cond_16

    .line 1085
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->appDrawer:Lcom/gen5w/launcher/AppDrawerOverlay;

    invoke-virtual {v0, v2}, Lcom/gen5w/launcher/AppDrawerOverlay;->setVisibility(I)V

    const/4 v0, 0x1

    goto :goto_17

    :cond_16
    const/4 v0, 0x0

    .line 1088
    :goto_17
    iget-object v3, p0, Lcom/gen5w/launcher/MainActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;

    if-eqz v3, :cond_29

    iget-object v3, p0, Lcom/gen5w/launcher/MainActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;

    invoke-virtual {v3}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->getVisibility()I

    move-result v3

    if-nez v3, :cond_29

    .line 1089
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;

    invoke-virtual {v0, v2}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->setVisibility(I)V

    const/4 v0, 0x1

    .line 1092
    :cond_29
    iget-object v3, p0, Lcom/gen5w/launcher/MainActivity;->stockButtonsOverlay:Lcom/gen5w/launcher/StockButtonsOverlay;

    if-eqz v3, :cond_3b

    iget-object v3, p0, Lcom/gen5w/launcher/MainActivity;->stockButtonsOverlay:Lcom/gen5w/launcher/StockButtonsOverlay;

    invoke-virtual {v3}, Lcom/gen5w/launcher/StockButtonsOverlay;->getVisibility()I

    move-result v3

    if-nez v3, :cond_3b

    .line 1093
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->stockButtonsOverlay:Lcom/gen5w/launcher/StockButtonsOverlay;

    invoke-virtual {v0, v2}, Lcom/gen5w/launcher/StockButtonsOverlay;->setVisibility(I)V

    const/4 v0, 0x1

    .line 1096
    :cond_3b
    iget-object v3, p0, Lcom/gen5w/launcher/MainActivity;->carControlDialog:Lcom/gen5w/launcher/CarControlOverlayDialog;

    if-eqz v3, :cond_4d

    iget-object v3, p0, Lcom/gen5w/launcher/MainActivity;->carControlDialog:Lcom/gen5w/launcher/CarControlOverlayDialog;

    invoke-virtual {v3}, Lcom/gen5w/launcher/CarControlOverlayDialog;->getVisibility()I

    move-result v3

    if-nez v3, :cond_4d

    .line 1097
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->carControlDialog:Lcom/gen5w/launcher/CarControlOverlayDialog;

    invoke-virtual {v0, v2}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setVisibility(I)V

    const/4 v0, 0x1

    .line 1100
    :cond_4d
    iget-object v3, p0, Lcom/gen5w/launcher/MainActivity;->themedSettingsLab:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    if-eqz v3, :cond_5f

    iget-object v3, p0, Lcom/gen5w/launcher/MainActivity;->themedSettingsLab:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    invoke-virtual {v3}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->getVisibility()I

    move-result v3

    if-nez v3, :cond_5f

    .line 1101
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->themedSettingsLab:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    invoke-virtual {v0, v2}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->setVisibility(I)V

    const/4 v0, 0x1

    .line 1104
    :cond_5f
    iget-object v3, p0, Lcom/gen5w/launcher/MainActivity;->enginePanel:Lcom/gen5w/launcher/EngineRemote$Panel;

    if-eqz v3, :cond_71

    iget-object v3, p0, Lcom/gen5w/launcher/MainActivity;->enginePanel:Lcom/gen5w/launcher/EngineRemote$Panel;

    invoke-virtual {v3}, Lcom/gen5w/launcher/EngineRemote$Panel;->getVisibility()I

    move-result v3

    if-nez v3, :cond_71

    .line 1105
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->enginePanel:Lcom/gen5w/launcher/EngineRemote$Panel;

    invoke-virtual {v0, v2}, Lcom/gen5w/launcher/EngineRemote$Panel;->setVisibility(I)V

    const/4 v0, 0x1

    :cond_71
    if-eqz v0, :cond_76

    .line 1109
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->syncHomeAnimationsAndOverlayState()V

    :cond_76
    return v0
.end method

.method private closeShortcutEditor(Z)V
    .registers 4

    .line 681
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->shortcutEditor:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_e

    .line 682
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->rootFrame:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->shortcutEditor:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    const/4 v0, 0x0

    .line 683
    iput-object v0, p0, Lcom/gen5w/launcher/MainActivity;->shortcutEditor:Landroid/widget/FrameLayout;

    :cond_e
    if-eqz p1, :cond_13

    .line 686
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->requestWindowModeRecreate()V

    :cond_13
    return-void
.end method

.method private cycleBackgroundMode()V
    .registers 4

    .line 536
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->currentPack:Lcom/gen5w/launcher/model/ThemePack;

    iget-object v0, v0, Lcom/gen5w/launcher/model/ThemePack;->background:Lcom/gen5w/launcher/model/BackgroundSpec;

    iget-object v0, v0, Lcom/gen5w/launcher/model/BackgroundSpec;->type:Ljava/lang/String;

    const-string v1, "animated_aurora"

    .line 538
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    const-string v0, "animated_grid"

    goto :goto_3f

    :cond_11
    const-string v1, "animated_grid"

    .line 539
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1c

    const-string v0, "animated_mesh"

    goto :goto_3f

    :cond_1c
    const-string v1, "animated_mesh"

    .line 540
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_27

    const-string v0, "animated_frames"

    goto :goto_3f

    :cond_27
    const-string v1, "animated_frames"

    .line 541
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_32

    const-string v0, "gradient"

    goto :goto_3f

    :cond_32
    const-string v1, "gradient"

    .line 542
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3d

    const-string v0, "solid"

    goto :goto_3f

    :cond_3d
    const-string v0, "animated_aurora"

    :goto_3f
    const-string v1, "animated_frames"

    .line 545
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5b

    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->currentPack:Lcom/gen5w/launcher/model/ThemePack;

    iget-object v1, v1, Lcom/gen5w/launcher/model/ThemePack;->background:Lcom/gen5w/launcher/model/BackgroundSpec;

    iget-object v1, v1, Lcom/gen5w/launcher/model/BackgroundSpec;->framesDir:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_5b

    .line 546
    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->currentPack:Lcom/gen5w/launcher/model/ThemePack;

    iget-object v1, v1, Lcom/gen5w/launcher/model/ThemePack;->background:Lcom/gen5w/launcher/model/BackgroundSpec;

    const-string v2, "anim/wave"

    iput-object v2, v1, Lcom/gen5w/launcher/model/BackgroundSpec;->framesDir:Ljava/lang/String;

    .line 548
    :cond_5b
    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->currentPack:Lcom/gen5w/launcher/model/ThemePack;

    iget-object v1, v1, Lcom/gen5w/launcher/model/ThemePack;->background:Lcom/gen5w/launcher/model/BackgroundSpec;

    iput-object v0, v1, Lcom/gen5w/launcher/model/BackgroundSpec;->type:Ljava/lang/String;

    .line 549
    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "bg_override"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 550
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->applyBackgroundSpec()V

    .line 551
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Backdrop: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private cycleThemePalette()V
    .registers 6

    .line 555
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->currentPack:Lcom/gen5w/launcher/model/ThemePack;

    if-eqz v0, :cond_34

    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->currentPack:Lcom/gen5w/launcher/model/ThemePack;

    iget v0, v0, Lcom/gen5w/launcher/model/ThemePack;->paletteCount:I

    const/4 v1, 0x1

    if-gt v0, v1, :cond_c

    goto :goto_34

    .line 558
    :cond_c
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->currentPack:Lcom/gen5w/launcher/model/ThemePack;

    iget v0, v0, Lcom/gen5w/launcher/model/ThemePack;->paletteIndex:I

    add-int/2addr v0, v1

    iget-object v2, p0, Lcom/gen5w/launcher/MainActivity;->currentPack:Lcom/gen5w/launcher/model/ThemePack;

    iget v2, v2, Lcom/gen5w/launcher/model/ThemePack;->paletteCount:I

    rem-int/2addr v0, v2

    .line 559
    iget-object v2, p0, Lcom/gen5w/launcher/MainActivity;->packLayer:Landroid/widget/FrameLayout;

    const/4 v3, 0x0

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/MainActivity;->paletteAccent(I)I

    move-result v0

    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->isMoving()Z

    move-result v4

    xor-int/2addr v1, v4

    invoke-static {v2, v3, v0, v1}, Lcom/gen5w/launcher/render/TransformTransition;->capture(Landroid/view/View;Ljava/lang/String;IZ)V

    .line 560
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->currentPack:Lcom/gen5w/launcher/model/ThemePack;

    iget-object v0, v0, Lcom/gen5w/launcher/model/ThemePack;->id:Ljava/lang/String;

    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->currentPack:Lcom/gen5w/launcher/model/ThemePack;

    iget v1, v1, Lcom/gen5w/launcher/model/ThemePack;->paletteCount:I

    invoke-static {v0, v1}, Lcom/gen5w/launcher/model/ThemePalettes;->cycle(Ljava/lang/String;I)I

    .line 561
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->requestWindowModeRecreate()V

    return-void

    :cond_34
    :goto_34
    return-void
.end method

.method private dispatchCarCommand(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    if-eqz p1, :cond_7d

    .line 1039
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_7d

    .line 1042
    :cond_d
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string v0, "media_center"

    .line 1043
    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3f

    const-string v0, "Gen5WMedia"

    .line 1044
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "media_center source="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->currentSource()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " playing="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1045
    invoke-static {}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->isPlayingNow()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1044
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3f
    const-string v0, "media_center"

    .line 1047
    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_60

    const-string v0, "bt"

    invoke-static {}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->currentSource()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_60

    .line 1048
    invoke-static {}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->isPlayingNow()Z

    move-result p1

    invoke-static {p1}, Lcom/gen5w/launcher/ipc/BtAvrcp;->togglePlayPause(Z)Z

    move-result p1

    if-eqz p1, :cond_5e

    return-void

    :cond_5e
    const-string p1, "volume_mute_toggle"

    .line 1053
    :cond_60
    invoke-static {p1}, Lcom/gen5w/launcher/ipc/CarPlayFix;->handleCenter(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_67

    return-void

    :cond_67
    invoke-static {p1}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->resolveCarCommand(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p2, :cond_70

    const-string p2, ""

    goto :goto_74

    .line 1054
    :cond_70
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 1055
    :goto_74
    new-instance v0, Lcom/gen5w/launcher/MainActivity$20;

    invoke-direct {v0, p0}, Lcom/gen5w/launcher/MainActivity$20;-><init>(Lcom/gen5w/launcher/MainActivity;)V

    invoke-static {p1, p2, v0}, Lcom/gen5w/launcher/ipc/SwitcherClient;->sendCarCommandAsync(Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/SwitcherClient$SimpleCallback;)V

    return-void

    :cond_7d
    :goto_7d
    return-void
.end method

.method private driveModePaletteIndex(Ljava/lang/String;)I
    .registers 3

    invoke-static {p0, p1}, Lcom/gen5w/launcher/render/KmMode;->index(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method private editorChip(Ljava/lang/String;ZI)Landroid/widget/TextView;
    .registers 7

    .line 700
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 701
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 p1, 0x11

    .line 702
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    const/4 p1, 0x1

    .line 703
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/4 p1, 0x0

    const/high16 v1, 0x41c00000    # 24.0f

    .line 704
    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    if-eqz p2, :cond_1d

    const v1, -0xf4f2ee

    goto :goto_20

    :cond_1d
    const v1, -0x1a1610

    .line 705
    :goto_20
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v1, 0x8

    const/16 v2, 0x12

    .line 706
    invoke-virtual {v0, v2, v1, v2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 707
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v2, 0x41800000    # 16.0f

    .line 708
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-eqz p2, :cond_38

    move v2, p3

    goto :goto_3b

    :cond_38
    const v2, -0xe1dcd4

    .line 709
    :goto_3b
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/4 v2, 0x2

    if-eqz p2, :cond_42

    goto :goto_45

    :cond_42
    const p3, -0xc6beb2

    .line 710
    :goto_45
    invoke-virtual {v1, v2, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 711
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 712
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSoundEffectsEnabled(Z)V

    return-object v0
.end method

.method private editorChipLp(I)Landroid/widget/LinearLayout$LayoutParams;
    .registers 4

    .line 717
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v1, 0x40

    invoke-direct {v0, p1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 p1, 0x6

    .line 718
    invoke-virtual {v0, p1, p1, p1, p1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    return-object v0
.end method

.method private editorLabel(Ljava/lang/String;)Landroid/widget/TextView;
    .registers 5

    .line 691
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 692
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, -0x655b4e

    .line 693
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p1, 0x0

    const/high16 v1, 0x41b00000    # 22.0f

    .line 694
    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    const/4 p1, 0x4

    const/16 v1, 0x16

    const/16 v2, 0x8

    .line 695
    invoke-virtual {v0, p1, v1, p1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0
.end method

.method private handleWidgetAction(Landroid/view/View;Lcom/gen5w/launcher/model/ActionSpec;)V
    .registers 5

    .line 429
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->soundPlayer:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->playClick(Landroid/view/View;)V

    if-nez p2, :cond_8

    return-void

    .line 433
    :cond_8
    invoke-static {p0, p2}, Lcom/gen5w/launcher/render/SeasonMode;->handle(Landroid/app/Activity;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    return-void

    :cond_f
    iget-object p1, p2, Lcom/gen5w/launcher/model/ActionSpec;->type:Ljava/lang/String;

    const-string v0, "open_car_controls"

    .line 434
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_234

    const-string v0, "preset"

    .line 435
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2d

    const-string v0, "car_controls_popup"

    iget-object v1, p2, Lcom/gen5w/launcher/model/ActionSpec;->cmd:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2d

    goto/16 :goto_234

    :cond_2d
    const-string v0, "edit_shortcut"

    .line 437
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3c

    .line 438
    iget-object p1, p2, Lcom/gen5w/launcher/model/ActionSpec;->cmd:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/gen5w/launcher/MainActivity;->openShortcutEditor(Ljava/lang/String;)V

    goto/16 :goto_237

    :cond_3c
    const-string v0, "cycle_palette"

    .line 439
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_49

    .line 440
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->cycleThemePalette()V

    goto/16 :goto_237

    :cond_49
    const-string v0, "car_cmd"

    .line 441
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5a

    .line 442
    iget-object p1, p2, Lcom/gen5w/launcher/model/ActionSpec;->cmd:Ljava/lang/String;

    iget-object p2, p2, Lcom/gen5w/launcher/model/ActionSpec;->extraVal:Ljava/lang/String;

    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/MainActivity;->dispatchCarCommand(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_237

    :cond_5a
    const-string v0, "preset"

    .line 443
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_89

    iget-object v0, p2, Lcom/gen5w/launcher/model/ActionSpec;->cmd:Ljava/lang/String;

    if-eqz v0, :cond_89

    iget-object v0, p2, Lcom/gen5w/launcher/model/ActionSpec;->cmd:Ljava/lang/String;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 444
    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "car_cmd:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_89

    .line 445
    iget-object p1, p2, Lcom/gen5w/launcher/model/ActionSpec;->cmd:Ljava/lang/String;

    const-string v0, "car_cmd:"

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    iget-object p2, p2, Lcom/gen5w/launcher/model/ActionSpec;->extraVal:Ljava/lang/String;

    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/MainActivity;->dispatchCarCommand(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_237

    :cond_89
    const-string v0, "preset"

    .line 446
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_230

    const-string v0, "launch"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_230

    const-string v0, "launch_climate"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_230

    const-string v0, "launch_projection"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_230

    const-string v0, "broadcast"

    .line 447
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_230

    const-string v0, "root_broadcast"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_230

    const-string v0, "root_start"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_230

    const-string v0, "root_service"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_cb

    goto/16 :goto_230

    :cond_cb
    const-string v0, "goto_page"

    .line 449
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e0

    .line 450
    iget-object p1, p0, Lcom/gen5w/launcher/MainActivity;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    if-eqz p1, :cond_237

    .line 451
    iget-object p1, p0, Lcom/gen5w/launcher/MainActivity;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    iget-object p2, p2, Lcom/gen5w/launcher/model/ActionSpec;->cmd:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->navigateToPage(Ljava/lang/String;)Z

    goto/16 :goto_237

    :cond_e0
    const-string v0, "open_drawer"

    .line 453
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_22c

    const-string v0, "open_all_apps"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f2

    goto/16 :goto_22c

    :cond_f2
    const-string v0, "home_chooser"

    .line 455
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_101

    const-string p1, "PROMPT_CHOOSER"

    .line 457
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/MainActivity;->pollSwitcher(Ljava/lang/String;)V

    goto/16 :goto_237

    :cond_101
    const-string v0, "open_switcher"

    .line 458
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10e

    .line 459
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->openSwitcherOverlay()V

    goto/16 :goto_237

    :cond_10e
    const-string v0, "open_themes"

    .line 460
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_228

    const-string v0, "open_theme_store"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_120

    goto/16 :goto_228

    :cond_120
    const-string v0, "open_themes"

    .line 464
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13c

    const-string p1, "store"

    .line 465
    iget-object p2, p2, Lcom/gen5w/launcher/model/ActionSpec;->cmd:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_135

    const-string p1, "store"

    goto :goto_137

    :cond_135
    const-string p1, "installed"

    :goto_137
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/MainActivity;->openThemeManagerActivity(Ljava/lang/String;)V

    goto/16 :goto_237

    :cond_13c
    const-string v0, "open_theme_store"

    .line 468
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14b

    const-string p1, "store"

    .line 469
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/MainActivity;->openThemeManagerActivity(Ljava/lang/String;)V

    goto/16 :goto_237

    :cond_14b
    const-string v0, "open_stock_tester"

    .line 470
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_158

    .line 471
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->openStockTesterOverlay()V

    goto/16 :goto_237

    :cond_158
    const-string v0, "switcher_cmd"

    .line 472
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_167

    .line 473
    iget-object p1, p2, Lcom/gen5w/launcher/model/ActionSpec;->cmd:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/gen5w/launcher/MainActivity;->pollSwitcher(Ljava/lang/String;)V

    goto/16 :goto_237

    :cond_167
    const-string p2, "toggle_bar"

    .line 474
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const/4 v0, 0x1

    if-eqz p2, :cond_18b

    .line 475
    iget-boolean p1, p0, Lcom/gen5w/launcher/MainActivity;->showSystemBar:Z

    xor-int/2addr p1, v0

    iput-boolean p1, p0, Lcom/gen5w/launcher/MainActivity;->showSystemBar:Z

    .line 476
    iget-boolean p1, p0, Lcom/gen5w/launcher/MainActivity;->showSystemBar:Z

    invoke-direct {p0, p1}, Lcom/gen5w/launcher/MainActivity;->persistBarChoice(Z)V

    .line 477
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->applySystemBarMode()V

    .line 478
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->syncQuickToggleLabels()V

    .line 479
    iget-boolean p1, p0, Lcom/gen5w/launcher/MainActivity;->showSystemBar:Z

    iget-boolean p2, p0, Lcom/gen5w/launcher/MainActivity;->appliedSystemBar:Z

    if-eq p1, p2, :cond_237

    .line 480
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->requestWindowModeRecreate()V

    goto/16 :goto_237

    :cond_18b
    const-string p2, "cycle_sound"

    .line 482
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1cc

    .line 483
    iget-object p1, p0, Lcom/gen5w/launcher/MainActivity;->soundPlayer:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    invoke-virtual {p1}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->cycleMode()Ljava/lang/String;

    move-result-object p1

    .line 484
    iget-object p2, p0, Lcom/gen5w/launcher/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v0, "sound_mode"

    invoke-interface {p2, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 485
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->syncQuickToggleLabels()V

    .line 486
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Click audio: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/gen5w/launcher/MainActivity;->soundPlayer:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    invoke-virtual {p2}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->getModeDisplayLabel()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto/16 :goto_237

    :cond_1cc
    const-string p2, "toggle_bg"

    .line 487
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1d8

    .line 488
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->cycleBackgroundMode()V

    goto :goto_237

    :cond_1d8
    const-string p2, "launch_stock"

    .line 489
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_224

    const-string p2, "launch_stock_home"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1e9

    goto :goto_224

    :cond_1e9
    const-string p2, "reload_pack"

    .line 491
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1f5

    .line 492
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->reloadThemePack()V

    goto :goto_237

    :cond_1f5
    const-string p2, "engine_toggle"

    .line 493
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_218

    const-string p1, "on"

    .line 494
    iget-boolean p2, p0, Lcom/gen5w/launcher/MainActivity;->engineOn:Z

    xor-int/2addr p2, v0

    invoke-static {p0, p1, p2}, Lcom/gen5w/launcher/EngineRemote;->sendBool(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 495
    iput-boolean v0, p0, Lcom/gen5w/launcher/MainActivity;->engineAwaitingReply:Z

    .line 496
    iget-object p1, p0, Lcom/gen5w/launcher/MainActivity;->mainHandler:Landroid/os/Handler;

    iget-object p2, p0, Lcom/gen5w/launcher/MainActivity;->engineNoReply:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 497
    iget-object p1, p0, Lcom/gen5w/launcher/MainActivity;->mainHandler:Landroid/os/Handler;

    iget-object p2, p0, Lcom/gen5w/launcher/MainActivity;->engineNoReply:Ljava/lang/Runnable;

    const-wide/16 v0, 0x5dc

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_237

    :cond_218
    const-string p2, "engine_settings"

    .line 498
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_237

    .line 499
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->openEnginePanel()V

    goto :goto_237

    .line 490
    :cond_224
    :goto_224
    invoke-static {p0}, Lcom/gen5w/launcher/action/AppLauncher;->launchStockHome(Landroid/content/Context;)Z

    goto :goto_237

    .line 463
    :cond_228
    :goto_228
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->openSwitcherOverlay()V

    goto :goto_237

    .line 454
    :cond_22c
    :goto_22c
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->openAppDrawer()V

    goto :goto_237

    .line 448
    :cond_230
    :goto_230
    invoke-static {p0, p2}, Lcom/gen5w/launcher/action/AppLauncher;->launchAction(Landroid/content/Context;Lcom/gen5w/launcher/model/ActionSpec;)Z

    goto :goto_237

    .line 436
    :cond_234
    :goto_234
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->openCarControlOverlay()V

    :cond_237
    :goto_237
    return-void
.end method

.method private isMoving()Z
    .registers 4

    const/4 v0, 0x0

    .line 761
    :try_start_1
    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->telemetry:Lcom/gen5w/launcher/ipc/TelemetryModel;

    invoke-virtual {v1}, Lcom/gen5w/launcher/ipc/TelemetryModel;->getLatest()Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;

    move-result-object v1

    const-string v2, "speed"

    invoke-virtual {v1, v2}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1e

    .line 762
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1
    :try_end_17
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_17} :catch_1f

    const/high16 v2, 0x40400000    # 3.0f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_1e

    const/4 v0, 0x1

    :cond_1e
    return v0

    :catch_1f
    return v0
.end method

.method private loadPackFromPrefs()V
    .registers 4

    .line 354
    invoke-static {p0}, Lcom/gen5w/launcher/render/ThemePackManager;->getPackChangeSeq(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/MainActivity;->loadedPackChangeSeq:I

    .line 355
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "theme_pack_source"

    const-string v2, "auto"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 356
    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ThemePackLoader;->load(Landroid/content/Context;Ljava/lang/String;)Lcom/gen5w/launcher/model/ThemePack;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/MainActivity;->currentPack:Lcom/gen5w/launcher/model/ThemePack;

    .line 357
    new-instance v0, Lcom/gen5w/launcher/render/AssetResolver;

    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->currentPack:Lcom/gen5w/launcher/model/ThemePack;

    iget-object v1, v1, Lcom/gen5w/launcher/model/ThemePack;->baseDir:Ljava/lang/String;

    invoke-direct {v0, p0, v1}, Lcom/gen5w/launcher/render/AssetResolver;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/gen5w/launcher/MainActivity;->assets:Lcom/gen5w/launcher/render/AssetResolver;

    .line 358
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->syncTelemetryExtraKeys()V

    .line 359
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "bg_override"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 360
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3a

    .line 361
    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->currentPack:Lcom/gen5w/launcher/model/ThemePack;

    iget-object v1, v1, Lcom/gen5w/launcher/model/ThemePack;->background:Lcom/gen5w/launcher/model/BackgroundSpec;

    iput-object v0, v1, Lcom/gen5w/launcher/model/BackgroundSpec;->type:Ljava/lang/String;

    :cond_3a
    return-void
.end method

.method private makeBannerBtn(Ljava/lang/String;II)Landroid/widget/TextView;
    .registers 6

    .line 1199
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1200
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, -0x1

    .line 1201
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1202
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p1, 0x0

    const/high16 v1, 0x41980000    # 19.0f

    .line 1203
    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 p1, 0xc

    const/16 v1, 0x16

    .line 1204
    invoke-virtual {v0, v1, p1, v1, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1205
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1206
    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 p2, 0x41400000    # 12.0f

    .line 1207
    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 p2, 0x2

    .line 1208
    invoke-virtual {p1, p2, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1209
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private openAppDrawer()V
    .registers 5

    .line 868
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->appDrawer:Lcom/gen5w/launcher/AppDrawerOverlay;

    if-nez v0, :cond_20

    .line 869
    new-instance v0, Lcom/gen5w/launcher/AppDrawerOverlay;

    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->soundPlayer:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    new-instance v2, Lcom/gen5w/launcher/MainActivity$15;

    invoke-direct {v2, p0}, Lcom/gen5w/launcher/MainActivity$15;-><init>(Lcom/gen5w/launcher/MainActivity;)V

    invoke-direct {v0, p0, v1, v2}, Lcom/gen5w/launcher/AppDrawerOverlay;-><init>(Landroid/content/Context;Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;Lcom/gen5w/launcher/AppDrawerOverlay$Listener;)V

    iput-object v0, p0, Lcom/gen5w/launcher/MainActivity;->appDrawer:Lcom/gen5w/launcher/AppDrawerOverlay;

    .line 894
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->rootFrame:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->appDrawer:Lcom/gen5w/launcher/AppDrawerOverlay;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_25

    .line 897
    :cond_20
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->appDrawer:Lcom/gen5w/launcher/AppDrawerOverlay;

    invoke-virtual {v0}, Lcom/gen5w/launcher/AppDrawerOverlay;->reload()V

    .line 899
    :goto_25
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->appDrawer:Lcom/gen5w/launcher/AppDrawerOverlay;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/AppDrawerOverlay;->setVisibility(I)V

    .line 900
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->appDrawer:Lcom/gen5w/launcher/AppDrawerOverlay;

    invoke-virtual {v0}, Lcom/gen5w/launcher/AppDrawerOverlay;->bringToFront()V

    .line 901
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->syncHomeAnimationsAndOverlayState()V

    return-void
.end method

.method private openCarControlOverlay()V
    .registers 5

    .line 1013
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->carControlDialog:Lcom/gen5w/launcher/CarControlOverlayDialog;

    if-nez v0, :cond_1f

    .line 1014
    new-instance v0, Lcom/gen5w/launcher/CarControlOverlayDialog;

    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->soundPlayer:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    new-instance v2, Lcom/gen5w/launcher/MainActivity$19;

    invoke-direct {v2, p0}, Lcom/gen5w/launcher/MainActivity$19;-><init>(Lcom/gen5w/launcher/MainActivity;)V

    invoke-direct {v0, p0, v1, v2}, Lcom/gen5w/launcher/CarControlOverlayDialog;-><init>(Landroid/content/Context;Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;Lcom/gen5w/launcher/CarControlOverlayDialog$Listener;)V

    iput-object v0, p0, Lcom/gen5w/launcher/MainActivity;->carControlDialog:Lcom/gen5w/launcher/CarControlOverlayDialog;

    .line 1028
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->rootFrame:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->carControlDialog:Lcom/gen5w/launcher/CarControlOverlayDialog;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1031
    :cond_1f
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->carControlDialog:Lcom/gen5w/launcher/CarControlOverlayDialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setVisibility(I)V

    .line 1032
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->carControlDialog:Lcom/gen5w/launcher/CarControlOverlayDialog;

    invoke-virtual {v0}, Lcom/gen5w/launcher/CarControlOverlayDialog;->bringToFront()V

    .line 1033
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->syncHomeAnimationsAndOverlayState()V

    .line 1034
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->carControlDialog:Lcom/gen5w/launcher/CarControlOverlayDialog;

    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->telemetry:Lcom/gen5w/launcher/ipc/TelemetryModel;

    invoke-virtual {v1}, Lcom/gen5w/launcher/ipc/TelemetryModel;->getLatest()Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/CarControlOverlayDialog;->update(Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)V

    .line 1035
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->telemetry:Lcom/gen5w/launcher/ipc/TelemetryModel;

    invoke-virtual {v0}, Lcom/gen5w/launcher/ipc/TelemetryModel;->requestImmediateRefresh()V

    return-void
.end method

.method private openEnginePanel()V
    .registers 5

    .line 519
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->enginePanel:Lcom/gen5w/launcher/EngineRemote$Panel;

    if-eqz v0, :cond_b

    .line 520
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->rootFrame:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->enginePanel:Lcom/gen5w/launcher/EngineRemote$Panel;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 522
    :cond_b
    new-instance v0, Lcom/gen5w/launcher/EngineRemote$Panel;

    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->currentPack:Lcom/gen5w/launcher/model/ThemePack;

    iget v1, v1, Lcom/gen5w/launcher/model/ThemePack;->paletteIndex:I

    invoke-direct {p0, v1}, Lcom/gen5w/launcher/MainActivity;->paletteAccent(I)I

    move-result v1

    new-instance v2, Lcom/gen5w/launcher/MainActivity$8;

    invoke-direct {v2, p0}, Lcom/gen5w/launcher/MainActivity$8;-><init>(Lcom/gen5w/launcher/MainActivity;)V

    invoke-direct {v0, p0, v1, v2}, Lcom/gen5w/launcher/EngineRemote$Panel;-><init>(Landroid/content/Context;ILjava/lang/Runnable;)V

    iput-object v0, p0, Lcom/gen5w/launcher/MainActivity;->enginePanel:Lcom/gen5w/launcher/EngineRemote$Panel;

    .line 528
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->rootFrame:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->enginePanel:Lcom/gen5w/launcher/EngineRemote$Panel;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 530
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->enginePanel:Lcom/gen5w/launcher/EngineRemote$Panel;

    invoke-virtual {v0}, Lcom/gen5w/launcher/EngineRemote$Panel;->bringToFront()V

    .line 531
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->syncHomeAnimationsAndOverlayState()V

    .line 532
    invoke-static {p0}, Lcom/gen5w/launcher/EngineRemote;->query(Landroid/content/Context;)V

    return-void
.end method

.method private openShortcutEditor(Ljava/lang/String;)V
    .registers 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 571
    iget-object v2, v0, Lcom/gen5w/launcher/MainActivity;->currentPack:Lcom/gen5w/launcher/model/ThemePack;

    if-eqz v2, :cond_1ed

    iget-object v2, v0, Lcom/gen5w/launcher/MainActivity;->currentPack:Lcom/gen5w/launcher/model/ThemePack;

    iget-object v2, v2, Lcom/gen5w/launcher/model/ThemePack;->shortcutSlotIds:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1ed

    iget-object v2, v0, Lcom/gen5w/launcher/MainActivity;->shortcutEditor:Landroid/widget/FrameLayout;

    if-eqz v2, :cond_18

    goto/16 :goto_1ed

    .line 574
    :cond_18
    invoke-direct/range {p0 .. p0}, Lcom/gen5w/launcher/MainActivity;->isMoving()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_29

    const-string v1, "\uc815\ucc28 \uc911\uc5d0\ub9cc \uc20f\ucef7\uc744 \ud3b8\uc9d1\ud560 \uc218 \uc788\uc5b4\uc694"

    .line 575
    invoke-static {v0, v1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    return-void

    .line 578
    :cond_29
    iget-object v2, v0, Lcom/gen5w/launcher/MainActivity;->currentPack:Lcom/gen5w/launcher/model/ThemePack;

    iget-object v2, v2, Lcom/gen5w/launcher/model/ThemePack;->shortcutSlotIds:Ljava/util/List;

    .line 579
    invoke-interface {v2, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v4

    const/4 v5, 0x1

    add-int/2addr v4, v5

    .line 580
    iget-object v6, v0, Lcom/gen5w/launcher/MainActivity;->currentPack:Lcom/gen5w/launcher/model/ThemePack;

    iget-object v6, v6, Lcom/gen5w/launcher/model/ThemePack;->shortcutAssigned:Ljava/util/Map;

    invoke-interface {v6, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 581
    iget-object v7, v0, Lcom/gen5w/launcher/MainActivity;->currentPack:Lcom/gen5w/launcher/model/ThemePack;

    iget v7, v7, Lcom/gen5w/launcher/model/ThemePack;->paletteIndex:I

    invoke-direct {v0, v7}, Lcom/gen5w/launcher/MainActivity;->paletteAccent(I)I

    move-result v7

    .line 583
    new-instance v8, Landroid/widget/FrameLayout;

    invoke-direct {v8, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v8, v0, Lcom/gen5w/launcher/MainActivity;->shortcutEditor:Landroid/widget/FrameLayout;

    .line 584
    iget-object v8, v0, Lcom/gen5w/launcher/MainActivity;->shortcutEditor:Landroid/widget/FrameLayout;

    const/high16 v9, -0x34000000    # -3.3554432E7f

    invoke-virtual {v8, v9}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 585
    iget-object v8, v0, Lcom/gen5w/launcher/MainActivity;->shortcutEditor:Landroid/widget/FrameLayout;

    invoke-virtual {v8, v5}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 586
    iget-object v8, v0, Lcom/gen5w/launcher/MainActivity;->shortcutEditor:Landroid/widget/FrameLayout;

    new-instance v9, Lcom/gen5w/launcher/MainActivity$9;

    invoke-direct {v9, v0}, Lcom/gen5w/launcher/MainActivity$9;-><init>(Lcom/gen5w/launcher/MainActivity;)V

    invoke-virtual {v8, v9}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 592
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 593
    invoke-virtual {v8, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v9, 0x12

    const/16 v10, 0x24

    .line 594
    invoke-virtual {v8, v10, v9, v10, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 595
    new-instance v9, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v9}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v10, -0xfefece8

    .line 596
    invoke-virtual {v9, v10}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v10, 0x41e00000    # 28.0f

    .line 597
    invoke-virtual {v9, v10}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v10, 0x2

    .line 598
    invoke-virtual {v9, v10, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 599
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 600
    invoke-virtual {v8, v5}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 602
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 603
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "\ubc88 \uc20f\ucef7 \ud3b8\uc9d1"

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v9, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v4, -0x1

    .line 604
    invoke-virtual {v9, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v10, 0x42080000    # 34.0f

    .line 605
    invoke-virtual {v9, v3, v10}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 606
    sget-object v10, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 607
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v9, "\uc790\ub9ac \ubc14\uafb8\uae30 (\ub204\ub978 \uce78\uacfc \uc704\uce58 \uad50\uccb4)"

    .line 609
    invoke-direct {v0, v9}, Lcom/gen5w/launcher/MainActivity;->editorLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 610
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v10, 0x0

    .line 611
    :goto_c4
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v11

    if-ge v10, v11, :cond_f2

    .line 612
    invoke-interface {v2, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 613
    invoke-virtual {v11, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    add-int/lit8 v10, v10, 0x1

    .line 614
    invoke-static {v10}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v13

    invoke-direct {v0, v13, v12, v7}, Lcom/gen5w/launcher/MainActivity;->editorChip(Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v13

    if-nez v12, :cond_e8

    .line 616
    new-instance v12, Lcom/gen5w/launcher/MainActivity$10;

    invoke-direct {v12, v0, v1, v11}, Lcom/gen5w/launcher/MainActivity$10;-><init>(Lcom/gen5w/launcher/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v13, v12}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_e8
    const/16 v11, 0x5a

    .line 624
    invoke-direct {v0, v11}, Lcom/gen5w/launcher/MainActivity;->editorChipLp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v9, v13, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_c4

    .line 626
    :cond_f2
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v9, "\ub2e4\ub978 \uc20f\ucef7\uc73c\ub85c \uad50\uccb4"

    .line 628
    invoke-direct {v0, v9}, Lcom/gen5w/launcher/MainActivity;->editorLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 629
    new-instance v9, Landroid/widget/GridLayout;

    invoke-direct {v9, v0}, Landroid/widget/GridLayout;-><init>(Landroid/content/Context;)V

    const/4 v10, 0x5

    .line 630
    invoke-virtual {v9, v10}, Landroid/widget/GridLayout;->setColumnCount(I)V

    .line 631
    iget-object v10, v0, Lcom/gen5w/launcher/MainActivity;->currentPack:Lcom/gen5w/launcher/model/ThemePack;

    iget-object v10, v10, Lcom/gen5w/launcher/model/ThemePack;->shortcutOptions:Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_10f
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_195

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/gen5w/launcher/model/ShortcutSlots$Option;

    const-string v12, ""

    .line 633
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_121
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_161

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    .line 634
    iget-object v15, v11, Lcom/gen5w/launcher/model/ShortcutSlots$Option;->id:Ljava/lang/String;

    iget-object v4, v0, Lcom/gen5w/launcher/MainActivity;->currentPack:Lcom/gen5w/launcher/model/ThemePack;

    iget-object v4, v4, Lcom/gen5w/launcher/model/ThemePack;->shortcutAssigned:Ljava/util/Map;

    invoke-interface {v4, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v15, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_15f

    invoke-virtual {v14, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_15f

    .line 635
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "  ("

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v2, v14}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v12

    add-int/2addr v12, v5

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, ")"

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    move-object v12, v4

    :cond_15f
    const/4 v4, -0x1

    goto :goto_121

    .line 638
    :cond_161
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v13, v11, Lcom/gen5w/launcher/model/ShortcutSlots$Option;->title:Ljava/lang/String;

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v12, v11, Lcom/gen5w/launcher/model/ShortcutSlots$Option;->id:Ljava/lang/String;

    invoke-virtual {v12, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    invoke-direct {v0, v4, v12, v7}, Lcom/gen5w/launcher/MainActivity;->editorChip(Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v4

    .line 639
    new-instance v12, Lcom/gen5w/launcher/MainActivity$11;

    invoke-direct {v12, v0, v11, v6, v1}, Lcom/gen5w/launcher/MainActivity$11;-><init>(Lcom/gen5w/launcher/MainActivity;Lcom/gen5w/launcher/model/ShortcutSlots$Option;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v4, v12}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/16 v11, 0x12c

    .line 648
    invoke-direct {v0, v11}, Lcom/gen5w/launcher/MainActivity;->editorChipLp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    new-instance v12, Landroid/widget/GridLayout$LayoutParams;

    invoke-direct {v12, v11}, Landroid/widget/GridLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$MarginLayoutParams;)V

    invoke-virtual {v9, v4, v12}, Landroid/widget/GridLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v4, -0x1

    goto/16 :goto_10f

    .line 650
    :cond_195
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 652
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x5

    .line 653
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const-string v2, "\uae30\ubcf8 \ubc30\uce58\ub85c"

    .line 654
    invoke-direct {v0, v2, v3, v7}, Lcom/gen5w/launcher/MainActivity;->editorChip(Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v2

    .line 655
    new-instance v3, Lcom/gen5w/launcher/MainActivity$12;

    invoke-direct {v3, v0}, Lcom/gen5w/launcher/MainActivity$12;-><init>(Lcom/gen5w/launcher/MainActivity;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string v3, "\ub2eb\uae30"

    .line 662
    invoke-direct {v0, v3, v5, v7}, Lcom/gen5w/launcher/MainActivity;->editorChip(Ljava/lang/String;ZI)Landroid/widget/TextView;

    move-result-object v3

    .line 663
    new-instance v4, Lcom/gen5w/launcher/MainActivity$13;

    invoke-direct {v4, v0}, Lcom/gen5w/launcher/MainActivity$13;-><init>(Lcom/gen5w/launcher/MainActivity;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/16 v4, 0xdc

    .line 669
    invoke-direct {v0, v4}, Lcom/gen5w/launcher/MainActivity;->editorChipLp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v2, 0xa0

    .line 670
    invoke-direct {v0, v2}, Lcom/gen5w/launcher/MainActivity;->editorChipLp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 671
    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 673
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v2, 0x11

    const/4 v3, -0x2

    invoke-direct {v1, v3, v3, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 675
    iget-object v2, v0, Lcom/gen5w/launcher/MainActivity;->shortcutEditor:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v8, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 676
    iget-object v1, v0, Lcom/gen5w/launcher/MainActivity;->rootFrame:Landroid/widget/FrameLayout;

    iget-object v2, v0, Lcom/gen5w/launcher/MainActivity;->shortcutEditor:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    :cond_1ed
    :goto_1ed
    return-void
.end method

.method private openStockTesterOverlay()V
    .registers 5

    .line 963
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->stockButtonsOverlay:Lcom/gen5w/launcher/StockButtonsOverlay;

    if-nez v0, :cond_20

    .line 964
    new-instance v0, Lcom/gen5w/launcher/StockButtonsOverlay;

    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->soundPlayer:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    new-instance v2, Lcom/gen5w/launcher/MainActivity$17;

    invoke-direct {v2, p0}, Lcom/gen5w/launcher/MainActivity$17;-><init>(Lcom/gen5w/launcher/MainActivity;)V

    invoke-direct {v0, p0, v1, v2}, Lcom/gen5w/launcher/StockButtonsOverlay;-><init>(Landroid/content/Context;Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;Lcom/gen5w/launcher/StockButtonsOverlay$Listener;)V

    iput-object v0, p0, Lcom/gen5w/launcher/MainActivity;->stockButtonsOverlay:Lcom/gen5w/launcher/StockButtonsOverlay;

    .line 981
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->rootFrame:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->stockButtonsOverlay:Lcom/gen5w/launcher/StockButtonsOverlay;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_25

    .line 984
    :cond_20
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->stockButtonsOverlay:Lcom/gen5w/launcher/StockButtonsOverlay;

    invoke-virtual {v0}, Lcom/gen5w/launcher/StockButtonsOverlay;->reload()V

    .line 986
    :goto_25
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->stockButtonsOverlay:Lcom/gen5w/launcher/StockButtonsOverlay;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/StockButtonsOverlay;->setVisibility(I)V

    .line 987
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->stockButtonsOverlay:Lcom/gen5w/launcher/StockButtonsOverlay;

    invoke-virtual {v0}, Lcom/gen5w/launcher/StockButtonsOverlay;->bringToFront()V

    .line 988
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->syncHomeAnimationsAndOverlayState()V

    return-void
.end method

.method private openSwitcherOverlay()V
    .registers 5

    .line 905
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;

    if-nez v0, :cond_1f

    .line 906
    new-instance v0, Lcom/gen5w/launcher/SwitcherOverlayDialog;

    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->soundPlayer:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    new-instance v2, Lcom/gen5w/launcher/MainActivity$16;

    invoke-direct {v2, p0}, Lcom/gen5w/launcher/MainActivity$16;-><init>(Lcom/gen5w/launcher/MainActivity;)V

    invoke-direct {v0, p0, v1, v2}, Lcom/gen5w/launcher/SwitcherOverlayDialog;-><init>(Landroid/content/Context;Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;Lcom/gen5w/launcher/SwitcherOverlayDialog$Actions;)V

    iput-object v0, p0, Lcom/gen5w/launcher/MainActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;

    .line 953
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->rootFrame:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 956
    :cond_1f
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->setVisibility(I)V

    .line 957
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;

    invoke-virtual {v0}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->bringToFront()V

    .line 958
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;

    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->latestSwitcherStatus:Lcom/gen5w/launcher/ipc/SwitcherClient$Status;

    iget-object v2, p0, Lcom/gen5w/launcher/MainActivity;->telemetry:Lcom/gen5w/launcher/ipc/TelemetryModel;

    invoke-virtual {v2}, Lcom/gen5w/launcher/ipc/TelemetryModel;->getLatest()Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->update(Lcom/gen5w/launcher/ipc/SwitcherClient$Status;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)V

    .line 959
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->syncHomeAnimationsAndOverlayState()V

    return-void
.end method

.method private openThemeManagerActivity(Ljava/lang/String;)V
    .registers 5

    .line 1071
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/gen5w/launcher/ThemeManagerActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "tab"

    const-string v2, "store"

    .line 1073
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_14

    const-string p1, "store"

    goto :goto_16

    :cond_14
    const-string p1, "installed"

    .line 1072
    :goto_16
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1076
    invoke-virtual {p0, v0}, Lcom/gen5w/launcher/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_1c
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_1c} :catch_1d

    goto :goto_3b

    :catch_1d
    move-exception p1

    .line 1078
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unable to open Themes: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_3b
    return-void
.end method

.method private openThemedSettingsLabOverlay()V
    .registers 5

    .line 992
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->themedSettingsLab:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    if-nez v0, :cond_1f

    .line 993
    new-instance v0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->soundPlayer:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    new-instance v2, Lcom/gen5w/launcher/MainActivity$18;

    invoke-direct {v2, p0}, Lcom/gen5w/launcher/MainActivity$18;-><init>(Lcom/gen5w/launcher/MainActivity;)V

    invoke-direct {v0, p0, v1, v2}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;-><init>(Landroid/content/Context;Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;Lcom/gen5w/launcher/ThemedSettingsLabOverlay$Listener;)V

    iput-object v0, p0, Lcom/gen5w/launcher/MainActivity;->themedSettingsLab:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    .line 1002
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->rootFrame:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->themedSettingsLab:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1005
    :cond_1f
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->themedSettingsLab:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->currentPack:Lcom/gen5w/launcher/model/ThemePack;

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->updateActiveThemePack(Lcom/gen5w/launcher/model/ThemePack;)V

    .line 1006
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->themedSettingsLab:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    invoke-virtual {v0}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->reload()V

    .line 1007
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->themedSettingsLab:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->setVisibility(I)V

    .line 1008
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->themedSettingsLab:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    invoke-virtual {v0}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->bringToFront()V

    .line 1009
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->syncHomeAnimationsAndOverlayState()V

    return-void
.end method

.method private static packIdentity(Lcom/gen5w/launcher/model/ThemePack;)Ljava/lang/String;
    .registers 3

    if-nez p0, :cond_5

    const-string p0, "default"

    return-object p0

    .line 791
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/gen5w/launcher/model/ThemePack;->id:Ljava/lang/String;

    if-nez v1, :cond_11

    const-string v1, ""

    goto :goto_13

    :cond_11
    iget-object v1, p0, Lcom/gen5w/launcher/model/ThemePack;->id:Ljava/lang/String;

    :goto_13
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/gen5w/launcher/model/ThemePack;->sourceLabel:Ljava/lang/String;

    if-nez v1, :cond_22

    const-string p0, ""

    goto :goto_24

    :cond_22
    iget-object p0, p0, Lcom/gen5w/launcher/model/ThemePack;->sourceLabel:Ljava/lang/String;

    :goto_24
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private paletteAccent(I)I
    .registers 3

    if-ltz p1, :cond_17

    .line 754
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->currentPack:Lcom/gen5w/launcher/model/ThemePack;

    iget-object v0, v0, Lcom/gen5w/launcher/model/ThemePack;->paletteAccents:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_17

    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->currentPack:Lcom/gen5w/launcher/model/ThemePack;

    iget-object v0, v0, Lcom/gen5w/launcher/model/ThemePack;->paletteAccents:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    goto :goto_19

    :cond_17
    const-string p1, ""

    :goto_19
    const v0, -0x915701

    .line 755
    invoke-static {p1, v0}, Lcom/gen5w/launcher/model/WidgetStyle;->parseColor(Ljava/lang/String;I)I

    move-result p1

    return p1
.end method

.method private persistBarChoice(Z)V
    .registers 6

    .line 813
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->currentPack:Lcom/gen5w/launcher/model/ThemePack;

    invoke-static {v0}, Lcom/gen5w/launcher/MainActivity;->packIdentity(Lcom/gen5w/launcher/model/ThemePack;)Ljava/lang/String;

    move-result-object v0

    .line 814
    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->currentPack:Lcom/gen5w/launcher/model/ThemePack;

    if-eqz v1, :cond_1b

    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->currentPack:Lcom/gen5w/launcher/model/ThemePack;

    iget-object v1, v1, Lcom/gen5w/launcher/model/ThemePack;->tokens:Lcom/gen5w/launcher/model/ThemeTokens;

    if-eqz v1, :cond_1b

    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->currentPack:Lcom/gen5w/launcher/model/ThemePack;

    iget-object v1, v1, Lcom/gen5w/launcher/model/ThemePack;->tokens:Lcom/gen5w/launcher/model/ThemeTokens;

    iget-boolean v1, v1, Lcom/gen5w/launcher/model/ThemeTokens;->showSystemBar:Z

    if-eqz v1, :cond_19

    goto :goto_1b

    :cond_19
    const/4 v1, 0x0

    goto :goto_1c

    :cond_1b
    :goto_1b
    const/4 v1, 0x1

    .line 815
    :goto_1c
    iget-object v2, p0, Lcom/gen5w/launcher/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "show_system_bar_pack_key"

    .line 816
    invoke-interface {v2, v3, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "show_system_bar_pack_default"

    .line 817
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "show_system_bar"

    .line 818
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 819
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private pollSwitcher(Ljava/lang/String;)V
    .registers 3

    .line 1115
    new-instance v0, Lcom/gen5w/launcher/MainActivity$21;

    invoke-direct {v0, p0, p1}, Lcom/gen5w/launcher/MainActivity$21;-><init>(Lcom/gen5w/launcher/MainActivity;Ljava/lang/String;)V

    invoke-static {p1, v0}, Lcom/gen5w/launcher/ipc/SwitcherClient;->sendAsync(Ljava/lang/String;Lcom/gen5w/launcher/ipc/SwitcherClient$Callback;)V

    return-void
.end method

.method private rebuildPackView(II)V
    .registers 12

    if-lez p1, :cond_90

    if-lez p2, :cond_90

    .line 373
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->currentPack:Lcom/gen5w/launcher/model/ThemePack;

    if-nez v0, :cond_a

    goto/16 :goto_90

    .line 376
    :cond_a
    iput p1, p0, Lcom/gen5w/launcher/MainActivity;->lastLayoutW:I

    .line 377
    iput p2, p0, Lcom/gen5w/launcher/MainActivity;->lastLayoutH:I

    .line 378
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    if-eqz v0, :cond_1a

    .line 379
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->release()V

    const/4 v0, 0x0

    .line 380
    iput-object v0, p0, Lcom/gen5w/launcher/MainActivity;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    .line 382
    :cond_1a
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->packLayer:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    const/4 v0, 0x1

    .line 384
    new-array v8, v0, [Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    .line 385
    iget-object v2, p0, Lcom/gen5w/launcher/MainActivity;->currentPack:Lcom/gen5w/launcher/model/ThemePack;

    iget-object v3, p0, Lcom/gen5w/launcher/MainActivity;->assets:Lcom/gen5w/launcher/render/AssetResolver;

    invoke-static {p0, v2}, Lcom/gen5w/launcher/render/Columns;->prepare(Landroid/content/Context;Ljava/lang/Object;)V

    new-instance v6, Lcom/gen5w/launcher/MainActivity$6;

    invoke-direct {v6, p0}, Lcom/gen5w/launcher/MainActivity$6;-><init>(Lcom/gen5w/launcher/MainActivity;)V

    move-object v1, p0

    move v4, p1

    move v5, p2

    move-object v7, v8

    invoke-static/range {v1 .. v7}, Lcom/gen5w/launcher/render/LayoutEngine;->build(Landroid/content/Context;Lcom/gen5w/launcher/model/ThemePack;Lcom/gen5w/launcher/render/AssetResolver;IILcom/gen5w/launcher/render/LayoutEngine$ActionHandler;[Lcom/gen5w/launcher/render/LayoutEngine$Bindings;)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lcom/gen5w/launcher/render/Columns;->arrange(Landroid/view/View;)V

    const/4 v2, 0x0

    .line 392
    aget-object v3, v8, v2

    iput-object v3, p0, Lcom/gen5w/launcher/MainActivity;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    .line 393
    iget-object v3, p0, Lcom/gen5w/launcher/MainActivity;->packLayer:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 394
    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/MainActivity;->addEngineLed(II)V

    .line 396
    invoke-static {}, Lcom/gen5w/launcher/render/TransformTransition;->hasPending()Z

    move-result p1

    if-eqz p1, :cond_5a

    .line 397
    iget-object p1, p0, Lcom/gen5w/launcher/MainActivity;->packLayer:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    new-instance p2, Lcom/gen5w/launcher/MainActivity$7;

    invoke-direct {p2, p0}, Lcom/gen5w/launcher/MainActivity$7;-><init>(Lcom/gen5w/launcher/MainActivity;)V

    invoke-virtual {p1, p2}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 407
    :cond_5a
    iget-object p1, p0, Lcom/gen5w/launcher/MainActivity;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    if-eqz p1, :cond_8f

    .line 408
    iget-object p1, p0, Lcom/gen5w/launcher/MainActivity;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    iget-boolean p2, p0, Lcom/gen5w/launcher/MainActivity;->resumed:Z

    if-eqz p2, :cond_71

    const-string p2, "none"

    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->resolveActiveOverlayName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_71

    goto :goto_72

    :cond_71
    const/4 v0, 0x0

    :goto_72
    invoke-virtual {p1, v0}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->setAnimationsActive(Z)V

    .line 409
    iget-object p1, p0, Lcom/gen5w/launcher/MainActivity;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    invoke-virtual {p1}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->updateClock()V

    .line 410
    iget-object p1, p0, Lcom/gen5w/launcher/MainActivity;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    iget-object p2, p0, Lcom/gen5w/launcher/MainActivity;->telemetry:Lcom/gen5w/launcher/ipc/TelemetryModel;

    invoke-virtual {p2}, Lcom/gen5w/launcher/ipc/TelemetryModel;->getLatest()Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->updateTelemetry(Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)V

    .line 411
    iget-object p1, p0, Lcom/gen5w/launcher/MainActivity;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    iget-object p2, p0, Lcom/gen5w/launcher/MainActivity;->latestSwitcherStatus:Lcom/gen5w/launcher/ipc/SwitcherClient$Status;

    invoke-virtual {p1, p2}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->updateSwitcher(Lcom/gen5w/launcher/ipc/SwitcherClient$Status;)V

    .line 412
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->syncQuickToggleLabels()V

    :cond_8f
    return-void

    :cond_90
    :goto_90
    return-void
.end method

.method private reloadThemePack()V
    .registers 3

    .line 769
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->loadPackFromPrefs()V

    .line 770
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->resolveEffectiveSystemBar()Z

    move-result v0

    .line 771
    iget-boolean v1, p0, Lcom/gen5w/launcher/MainActivity;->appliedSystemBar:Z

    if-eq v0, v1, :cond_14

    .line 772
    iput-boolean v0, p0, Lcom/gen5w/launcher/MainActivity;->showSystemBar:Z

    .line 773
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->applySystemBarMode()V

    .line 774
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->requestWindowModeRecreate()V

    return-void

    .line 777
    :cond_14
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->applyBackgroundSpec()V

    .line 778
    iget v0, p0, Lcom/gen5w/launcher/MainActivity;->lastLayoutW:I

    if-lez v0, :cond_26

    iget v0, p0, Lcom/gen5w/launcher/MainActivity;->lastLayoutH:I

    if-lez v0, :cond_26

    .line 779
    iget v0, p0, Lcom/gen5w/launcher/MainActivity;->lastLayoutW:I

    iget v1, p0, Lcom/gen5w/launcher/MainActivity;->lastLayoutH:I

    invoke-direct {p0, v0, v1}, Lcom/gen5w/launcher/MainActivity;->rebuildPackView(II)V

    .line 781
    :cond_26
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->themedSettingsLab:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    if-eqz v0, :cond_31

    .line 782
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->themedSettingsLab:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->currentPack:Lcom/gen5w/launcher/model/ThemePack;

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->updateActiveThemePack(Lcom/gen5w/launcher/model/ThemePack;)V

    .line 784
    :cond_31
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Loaded pack ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->currentPack:Lcom/gen5w/launcher/model/ThemePack;

    iget-object v1, v1, Lcom/gen5w/launcher/model/ThemePack;->sourceLabel:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private requestWindowModeRecreate()V
    .registers 3

    .line 823
    iget-boolean v0, p0, Lcom/gen5w/launcher/MainActivity;->recreatePending:Z

    if-nez v0, :cond_19

    invoke-virtual {p0}, Lcom/gen5w/launcher/MainActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_19

    :cond_b
    const/4 v0, 0x1

    .line 826
    iput-boolean v0, p0, Lcom/gen5w/launcher/MainActivity;->recreatePending:Z

    .line 827
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/gen5w/launcher/MainActivity$14;

    invoke-direct {v1, p0}, Lcom/gen5w/launcher/MainActivity$14;-><init>(Lcom/gen5w/launcher/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_19
    :goto_19
    return-void
.end method

.method private resolveActiveOverlayName()Ljava/lang/String;
    .registers 2

    .line 292
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->carControlDialog:Lcom/gen5w/launcher/CarControlOverlayDialog;

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->carControlDialog:Lcom/gen5w/launcher/CarControlOverlayDialog;

    invoke-virtual {v0}, Lcom/gen5w/launcher/CarControlOverlayDialog;->getVisibility()I

    move-result v0

    if-nez v0, :cond_f

    const-string v0, "car_controls"

    return-object v0

    .line 293
    :cond_f
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->appDrawer:Lcom/gen5w/launcher/AppDrawerOverlay;

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->appDrawer:Lcom/gen5w/launcher/AppDrawerOverlay;

    invoke-virtual {v0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1e

    const-string v0, "app_drawer"

    return-object v0

    .line 294
    :cond_1e
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;

    if-eqz v0, :cond_2d

    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;

    invoke-virtual {v0}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->getVisibility()I

    move-result v0

    if-nez v0, :cond_2d

    const-string v0, "switcher"

    return-object v0

    .line 295
    :cond_2d
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->stockButtonsOverlay:Lcom/gen5w/launcher/StockButtonsOverlay;

    if-eqz v0, :cond_3c

    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->stockButtonsOverlay:Lcom/gen5w/launcher/StockButtonsOverlay;

    invoke-virtual {v0}, Lcom/gen5w/launcher/StockButtonsOverlay;->getVisibility()I

    move-result v0

    if-nez v0, :cond_3c

    const-string v0, "stock_tester"

    return-object v0

    .line 296
    :cond_3c
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->themedSettingsLab:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    if-eqz v0, :cond_4b

    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->themedSettingsLab:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    invoke-virtual {v0}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->getVisibility()I

    move-result v0

    if-nez v0, :cond_4b

    const-string v0, "themed_settings"

    return-object v0

    .line 297
    :cond_4b
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->enginePanel:Lcom/gen5w/launcher/EngineRemote$Panel;

    if-eqz v0, :cond_5a

    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->enginePanel:Lcom/gen5w/launcher/EngineRemote$Panel;

    invoke-virtual {v0}, Lcom/gen5w/launcher/EngineRemote$Panel;->getVisibility()I

    move-result v0

    if-nez v0, :cond_5a

    const-string v0, "engine_sound"

    return-object v0

    :cond_5a
    const-string v0, "none"

    return-object v0
.end method

.method private resolveEffectiveSystemBar()Z
    .registers 8

    .line 795
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->currentPack:Lcom/gen5w/launcher/model/ThemePack;

    invoke-static {v0}, Lcom/gen5w/launcher/MainActivity;->packIdentity(Lcom/gen5w/launcher/model/ThemePack;)Ljava/lang/String;

    move-result-object v0

    .line 796
    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->currentPack:Lcom/gen5w/launcher/model/ThemePack;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_1d

    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->currentPack:Lcom/gen5w/launcher/model/ThemePack;

    iget-object v1, v1, Lcom/gen5w/launcher/model/ThemePack;->tokens:Lcom/gen5w/launcher/model/ThemeTokens;

    if-eqz v1, :cond_1d

    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->currentPack:Lcom/gen5w/launcher/model/ThemePack;

    iget-object v1, v1, Lcom/gen5w/launcher/model/ThemePack;->tokens:Lcom/gen5w/launcher/model/ThemeTokens;

    iget-boolean v1, v1, Lcom/gen5w/launcher/model/ThemeTokens;->showSystemBar:Z

    if-eqz v1, :cond_1b

    goto :goto_1d

    :cond_1b
    const/4 v1, 0x0

    goto :goto_1e

    :cond_1d
    :goto_1d
    const/4 v1, 0x1

    .line 797
    :goto_1e
    iget-object v4, p0, Lcom/gen5w/launcher/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v5, "show_system_bar_pack_key"

    invoke-interface {v4, v5}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4d

    iget-object v4, p0, Lcom/gen5w/launcher/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v5, "show_system_bar_pack_key"

    const-string v6, ""

    .line 798
    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4d

    iget-object v4, p0, Lcom/gen5w/launcher/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v5, "show_system_bar_pack_default"

    .line 799
    invoke-interface {v4, v5}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4d

    iget-object v4, p0, Lcom/gen5w/launcher/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v5, "show_system_bar_pack_default"

    .line 800
    invoke-interface {v4, v5, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-ne v4, v1, :cond_4d

    goto :goto_4e

    :cond_4d
    const/4 v2, 0x0

    :goto_4e
    if-eqz v2, :cond_64

    .line 801
    iget-object v2, p0, Lcom/gen5w/launcher/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "show_system_bar"

    invoke-interface {v2, v3}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_5b

    goto :goto_64

    .line 809
    :cond_5b
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "show_system_bar"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0

    .line 802
    :cond_64
    :goto_64
    iget-object v2, p0, Lcom/gen5w/launcher/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "show_system_bar_pack_key"

    .line 803
    invoke-interface {v2, v3, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "show_system_bar_pack_default"

    .line 804
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "show_system_bar"

    .line 805
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 806
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return v1
.end method

.method private selectDriveModePalette(Ljava/lang/String;)Z
    .registers 3

    .line 735
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/MainActivity;->driveModePaletteIndex(Ljava/lang/String;)I

    move-result p1

    if-gez p1, :cond_8

    const/4 p1, 0x0

    return p1

    .line 739
    :cond_8
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->currentPack:Lcom/gen5w/launcher/model/ThemePack;

    iget-object v0, v0, Lcom/gen5w/launcher/model/ThemePack;->id:Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/gen5w/launcher/model/ThemePalettes;->select(Ljava/lang/String;I)V

    const/4 p1, 0x1

    return p1
.end method

.method private syncHomeAnimationsAndOverlayState()V
    .registers 4

    .line 302
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->resolveActiveOverlayName()Ljava/lang/String;

    move-result-object v0

    .line 303
    iget-boolean v1, p0, Lcom/gen5w/launcher/MainActivity;->resumed:Z

    if-eqz v1, :cond_12

    const-string v1, "none"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    .line 304
    :goto_13
    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->backgroundHost:Lcom/gen5w/launcher/render/BackgroundHostView;

    if-eqz v1, :cond_1e

    .line 305
    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->backgroundHost:Lcom/gen5w/launcher/render/BackgroundHostView;

    xor-int/lit8 v2, v0, 0x1

    invoke-virtual {v1, v2}, Lcom/gen5w/launcher/render/BackgroundHostView;->setPaused(Z)V

    .line 307
    :cond_1e
    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    if-eqz v1, :cond_27

    .line 308
    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    invoke-virtual {v1, v0}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->setAnimationsActive(Z)V

    .line 310
    :cond_27
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->syncTelemetryExtraKeys()V

    return-void
.end method

.method private syncQuickToggleLabels()V
    .registers 3

    .line 417
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    if-nez v0, :cond_5

    return-void

    .line 420
    :cond_5
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    iget-object v0, v0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->barToggleSub:Landroid/widget/TextView;

    if-eqz v0, :cond_1b

    .line 421
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    iget-object v0, v0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->barToggleSub:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/gen5w/launcher/MainActivity;->showSystemBar:Z

    if-eqz v1, :cond_16

    const-string v1, "Bar Shown (630p)"

    goto :goto_18

    :cond_16
    const-string v1, "Full 1920x720"

    :goto_18
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 423
    :cond_1b
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    iget-object v0, v0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->soundToggleSub:Landroid/widget/TextView;

    if-eqz v0, :cond_2e

    .line 424
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    iget-object v0, v0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->soundToggleSub:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->soundPlayer:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    invoke-virtual {v1}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->getModeDisplayLabel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2e
    return-void
.end method

.method private syncTelemetryExtraKeys()V
    .registers 3

    .line 314
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->currentPack:Lcom/gen5w/launcher/model/ThemePack;

    invoke-static {v0}, Lcom/gen5w/launcher/render/LayoutEngine;->collectTelemetryKeys(Lcom/gen5w/launcher/model/ThemePack;)Ljava/util/Set;

    move-result-object v0

    .line 315
    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->carControlDialog:Lcom/gen5w/launcher/CarControlOverlayDialog;

    if-eqz v1, :cond_1b

    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->carControlDialog:Lcom/gen5w/launcher/CarControlOverlayDialog;

    invoke-virtual {v1}, Lcom/gen5w/launcher/CarControlOverlayDialog;->getVisibility()I

    move-result v1

    if-nez v1, :cond_1b

    .line 316
    sget-object v1, Lcom/gen5w/launcher/CarControlOverlayDialog;->REQUIRED_HMG_KEYS:[Ljava/lang/String;

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 318
    :cond_1b
    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->telemetry:Lcom/gen5w/launcher/ipc/TelemetryModel;

    invoke-virtual {v1, v0}, Lcom/gen5w/launcher/ipc/TelemetryModel;->setExtraKeys(Ljava/util/Collection;)V

    return-void
.end method

.method private updateDeadmanBanner(Lcom/gen5w/launcher/ipc/SwitcherClient$Status;)V
    .registers 7

    .line 1186
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->deadmanBanner:Landroid/widget/LinearLayout;

    if-nez v0, :cond_5

    return-void

    .line 1189
    :cond_5
    iget-boolean v0, p1, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->serviceReachable:Z

    if-eqz v0, :cond_3a

    iget-wide v0, p1, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->deadmanRemainingSec:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_3a

    .line 1190
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->deadmanBanner:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1191
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->deadmanBanner:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->bringToFront()V

    .line 1192
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->deadmanText:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "DEADMAN SAFETY TEST: Auto-reverting to Stock Home in "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p1, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->deadmanRemainingSec:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, "s"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_41

    .line 1194
    :cond_3a
    iget-object p1, p0, Lcom/gen5w/launcher/MainActivity;->deadmanBanner:Landroid/widget/LinearLayout;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :goto_41
    return-void
.end method

.method private static wantLiveEq()Z
    .registers 2

    .line 239
    invoke-static {}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->currentSource()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1e

    const-string v1, "radio"

    .line 240
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1e

    const-string v1, "dab"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1e

    invoke-static {}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->isPlayingNow()Z

    move-result v0

    if-eqz v0, :cond_1e

    const/4 v0, 0x1

    goto :goto_1f

    :cond_1e
    const/4 v0, 0x0

    :goto_1f
    return v0
.end method


# virtual methods
.method public onBackPressed()V
    .registers 2

    .line 323
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->appDrawer:Lcom/gen5w/launcher/AppDrawerOverlay;

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->appDrawer:Lcom/gen5w/launcher/AppDrawerOverlay;

    invoke-virtual {v0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getVisibility()I

    move-result v0

    if-nez v0, :cond_15

    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->appDrawer:Lcom/gen5w/launcher/AppDrawerOverlay;

    invoke-virtual {v0}, Lcom/gen5w/launcher/AppDrawerOverlay;->onBackPressed()Z

    move-result v0

    if-eqz v0, :cond_15

    return-void

    .line 326
    :cond_15
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->closeOverlays()Z

    move-result v0

    if-eqz v0, :cond_1c

    return-void

    :cond_1c
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 6

    .line 142
    invoke-static {p0}, Lcom/gen5w/launcher/CrashRecorder;->install(Landroid/content/Context;)V

    const-string v0, "gen5w_launcher_prefs"

    const/4 v1, 0x0

    .line 143
    invoke-virtual {p0, v0, v1}, Lcom/gen5w/launcher/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/MainActivity;->prefs:Landroid/content/SharedPreferences;

    .line 144
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/SeasonMode;->init(Landroid/content/Context;Landroid/content/SharedPreferences;)V

    invoke-static {v0}, Lcom/gen5w/launcher/model/ThemePalettes;->init(Landroid/content/SharedPreferences;)V

    .line 145
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v0}, Lcom/gen5w/launcher/model/ShortcutSlots;->init(Landroid/content/SharedPreferences;)V

    .line 146
    invoke-static {p0}, Lcom/gen5w/launcher/ipc/BtAvrcp;->init(Landroid/content/Context;)V

    .line 147
    new-instance v0, Lcom/gen5w/launcher/MainActivity$4;

    invoke-direct {v0, p0}, Lcom/gen5w/launcher/MainActivity$4;-><init>(Lcom/gen5w/launcher/MainActivity;)V

    invoke-static {p0, v0}, Lcom/gen5w/launcher/ipc/DriveModeStore;->start(Landroid/content/Context;Lcom/gen5w/launcher/ipc/DriveModeStore$Listener;)V

    .line 153
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->loadPackFromPrefs()V

    .line 154
    sget-boolean v0, Lcom/gen5w/launcher/MainActivity;->bootPaletteDone:Z

    const/4 v2, 0x1

    if-nez v0, :cond_40

    .line 155
    sput-boolean v2, Lcom/gen5w/launcher/MainActivity;->bootPaletteDone:Z

    .line 156
    invoke-static {}, Lcom/gen5w/launcher/ipc/DriveModeStore;->current()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_35

    goto :goto_37

    :cond_35
    const-string v0, "ECO"

    .line 157
    :goto_37
    invoke-direct {p0, v0}, Lcom/gen5w/launcher/MainActivity;->selectDriveModePalette(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_40

    .line 158
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->loadPackFromPrefs()V

    .line 161
    :cond_40
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->resolveEffectiveSystemBar()Z

    move-result v0

    iput-boolean v0, p0, Lcom/gen5w/launcher/MainActivity;->showSystemBar:Z

    .line 162
    iget-boolean v0, p0, Lcom/gen5w/launcher/MainActivity;->showSystemBar:Z

    iput-boolean v0, p0, Lcom/gen5w/launcher/MainActivity;->appliedSystemBar:Z

    .line 163
    iget-boolean v0, p0, Lcom/gen5w/launcher/MainActivity;->showSystemBar:Z

    if-eqz v0, :cond_51

    const/high16 v0, 0x7f040000

    goto :goto_54

    :cond_51
    const v0, 0x7f040001

    :goto_54
    invoke-virtual {p0, v0}, Lcom/gen5w/launcher/MainActivity;->setTheme(I)V

    .line 164
    invoke-virtual {p0, v2}, Lcom/gen5w/launcher/MainActivity;->requestWindowFeature(I)Z

    .line 166
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 167
    new-instance p1, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    invoke-direct {p1, p0}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/gen5w/launcher/MainActivity;->soundPlayer:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    .line 168
    iget-object p1, p0, Lcom/gen5w/launcher/MainActivity;->soundPlayer:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "sound_mode"

    iget-object v3, p0, Lcom/gen5w/launcher/MainActivity;->currentPack:Lcom/gen5w/launcher/model/ThemePack;

    iget-object v3, v3, Lcom/gen5w/launcher/model/ThemePack;->tokens:Lcom/gen5w/launcher/model/ThemeTokens;

    iget-object v3, v3, Lcom/gen5w/launcher/model/ThemeTokens;->soundMode:Ljava/lang/String;

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->setMode(Ljava/lang/String;)V

    .line 170
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->applySystemBarMode()V

    .line 172
    new-instance p1, Lcom/gen5w/launcher/MainActivity$5;

    invoke-direct {p1, p0, p0}, Lcom/gen5w/launcher/MainActivity$5;-><init>(Lcom/gen5w/launcher/MainActivity;Landroid/content/Context;)V

    iput-object p1, p0, Lcom/gen5w/launcher/MainActivity;->rootFrame:Landroid/widget/FrameLayout;

    .line 188
    iget-object p1, p0, Lcom/gen5w/launcher/MainActivity;->rootFrame:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v1}, Landroid/widget/FrameLayout;->setFitsSystemWindows(Z)V

    .line 190
    new-instance p1, Lcom/gen5w/launcher/render/BackgroundHostView;

    invoke-direct {p1, p0}, Lcom/gen5w/launcher/render/BackgroundHostView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/gen5w/launcher/MainActivity;->backgroundHost:Lcom/gen5w/launcher/render/BackgroundHostView;

    .line 191
    iget-object p1, p0, Lcom/gen5w/launcher/MainActivity;->rootFrame:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->backgroundHost:Lcom/gen5w/launcher/render/BackgroundHostView;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 194
    new-instance p1, Landroid/widget/FrameLayout;

    invoke-direct {p1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/gen5w/launcher/MainActivity;->packLayer:Landroid/widget/FrameLayout;

    .line 195
    iget-object p1, p0, Lcom/gen5w/launcher/MainActivity;->rootFrame:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->packLayer:Landroid/widget/FrameLayout;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 198
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->buildDeadmanBanner()V

    .line 199
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->applyBackgroundSpec()V

    .line 200
    iget-object p1, p0, Lcom/gen5w/launcher/MainActivity;->rootFrame:Landroid/widget/FrameLayout;

    invoke-virtual {p0, p1}, Lcom/gen5w/launcher/MainActivity;->setContentView(Landroid/view/View;)V

    .line 201
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->applySystemBarMode()V

    .line 203
    iget-object p1, p0, Lcom/gen5w/launcher/MainActivity;->telemetry:Lcom/gen5w/launcher/ipc/TelemetryModel;

    invoke-virtual {p1, p0}, Lcom/gen5w/launcher/ipc/TelemetryModel;->setListener(Lcom/gen5w/launcher/ipc/TelemetryModel$Listener;)V

    .line 205
    :try_start_c0
    invoke-static {}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->newReceiver()Landroid/content/BroadcastReceiver;

    move-result-object p1

    iput-object p1, p0, Lcom/gen5w/launcher/MainActivity;->mediaInfoReceiver:Landroid/content/BroadcastReceiver;

    .line 206
    iget-object p1, p0, Lcom/gen5w/launcher/MainActivity;->mediaInfoReceiver:Landroid/content/BroadcastReceiver;

    invoke-static {}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->filter()Landroid/content/IntentFilter;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/gen5w/launcher/MainActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_cf
    .catch Ljava/lang/Throwable; {:try_start_c0 .. :try_end_cf} :catch_d0

    goto :goto_d3

    :catch_d0
    const/4 p1, 0x0

    .line 208
    iput-object p1, p0, Lcom/gen5w/launcher/MainActivity;->mediaInfoReceiver:Landroid/content/BroadcastReceiver;

    :goto_d3
    return-void
.end method

.method protected onDestroy()V
    .registers 3

    .line 261
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->mainHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 262
    invoke-static {}, Lcom/gen5w/launcher/ipc/BtAvrcp;->release()V

    .line 263
    invoke-static {}, Lcom/gen5w/launcher/ipc/DriveModeStore;->stop()V

    .line 264
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->telemetry:Lcom/gen5w/launcher/ipc/TelemetryModel;

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/ipc/TelemetryModel;->setListener(Lcom/gen5w/launcher/ipc/TelemetryModel$Listener;)V

    .line 265
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->mediaInfoReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_1c

    .line 267
    :try_start_15
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->mediaInfoReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/gen5w/launcher/MainActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_1a
    .catch Ljava/lang/Throwable; {:try_start_15 .. :try_end_1a} :catch_1a

    .line 270
    :catch_1a
    iput-object v1, p0, Lcom/gen5w/launcher/MainActivity;->mediaInfoReceiver:Landroid/content/BroadcastReceiver;

    .line 272
    :cond_1c
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->telemetry:Lcom/gen5w/launcher/ipc/TelemetryModel;

    invoke-virtual {v0}, Lcom/gen5w/launcher/ipc/TelemetryModel;->stop()V

    .line 273
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    if-eqz v0, :cond_2a

    .line 274
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->release()V

    .line 276
    :cond_2a
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->backgroundHost:Lcom/gen5w/launcher/render/BackgroundHostView;

    if-eqz v0, :cond_34

    .line 277
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->backgroundHost:Lcom/gen5w/launcher/render/BackgroundHostView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/render/BackgroundHostView;->setPaused(Z)V

    .line 279
    :cond_34
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->soundPlayer:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    invoke-virtual {v0}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->release()V

    .line 280
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .registers 2

    invoke-static {}, Lcom/gen5w/launcher/render/Setup;->close()V

    .line 214
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    .line 215
    invoke-virtual {p0, p1}, Lcom/gen5w/launcher/MainActivity;->setIntent(Landroid/content/Intent;)V

    .line 216
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->closeOverlays()Z

    const-string p1, "STATUS"

    .line 217
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/MainActivity;->pollSwitcher(Ljava/lang/String;)V

    return-void
.end method

.method protected onPause()V
    .registers 3

    invoke-static {}, Lcom/gen5w/launcher/render/MapCard;->hostPause()V

    invoke-static {}, Lcom/gen5w/launcher/render/KmMode;->away()V

    const/4 v0, 0x0

    .line 245
    invoke-static {v0}, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->setWanted(Z)V

    .line 246
    iput-boolean v0, p0, Lcom/gen5w/launcher/MainActivity;->resumed:Z

    .line 248
    :try_start_9
    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->engineStateReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1}, Lcom/gen5w/launcher/MainActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_e
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_e} :catch_e

    .line 251
    :catch_e
    iput-boolean v0, p0, Lcom/gen5w/launcher/MainActivity;->engineAwaitingReply:Z

    .line 252
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->engineNoReply:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 253
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->periodicTicker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 254
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->syncHomeAnimationsAndOverlayState()V

    .line 255
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->telemetry:Lcom/gen5w/launcher/ipc/TelemetryModel;

    invoke-virtual {v0}, Lcom/gen5w/launcher/ipc/TelemetryModel;->stop()V

    .line 256
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method protected onResume()V
    .registers 4

    .line 222
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    invoke-static {}, Lcom/gen5w/launcher/render/MapCard;->hostResume()V

    invoke-static {p0}, Lcom/gen5w/launcher/render/KmMode;->host(Landroid/app/Activity;)V

    const/4 v0, 0x1

    .line 223
    iput-boolean v0, p0, Lcom/gen5w/launcher/MainActivity;->resumed:Z

    .line 224
    invoke-static {p0}, Lcom/gen5w/launcher/render/ThemePackManager;->getPackChangeSeq(Landroid/content/Context;)I

    move-result v0

    iget v1, p0, Lcom/gen5w/launcher/MainActivity;->loadedPackChangeSeq:I

    if-eq v0, v1, :cond_14

    .line 225
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->reloadThemePack()V

    .line 227
    :cond_14
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->applySystemBarMode()V

    .line 228
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->syncHomeAnimationsAndOverlayState()V

    .line 229
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->telemetry:Lcom/gen5w/launcher/ipc/TelemetryModel;

    invoke-virtual {v0}, Lcom/gen5w/launcher/ipc/TelemetryModel;->start()V

    .line 230
    invoke-static {p0}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->requestRefresh(Landroid/content/Context;)V

    .line 231
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->periodicTicker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 232
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->periodicTicker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 233
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->engineStateReceiver:Landroid/content/BroadcastReceiver;

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "com.mq4.sidewidget.ENGINE_STATE"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Lcom/gen5w/launcher/MainActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 234
    invoke-static {p0}, Lcom/gen5w/launcher/EngineRemote;->query(Landroid/content/Context;)V

    return-void
.end method

.method public onTelemetryUpdated(Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)V
    .registers 4

    .line 334
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    if-eqz v0, :cond_9

    .line 335
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->updateTelemetry(Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)V

    :cond_9
    if-eqz p1, :cond_13

    const-string v0, "phone.aa"

    .line 338
    invoke-virtual {p1, v0}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/action/AppLauncher;->phoneAa:Ljava/lang/String;

    :cond_13
    if-nez p1, :cond_17

    const/4 v0, 0x0

    goto :goto_22

    :cond_17
    const-string v0, "drive.mode"

    .line 340
    invoke-virtual {p1, v0}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/render/RpmMode;->telemetryDriveMode:Ljava/lang/String;

    invoke-static {p1}, Lcom/gen5w/launcher/render/RpmMode;->takeSnapshot(Ljava/lang/Object;)V

    :goto_22
    if-eqz v0, :cond_37

    .line 341
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_37

    sget-object v1, Lcom/gen5w/launcher/MainActivity;->lastDriveMode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_37

    .line 342
    sput-object v0, Lcom/gen5w/launcher/MainActivity;->lastDriveMode:Ljava/lang/String;

    .line 343
    invoke-direct {p0, v0}, Lcom/gen5w/launcher/MainActivity;->applyDriveModePalette(Ljava/lang/String;)V

    .line 345
    :cond_37
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;

    if-eqz v0, :cond_4a

    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;

    invoke-virtual {v0}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->getVisibility()I

    move-result v0

    if-nez v0, :cond_4a

    .line 346
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;

    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity;->latestSwitcherStatus:Lcom/gen5w/launcher/ipc/SwitcherClient$Status;

    invoke-virtual {v0, v1, p1}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->update(Lcom/gen5w/launcher/ipc/SwitcherClient$Status;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)V

    .line 348
    :cond_4a
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->carControlDialog:Lcom/gen5w/launcher/CarControlOverlayDialog;

    if-eqz v0, :cond_5b

    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->carControlDialog:Lcom/gen5w/launcher/CarControlOverlayDialog;

    invoke-virtual {v0}, Lcom/gen5w/launcher/CarControlOverlayDialog;->getVisibility()I

    move-result v0

    if-nez v0, :cond_5b

    .line 349
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity;->carControlDialog:Lcom/gen5w/launcher/CarControlOverlayDialog;

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/CarControlOverlayDialog;->update(Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)V

    :cond_5b
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .registers 2

    .line 285
    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_8

    .line 287
    invoke-direct {p0}, Lcom/gen5w/launcher/MainActivity;->applySystemBarMode()V

    :cond_8
    return-void
.end method

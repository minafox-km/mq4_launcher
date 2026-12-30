.class public final Lcom/gen5w/launcher/ThemeManagerActivity;
.super Landroid/app/Activity;
.source "ThemeManagerActivity.java"

# interfaces
.implements Lcom/gen5w/launcher/ipc/TelemetryModel$Listener;


# static fields
.field private static final DEFAULT_STORE_CATEGORY:Ljava/lang/String; = "All Categories"

.field public static final EXTRA_TAB:Ljava/lang/String; = "tab"

.field public static final TAB_INSTALLED:Ljava/lang/String; = "installed"

.field public static final TAB_STORE:Ljava/lang/String; = "store"


# instance fields
.field private volatile activeDownloadSeq:I

.field private activeQuery:Ljava/lang/String;

.field private activeSummaryView:Landroid/widget/TextView;

.field private activeTab:Ljava/lang/String;

.field private catalogRequestSeq:I

.field private categoryPickerBtn:Landroid/widget/TextView;

.field private clearSearchBtn:Landroid/widget/TextView;

.field private currentAppVersion:Ljava/lang/String;

.field private currentStoreThemes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/store/StoreThemeListing;",
            ">;"
        }
    .end annotation
.end field

.field private defaultPackIcon:Landroid/graphics/drawable/Drawable;

.field private detailCancelBtn:Landroid/widget/TextView;

.field private detailDownloadApplyBtn:Landroid/widget/TextView;

.field private detailDownloadOnlyBtn:Landroid/widget/TextView;

.field private detailLocalEntry:Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;

.field private detailModal:Landroid/widget/FrameLayout;

.field private detailProgressArea:Landroid/widget/LinearLayout;

.field private detailProgressBar:Landroid/widget/ProgressBar;

.field private detailProgressText:Landroid/widget/TextView;

.field private detailStoreListing:Lcom/gen5w/launcher/store/StoreThemeListing;

.field private volatile downloadCancelRequested:Z

.field private volatile downloadInFlight:Z

.field private freeSpaceView:Landroid/widget/TextView;

.field private installedGridHost:Landroid/widget/LinearLayout;

.field private installedReloadSeq:I

.field private installedRoot:Landroid/widget/LinearLayout;

.field private latestSwitcherStatus:Lcom/gen5w/launcher/ipc/SwitcherClient$Status;

.field private final mainHandler:Landroid/os/Handler;

.field private resumed:Z

.field private rootFrame:Landroid/widget/FrameLayout;

.field private searchBox:Landroid/widget/EditText;

.field private selectedCategory:Ljava/lang/String;

.field private final serverCategories:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private soundPlayer:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

.field private stockButtonsOverlay:Lcom/gen5w/launcher/StockButtonsOverlay;

.field private final storeClient:Lcom/gen5w/launcher/store/ThemeStoreClient;

.field private storeCountView:Landroid/widget/TextView;

.field private storeErrorMsg:Ljava/lang/String;

.field private storeGridHost:Landroid/widget/LinearLayout;

.field private storeLoadedOnce:Z

.field private storeLoading:Z

.field private storeRoot:Landroid/widget/LinearLayout;

.field private storeStatusBanner:Landroid/widget/LinearLayout;

.field private switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;

.field private final switcherTicker:Ljava/lang/Runnable;

.field private tabContentHost:Landroid/widget/FrameLayout;

.field private tabInstalledBtn:Landroid/widget/TextView;

.field private tabStoreBtn:Landroid/widget/TextView;

.field private final telemetry:Lcom/gen5w/launcher/ipc/TelemetryModel;

.field private themedSettingsLab:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

.field private thumbnailLoader:Lcom/gen5w/launcher/store/StoreThumbnailLoader;

.field private usbHintView:Landroid/widget/TextView;

.field private volatile usbImportInFlight:Z


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 58
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 65
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->mainHandler:Landroid/os/Handler;

    .line 66
    new-instance v0, Lcom/gen5w/launcher/ipc/TelemetryModel;

    invoke-direct {v0}, Lcom/gen5w/launcher/ipc/TelemetryModel;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->telemetry:Lcom/gen5w/launcher/ipc/TelemetryModel;

    .line 67
    new-instance v0, Lcom/gen5w/launcher/store/ThemeStoreClient;

    invoke-direct {v0}, Lcom/gen5w/launcher/store/ThemeStoreClient;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeClient:Lcom/gen5w/launcher/store/ThemeStoreClient;

    const-string v0, "1.0.0-alpha.4"

    .line 72
    iput-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->currentAppVersion:Ljava/lang/String;

    .line 95
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->serverCategories:Ljava/util/List;

    .line 96
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->currentStoreThemes:Ljava/util/List;

    const-string v0, "All Categories"

    .line 97
    iput-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->selectedCategory:Ljava/lang/String;

    const-string v0, ""

    .line 98
    iput-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->activeQuery:Ljava/lang/String;

    const/4 v0, 0x0

    .line 99
    iput-boolean v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeLoadedOnce:Z

    .line 100
    iput-boolean v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeLoading:Z

    const-string v1, ""

    .line 101
    iput-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeErrorMsg:Ljava/lang/String;

    .line 102
    iput v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->catalogRequestSeq:I

    .line 114
    iput-boolean v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->downloadInFlight:Z

    .line 115
    iput-boolean v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->downloadCancelRequested:Z

    .line 116
    iput v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->activeDownloadSeq:I

    .line 117
    iput-boolean v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->usbImportInFlight:Z

    .line 118
    iput v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->installedReloadSeq:I

    .line 123
    new-instance v1, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;

    invoke-direct {v1}, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;-><init>()V

    iput-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->latestSwitcherStatus:Lcom/gen5w/launcher/ipc/SwitcherClient$Status;

    const-string v1, "installed"

    .line 125
    iput-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->activeTab:Ljava/lang/String;

    .line 126
    iput-boolean v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->resumed:Z

    .line 128
    new-instance v0, Lcom/gen5w/launcher/ThemeManagerActivity$1;

    invoke-direct {v0, p0}, Lcom/gen5w/launcher/ThemeManagerActivity$1;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity;)V

    iput-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->switcherTicker:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lcom/gen5w/launcher/ThemeManagerActivity;)Z
    .registers 1

    .line 58
    iget-boolean p0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->resumed:Z

    return p0
.end method

.method static synthetic access$100(Lcom/gen5w/launcher/ThemeManagerActivity;)Lcom/gen5w/launcher/SwitcherOverlayDialog;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/gen5w/launcher/ThemeManagerActivity;)V
    .registers 1

    .line 58
    invoke-direct {p0}, Lcom/gen5w/launcher/ThemeManagerActivity;->reloadInstalledPacks()V

    return-void
.end method

.method static synthetic access$1100(Lcom/gen5w/launcher/ThemeManagerActivity;)I
    .registers 1

    .line 58
    iget p0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->installedReloadSeq:I

    return p0
.end method

.method static synthetic access$1200(Lcom/gen5w/launcher/ThemeManagerActivity;)Landroid/widget/TextView;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->activeSummaryView:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/gen5w/launcher/ThemeManagerActivity;)Landroid/widget/TextView;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->freeSpaceView:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$1400(Lcom/gen5w/launcher/ThemeManagerActivity;)Lcom/gen5w/launcher/ThemedSettingsLabOverlay;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->themedSettingsLab:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    return-object p0
.end method

.method static synthetic access$1500(Lcom/gen5w/launcher/ThemeManagerActivity;Ljava/util/List;)V
    .registers 2

    .line 58
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/ThemeManagerActivity;->renderInstalledPackCards(Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$1600(Lcom/gen5w/launcher/ThemeManagerActivity;Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;)V
    .registers 2

    .line 58
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/ThemeManagerActivity;->openLocalDetailModal(Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;)V

    return-void
.end method

.method static synthetic access$1700(Lcom/gen5w/launcher/ThemeManagerActivity;Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;)V
    .registers 2

    .line 58
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/ThemeManagerActivity;->importUsbZipAsync(Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;)V

    return-void
.end method

.method static synthetic access$1800(Lcom/gen5w/launcher/ThemeManagerActivity;Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;)V
    .registers 2

    .line 58
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/ThemeManagerActivity;->importUsbDirAsync(Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;)V

    return-void
.end method

.method static synthetic access$1900(Lcom/gen5w/launcher/ThemeManagerActivity;Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;)V
    .registers 2

    .line 58
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/ThemeManagerActivity;->confirmDeleteInstalledPack(Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;)V

    return-void
.end method

.method static synthetic access$200(Lcom/gen5w/launcher/ThemeManagerActivity;)Lcom/gen5w/launcher/ipc/SwitcherClient$Status;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->latestSwitcherStatus:Lcom/gen5w/launcher/ipc/SwitcherClient$Status;

    return-object p0
.end method

.method static synthetic access$2000(Lcom/gen5w/launcher/ThemeManagerActivity;)Z
    .registers 1

    .line 58
    iget-boolean p0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeLoadedOnce:Z

    return p0
.end method

.method static synthetic access$2002(Lcom/gen5w/launcher/ThemeManagerActivity;Z)Z
    .registers 2

    .line 58
    iput-boolean p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeLoadedOnce:Z

    return p1
.end method

.method static synthetic access$202(Lcom/gen5w/launcher/ThemeManagerActivity;Lcom/gen5w/launcher/ipc/SwitcherClient$Status;)Lcom/gen5w/launcher/ipc/SwitcherClient$Status;
    .registers 2

    .line 58
    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->latestSwitcherStatus:Lcom/gen5w/launcher/ipc/SwitcherClient$Status;

    return-object p1
.end method

.method static synthetic access$2100(Lcom/gen5w/launcher/ThemeManagerActivity;)V
    .registers 1

    .line 58
    invoke-direct {p0}, Lcom/gen5w/launcher/ThemeManagerActivity;->renderStoreCards()V

    return-void
.end method

.method static synthetic access$2202(Lcom/gen5w/launcher/ThemeManagerActivity;Z)Z
    .registers 2

    .line 58
    iput-boolean p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->usbImportInFlight:Z

    return p1
.end method

.method static synthetic access$2300(Lcom/gen5w/launcher/ThemeManagerActivity;)V
    .registers 1

    .line 58
    invoke-direct {p0}, Lcom/gen5w/launcher/ThemeManagerActivity;->showCategoryPickerDialog()V

    return-void
.end method

.method static synthetic access$2400(Lcom/gen5w/launcher/ThemeManagerActivity;)V
    .registers 1

    .line 58
    invoke-direct {p0}, Lcom/gen5w/launcher/ThemeManagerActivity;->triggerStoreSearch()V

    return-void
.end method

.method static synthetic access$2500(Lcom/gen5w/launcher/ThemeManagerActivity;)Landroid/widget/EditText;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->searchBox:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$2602(Lcom/gen5w/launcher/ThemeManagerActivity;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 58
    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->activeQuery:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$2700(Lcom/gen5w/launcher/ThemeManagerActivity;)Landroid/widget/TextView;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->clearSearchBtn:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$2800(Lcom/gen5w/launcher/ThemeManagerActivity;)V
    .registers 1

    .line 58
    invoke-direct {p0}, Lcom/gen5w/launcher/ThemeManagerActivity;->hideSoftKeyboard()V

    return-void
.end method

.method static synthetic access$2900(Lcom/gen5w/launcher/ThemeManagerActivity;)V
    .registers 1

    .line 58
    invoke-direct {p0}, Lcom/gen5w/launcher/ThemeManagerActivity;->fetchStoreCatalogAsync()V

    return-void
.end method

.method static synthetic access$300(Lcom/gen5w/launcher/ThemeManagerActivity;)Lcom/gen5w/launcher/ipc/TelemetryModel;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->telemetry:Lcom/gen5w/launcher/ipc/TelemetryModel;

    return-object p0
.end method

.method static synthetic access$3000(Lcom/gen5w/launcher/ThemeManagerActivity;)Ljava/lang/String;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->selectedCategory:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$3002(Lcom/gen5w/launcher/ThemeManagerActivity;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 58
    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->selectedCategory:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$3100(Lcom/gen5w/launcher/ThemeManagerActivity;)Landroid/widget/TextView;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->categoryPickerBtn:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$3200(Lcom/gen5w/launcher/ThemeManagerActivity;)Lcom/gen5w/launcher/store/ThemeStoreClient;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeClient:Lcom/gen5w/launcher/store/ThemeStoreClient;

    return-object p0
.end method

.method static synthetic access$3300(Lcom/gen5w/launcher/ThemeManagerActivity;)I
    .registers 1

    .line 58
    iget p0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->catalogRequestSeq:I

    return p0
.end method

.method static synthetic access$3402(Lcom/gen5w/launcher/ThemeManagerActivity;Z)Z
    .registers 2

    .line 58
    iput-boolean p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeLoading:Z

    return p1
.end method

.method static synthetic access$3502(Lcom/gen5w/launcher/ThemeManagerActivity;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 58
    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeErrorMsg:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$3602(Lcom/gen5w/launcher/ThemeManagerActivity;Ljava/util/List;)Ljava/util/List;
    .registers 2

    .line 58
    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->currentStoreThemes:Ljava/util/List;

    return-object p1
.end method

.method static synthetic access$3700(Lcom/gen5w/launcher/ThemeManagerActivity;)Ljava/util/List;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->serverCategories:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$3800(Ljava/util/List;Ljava/lang/String;)Z
    .registers 2

    .line 58
    invoke-static {p0, p1}, Lcom/gen5w/launcher/ThemeManagerActivity;->containsCategoryIgnoreCase(Ljava/util/List;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$3900(Lcom/gen5w/launcher/ThemeManagerActivity;)V
    .registers 1

    .line 58
    invoke-direct {p0}, Lcom/gen5w/launcher/ThemeManagerActivity;->openWifiSettings()V

    return-void
.end method

.method static synthetic access$400(Lcom/gen5w/launcher/ThemeManagerActivity;)Landroid/os/Handler;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->mainHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$4000(Lcom/gen5w/launcher/ThemeManagerActivity;Lcom/gen5w/launcher/store/StoreThemeListing;)V
    .registers 2

    .line 58
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/ThemeManagerActivity;->openStoreDetailModal(Lcom/gen5w/launcher/store/StoreThemeListing;)V

    return-void
.end method

.method static synthetic access$4100(Lcom/gen5w/launcher/ThemeManagerActivity;)V
    .registers 1

    .line 58
    invoke-direct {p0}, Lcom/gen5w/launcher/ThemeManagerActivity;->closeDetailModal()V

    return-void
.end method

.method static synthetic access$4200(Lcom/gen5w/launcher/ThemeManagerActivity;)Z
    .registers 1

    .line 58
    iget-boolean p0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->downloadCancelRequested:Z

    return p0
.end method

.method static synthetic access$4202(Lcom/gen5w/launcher/ThemeManagerActivity;Z)Z
    .registers 2

    .line 58
    iput-boolean p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->downloadCancelRequested:Z

    return p1
.end method

.method static synthetic access$4300(Lcom/gen5w/launcher/ThemeManagerActivity;)Landroid/widget/TextView;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailCancelBtn:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$4400(Lcom/gen5w/launcher/ThemeManagerActivity;)Landroid/widget/TextView;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailProgressText:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$4500(Lcom/gen5w/launcher/ThemeManagerActivity;Lcom/gen5w/launcher/store/StoreThemeListing;Z)V
    .registers 3

    .line 58
    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/ThemeManagerActivity;->startStoreDownload(Lcom/gen5w/launcher/store/StoreThemeListing;Z)V

    return-void
.end method

.method static synthetic access$4600(Lcom/gen5w/launcher/ThemeManagerActivity;)I
    .registers 1

    .line 58
    iget p0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->activeDownloadSeq:I

    return p0
.end method

.method static synthetic access$4700(Lcom/gen5w/launcher/ThemeManagerActivity;)Landroid/widget/LinearLayout;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailProgressArea:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$4800(Lcom/gen5w/launcher/ThemeManagerActivity;)Landroid/widget/ProgressBar;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailProgressBar:Landroid/widget/ProgressBar;

    return-object p0
.end method

.method static synthetic access$4902(Lcom/gen5w/launcher/ThemeManagerActivity;Z)Z
    .registers 2

    .line 58
    iput-boolean p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->downloadInFlight:Z

    return p1
.end method

.method static synthetic access$500(Lcom/gen5w/launcher/ThemeManagerActivity;)Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->soundPlayer:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    return-object p0
.end method

.method static synthetic access$5000(Lcom/gen5w/launcher/ThemeManagerActivity;Z)V
    .registers 2

    .line 58
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/ThemeManagerActivity;->setDetailDownloadButtonsEnabled(Z)V

    return-void
.end method

.method static synthetic access$5100(Lcom/gen5w/launcher/ThemeManagerActivity;)Landroid/widget/FrameLayout;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailModal:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$5200(Lcom/gen5w/launcher/ThemeManagerActivity;)Lcom/gen5w/launcher/store/StoreThemeListing;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailStoreListing:Lcom/gen5w/launcher/store/StoreThemeListing;

    return-object p0
.end method

.method static synthetic access$5300(Lcom/gen5w/launcher/ThemeManagerActivity;)V
    .registers 1

    .line 58
    invoke-direct {p0}, Lcom/gen5w/launcher/ThemeManagerActivity;->openStockTesterOverlay()V

    return-void
.end method

.method static synthetic access$5400(Lcom/gen5w/launcher/ThemeManagerActivity;)Lcom/gen5w/launcher/StockButtonsOverlay;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->stockButtonsOverlay:Lcom/gen5w/launcher/StockButtonsOverlay;

    return-object p0
.end method

.method static synthetic access$5500(Lcom/gen5w/launcher/ThemeManagerActivity;)V
    .registers 1

    .line 58
    invoke-direct {p0}, Lcom/gen5w/launcher/ThemeManagerActivity;->openThemedSettingsLabOverlay()V

    return-void
.end method

.method static synthetic access$600(Lcom/gen5w/launcher/ThemeManagerActivity;Ljava/lang/String;)V
    .registers 2

    .line 58
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/ThemeManagerActivity;->switchTab(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$700(Lcom/gen5w/launcher/ThemeManagerActivity;)V
    .registers 1

    .line 58
    invoke-direct {p0}, Lcom/gen5w/launcher/ThemeManagerActivity;->openSwitcherOverlay()V

    return-void
.end method

.method static synthetic access$800(Lcom/gen5w/launcher/ThemeManagerActivity;)V
    .registers 1

    .line 58
    invoke-direct {p0}, Lcom/gen5w/launcher/ThemeManagerActivity;->openGen5WHome()V

    return-void
.end method

.method static synthetic access$900(Lcom/gen5w/launcher/ThemeManagerActivity;)V
    .registers 1

    .line 58
    invoke-direct {p0}, Lcom/gen5w/launcher/ThemeManagerActivity;->safeFinish()V

    return-void
.end method

.method private addDetailRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;
    .registers 8

    .line 2025
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 2026
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v2, 0x4

    .line 2027
    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2029
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2030
    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p2, -0x6b5c48

    .line 2031
    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p2, 0x41600000    # 14.0f

    .line 2032
    invoke-virtual {v2, v1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 v3, 0x91

    .line 2033
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setWidth(I)V

    .line 2034
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2036
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    if-eqz p3, :cond_35

    .line 2037
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_37

    :cond_35
    const-string p3, "-"

    :cond_37
    invoke-virtual {v2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p3, -0x1

    .line 2038
    invoke-virtual {v2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2039
    sget-object p3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, p3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2040
    invoke-virtual {v2, v1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 2041
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p2, v1, p3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2043
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v2
.end method

.method private static addRowBtn(Landroid/widget/LinearLayout;Landroid/view/View;I)V
    .registers 7

    .line 2083
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    const/4 v2, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 2084
    iput p2, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 2085
    invoke-virtual {p0, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private buildHeaderBar()Landroid/view/View;
    .registers 10

    .line 264
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 265
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 266
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v3, 0xc

    const/16 v4, 0x12

    .line 267
    invoke-virtual {v0, v4, v3, v4, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v3, -0x27f2e9dc

    const v4, 0x44477ba8

    const/high16 v5, 0x41900000    # 18.0f

    const/4 v6, 0x2

    .line 268
    invoke-static {v3, v4, v5, v6}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBox(IIFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 270
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    .line 271
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 272
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v6, "Gen5W Themes & Store"

    .line 273
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v6, -0x1

    .line 274
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 275
    sget-object v6, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v6, 0x41d00000    # 26.0f

    .line 276
    invoke-virtual {v5, v1, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 277
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v6, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->activeSummaryView:Landroid/widget/TextView;

    .line 278
    iget-object v6, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->activeSummaryView:Landroid/widget/TextView;

    const v7, -0x822c04

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 279
    iget-object v6, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->activeSummaryView:Landroid/widget/TextView;

    const/high16 v7, 0x41600000    # 14.0f

    invoke-virtual {v6, v1, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 280
    iget-object v6, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->activeSummaryView:Landroid/widget/TextView;

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 281
    iget-object v6, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->activeSummaryView:Landroid/widget/TextView;

    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 282
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 283
    iget-object v5, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->activeSummaryView:Landroid/widget/TextView;

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 284
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v5, v1, v6, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 285
    iput v2, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 286
    invoke-virtual {v0, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 289
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 290
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v3, 0x4

    .line 291
    invoke-virtual {v2, v3, v3, v3, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v3, -0xf5eee3

    const v5, 0x44568bb5

    .line 292
    invoke-static {v3, v5, v7, v4}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBox(IIFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const-string v4, "Installed & USB"

    const v5, -0xc74208

    const v7, -0xf1b591

    .line 294
    invoke-direct {p0, v4, v7, v5}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeHeaderBtn(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->tabInstalledBtn:Landroid/widget/TextView;

    .line 295
    iget-object v4, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->tabInstalledBtn:Landroid/widget/TextView;

    new-instance v7, Lcom/gen5w/launcher/ThemeManagerActivity$2;

    invoke-direct {v7, p0}, Lcom/gen5w/launcher/ThemeManagerActivity$2;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity;)V

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 302
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v7, 0x6

    .line 304
    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 305
    iget-object v7, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->tabInstalledBtn:Landroid/widget/TextView;

    invoke-virtual {v2, v7, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v4, "Theme Store"

    .line 307
    invoke-direct {p0, v4, v3, v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeHeaderBtn(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->tabStoreBtn:Landroid/widget/TextView;

    .line 308
    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->tabStoreBtn:Landroid/widget/TextView;

    new-instance v3, Lcom/gen5w/launcher/ThemeManagerActivity$3;

    invoke-direct {v3, p0}, Lcom/gen5w/launcher/ThemeManagerActivity$3;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 315
    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->tabStoreBtn:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 317
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0xe

    .line 319
    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 320
    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v1, "Default Home / Failsafe"

    const v2, -0xecd7c0

    .line 323
    invoke-direct {p0, v1, v2, v5}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeHeaderBtn(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    .line 324
    new-instance v2, Lcom/gen5w/launcher/ThemeManagerActivity$4;

    invoke-direct {v2, p0}, Lcom/gen5w/launcher/ThemeManagerActivity$4;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 331
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0xa

    .line 333
    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 334
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v1, "Open Gen5W Home"

    const v2, -0xf9a0ba

    const v4, -0xef467f

    .line 336
    invoke-direct {p0, v1, v2, v4}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeHeaderBtn(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    .line 337
    new-instance v2, Lcom/gen5w/launcher/ThemeManagerActivity$5;

    invoke-direct {v2, p0}, Lcom/gen5w/launcher/ThemeManagerActivity$5;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 344
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 346
    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 347
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v1, "Close"

    const v2, -0xe1d6c5

    const v3, -0x9b8b75

    .line 349
    invoke-direct {p0, v1, v2, v3}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeHeaderBtn(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    .line 350
    new-instance v2, Lcom/gen5w/launcher/ThemeManagerActivity$6;

    invoke-direct {v2, p0}, Lcom/gen5w/launcher/ThemeManagerActivity$6;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 357
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private buildInstalledPackCard(Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;)Landroid/view/View;
    .registers 26

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 495
    iget-object v2, v1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->sourceType:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    sget-object v3, Lcom/gen5w/launcher/render/ThemePackManager$SourceType;->USB:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eq v2, v3, :cond_15

    iget-object v2, v1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->sourceType:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    sget-object v3, Lcom/gen5w/launcher/render/ThemePackManager$SourceType;->USB_ZIP:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    if-ne v2, v3, :cond_13

    goto :goto_15

    :cond_13
    const/4 v2, 0x0

    goto :goto_16

    :cond_15
    :goto_15
    const/4 v2, 0x1

    .line 497
    :goto_16
    iget-boolean v3, v1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->isActive:Z

    if-eqz v3, :cond_1e

    const v3, -0xef467f

    goto :goto_27

    :cond_1e
    if-eqz v2, :cond_24

    const v3, -0xc74208

    goto :goto_27

    :cond_24
    const v3, 0x44568bb5

    .line 499
    :goto_27
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 500
    invoke-virtual {v8, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v9, 0xe

    const/16 v10, 0x10

    .line 501
    invoke-virtual {v8, v10, v9, v10, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v9, -0x27efe5d7

    const/high16 v10, 0x41800000    # 16.0f

    .line 502
    iget-boolean v11, v1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->isActive:Z

    const/4 v12, 0x3

    if-eqz v11, :cond_42

    const/4 v11, 0x3

    goto :goto_43

    :cond_42
    const/4 v11, 0x2

    :goto_43
    invoke-static {v9, v3, v10, v11}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBox(IIFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 505
    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const v9, -0xf7f1e8

    const v10, 0x33477ba8

    const/high16 v11, 0x41400000    # 12.0f

    .line 506
    invoke-static {v9, v10, v11, v4}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBox(IIFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v3, v9}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 507
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v10, 0x98

    const/4 v11, -0x1

    invoke-direct {v9, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v10, 0xa

    .line 508
    iput v10, v9, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 510
    iget-object v13, v1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->thumbnailFile:Ljava/io/File;

    const/high16 v14, 0x41500000    # 13.0f

    if-nez v13, :cond_e6

    iget-object v13, v1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->zipFile:Ljava/io/File;

    if-nez v13, :cond_e6

    iget-object v13, v1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->zipThumbnailBytes:[B

    if-eqz v13, :cond_7e

    iget-object v13, v1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->zipThumbnailBytes:[B

    array-length v13, v13

    if-lez v13, :cond_7e

    goto :goto_e6

    .line 517
    :cond_7e
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 518
    invoke-virtual {v13, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v15, 0x11

    .line 519
    invoke-virtual {v13, v15}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 520
    iget-object v15, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->defaultPackIcon:Landroid/graphics/drawable/Drawable;

    if-eqz v15, :cond_ba

    .line 521
    new-instance v15, Landroid/widget/ImageView;

    invoke-direct {v15, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 522
    iget-object v6, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->defaultPackIcon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v6}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v6

    if-eqz v6, :cond_ab

    .line 523
    iget-object v6, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->defaultPackIcon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v6}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v6

    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/ThemeManagerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable(Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    goto :goto_ad

    .line 524
    :cond_ab
    iget-object v6, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->defaultPackIcon:Landroid/graphics/drawable/Drawable;

    .line 522
    :goto_ad
    invoke-virtual {v15, v6}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 525
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v7, 0x2a

    invoke-direct {v6, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v15, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 527
    :cond_ba
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 528
    iget-object v7, v1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->sourceType:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    sget-object v15, Lcom/gen5w/launcher/render/ThemePackManager$SourceType;->BUNDLED:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    if-ne v7, v15, :cond_c8

    const-string v7, "Built-in Default Theme"

    goto :goto_ca

    :cond_c8
    const-string v7, "No Thumbnail Preview"

    :goto_ca
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v7, -0x9b8b75

    .line 529
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 530
    invoke-virtual {v6, v5, v14}, Landroid/widget/TextView;->setTextSize(IF)V

    const/4 v7, 0x6

    .line 531
    invoke-virtual {v6, v5, v7, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 532
    invoke-virtual {v13, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 533
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v13, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_111

    .line 511
    :cond_e6
    :goto_e6
    new-instance v6, Landroid/widget/ImageView;

    invoke-direct {v6, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 512
    sget-object v7, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 513
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v7, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v6, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 515
    iget-object v7, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->thumbnailLoader:Lcom/gen5w/launcher/store/StoreThumbnailLoader;

    iget-object v13, v1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->thumbnailFile:Ljava/io/File;

    iget-object v15, v1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->zipFile:Ljava/io/File;

    iget-object v10, v1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->zipThumbnailBytes:[B

    const/16 v21, 0x208

    const/16 v22, 0xc3

    move-object/from16 v16, v7

    move-object/from16 v17, v6

    move-object/from16 v18, v13

    move-object/from16 v19, v15

    move-object/from16 v20, v10

    invoke-virtual/range {v16 .. v22}, Lcom/gen5w/launcher/store/StoreThumbnailLoader;->loadLocalThumbnail(Landroid/widget/ImageView;Ljava/io/File;Ljava/io/File;[BII)V

    .line 538
    :goto_111
    iget-object v6, v1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->category:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    const v7, -0x822c04

    const/4 v10, -0x2

    const/16 v13, 0x8

    if-nez v6, :cond_135

    .line 539
    iget-object v6, v1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->category:Ljava/lang/String;

    const v15, -0x33f4ece0    # -3.64576E7f

    invoke-direct {v0, v6, v15, v7}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeOverlayPill(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v6

    .line 540
    new-instance v15, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v7, 0x33

    invoke-direct {v15, v10, v10, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 542
    invoke-virtual {v15, v13, v13, v13, v13}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 543
    invoke-virtual {v3, v6, v15}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 547
    :cond_135
    iget-boolean v6, v1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->isActive:Z

    if-eqz v6, :cond_13c

    const-string v6, "ACTIVE"

    goto :goto_154

    .line 548
    :cond_13c
    iget-object v6, v1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->sourceType:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    sget-object v7, Lcom/gen5w/launcher/render/ThemePackManager$SourceType;->USB_ZIP:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    if-ne v6, v7, :cond_145

    const-string v6, "USB ZIP"

    goto :goto_154

    .line 549
    :cond_145
    iget-object v6, v1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->sourceType:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    sget-object v7, Lcom/gen5w/launcher/render/ThemePackManager$SourceType;->USB:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    if-ne v6, v7, :cond_14e

    const-string v6, "USB DIR"

    goto :goto_154

    .line 550
    :cond_14e
    iget-object v6, v1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->sourceType:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    invoke-virtual {v6}, Lcom/gen5w/launcher/render/ThemePackManager$SourceType;->name()Ljava/lang/String;

    move-result-object v6

    .line 553
    :goto_154
    iget-boolean v7, v1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->isActive:Z

    if-eqz v7, :cond_15c

    const v7, -0x33f9b1c5    # -3.5207404E7f

    goto :goto_165

    :cond_15c
    if-eqz v2, :cond_162

    const v7, -0x33f3c4a2    # -3.676095E7f

    goto :goto_165

    :cond_162
    const v7, -0x33e1d6c5    # -4.1460972E7f

    .line 554
    :goto_165
    iget-boolean v15, v1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->isActive:Z

    if-eqz v15, :cond_16d

    const v2, -0x911849

    goto :goto_176

    :cond_16d
    if-eqz v2, :cond_173

    const v2, -0x822c04

    goto :goto_176

    :cond_173
    const v2, -0x342a1f

    .line 551
    :goto_176
    invoke-direct {v0, v6, v7, v2}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeOverlayPill(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    .line 555
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v7, 0x35

    invoke-direct {v6, v10, v10, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 557
    invoke-virtual {v6, v13, v13, v13, v13}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 558
    invoke-virtual {v3, v2, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 560
    new-instance v2, Lcom/gen5w/launcher/ThemeManagerActivity$9;

    invoke-direct {v2, v0, v1}, Lcom/gen5w/launcher/ThemeManagerActivity$9;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity;Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;)V

    invoke-virtual {v3, v2}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 567
    invoke-virtual {v8, v3, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 570
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 571
    iget-object v3, v1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 572
    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 573
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v3, 0x41a00000    # 20.0f

    .line 574
    invoke-virtual {v2, v5, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 575
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 576
    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 577
    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 579
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 580
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, v1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->author:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "  \u2022  v"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->version:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 581
    iget v6, v1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->revision:I

    if-le v6, v4, :cond_1ea

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, " (r"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, v1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->revision:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ")"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_1ec

    :cond_1ea
    const-string v6, ""

    :goto_1ec
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "  \u2022  "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->id:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 580
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v3, -0x6b5c48

    .line 583
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 584
    invoke-virtual {v2, v5, v14}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 585
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 586
    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 587
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 589
    iput v12, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/16 v4, 0xa

    .line 590
    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 591
    invoke-virtual {v8, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 593
    iget-object v2, v1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->error:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_24f

    .line 594
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 595
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Invalid: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->error:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, -0x35a5b

    .line 596
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 597
    invoke-virtual {v2, v5, v14}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 598
    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v8

    .line 602
    :cond_24f
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 603
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 604
    iget-object v3, v1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->sourceType:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    sget-object v4, Lcom/gen5w/launcher/render/ThemePackManager$SourceType;->USB_ZIP:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    const/high16 v6, 0x41700000    # 15.0f

    if-ne v3, v4, :cond_278

    const-string v3, "Import ZIP & Apply"

    const v4, -0xf9a0ba

    const v7, -0xef467f

    .line 605
    invoke-direct {v0, v3, v4, v7, v6}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBtn(Ljava/lang/String;IIF)Landroid/widget/TextView;

    move-result-object v3

    .line 606
    new-instance v4, Lcom/gen5w/launcher/ThemeManagerActivity$10;

    invoke-direct {v4, v0, v1}, Lcom/gen5w/launcher/ThemeManagerActivity$10;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity;Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 613
    invoke-static {v2, v3, v5}, Lcom/gen5w/launcher/ThemeManagerActivity;->addRowBtn(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    goto/16 :goto_317

    :cond_278
    const v7, -0xef467f

    .line 614
    iget-object v3, v1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->sourceType:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    sget-object v4, Lcom/gen5w/launcher/render/ThemePackManager$SourceType;->USB:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    if-ne v3, v4, :cond_2ad

    const-string v3, "Import & Apply"

    const v4, -0xf9a0ba

    .line 615
    invoke-direct {v0, v3, v4, v7, v6}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBtn(Ljava/lang/String;IIF)Landroid/widget/TextView;

    move-result-object v3

    .line 616
    new-instance v4, Lcom/gen5w/launcher/ThemeManagerActivity$11;

    invoke-direct {v4, v0, v1}, Lcom/gen5w/launcher/ThemeManagerActivity$11;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity;Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 623
    invoke-static {v2, v3, v13}, Lcom/gen5w/launcher/ThemeManagerActivity;->addRowBtn(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    const-string v3, "Preview Live"

    const v4, -0xe1c5a1

    const v9, -0xc74208

    .line 625
    invoke-direct {v0, v3, v4, v9, v6}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBtn(Ljava/lang/String;IIF)Landroid/widget/TextView;

    move-result-object v3

    .line 626
    new-instance v4, Lcom/gen5w/launcher/ThemeManagerActivity$12;

    invoke-direct {v4, v0, v1}, Lcom/gen5w/launcher/ThemeManagerActivity$12;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity;Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 635
    invoke-static {v2, v3, v5}, Lcom/gen5w/launcher/ThemeManagerActivity;->addRowBtn(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    goto :goto_317

    :cond_2ad
    const v9, -0xc74208

    .line 638
    iget-boolean v3, v1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->isActive:Z

    if-eqz v3, :cond_2b7

    const-string v3, "Active Now"

    goto :goto_2b9

    :cond_2b7
    const-string v3, "Activate"

    .line 639
    :goto_2b9
    iget-boolean v4, v1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->isActive:Z

    if-eqz v4, :cond_2c1

    const v4, -0xe1d6c5

    goto :goto_2c4

    :cond_2c1
    const v4, -0xf1b591

    .line 640
    :goto_2c4
    iget-boolean v10, v1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->isActive:Z

    if-eqz v10, :cond_2c9

    goto :goto_2cc

    :cond_2c9
    const v7, -0xc74208

    .line 637
    :goto_2cc
    invoke-direct {v0, v3, v4, v7, v6}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBtn(Ljava/lang/String;IIF)Landroid/widget/TextView;

    move-result-object v3

    .line 642
    new-instance v4, Lcom/gen5w/launcher/ThemeManagerActivity$13;

    invoke-direct {v4, v0, v1}, Lcom/gen5w/launcher/ThemeManagerActivity$13;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity;Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 652
    invoke-static {v2, v3, v13}, Lcom/gen5w/launcher/ThemeManagerActivity;->addRowBtn(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    const-string v3, "Details"

    const v4, -0xe8dac8

    const v7, -0xb8aa97

    .line 654
    invoke-direct {v0, v3, v4, v7, v6}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBtn(Ljava/lang/String;IIF)Landroid/widget/TextView;

    move-result-object v3

    .line 655
    new-instance v4, Lcom/gen5w/launcher/ThemeManagerActivity$14;

    invoke-direct {v4, v0, v1}, Lcom/gen5w/launcher/ThemeManagerActivity$14;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity;Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 662
    iget-object v4, v1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->sourceType:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    sget-object v7, Lcom/gen5w/launcher/render/ThemePackManager$SourceType;->INSTALLED:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    if-ne v4, v7, :cond_2f6

    goto :goto_2f7

    :cond_2f6
    const/4 v13, 0x0

    :goto_2f7
    invoke-static {v2, v3, v13}, Lcom/gen5w/launcher/ThemeManagerActivity;->addRowBtn(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 664
    iget-object v3, v1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->sourceType:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    sget-object v4, Lcom/gen5w/launcher/render/ThemePackManager$SourceType;->INSTALLED:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    if-ne v3, v4, :cond_317

    const-string v3, "Delete"

    const v4, -0x80e2e3

    const v7, -0x10bbbc

    .line 665
    invoke-direct {v0, v3, v4, v7, v6}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBtn(Ljava/lang/String;IIF)Landroid/widget/TextView;

    move-result-object v3

    .line 666
    new-instance v4, Lcom/gen5w/launcher/ThemeManagerActivity$15;

    invoke-direct {v4, v0, v1}, Lcom/gen5w/launcher/ThemeManagerActivity$15;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity;Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 673
    invoke-static {v2, v3, v5}, Lcom/gen5w/launcher/ThemeManagerActivity;->addRowBtn(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 676
    :cond_317
    :goto_317
    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v8
.end method

.method private buildInstalledTab()V
    .registers 11

    .line 385
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->installedRoot:Landroid/widget/LinearLayout;

    .line 386
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->installedRoot:Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 388
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 389
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    .line 390
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v3, 0x6

    const/4 v4, 0x4

    const/16 v5, 0xa

    .line 391
    invoke-virtual {v0, v3, v4, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 393
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->usbHintView:Landroid/widget/TextView;

    .line 394
    iget-object v4, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->usbHintView:Landroid/widget/TextView;

    const-string v5, "USB paths: /Gen5WLauncher/pack, /packs/<name>, and *.zip bundles"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 395
    iget-object v4, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->usbHintView:Landroid/widget/TextView;

    const v5, -0x6b5c48

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 396
    iget-object v4, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->usbHintView:Landroid/widget/TextView;

    const/high16 v5, 0x41700000    # 15.0f

    invoke-virtual {v4, v2, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 397
    iget-object v4, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->usbHintView:Landroid/widget/TextView;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, -0x2

    invoke-direct {v5, v2, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 399
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->freeSpaceView:Landroid/widget/TextView;

    .line 400
    iget-object v4, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->freeSpaceView:Landroid/widget/TextView;

    const v5, -0x342a1f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 401
    iget-object v4, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->freeSpaceView:Landroid/widget/TextView;

    const/high16 v5, 0x41600000    # 14.0f

    invoke-virtual {v4, v2, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 402
    iget-object v4, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->freeSpaceView:Landroid/widget/TextView;

    const/16 v5, 0xc

    invoke-virtual {v4, v5, v3, v5, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 403
    iget-object v3, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->freeSpaceView:Landroid/widget/TextView;

    const v4, -0xefe6d8

    const v8, 0x44568bb5

    const/high16 v9, 0x41200000    # 10.0f

    invoke-static {v4, v8, v9, v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBox(IIFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 404
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 406
    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 407
    iget-object v4, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->freeSpaceView:Landroid/widget/TextView;

    invoke-virtual {v0, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v3, "Rescan USB"

    const v4, -0xf1b591

    const v5, -0xc74208

    const/high16 v8, 0x41800000    # 16.0f

    .line 409
    invoke-direct {p0, v3, v4, v5, v8}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBtn(Ljava/lang/String;IIF)Landroid/widget/TextView;

    move-result-object v3

    .line 410
    new-instance v4, Lcom/gen5w/launcher/ThemeManagerActivity$7;

    invoke-direct {v4, p0}, Lcom/gen5w/launcher/ThemeManagerActivity$7;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 418
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 419
    iget-object v3, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->installedRoot:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 421
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 422
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->installedGridHost:Landroid/widget/LinearLayout;

    .line 423
    iget-object v3, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->installedGridHost:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 424
    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->installedGridHost:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v7}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 426
    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->installedRoot:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v4, v2, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private buildStoreTab()V
    .registers 18

    move-object/from16 v0, p0

    .line 778
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeRoot:Landroid/widget/LinearLayout;

    .line 779
    iget-object v1, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeRoot:Landroid/widget/LinearLayout;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 782
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    .line 783
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    .line 784
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v5, 0xc

    const/16 v6, 0x8

    .line 785
    invoke-virtual {v1, v5, v6, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/high16 v7, 0x41600000    # 14.0f

    const v8, -0x33f2e9dc    # -3.6984976E7f

    const v9, 0x33477ba8

    .line 786
    invoke-static {v8, v9, v7, v2}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBox(IIFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 787
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    const/4 v10, -0x2

    invoke-direct {v8, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v11, 0xa

    .line 789
    iput v11, v8, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    const-string v12, "Category: All Categories \u25bc"

    const v13, -0xc74208

    const v14, -0xecddca

    const/high16 v15, 0x41700000    # 15.0f

    .line 791
    invoke-direct {v0, v12, v14, v13, v15}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBtn(Ljava/lang/String;IIF)Landroid/widget/TextView;

    move-result-object v12

    iput-object v12, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->categoryPickerBtn:Landroid/widget/TextView;

    .line 792
    iget-object v12, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->categoryPickerBtn:Landroid/widget/TextView;

    new-instance v4, Lcom/gen5w/launcher/ThemeManagerActivity$19;

    invoke-direct {v4, v0}, Lcom/gen5w/launcher/ThemeManagerActivity$19;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity;)V

    invoke-virtual {v12, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 799
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 801
    iput v11, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 802
    iget-object v12, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->categoryPickerBtn:Landroid/widget/TextView;

    invoke-virtual {v1, v12, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 804
    new-instance v4, Landroid/widget/EditText;

    invoke-direct {v4, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->searchBox:Landroid/widget/EditText;

    .line 805
    iget-object v4, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->searchBox:Landroid/widget/EditText;

    const-string v12, "Search name, author, tag..."

    invoke-virtual {v4, v12}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 806
    iget-object v4, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->searchBox:Landroid/widget/EditText;

    const v12, -0x9b8b75

    invoke-virtual {v4, v12}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 807
    iget-object v4, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->searchBox:Landroid/widget/EditText;

    invoke-virtual {v4, v9}, Landroid/widget/EditText;->setTextColor(I)V

    .line 808
    iget-object v4, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->searchBox:Landroid/widget/EditText;

    const/high16 v9, 0x41800000    # 16.0f

    invoke-virtual {v4, v3, v9}, Landroid/widget/EditText;->setTextSize(IF)V

    .line 809
    iget-object v4, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->searchBox:Landroid/widget/EditText;

    invoke-virtual {v4, v2}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 810
    iget-object v4, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->searchBox:Landroid/widget/EditText;

    const/4 v9, 0x3

    invoke-virtual {v4, v9}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 811
    iget-object v4, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->searchBox:Landroid/widget/EditText;

    const/16 v9, 0xe

    invoke-virtual {v4, v9, v6, v9, v6}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 812
    iget-object v4, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->searchBox:Landroid/widget/EditText;

    const v9, -0xf7f1e8

    const v14, 0x44477ba8

    const/high16 v11, 0x41200000    # 10.0f

    invoke-static {v9, v14, v11, v2}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBox(IIFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v4, v9}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 813
    iget-object v4, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->searchBox:Landroid/widget/EditText;

    new-instance v9, Lcom/gen5w/launcher/ThemeManagerActivity$20;

    invoke-direct {v9, v0}, Lcom/gen5w/launcher/ThemeManagerActivity$20;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity;)V

    invoke-virtual {v4, v9}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 824
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v4, v3, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 825
    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 826
    iget-object v11, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->searchBox:Landroid/widget/EditText;

    invoke-virtual {v1, v11, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v4, "Search"

    const v11, -0xf1b591

    .line 828
    invoke-direct {v0, v4, v11, v13, v15}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBtn(Ljava/lang/String;IIF)Landroid/widget/TextView;

    move-result-object v4

    .line 829
    new-instance v11, Lcom/gen5w/launcher/ThemeManagerActivity$21;

    invoke-direct {v11, v0}, Lcom/gen5w/launcher/ThemeManagerActivity$21;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity;)V

    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 836
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 838
    iput v6, v11, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 839
    invoke-virtual {v1, v4, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v4, "Clear"

    const v11, -0xe1d6c5

    .line 841
    invoke-direct {v0, v4, v11, v12, v15}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBtn(Ljava/lang/String;IIF)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->clearSearchBtn:Landroid/widget/TextView;

    .line 842
    iget-object v4, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->clearSearchBtn:Landroid/widget/TextView;

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 843
    iget-object v4, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->clearSearchBtn:Landroid/widget/TextView;

    new-instance v11, Lcom/gen5w/launcher/ThemeManagerActivity$22;

    invoke-direct {v11, v0}, Lcom/gen5w/launcher/ThemeManagerActivity$22;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity;)V

    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 854
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 856
    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 857
    iget-object v11, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->clearSearchBtn:Landroid/widget/TextView;

    invoke-virtual {v1, v11, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 859
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v11, "Newest"

    .line 860
    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v11, -0x822c04

    .line 861
    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 862
    sget-object v11, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v11, 0x41500000    # 13.0f

    .line 863
    invoke-virtual {v4, v3, v11}, Landroid/widget/TextView;->setTextSize(IF)V

    const/4 v11, 0x7

    const/4 v12, 0x7

    .line 864
    invoke-virtual {v4, v5, v11, v5, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    const v11, -0xf4e7d8

    const v12, 0x4438bdf8

    const/high16 v13, 0x41200000    # 10.0f

    .line 865
    invoke-static {v11, v12, v13, v2}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBox(IIFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v11

    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 866
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 868
    iput v6, v11, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 869
    invoke-virtual {v1, v4, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 871
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeCountView:Landroid/widget/TextView;

    .line 872
    iget-object v4, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeCountView:Landroid/widget/TextView;

    const-string v11, ""

    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 873
    iget-object v4, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeCountView:Landroid/widget/TextView;

    const v11, -0x6b5c48

    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 874
    iget-object v4, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeCountView:Landroid/widget/TextView;

    invoke-virtual {v4, v3, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 875
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v7, 0xa

    .line 877
    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 878
    iget-object v7, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeCountView:Landroid/widget/TextView;

    invoke-virtual {v1, v7, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v4, "Refresh"

    const v7, -0xb8aa97

    const v11, -0xecddca

    .line 880
    invoke-direct {v0, v4, v11, v7, v15}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBtn(Ljava/lang/String;IIF)Landroid/widget/TextView;

    move-result-object v4

    .line 881
    new-instance v7, Lcom/gen5w/launcher/ThemeManagerActivity$23;

    invoke-direct {v7, v0}, Lcom/gen5w/launcher/ThemeManagerActivity$23;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity;)V

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 888
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 889
    iget-object v4, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeRoot:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 892
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 893
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    .line 894
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v4, 0xe

    .line 895
    invoke-virtual {v1, v4, v6, v4, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v4, -0x33f7e1da    # -3.5682456E7f

    const v7, 0x5510b981

    const/high16 v8, 0x41400000    # 12.0f

    .line 896
    invoke-static {v4, v7, v8, v2}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBox(IIFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 897
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v4, v7, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v7, 0xa

    .line 899
    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 901
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v8, "MAKE YOUR OWN THEMES"

    .line 902
    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v8, -0xcb2c67

    .line 903
    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 904
    sget-object v8, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v8, 0x41400000    # 12.0f

    .line 905
    invoke-virtual {v7, v3, v8}, Landroid/widget/TextView;->setTextSize(IF)V

    const/4 v8, 0x4

    const/4 v11, 0x4

    const/16 v12, 0xa

    .line 906
    invoke-virtual {v7, v12, v8, v12, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    const v8, -0xf9b1c5

    const v11, 0x6610b981

    const/high16 v12, 0x41000000    # 8.0f

    .line 907
    invoke-static {v8, v11, v12, v2}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBox(IIFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 908
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 910
    iput v5, v8, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 911
    invoke-virtual {v1, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 913
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v7, "Visit market.ioniqthemes.com on your computer to build & share your own custom themes with Gen5W Studio."

    .line 914
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v7, -0x1d1710

    .line 915
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 916
    invoke-virtual {v5, v3, v15}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 917
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v3, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 919
    iget-object v5, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeRoot:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 921
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeStatusBanner:Landroid/widget/LinearLayout;

    .line 922
    iget-object v1, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeStatusBanner:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 923
    iget-object v1, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeStatusBanner:Landroid/widget/LinearLayout;

    const/16 v4, 0x11

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 924
    iget-object v1, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeStatusBanner:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 925
    iget-object v1, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeRoot:Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeStatusBanner:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v5, v6, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 928
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 929
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeGridHost:Landroid/widget/LinearLayout;

    .line 930
    iget-object v4, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeGridHost:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 931
    iget-object v2, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeGridHost:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v4, v6, v10}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 933
    iget-object v2, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeRoot:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v6, v3, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private buildStoreThemeCard(Lcom/gen5w/launcher/store/StoreThemeListing;Ljava/util/Map;)Landroid/view/View;
    .registers 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gen5w/launcher/store/StoreThemeListing;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;",
            ">;)",
            "Landroid/view/View;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 1186
    invoke-static/range {p1 .. p2}, Lcom/gen5w/launcher/ThemeManagerActivity;->findMatch(Lcom/gen5w/launcher/store/StoreThemeListing;Ljava/util/Map;)Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;

    move-result-object v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_e

    const/4 v5, 0x1

    goto :goto_f

    :cond_e
    const/4 v5, 0x0

    :goto_f
    if-eqz v5, :cond_23

    .line 1188
    iget v6, v1, Lcom/gen5w/launcher/store/StoreThemeListing;->revision:I

    iget v7, v2, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->revision:I

    if-gt v6, v7, :cond_21

    iget-object v6, v1, Lcom/gen5w/launcher/store/StoreThemeListing;->version:Ljava/lang/String;

    iget-object v7, v2, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->version:Ljava/lang/String;

    .line 1189
    invoke-static {v6, v7}, Lcom/gen5w/launcher/store/StoreThemeListing;->compareVersions(Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    if-lez v6, :cond_23

    :cond_21
    const/4 v6, 0x1

    goto :goto_24

    :cond_23
    const/4 v6, 0x0

    .line 1190
    :goto_24
    iget-object v7, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->currentAppVersion:Ljava/lang/String;

    invoke-virtual {v1, v7}, Lcom/gen5w/launcher/store/StoreThemeListing;->isCompatibleWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v2, :cond_34

    .line 1192
    iget-boolean v9, v2, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->isActive:Z

    if-eqz v9, :cond_34

    const v9, -0xef467f

    goto :goto_3d

    :cond_34
    if-eqz v6, :cond_3a

    const v9, -0xa61f5

    goto :goto_3d

    :cond_3a
    const v9, 0x5538bdf8

    .line 1195
    :goto_3d
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1196
    invoke-virtual {v10, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v11, 0xe

    const/16 v12, 0x10

    .line 1197
    invoke-virtual {v10, v12, v11, v12, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v11, -0x27efe5d7

    const/high16 v13, 0x41800000    # 16.0f

    const/4 v14, 0x2

    .line 1198
    invoke-static {v11, v9, v13, v14}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBox(IIFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v10, v9}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1201
    new-instance v9, Landroid/widget/FrameLayout;

    invoke-direct {v9, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const v11, -0xf8f3eb

    const v13, 0x33477ba8

    const/high16 v14, 0x41400000    # 12.0f

    .line 1202
    invoke-static {v11, v13, v14, v3}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBox(IIFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1203
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v13, 0xae

    const/4 v15, -0x1

    invoke-direct {v11, v15, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v13, 0xa

    .line 1205
    iput v13, v11, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1207
    new-instance v13, Landroid/widget/TextView;

    invoke-direct {v13, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v8, "Tap for Preview & Details"

    .line 1208
    invoke-virtual {v13, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v8, -0x9b8b75

    .line 1209
    invoke-virtual {v13, v8}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v8, 0x41600000    # 14.0f

    .line 1210
    invoke-virtual {v13, v4, v8}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 v8, 0x11

    .line 1211
    invoke-virtual {v13, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 1212
    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v8, v15, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v13, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1215
    new-instance v8, Landroid/widget/ImageView;

    invoke-direct {v8, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1216
    sget-object v13, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v8, v13}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1217
    new-instance v13, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v13, v15, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v8, v13}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1219
    iget-object v13, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->thumbnailLoader:Lcom/gen5w/launcher/store/StoreThumbnailLoader;

    iget-object v14, v1, Lcom/gen5w/launcher/store/StoreThemeListing;->thumbnailUrl:Ljava/lang/String;

    const/16 v12, 0x208

    const/16 v3, 0xc3

    invoke-virtual {v13, v8, v14, v12, v3}, Lcom/gen5w/launcher/store/StoreThumbnailLoader;->loadRemoteThumbnail(Landroid/widget/ImageView;Ljava/lang/String;II)V

    .line 1221
    iget-object v3, v1, Lcom/gen5w/launcher/store/StoreThemeListing;->category:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    const v8, -0xc74208

    const/4 v12, -0x2

    const/16 v13, 0x8

    if-nez v3, :cond_dc

    .line 1222
    iget-object v3, v1, Lcom/gen5w/launcher/store/StoreThemeListing;->category:Ljava/lang/String;

    const v14, -0x27f5eadb

    invoke-direct {v0, v3, v14, v8}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeOverlayPill(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    .line 1223
    new-instance v14, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v8, 0x33

    invoke-direct {v14, v12, v12, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 1225
    invoke-virtual {v14, v13, v13, v13, v13}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 1226
    invoke-virtual {v9, v3, v14}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_dc
    if-eqz v5, :cond_120

    if-eqz v6, :cond_f4

    .line 1230
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "UPDATE r"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v1, Lcom/gen5w/launcher/store/StoreThemeListing;->revision:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_fd

    .line 1231
    :cond_f4
    iget-boolean v2, v2, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->isActive:Z

    if-eqz v2, :cond_fb

    const-string v2, "ACTIVE"

    goto :goto_fd

    :cond_fb
    const-string v2, "INSTALLED"

    :goto_fd
    if-eqz v6, :cond_103

    const v3, -0x3387caf1    # -6.5066044E7f

    goto :goto_106

    :cond_103
    const v3, -0x33f9b1c5    # -3.5207404E7f

    :goto_106
    if-eqz v6, :cond_10c

    const v5, -0x21976

    goto :goto_10f

    :cond_10c
    const v5, -0x911849

    .line 1234
    :goto_10f
    invoke-direct {v0, v2, v3, v5}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeOverlayPill(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    .line 1235
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v5, 0x35

    invoke-direct {v3, v12, v12, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 1237
    invoke-virtual {v3, v13, v13, v13, v13}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 1238
    invoke-virtual {v9, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1240
    :cond_120
    invoke-virtual {v10, v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1242
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1243
    iget-object v3, v1, Lcom/gen5w/launcher/store/StoreThemeListing;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1244
    invoke-virtual {v2, v15}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1245
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v3, 0x41a00000    # 20.0f

    .line 1246
    invoke-virtual {v2, v4, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    const/4 v3, 0x1

    .line 1247
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1248
    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1249
    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1251
    iget-boolean v2, v1, Lcom/gen5w/launcher/store/StoreThemeListing;->showSystemBar:Z

    if-eqz v2, :cond_14d

    const-string v2, "Bar 630p"

    goto :goto_14f

    :cond_14d
    const-string v2, "Full 720p"

    .line 1252
    :goto_14f
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1253
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, v1, Lcom/gen5w/launcher/store/StoreThemeListing;->author:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "  \u2022  v"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v1, Lcom/gen5w/launcher/store/StoreThemeListing;->version:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " (r"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v1, Lcom/gen5w/launcher/store/StoreThemeListing;->revision:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ")  \u2022  "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v8, v1, Lcom/gen5w/launcher/store/StoreThemeListing;->fileSizeBytes:J

    .line 1255
    invoke-static {v8, v9}, Lcom/gen5w/launcher/store/StoreThemeListing;->formatByteSize(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1253
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v5, -0x6b5c48

    .line 1256
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v5, 0x41500000    # 13.0f

    .line 1257
    invoke-virtual {v3, v4, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    const/4 v5, 0x1

    .line 1258
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1259
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1260
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v15, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v6, 0x3

    .line 1262
    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/4 v8, 0x6

    .line 1263
    iput v8, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1264
    invoke-virtual {v10, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1266
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1267
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v5, 0x10

    .line 1268
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1270
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1271
    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v2, -0x342a1f

    .line 1272
    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v2, 0x41400000    # 12.0f

    .line 1273
    invoke-virtual {v5, v4, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1274
    invoke-virtual {v5, v13, v6, v13, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    const v2, -0xe8dac8

    const v8, 0x3364748b

    const/high16 v9, 0x41000000    # 8.0f

    const/4 v11, 0x1

    .line 1275
    invoke-static {v2, v8, v9, v11}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBox(IIFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1276
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-nez v7, :cond_227

    .line 1279
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1280
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Needs v"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v1, Lcom/gen5w/launcher/store/StoreThemeListing;->minAppVersion:Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "+"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v5, -0x32cb3

    .line 1281
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v5, 0x41400000    # 12.0f

    .line 1282
    invoke-virtual {v2, v4, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1283
    invoke-virtual {v2, v13, v6, v13, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    const v5, 0x5578350f

    const/4 v6, 0x1

    const v7, -0xa61f5

    .line 1284
    invoke-static {v5, v7, v9, v6}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBox(IIFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1285
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1287
    iput v13, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1288
    invoke-virtual {v3, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1291
    :cond_227
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1292
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, 0x1

    invoke-direct {v5, v4, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1294
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v5, "View Details \u203a"

    .line 1295
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v5, -0xc74208

    .line 1296
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1297
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v5, 0x41600000    # 14.0f

    .line 1298
    invoke-virtual {v2, v4, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1299
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1301
    invoke-virtual {v10, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1303
    new-instance v2, Lcom/gen5w/launcher/ThemeManagerActivity$29;

    invoke-direct {v2, v0, v1}, Lcom/gen5w/launcher/ThemeManagerActivity$29;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity;Lcom/gen5w/launcher/store/StoreThemeListing;)V

    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v10
.end method

.method private closeDetailModal()V
    .registers 3

    .line 1822
    iget-boolean v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->downloadInFlight:Z

    if-eqz v0, :cond_f

    const/4 v0, 0x1

    .line 1823
    iput-boolean v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->downloadCancelRequested:Z

    .line 1824
    iget v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->activeDownloadSeq:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->activeDownloadSeq:I

    const/4 v0, 0x0

    .line 1825
    iput-boolean v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->downloadInFlight:Z

    .line 1827
    :cond_f
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailModal:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_1a

    .line 1828
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailModal:Landroid/widget/FrameLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    :cond_1a
    return-void
.end method

.method private confirmDeleteInstalledPack(Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;)V
    .registers 5

    .line 681
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Delete \""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\"?"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 682
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "This removes the downloaded theme files from internal storage on the head unit."

    .line 683
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Cancel"

    const/4 v2, 0x0

    .line 684
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Delete"

    new-instance v2, Lcom/gen5w/launcher/ThemeManagerActivity$16;

    invoke-direct {v2, p0, p1}, Lcom/gen5w/launcher/ThemeManagerActivity$16;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity;Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;)V

    .line 685
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 696
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private static containsCategoryIgnoreCase(Ljava/util/List;Ljava/lang/String;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")Z"
        }
    .end annotation

    .line 2018
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_18

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 2019
    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 p0, 0x1

    return p0

    :cond_18
    const/4 p0, 0x0

    return p0
.end method

.method private fetchStoreCatalogAsync()V
    .registers 7

    const/4 v0, 0x1

    .line 969
    iput-boolean v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeLoading:Z

    const-string v1, ""

    .line 970
    iput-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeErrorMsg:Ljava/lang/String;

    .line 971
    iget v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->catalogRequestSeq:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->catalogRequestSeq:I

    const-string v2, "All Categories"

    .line 972
    iget-object v3, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->selectedCategory:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_19

    const-string v2, ""

    goto :goto_1b

    :cond_19
    iget-object v2, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->selectedCategory:Ljava/lang/String;

    .line 973
    :goto_1b
    iget-object v3, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->activeQuery:Ljava/lang/String;

    .line 975
    invoke-direct {p0}, Lcom/gen5w/launcher/ThemeManagerActivity;->renderStoreStatusLoading()V

    .line 977
    new-instance v4, Ljava/lang/Thread;

    new-instance v5, Lcom/gen5w/launcher/ThemeManagerActivity$25;

    invoke-direct {v5, p0, v2, v3, v1}, Lcom/gen5w/launcher/ThemeManagerActivity$25;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity;Ljava/lang/String;Ljava/lang/String;I)V

    const-string v1, "store-catalog-fetch"

    invoke-direct {v4, v5, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1009
    invoke-virtual {v4, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 1010
    invoke-virtual {v4}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static findMatch(Lcom/gen5w/launcher/store/StoreThemeListing;Ljava/util/Map;)Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gen5w/launcher/store/StoreThemeListing;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;",
            ">;)",
            "Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_33

    if-nez p1, :cond_6

    goto :goto_33

    .line 2008
    :cond_6
    iget-object v1, p0, Lcom/gen5w/launcher/store/StoreThemeListing;->id:Ljava/lang/String;

    if-eqz v1, :cond_32

    iget-object v1, p0, Lcom/gen5w/launcher/store/StoreThemeListing;->id:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_32

    .line 2009
    iget-object v1, p0, Lcom/gen5w/launcher/store/StoreThemeListing;->id:Ljava/lang/String;

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;

    if-eqz v1, :cond_23

    return-object v1

    .line 2011
    :cond_23
    iget-object p0, p0, Lcom/gen5w/launcher/store/StoreThemeListing;->id:Ljava/lang/String;

    invoke-static {p0}, Lcom/gen5w/launcher/render/ThemePackManager;->sanitizeId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;

    if-eqz p0, :cond_32

    return-object p0

    :cond_32
    return-object v0

    :cond_33
    :goto_33
    return-object v0
.end method

.method private hideSoftKeyboard()V
    .registers 4

    :try_start_0
    const-string v0, "input_method"

    .line 1984
    invoke-virtual {p0, v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 1985
    invoke-virtual {p0}, Lcom/gen5w/launcher/ThemeManagerActivity;->getCurrentFocus()Landroid/view/View;

    move-result-object v1

    if-eqz v0, :cond_18

    if-eqz v1, :cond_18

    .line 1987
    invoke-virtual {v1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
    :try_end_18
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_18} :catch_18

    :catch_18
    :cond_18
    return-void
.end method

.method private importUsbDirAsync(Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;)V
    .registers 6

    .line 700
    iget-boolean v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->usbImportInFlight:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    .line 703
    iput-boolean v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->usbImportInFlight:Z

    .line 704
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Importing "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "..."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {p0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 705
    invoke-virtual {p0}, Lcom/gen5w/launcher/ThemeManagerActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 706
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/gen5w/launcher/ThemeManagerActivity$17;

    invoke-direct {v3, p0, v1, p1}, Lcom/gen5w/launcher/ThemeManagerActivity$17;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity;Landroid/content/Context;Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;)V

    const-string p1, "usb-dir-importer"

    invoke-direct {v2, v3, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 732
    invoke-virtual {v2, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 733
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private importUsbZipAsync(Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;)V
    .registers 6

    .line 737
    iget-boolean v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->usbImportInFlight:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    .line 740
    iput-boolean v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->usbImportInFlight:Z

    .line 741
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Verifying & extracting "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "..."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {p0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 742
    invoke-virtual {p0}, Lcom/gen5w/launcher/ThemeManagerActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 743
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/gen5w/launcher/ThemeManagerActivity$18;

    invoke-direct {v3, p0, v1, p1}, Lcom/gen5w/launcher/ThemeManagerActivity$18;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity;Landroid/content/Context;Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;)V

    const-string p1, "usb-zip-importer"

    invoke-direct {v2, v3, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 769
    invoke-virtual {v2, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 770
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static makeBox(IIFI)Landroid/graphics/drawable/GradientDrawable;
    .registers 5

    .line 2089
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2090
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2091
    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-lez p3, :cond_12

    if-eqz p1, :cond_12

    .line 2093
    invoke-virtual {v0, p3, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_12
    return-object v0
.end method

.method private makeBtn(Ljava/lang/String;IIF)Landroid/widget/TextView;
    .registers 6

    .line 2060
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2061
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, -0x1

    .line 2062
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2063
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p1, 0x0

    .line 2064
    invoke-virtual {v0, p1, p4}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 p1, 0x11

    .line 2065
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    const/16 p1, 0x9

    const/16 p4, 0xe

    .line 2066
    invoke-virtual {v0, p4, p1, p4, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    const/high16 p1, 0x41400000    # 12.0f

    const/4 p4, 0x2

    .line 2067
    invoke-static {p2, p3, p1, p4}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBox(IIFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private makeHeaderBtn(Ljava/lang/String;II)Landroid/widget/TextView;
    .registers 7

    .line 2048
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2049
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, -0x1

    .line 2050
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2051
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p1, 0x0

    const/high16 v1, 0x41800000    # 16.0f

    .line 2052
    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 v1, 0x11

    .line 2053
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v1, 0x9

    const/16 v2, 0x10

    .line 2054
    invoke-virtual {v0, v2, v1, v2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    if-nez p3, :cond_26

    goto :goto_27

    :cond_26
    const/4 p1, 0x2

    :goto_27
    const/high16 v1, 0x41400000    # 12.0f

    .line 2055
    invoke-static {p2, p3, v1, p1}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBox(IIFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private makeOverlayPill(Ljava/lang/String;II)Landroid/widget/TextView;
    .registers 6

    .line 2072
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2073
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2074
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2075
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p1, 0x0

    const/high16 v1, 0x41400000    # 12.0f

    .line 2076
    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    const/4 p1, 0x4

    const/16 v1, 0xa

    .line 2077
    invoke-virtual {v0, v1, p1, v1, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    const/high16 p1, 0x41000000    # 8.0f

    const/4 v1, 0x1

    .line 2078
    invoke-static {p2, p3, p1, v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBox(IIFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private openGen5WHome()V
    .registers 3

    .line 1966
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/gen5w/launcher/MainActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x14000000

    .line 1967
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1968
    invoke-virtual {p0, v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->startActivity(Landroid/content/Intent;)V

    .line 1969
    invoke-direct {p0}, Lcom/gen5w/launcher/ThemeManagerActivity;->safeFinish()V

    return-void
.end method

.method private openLocalDetailModal(Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    :cond_3
    const/4 v0, 0x0

    .line 1326
    iput-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailStoreListing:Lcom/gen5w/launcher/store/StoreThemeListing;

    .line 1327
    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailLocalEntry:Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;

    .line 1328
    invoke-direct {p0}, Lcom/gen5w/launcher/ThemeManagerActivity;->showDetailModalInternal()V

    return-void
.end method

.method private openStockTesterOverlay()V
    .registers 5

    .line 1918
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->stockButtonsOverlay:Lcom/gen5w/launcher/StockButtonsOverlay;

    if-nez v0, :cond_20

    .line 1919
    new-instance v0, Lcom/gen5w/launcher/StockButtonsOverlay;

    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->soundPlayer:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    new-instance v2, Lcom/gen5w/launcher/ThemeManagerActivity$43;

    invoke-direct {v2, p0}, Lcom/gen5w/launcher/ThemeManagerActivity$43;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity;)V

    invoke-direct {v0, p0, v1, v2}, Lcom/gen5w/launcher/StockButtonsOverlay;-><init>(Landroid/content/Context;Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;Lcom/gen5w/launcher/StockButtonsOverlay$Listener;)V

    iput-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->stockButtonsOverlay:Lcom/gen5w/launcher/StockButtonsOverlay;

    .line 1935
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->rootFrame:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->stockButtonsOverlay:Lcom/gen5w/launcher/StockButtonsOverlay;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_25

    .line 1938
    :cond_20
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->stockButtonsOverlay:Lcom/gen5w/launcher/StockButtonsOverlay;

    invoke-virtual {v0}, Lcom/gen5w/launcher/StockButtonsOverlay;->reload()V

    .line 1940
    :goto_25
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->stockButtonsOverlay:Lcom/gen5w/launcher/StockButtonsOverlay;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/StockButtonsOverlay;->setVisibility(I)V

    .line 1941
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->stockButtonsOverlay:Lcom/gen5w/launcher/StockButtonsOverlay;

    invoke-virtual {v0}, Lcom/gen5w/launcher/StockButtonsOverlay;->bringToFront()V

    return-void
.end method

.method private openStoreDetailModal(Lcom/gen5w/launcher/store/StoreThemeListing;)V
    .registers 2

    if-nez p1, :cond_3

    return-void

    .line 1319
    :cond_3
    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailStoreListing:Lcom/gen5w/launcher/store/StoreThemeListing;

    const/4 p1, 0x0

    .line 1320
    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailLocalEntry:Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;

    .line 1321
    invoke-direct {p0}, Lcom/gen5w/launcher/ThemeManagerActivity;->showDetailModalInternal()V

    return-void
.end method

.method private openSwitcherOverlay()V
    .registers 5

    .line 1837
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;

    if-nez v0, :cond_1f

    .line 1838
    new-instance v0, Lcom/gen5w/launcher/SwitcherOverlayDialog;

    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->soundPlayer:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    new-instance v2, Lcom/gen5w/launcher/ThemeManagerActivity$41;

    invoke-direct {v2, p0}, Lcom/gen5w/launcher/ThemeManagerActivity$41;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity;)V

    invoke-direct {v0, p0, v1, v2}, Lcom/gen5w/launcher/SwitcherOverlayDialog;-><init>(Landroid/content/Context;Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;Lcom/gen5w/launcher/SwitcherOverlayDialog$Actions;)V

    iput-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;

    .line 1899
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->rootFrame:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1902
    :cond_1f
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->telemetry:Lcom/gen5w/launcher/ipc/TelemetryModel;

    invoke-virtual {v0}, Lcom/gen5w/launcher/ipc/TelemetryModel;->start()V

    .line 1903
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->setVisibility(I)V

    .line 1904
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;

    invoke-virtual {v0}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->bringToFront()V

    .line 1905
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;

    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->latestSwitcherStatus:Lcom/gen5w/launcher/ipc/SwitcherClient$Status;

    iget-object v2, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->telemetry:Lcom/gen5w/launcher/ipc/TelemetryModel;

    invoke-virtual {v2}, Lcom/gen5w/launcher/ipc/TelemetryModel;->getLatest()Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->update(Lcom/gen5w/launcher/ipc/SwitcherClient$Status;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)V

    const-string v0, "STATUS"

    .line 1906
    new-instance v1, Lcom/gen5w/launcher/ThemeManagerActivity$42;

    invoke-direct {v1, p0}, Lcom/gen5w/launcher/ThemeManagerActivity$42;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity;)V

    invoke-static {v0, v1}, Lcom/gen5w/launcher/ipc/SwitcherClient;->sendAsync(Ljava/lang/String;Lcom/gen5w/launcher/ipc/SwitcherClient$Callback;)V

    return-void
.end method

.method private openThemedSettingsLabOverlay()V
    .registers 5

    .line 1945
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->themedSettingsLab:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    if-nez v0, :cond_1f

    .line 1946
    new-instance v0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->soundPlayer:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    new-instance v2, Lcom/gen5w/launcher/ThemeManagerActivity$44;

    invoke-direct {v2, p0}, Lcom/gen5w/launcher/ThemeManagerActivity$44;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity;)V

    invoke-direct {v0, p0, v1, v2}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;-><init>(Landroid/content/Context;Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;Lcom/gen5w/launcher/ThemedSettingsLabOverlay$Listener;)V

    iput-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->themedSettingsLab:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    .line 1954
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->rootFrame:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->themedSettingsLab:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1f
    const-string v0, "gen5w_launcher_prefs"

    const/4 v1, 0x0

    .line 1957
    invoke-virtual {p0, v0, v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "theme_pack_source"

    const-string v3, "auto"

    .line 1958
    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1959
    iget-object v2, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->themedSettingsLab:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ThemePackLoader;->load(Landroid/content/Context;Ljava/lang/String;)Lcom/gen5w/launcher/model/ThemePack;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->updateActiveThemePack(Lcom/gen5w/launcher/model/ThemePack;)V

    .line 1960
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->themedSettingsLab:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    invoke-virtual {v0}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->reload()V

    .line 1961
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->themedSettingsLab:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->setVisibility(I)V

    .line 1962
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->themedSettingsLab:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    invoke-virtual {v0}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->bringToFront()V

    return-void
.end method

.method private openWifiSettings()V
    .registers 3

    .line 1974
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.WIFI_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v1, 0x10000000

    .line 1975
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1976
    invoke-virtual {p0, v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_f
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_f} :catch_10

    goto :goto_1a

    :catch_10
    const-string v0, "Open Android Setup -> Wi-Fi to connect."

    const/4 v1, 0x0

    .line 1978
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :goto_1a
    return-void
.end method

.method private populateLocalDetailRightPane(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;)V
    .registers 9

    const-string v0, "Theme ID"

    .line 1615
    iget-object v1, p3, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->id:Ljava/lang/String;

    invoke-direct {p0, p1, v0, v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->addDetailRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    const-string v0, "Source"

    .line 1616
    iget-object v1, p3, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->sourceType:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    invoke-virtual {v1}, Lcom/gen5w/launcher/render/ThemePackManager$SourceType;->name()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, p1, v0, v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->addDetailRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    const-string v0, "Author"

    .line 1617
    iget-object v1, p3, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->author:Ljava/lang/String;

    invoke-direct {p0, p1, v0, v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->addDetailRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    const-string v0, "Version"

    .line 1618
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "v"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p3, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->version:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p3, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->revision:I

    const/4 v3, 0x1

    if-le v2, v3, :cond_48

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " (rev "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p3, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->revision:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_4a

    :cond_48
    const-string v2, ""

    :goto_4a
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, p1, v0, v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->addDetailRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    const-string v0, "Layout Format"

    .line 1619
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "v"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p3, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->formatVersion:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, p1, v0, v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->addDetailRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    .line 1620
    iget-object v0, p3, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->dir:Ljava/io/File;

    if-eqz v0, :cond_7c

    const-string v0, "Location"

    .line 1621
    iget-object v1, p3, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->dir:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, p1, v0, v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->addDetailRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    goto :goto_8b

    .line 1622
    :cond_7c
    iget-object v0, p3, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->zipFile:Ljava/io/File;

    if-eqz v0, :cond_8b

    const-string v0, "ZIP File"

    .line 1623
    iget-object v1, p3, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->zipFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, p1, v0, v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->addDetailRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    .line 1625
    :cond_8b
    :goto_8b
    iget-object v0, p3, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->description:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_9a

    const-string v0, "Description"

    .line 1626
    iget-object v1, p3, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->description:Ljava/lang/String;

    invoke-direct {p0, p1, v0, v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->addDetailRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    .line 1629
    :cond_9a
    iget-object p1, p3, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->sourceType:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    sget-object v0, Lcom/gen5w/launcher/render/ThemePackManager$SourceType;->USB_ZIP:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    const/4 v1, 0x0

    const/high16 v2, 0x41800000    # 16.0f

    const v3, -0xef467f

    const v4, -0xf9a0ba

    if-ne p1, v0, :cond_bb

    const-string p1, "Import ZIP & Apply"

    .line 1630
    invoke-direct {p0, p1, v4, v3, v2}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBtn(Ljava/lang/String;IIF)Landroid/widget/TextView;

    move-result-object p1

    .line 1631
    new-instance v0, Lcom/gen5w/launcher/ThemeManagerActivity$37;

    invoke-direct {v0, p0, p3}, Lcom/gen5w/launcher/ThemeManagerActivity$37;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity;Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1639
    invoke-static {p2, p1, v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->addRowBtn(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    goto :goto_eb

    .line 1640
    :cond_bb
    iget-object p1, p3, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->sourceType:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    sget-object v0, Lcom/gen5w/launcher/render/ThemePackManager$SourceType;->USB:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    if-ne p1, v0, :cond_d3

    const-string p1, "Import & Apply"

    .line 1641
    invoke-direct {p0, p1, v4, v3, v2}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBtn(Ljava/lang/String;IIF)Landroid/widget/TextView;

    move-result-object p1

    .line 1642
    new-instance v0, Lcom/gen5w/launcher/ThemeManagerActivity$38;

    invoke-direct {v0, p0, p3}, Lcom/gen5w/launcher/ThemeManagerActivity$38;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity;Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1650
    invoke-static {p2, p1, v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->addRowBtn(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    goto :goto_eb

    .line 1652
    :cond_d3
    iget-boolean p1, p3, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->isActive:Z

    if-eqz p1, :cond_da

    const-string p1, "Active \u2022 Go Home"

    goto :goto_dc

    :cond_da
    const-string p1, "Activate & Go Home"

    :goto_dc
    invoke-direct {p0, p1, v4, v3, v2}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBtn(Ljava/lang/String;IIF)Landroid/widget/TextView;

    move-result-object p1

    .line 1654
    new-instance v0, Lcom/gen5w/launcher/ThemeManagerActivity$39;

    invoke-direct {v0, p0, p3}, Lcom/gen5w/launcher/ThemeManagerActivity$39;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity;Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1665
    invoke-static {p2, p1, v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->addRowBtn(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    :goto_eb
    return-void
.end method

.method private populateStoreDetailRightPane(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Lcom/gen5w/launcher/store/StoreThemeListing;)V
    .registers 12

    .line 1503
    invoke-static {p0}, Lcom/gen5w/launcher/render/ThemePackManager;->mapInstalledByStoreOrPackId(Landroid/content/Context;)Ljava/util/Map;

    move-result-object v0

    .line 1504
    invoke-static {p3, v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->findMatch(Lcom/gen5w/launcher/store/StoreThemeListing;Ljava/util/Map;)Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;

    move-result-object v0

    .line 1505
    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->currentAppVersion:Ljava/lang/String;

    invoke-virtual {p3, v1}, Lcom/gen5w/launcher/store/StoreThemeListing;->isCompatibleWith(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "Theme ID"

    .line 1507
    iget-object v3, p3, Lcom/gen5w/launcher/store/StoreThemeListing;->id:Ljava/lang/String;

    invoke-direct {p0, p1, v2, v3}, Lcom/gen5w/launcher/ThemeManagerActivity;->addDetailRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    const-string v2, "Author"

    .line 1508
    iget-object v3, p3, Lcom/gen5w/launcher/store/StoreThemeListing;->author:Ljava/lang/String;

    invoke-direct {p0, p1, v2, v3}, Lcom/gen5w/launcher/ThemeManagerActivity;->addDetailRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    const-string v2, "Version / Rev"

    .line 1509
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "v"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p3, Lcom/gen5w/launcher/store/StoreThemeListing;->version:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "  (revision "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p3, Lcom/gen5w/launcher/store/StoreThemeListing;->revision:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, p1, v2, v3}, Lcom/gen5w/launcher/ThemeManagerActivity;->addDetailRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    const-string v2, "Layout Format"

    .line 1510
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "v"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p3, Lcom/gen5w/launcher/store/StoreThemeListing;->formatVersion:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "  ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1511
    iget-boolean v4, p3, Lcom/gen5w/launcher/store/StoreThemeListing;->showSystemBar:Z

    if-eqz v4, :cond_60

    const-string v4, "90px Top Bar \u2022 630p"

    goto :goto_62

    :cond_60
    const-string v4, "Full 1920x720"

    :goto_62
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1510
    invoke-direct {p0, p1, v2, v3}, Lcom/gen5w/launcher/ThemeManagerActivity;->addDetailRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    const-string v2, "Package Size"

    .line 1512
    iget-wide v3, p3, Lcom/gen5w/launcher/store/StoreThemeListing;->fileSizeBytes:J

    invoke-static {v3, v4}, Lcom/gen5w/launcher/store/StoreThemeListing;->formatByteSize(J)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, p1, v2, v3}, Lcom/gen5w/launcher/ThemeManagerActivity;->addDetailRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    .line 1513
    iget-wide v2, p3, Lcom/gen5w/launcher/store/StoreThemeListing;->downloads:J

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-lez v6, :cond_8f

    const-string v2, "Downloads"

    .line 1514
    iget-wide v3, p3, Lcom/gen5w/launcher/store/StoreThemeListing;->downloads:J

    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, p1, v2, v3}, Lcom/gen5w/launcher/ThemeManagerActivity;->addDetailRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    :cond_8f
    if-eqz v1, :cond_c6

    .line 1517
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Compatible"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p3, Lcom/gen5w/launcher/store/StoreThemeListing;->minAppVersion:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_bc

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " (min v"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p3, Lcom/gen5w/launcher/store/StoreThemeListing;->minAppVersion:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_be

    :cond_bc
    const-string v3, ""

    :goto_be
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_e8

    .line 1518
    :cond_c6
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Warning: Requires v"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p3, Lcom/gen5w/launcher/store/StoreThemeListing;->minAppVersion:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "+ (this unit is v"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->currentAppVersion:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_e8
    const-string v3, "Compatibility"

    .line 1519
    invoke-direct {p0, p1, v3, v2}, Lcom/gen5w/launcher/ThemeManagerActivity;->addDetailRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    if-nez v1, :cond_f6

    const v1, -0x32cb3

    .line 1521
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_f6
    const-string v1, "Updated"

    .line 1523
    iget-wide v2, p3, Lcom/gen5w/launcher/store/StoreThemeListing;->updatedAtMs:J

    iget-object v4, p3, Lcom/gen5w/launcher/store/StoreThemeListing;->updatedAt:Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lcom/gen5w/launcher/store/StoreThemeListing;->formatShortDate(JLjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, p1, v1, v2}, Lcom/gen5w/launcher/ThemeManagerActivity;->addDetailRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    .line 1524
    iget-object v1, p3, Lcom/gen5w/launcher/store/StoreThemeListing;->tags:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_118

    const-string v1, "Tags"

    const-string v2, ", "

    .line 1525
    iget-object v3, p3, Lcom/gen5w/launcher/store/StoreThemeListing;->tags:Ljava/util/List;

    invoke-static {v2, v3}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, p1, v1, v2}, Lcom/gen5w/launcher/ThemeManagerActivity;->addDetailRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    .line 1528
    :cond_118
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v2, "Description"

    .line 1529
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v2, -0x822c04

    .line 1530
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1531
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v2, 0x41700000    # 15.0f

    const/4 v3, 0x0

    .line 1532
    invoke-virtual {v1, v3, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1533
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v4, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v5, 0xc

    .line 1535
    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/4 v5, 0x4

    .line 1536
    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1537
    invoke-virtual {p1, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1539
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1540
    iget-object v4, p3, Lcom/gen5w/launcher/store/StoreThemeListing;->description:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_153

    const-string v4, "No description provided."

    goto :goto_155

    :cond_153
    iget-object v4, p3, Lcom/gen5w/launcher/store/StoreThemeListing;->description:Ljava/lang/String;

    :goto_155
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v4, -0x1d1710

    .line 1541
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1542
    invoke-virtual {v1, v3, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1543
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz v0, :cond_178

    .line 1545
    iget p1, v0, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->revision:I

    iget v1, p3, Lcom/gen5w/launcher/store/StoreThemeListing;->revision:I

    if-lt p1, v1, :cond_178

    iget-object p1, v0, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->version:Ljava/lang/String;

    iget-object v1, p3, Lcom/gen5w/launcher/store/StoreThemeListing;->version:Ljava/lang/String;

    .line 1547
    invoke-static {p1, v1}, Lcom/gen5w/launcher/store/StoreThemeListing;->compareVersions(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-ltz p1, :cond_178

    const/4 p1, 0x1

    goto :goto_179

    :cond_178
    const/4 p1, 0x0

    :goto_179
    const v1, -0xc74208

    const v2, -0xf1b591

    const/16 v4, 0xa

    const v5, -0xef467f

    const v6, -0xf9a0ba

    const/high16 v7, 0x41800000    # 16.0f

    if-eqz p1, :cond_1ca

    .line 1550
    iget-boolean p1, v0, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->isActive:Z

    if-nez p1, :cond_1a1

    const-string p1, "Activate Installed"

    .line 1551
    invoke-direct {p0, p1, v6, v5, v7}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBtn(Ljava/lang/String;IIF)Landroid/widget/TextView;

    move-result-object p1

    .line 1552
    new-instance v5, Lcom/gen5w/launcher/ThemeManagerActivity$32;

    invoke-direct {v5, p0, v0}, Lcom/gen5w/launcher/ThemeManagerActivity$32;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity;Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;)V

    invoke-virtual {p1, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1563
    invoke-static {p2, p1, v4}, Lcom/gen5w/launcher/ThemeManagerActivity;->addRowBtn(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    goto :goto_1b2

    :cond_1a1
    const-string p1, "Active \u2022 Go Home"

    .line 1565
    invoke-direct {p0, p1, v6, v5, v7}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBtn(Ljava/lang/String;IIF)Landroid/widget/TextView;

    move-result-object p1

    .line 1566
    new-instance v0, Lcom/gen5w/launcher/ThemeManagerActivity$33;

    invoke-direct {v0, p0}, Lcom/gen5w/launcher/ThemeManagerActivity$33;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1573
    invoke-static {p2, p1, v4}, Lcom/gen5w/launcher/ThemeManagerActivity;->addRowBtn(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    :goto_1b2
    const-string p1, "Re-download"

    .line 1575
    invoke-direct {p0, p1, v2, v1, v7}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBtn(Ljava/lang/String;IIF)Landroid/widget/TextView;

    move-result-object p1

    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailDownloadOnlyBtn:Landroid/widget/TextView;

    .line 1576
    iget-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailDownloadOnlyBtn:Landroid/widget/TextView;

    new-instance v0, Lcom/gen5w/launcher/ThemeManagerActivity$34;

    invoke-direct {v0, p0, p3}, Lcom/gen5w/launcher/ThemeManagerActivity$34;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity;Lcom/gen5w/launcher/store/StoreThemeListing;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1583
    iget-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailDownloadOnlyBtn:Landroid/widget/TextView;

    invoke-static {p2, p1, v3}, Lcom/gen5w/launcher/ThemeManagerActivity;->addRowBtn(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    goto :goto_202

    :cond_1ca
    if-eqz v0, :cond_1cf

    const-string p1, "Update & Apply"

    goto :goto_1d1

    :cond_1cf
    const-string p1, "Download & Apply"

    .line 1585
    :goto_1d1
    invoke-direct {p0, p1, v6, v5, v7}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBtn(Ljava/lang/String;IIF)Landroid/widget/TextView;

    move-result-object p1

    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailDownloadApplyBtn:Landroid/widget/TextView;

    .line 1588
    iget-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailDownloadApplyBtn:Landroid/widget/TextView;

    new-instance v5, Lcom/gen5w/launcher/ThemeManagerActivity$35;

    invoke-direct {v5, p0, p3}, Lcom/gen5w/launcher/ThemeManagerActivity$35;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity;Lcom/gen5w/launcher/store/StoreThemeListing;)V

    invoke-virtual {p1, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1595
    iget-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailDownloadApplyBtn:Landroid/widget/TextView;

    invoke-static {p2, p1, v4}, Lcom/gen5w/launcher/ThemeManagerActivity;->addRowBtn(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    if-eqz v0, :cond_1eb

    const-string p1, "Update Only"

    goto :goto_1ed

    :cond_1eb
    const-string p1, "Download"

    .line 1597
    :goto_1ed
    invoke-direct {p0, p1, v2, v1, v7}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBtn(Ljava/lang/String;IIF)Landroid/widget/TextView;

    move-result-object p1

    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailDownloadOnlyBtn:Landroid/widget/TextView;

    .line 1600
    iget-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailDownloadOnlyBtn:Landroid/widget/TextView;

    new-instance v0, Lcom/gen5w/launcher/ThemeManagerActivity$36;

    invoke-direct {v0, p0, p3}, Lcom/gen5w/launcher/ThemeManagerActivity$36;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity;Lcom/gen5w/launcher/store/StoreThemeListing;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1607
    iget-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailDownloadOnlyBtn:Landroid/widget/TextView;

    invoke-static {p2, p1, v3}, Lcom/gen5w/launcher/ThemeManagerActivity;->addRowBtn(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    :goto_202
    return-void
.end method

.method private reloadInstalledPacks()V
    .registers 6

    .line 431
    iget v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->installedReloadSeq:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->installedReloadSeq:I

    .line 432
    invoke-virtual {p0}, Lcom/gen5w/launcher/ThemeManagerActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    .line 433
    new-instance v3, Ljava/lang/Thread;

    new-instance v4, Lcom/gen5w/launcher/ThemeManagerActivity$8;

    invoke-direct {v4, p0, v2, v0}, Lcom/gen5w/launcher/ThemeManagerActivity$8;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity;Landroid/content/Context;I)V

    const-string v0, "theme-packs-scan"

    invoke-direct {v3, v4, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 458
    invoke-virtual {v3, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 459
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private renderInstalledPackCards(Ljava/util/List;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;",
            ">;)V"
        }
    .end annotation

    .line 463
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->installedGridHost:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 465
    invoke-virtual {p0}, Lcom/gen5w/launcher/ThemeManagerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    const/16 v1, 0x4b0

    if-lt v0, v1, :cond_15

    const/4 v0, 0x3

    goto :goto_16

    :cond_15
    const/4 v0, 0x2

    :goto_16
    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v3, v1

    const/4 v1, 0x0

    .line 467
    :goto_1a
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v4

    const/high16 v5, 0x3f800000    # 1.0f

    const/16 v6, 0xe

    if-ge v1, v4, :cond_5c

    .line 468
    rem-int v4, v1, v0

    const/4 v7, -0x2

    if-nez v4, :cond_41

    .line 469
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 470
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 471
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setBaselineAligned(Z)V

    .line 472
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    invoke-direct {v8, v9, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 474
    iput v6, v8, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 475
    iget-object v9, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->installedGridHost:Landroid/widget/LinearLayout;

    invoke-virtual {v9, v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 477
    :cond_41
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;

    invoke-direct {p0, v8}, Lcom/gen5w/launcher/ThemeManagerActivity;->buildInstalledPackCard(Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;)Landroid/view/View;

    move-result-object v8

    .line 478
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v2, v7, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    add-int/lit8 v5, v0, -0x1

    if-ge v4, v5, :cond_56

    .line 479
    iput v6, v9, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 480
    :cond_56
    invoke-virtual {v3, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1a

    :cond_5c
    if-eqz v3, :cond_7e

    .line 483
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    rem-int/2addr p1, v0

    if-eqz p1, :cond_7e

    :goto_65
    if-ge p1, v0, :cond_7e

    .line 486
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, 0x1

    invoke-direct {v1, v2, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    add-int/lit8 v4, v0, -0x1

    if-ge p1, v4, :cond_73

    .line 487
    iput v6, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 488
    :cond_73
    new-instance v4, Landroid/view/View;

    invoke-direct {v4, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_65

    :cond_7e
    return-void
.end method

.method private renderStoreCards()V
    .registers 16

    .line 1043
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeStatusBanner:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1044
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeGridHost:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1046
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeErrorMsg:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const v1, -0xc74208

    const v2, -0xf1b591

    const/16 v3, 0x8

    const/high16 v4, 0x41700000    # 15.0f

    const/4 v5, 0x2

    const/16 v6, 0x10

    const/16 v7, 0xe

    const/4 v8, -0x1

    const/high16 v9, 0x41800000    # 16.0f

    const/16 v10, 0x18

    const/4 v11, -0x2

    const/4 v12, 0x1

    const/4 v13, 0x0

    if-nez v0, :cond_eb

    .line 1047
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeStatusBanner:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v13}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1048
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeCountView:Landroid/widget/TextView;

    const-string v14, "Offline"

    invoke-virtual {v0, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1050
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1051
    invoke-virtual {v0, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1052
    invoke-virtual {v0, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v12, 0x1c

    .line 1053
    invoke-virtual {v0, v12, v10, v12, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v10, -0x27e1efeb

    const v12, -0x10bbbc

    .line 1054
    invoke-static {v10, v12, v9, v5}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBox(IIFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1056
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v10, "Unable to Connect to Theme Store"

    .line 1057
    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v10, -0x35a5b

    .line 1058
    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1059
    sget-object v10, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v10, 0x41b00000    # 22.0f

    .line 1060
    invoke-virtual {v5, v13, v10}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1061
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1063
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1064
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v12, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeErrorMsg:Ljava/lang/String;

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "\n\nVerify Wi-Fi hotspot or phone tethering is connected on the head unit."

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v10, -0x1d1710

    .line 1065
    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1066
    invoke-virtual {v5, v13, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 v4, 0x11

    .line 1067
    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 1068
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v8, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1070
    iput v3, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1071
    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1072
    invoke-virtual {v0, v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1074
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1075
    invoke-virtual {v3, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const-string v4, "Retry Connection"

    .line 1076
    invoke-direct {p0, v4, v2, v1, v9}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBtn(Ljava/lang/String;IIF)Landroid/widget/TextView;

    move-result-object v1

    .line 1077
    new-instance v2, Lcom/gen5w/launcher/ThemeManagerActivity$26;

    invoke-direct {v2, p0}, Lcom/gen5w/launcher/ThemeManagerActivity$26;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1084
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1086
    iput v7, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1087
    invoke-virtual {v3, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v1, "Wi-Fi Settings"

    const v2, -0xe1d6c5

    const v4, -0x9b8b75

    .line 1089
    invoke-direct {p0, v1, v2, v4, v9}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBtn(Ljava/lang/String;IIF)Landroid/widget/TextView;

    move-result-object v1

    .line 1090
    new-instance v2, Lcom/gen5w/launcher/ThemeManagerActivity$27;

    invoke-direct {v2, p0}, Lcom/gen5w/launcher/ThemeManagerActivity$27;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1097
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1098
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1100
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v8, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1102
    iput v6, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1103
    iget-object v2, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeStatusBanner:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    .line 1107
    :cond_eb
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->currentStoreThemes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_16b

    .line 1108
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeStatusBanner:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v13}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1109
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeCountView:Landroid/widget/TextView;

    const-string v3, "0 themes"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1111
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1112
    invoke-virtual {v0, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1113
    invoke-virtual {v0, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1114
    invoke-virtual {v0, v10, v10, v10, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v3, -0x27f2e9dc

    const v5, 0x44477ba8

    .line 1115
    invoke-static {v3, v5, v9, v12}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBox(IIFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1117
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v5, "No themes matched your filter."

    .line 1118
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v5, -0x342a1f

    .line 1119
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v5, 0x41900000    # 18.0f

    .line 1120
    invoke-virtual {v3, v13, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1121
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v3, "All Categories"

    .line 1123
    iget-object v5, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->selectedCategory:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_144

    iget-object v3, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->activeQuery:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_15e

    :cond_144
    const-string v3, "Show All Themes"

    .line 1124
    invoke-direct {p0, v3, v2, v1, v4}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBtn(Ljava/lang/String;IIF)Landroid/widget/TextView;

    move-result-object v1

    .line 1125
    new-instance v2, Lcom/gen5w/launcher/ThemeManagerActivity$28;

    invoke-direct {v2, p0}, Lcom/gen5w/launcher/ThemeManagerActivity$28;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1137
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0xc

    .line 1139
    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1140
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1143
    :cond_15e
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v8, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1145
    iput v6, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1146
    iget-object v2, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeStatusBanner:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    .line 1150
    :cond_16b
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeStatusBanner:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1151
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeCountView:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->currentStoreThemes:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->currentStoreThemes:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ne v2, v12, :cond_18b

    const-string v2, " theme"

    goto :goto_18d

    :cond_18b
    const-string v2, " themes"

    :goto_18d
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1153
    invoke-static {p0}, Lcom/gen5w/launcher/render/ThemePackManager;->mapInstalledByStoreOrPackId(Landroid/content/Context;)Ljava/util/Map;

    move-result-object v0

    .line 1154
    invoke-virtual {p0}, Lcom/gen5w/launcher/ThemeManagerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    const/16 v2, 0x4b0

    if-lt v1, v2, :cond_1aa

    const/4 v5, 0x3

    :cond_1aa
    const/4 v1, 0x0

    move-object v2, v1

    const/4 v1, 0x0

    .line 1156
    :goto_1ad
    iget-object v3, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->currentStoreThemes:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    const/high16 v4, 0x3f800000    # 1.0f

    if-ge v1, v3, :cond_1ef

    .line 1157
    rem-int v3, v1, v5

    if-nez v3, :cond_1d2

    .line 1158
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1159
    invoke-virtual {v2, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1160
    invoke-virtual {v2, v13}, Landroid/widget/LinearLayout;->setBaselineAligned(Z)V

    .line 1161
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v8, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1163
    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1164
    iget-object v9, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeGridHost:Landroid/widget/LinearLayout;

    invoke-virtual {v9, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1166
    :cond_1d2
    iget-object v6, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->currentStoreThemes:Ljava/util/List;

    invoke-interface {v6, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/gen5w/launcher/store/StoreThemeListing;

    invoke-direct {p0, v6, v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->buildStoreThemeCard(Lcom/gen5w/launcher/store/StoreThemeListing;Ljava/util/Map;)Landroid/view/View;

    move-result-object v6

    .line 1167
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v13, v11, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    add-int/lit8 v4, v5, -0x1

    if-ge v3, v4, :cond_1e9

    .line 1168
    iput v7, v9, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1169
    :cond_1e9
    invoke-virtual {v2, v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1ad

    :cond_1ef
    if-eqz v2, :cond_212

    .line 1172
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->currentStoreThemes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    rem-int/2addr v0, v5

    if-eqz v0, :cond_212

    :goto_1fa
    if-ge v0, v5, :cond_212

    .line 1175
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v13, v12, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    add-int/lit8 v3, v5, -0x1

    if-ge v0, v3, :cond_207

    .line 1176
    iput v7, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1177
    :cond_207
    new-instance v3, Landroid/view/View;

    invoke-direct {v3, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1fa

    :cond_212
    return-void
.end method

.method private renderStoreStatusLoading()V
    .registers 7

    .line 1014
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeStatusBanner:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1015
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeStatusBanner:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1016
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeGridHost:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1017
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeCountView:Landroid/widget/TextView;

    const-string v2, "Loading..."

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1019
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1020
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x11

    .line 1021
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v2, 0x18

    .line 1022
    invoke-virtual {v0, v2, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v2, -0x27f2e9dc

    const v3, 0x4438bdf8

    const/high16 v4, 0x41800000    # 16.0f

    const/4 v5, 0x1

    .line 1023
    invoke-static {v2, v3, v4, v5}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBox(IIFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1025
    new-instance v2, Landroid/widget/ProgressBar;

    invoke-direct {v2, p0}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V

    .line 1026
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x28

    invoke-direct {v3, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v4, 0x10

    .line 1027
    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1028
    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1030
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v3, "Connecting to market.ioniqthemes.com..."

    .line 1031
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v3, -0x1d1710

    .line 1032
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v3, 0x41900000    # 18.0f

    .line 1033
    invoke-virtual {v2, v1, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1034
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1036
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1038
    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1039
    iget-object v2, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeStatusBanner:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private resolveAppVersionName()Ljava/lang/String;
    .registers 4

    .line 1995
    :try_start_0
    invoke-virtual {p0}, Lcom/gen5w/launcher/ThemeManagerActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/gen5w/launcher/ThemeManagerActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    if-eqz v0, :cond_26

    .line 1996
    iget-object v1, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    if-eqz v1, :cond_26

    iget-object v1, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_26

    .line 1997
    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0
    :try_end_25
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_25} :catch_26

    return-object v0

    :catch_26
    :cond_26
    const-string v0, "1.0.0-alpha.4"

    return-object v0
.end method

.method private safeFinish()V
    .registers 3

    .line 2104
    :try_start_0
    invoke-virtual {p0}, Lcom/gen5w/launcher/ThemeManagerActivity;->finish()V
    :try_end_3
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_3} :catch_4

    goto :goto_14

    .line 2107
    :catch_4
    :try_start_4
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/gen5w/launcher/MainActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x24000000

    .line 2108
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    .line 2107
    invoke-virtual {p0, v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_14
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_14} :catch_14

    :catch_14
    :goto_14
    return-void
.end method

.method private setDetailDownloadButtonsEnabled(Z)V
    .registers 6

    .line 1811
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailDownloadApplyBtn:Landroid/widget/TextView;

    const v1, 0x3ee66666    # 0.45f

    const/high16 v2, 0x3f800000    # 1.0f

    if-eqz v0, :cond_1b

    .line 1812
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailDownloadApplyBtn:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 1813
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailDownloadApplyBtn:Landroid/widget/TextView;

    if-eqz p1, :cond_15

    const/high16 v3, 0x3f800000    # 1.0f

    goto :goto_18

    :cond_15
    const v3, 0x3ee66666    # 0.45f

    :goto_18
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setAlpha(F)V

    .line 1815
    :cond_1b
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailDownloadOnlyBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_2d

    .line 1816
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailDownloadOnlyBtn:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 1817
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailDownloadOnlyBtn:Landroid/widget/TextView;

    if-eqz p1, :cond_2a

    const/high16 v1, 0x3f800000    # 1.0f

    :cond_2a
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setAlpha(F)V

    :cond_2d
    return-void
.end method

.method private showCategoryPickerDialog()V
    .registers 5

    .line 945
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, "All Categories"

    .line 946
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 947
    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->serverCategories:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_10
    :goto_10
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-string v3, "All Categories"

    .line 948
    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_10

    invoke-interface {v0, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_10

    .line 949
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_10

    .line 952
    :cond_2e
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    .line 953
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "Store Categories"

    .line 954
    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lcom/gen5w/launcher/ThemeManagerActivity$24;

    invoke-direct {v3, p0, v0}, Lcom/gen5w/launcher/ThemeManagerActivity$24;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity;Ljava/util/List;)V

    .line 955
    invoke-virtual {v2, v1, v3}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 965
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private showDetailModalInternal()V
    .registers 25

    move-object/from16 v0, p0

    const/4 v1, 0x0

    .line 1332
    iput-object v1, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailDownloadApplyBtn:Landroid/widget/TextView;

    .line 1333
    iput-object v1, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailDownloadOnlyBtn:Landroid/widget/TextView;

    .line 1334
    iget-object v2, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailModal:Landroid/widget/FrameLayout;

    const/4 v3, 0x1

    const/4 v4, -0x1

    if-nez v2, :cond_2d

    .line 1335
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailModal:Landroid/widget/FrameLayout;

    .line 1336
    iget-object v2, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailModal:Landroid/widget/FrameLayout;

    const v5, -0x11fbf7f1

    invoke-virtual {v2, v5}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 1337
    iget-object v2, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailModal:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 1338
    iget-object v2, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->rootFrame:Landroid/widget/FrameLayout;

    iget-object v5, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailModal:Landroid/widget/FrameLayout;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1341
    :cond_2d
    iget-object v2, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailModal:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 1343
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1344
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v5, 0x18

    const/16 v6, 0x12

    .line 1345
    invoke-virtual {v2, v5, v6, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v5, -0x7f2e9dc

    const v7, -0x77c74208

    const/high16 v8, 0x41a00000    # 20.0f

    const/4 v9, 0x2

    .line 1346
    invoke-static {v5, v7, v8, v9}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBox(IIFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1347
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 1349
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v7, 0x16

    const/16 v8, 0x26

    .line 1351
    invoke-virtual {v5, v8, v7, v8, v7}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 1352
    iget-object v7, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailModal:Landroid/widget/FrameLayout;

    invoke-virtual {v7, v2, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1355
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v7, 0x0

    .line 1356
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v8, 0x10

    .line 1357
    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v10, 0xc

    .line 1358
    invoke-virtual {v5, v7, v7, v7, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1360
    iget-object v11, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailStoreListing:Lcom/gen5w/launcher/store/StoreThemeListing;

    if-eqz v11, :cond_81

    iget-object v11, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailStoreListing:Lcom/gen5w/launcher/store/StoreThemeListing;

    iget-object v11, v11, Lcom/gen5w/launcher/store/StoreThemeListing;->name:Ljava/lang/String;

    goto :goto_85

    :cond_81
    iget-object v11, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailLocalEntry:Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;

    iget-object v11, v11, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->name:Ljava/lang/String;

    .line 1361
    :goto_85
    iget-object v12, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailStoreListing:Lcom/gen5w/launcher/store/StoreThemeListing;

    if-eqz v12, :cond_8e

    iget-object v12, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailStoreListing:Lcom/gen5w/launcher/store/StoreThemeListing;

    iget-object v12, v12, Lcom/gen5w/launcher/store/StoreThemeListing;->category:Ljava/lang/String;

    goto :goto_92

    :cond_8e
    iget-object v12, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailLocalEntry:Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;

    iget-object v12, v12, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->category:Ljava/lang/String;

    .line 1363
    :goto_92
    new-instance v13, Landroid/widget/TextView;

    invoke-direct {v13, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1364
    invoke-virtual {v13, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1365
    invoke-virtual {v13, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1366
    sget-object v11, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v13, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v11, 0x41d00000    # 26.0f

    .line 1367
    invoke-virtual {v13, v7, v11}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1368
    invoke-virtual {v13, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1369
    sget-object v11, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v13, v11}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1370
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x3f800000    # 1.0f

    const/4 v15, -0x2

    invoke-direct {v11, v7, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v13, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1372
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_d4

    const v11, -0xf1c5a6

    const v13, -0x822c04

    .line 1373
    invoke-direct {v0, v12, v11, v13}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeOverlayPill(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v11

    .line 1374
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v15, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1376
    iput v10, v12, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1377
    invoke-virtual {v5, v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_d4
    const-string v11, "Close"

    const v12, -0xe1d6c5

    const v13, -0x9b8b75

    const/high16 v6, 0x41800000    # 16.0f

    .line 1380
    invoke-direct {v0, v11, v12, v13, v6}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBtn(Ljava/lang/String;IIF)Landroid/widget/TextView;

    move-result-object v11

    .line 1381
    new-instance v12, Lcom/gen5w/launcher/ThemeManagerActivity$30;

    invoke-direct {v12, v0}, Lcom/gen5w/launcher/ThemeManagerActivity$30;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity;)V

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1388
    invoke-virtual {v5, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1389
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1392
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1393
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1394
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v4, v7, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v5, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1398
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1399
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1400
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x3fa00000    # 1.25f

    invoke-direct {v11, v7, v4, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v12, 0x14

    .line 1401
    iput v12, v11, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1402
    invoke-virtual {v5, v2, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1404
    new-instance v11, Landroid/widget/FrameLayout;

    invoke-direct {v11, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const v12, -0xf9f4ee

    const v13, 0x44477ba8

    .line 1405
    invoke-static {v12, v13, v6, v9}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBox(IIFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v11, v9}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1406
    new-instance v9, Landroid/widget/ImageView;

    invoke-direct {v9, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1407
    sget-object v12, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v9, v12}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1408
    new-instance v12, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v12, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v9, v12}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1411
    iget-object v12, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailStoreListing:Lcom/gen5w/launcher/store/StoreThemeListing;

    if-eqz v12, :cond_14c

    .line 1412
    iget-object v12, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->thumbnailLoader:Lcom/gen5w/launcher/store/StoreThumbnailLoader;

    iget-object v13, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailStoreListing:Lcom/gen5w/launcher/store/StoreThemeListing;

    iget-object v13, v13, Lcom/gen5w/launcher/store/StoreThemeListing;->thumbnailUrl:Ljava/lang/String;

    const/16 v6, 0x3c0

    const/16 v1, 0x168

    invoke-virtual {v12, v9, v13, v6, v1}, Lcom/gen5w/launcher/store/StoreThumbnailLoader;->loadRemoteThumbnail(Landroid/widget/ImageView;Ljava/lang/String;II)V

    goto :goto_16b

    .line 1414
    :cond_14c
    iget-object v1, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->thumbnailLoader:Lcom/gen5w/launcher/store/StoreThumbnailLoader;

    iget-object v6, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailLocalEntry:Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;

    iget-object v6, v6, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->thumbnailFile:Ljava/io/File;

    iget-object v12, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailLocalEntry:Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;

    iget-object v12, v12, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->zipFile:Ljava/io/File;

    iget-object v13, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailLocalEntry:Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;

    iget-object v13, v13, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->zipThumbnailBytes:[B

    const/16 v21, 0x3c0

    const/16 v22, 0x168

    move-object/from16 v16, v1

    move-object/from16 v17, v9

    move-object/from16 v18, v6

    move-object/from16 v19, v12

    move-object/from16 v20, v13

    invoke-virtual/range {v16 .. v22}, Lcom/gen5w/launcher/store/StoreThumbnailLoader;->loadLocalThumbnail(Landroid/widget/ImageView;Ljava/io/File;Ljava/io/File;[BII)V

    .line 1422
    :goto_16b
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v4, v7, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1426
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailProgressArea:Landroid/widget/LinearLayout;

    .line 1427
    iget-object v1, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailProgressArea:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1428
    iget-object v1, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailProgressArea:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v8, v10, v8, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1429
    iget-object v1, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailProgressArea:Landroid/widget/LinearLayout;

    const v6, -0xf4e9da

    const v9, 0x5538bdf8

    const/high16 v11, 0x41400000    # 12.0f

    invoke-static {v6, v9, v11, v3}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBox(IIFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1430
    iget-object v1, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailProgressArea:Landroid/widget/LinearLayout;

    const/16 v6, 0x8

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1432
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1433
    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1434
    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1435
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v6, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailProgressText:Landroid/widget/TextView;

    .line 1436
    iget-object v6, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailProgressText:Landroid/widget/TextView;

    const-string v9, "Preparing..."

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1437
    iget-object v6, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailProgressText:Landroid/widget/TextView;

    const v9, -0x1d1710

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1438
    iget-object v6, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailProgressText:Landroid/widget/TextView;

    const/high16 v9, 0x41700000    # 15.0f

    invoke-virtual {v6, v7, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1439
    iget-object v6, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailProgressText:Landroid/widget/TextView;

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v7, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v6, "Cancel"

    const v9, -0x80e2e3

    const v11, -0x10bbbc

    const/high16 v12, 0x41600000    # 14.0f

    .line 1441
    invoke-direct {v0, v6, v9, v11, v12}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBtn(Ljava/lang/String;IIF)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailCancelBtn:Landroid/widget/TextView;

    .line 1442
    iget-object v6, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailCancelBtn:Landroid/widget/TextView;

    new-instance v9, Lcom/gen5w/launcher/ThemeManagerActivity$31;

    invoke-direct {v9, v0}, Lcom/gen5w/launcher/ThemeManagerActivity$31;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity;)V

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1451
    iget-object v6, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailCancelBtn:Landroid/widget/TextView;

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1452
    iget-object v6, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailProgressArea:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1454
    new-instance v1, Landroid/widget/ProgressBar;

    const v6, 0x1010078

    const/4 v9, 0x0

    invoke-direct {v1, v0, v9, v6}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object v1, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailProgressBar:Landroid/widget/ProgressBar;

    .line 1455
    iget-object v1, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailProgressBar:Landroid/widget/ProgressBar;

    const/16 v6, 0x64

    invoke-virtual {v1, v6}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 1456
    iget-object v1, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v1, v7}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 1457
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v4, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v6, 0xa

    .line 1459
    iput v6, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1460
    iget-object v6, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailProgressArea:Landroid/widget/LinearLayout;

    iget-object v9, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v6, v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1462
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v4, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1464
    iput v10, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1465
    iget-object v6, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailProgressArea:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1468
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1469
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x12

    .line 1470
    invoke-virtual {v1, v2, v8, v2, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v2, -0x33f6eee4    # -3.593125E7f

    const v6, 0x33477ba8

    const/high16 v8, 0x41800000    # 16.0f

    .line 1471
    invoke-static {v2, v6, v8, v3}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBox(IIFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1472
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const v6, 0x3f666666    # 0.9f

    invoke-direct {v2, v7, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1474
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1475
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1476
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1477
    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v3, v4, v15}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1479
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v4, v7, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1482
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1483
    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1484
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v4, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v4, 0xe

    .line 1486
    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1487
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1489
    iget-object v1, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailStoreListing:Lcom/gen5w/launcher/store/StoreThemeListing;

    if-eqz v1, :cond_287

    .line 1490
    iget-object v1, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailStoreListing:Lcom/gen5w/launcher/store/StoreThemeListing;

    invoke-direct {v0, v5, v2, v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->populateStoreDetailRightPane(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Lcom/gen5w/launcher/store/StoreThemeListing;)V

    goto :goto_28c

    .line 1492
    :cond_287
    iget-object v1, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailLocalEntry:Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;

    invoke-direct {v0, v5, v2, v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->populateLocalDetailRightPane(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;)V

    .line 1495
    :goto_28c
    iget-object v1, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailModal:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v7}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 1496
    iget-object v1, v0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailModal:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->bringToFront()V

    return-void
.end method

.method private startStoreDownload(Lcom/gen5w/launcher/store/StoreThemeListing;Z)V
    .registers 12

    .line 1670
    iget-boolean v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->downloadInFlight:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    .line 1673
    iput-boolean v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->downloadInFlight:Z

    const/4 v1, 0x0

    .line 1674
    iput-boolean v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->downloadCancelRequested:Z

    .line 1675
    iget v2, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->activeDownloadSeq:I

    add-int/lit8 v7, v2, 0x1

    iput v7, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->activeDownloadSeq:I

    .line 1676
    invoke-virtual {p0}, Lcom/gen5w/launcher/ThemeManagerActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    .line 1678
    invoke-direct {p0, v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->setDetailDownloadButtonsEnabled(Z)V

    .line 1679
    iget-object v2, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailProgressArea:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1680
    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailCancelBtn:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 1681
    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v1, v0}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 1682
    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailProgressText:Landroid/widget/TextView;

    const-string v2, "Checking storage & starting download..."

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1684
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/gen5w/launcher/ThemeManagerActivity$40;

    move-object v3, v2

    move-object v4, p0

    move-object v6, p1

    move v8, p2

    invoke-direct/range {v3 .. v8}, Lcom/gen5w/launcher/ThemeManagerActivity$40;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity;Landroid/content/Context;Lcom/gen5w/launcher/store/StoreThemeListing;IZ)V

    const-string p1, "store-pkg-downloader"

    invoke-direct {v1, v2, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1806
    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 1807
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private switchTab(Ljava/lang/String;)V
    .registers 11

    const-string v0, "store"

    .line 362
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b

    const-string p1, "store"

    goto :goto_d

    :cond_b
    const-string p1, "installed"

    :goto_d
    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->activeTab:Ljava/lang/String;

    const-string p1, "store"

    .line 363
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->activeTab:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    .line 364
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->installedRoot:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eqz p1, :cond_21

    const/16 v3, 0x8

    goto :goto_22

    :cond_21
    const/4 v3, 0x0

    :goto_22
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 365
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeRoot:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_2a

    const/4 v1, 0x0

    :cond_2a
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 367
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->tabInstalledBtn:Landroid/widget/TextView;

    const v1, -0xf1b591

    if-eqz p1, :cond_36

    const/4 v3, 0x0

    goto :goto_39

    :cond_36
    const v3, -0xf1b591

    :goto_39
    const v4, -0xc74208

    if-eqz p1, :cond_40

    const/4 v5, 0x0

    goto :goto_43

    :cond_40
    const v5, -0xc74208

    :goto_43
    const/4 v6, 0x2

    if-eqz p1, :cond_48

    const/4 v7, 0x0

    goto :goto_49

    :cond_48
    const/4 v7, 0x2

    :goto_49
    const/high16 v8, 0x41200000    # 10.0f

    invoke-static {v3, v5, v8, v7}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBox(IIFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 368
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->tabInstalledBtn:Landroid/widget/TextView;

    const/4 v3, -0x1

    const v5, -0x6b5c48

    if-eqz p1, :cond_5e

    const v7, -0x6b5c48

    goto :goto_5f

    :cond_5e
    const/4 v7, -0x1

    :goto_5f
    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 369
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->tabStoreBtn:Landroid/widget/TextView;

    if-eqz p1, :cond_67

    goto :goto_68

    :cond_67
    const/4 v1, 0x0

    :goto_68
    if-eqz p1, :cond_6b

    goto :goto_6c

    :cond_6b
    const/4 v4, 0x0

    :goto_6c
    if-eqz p1, :cond_6f

    const/4 v2, 0x2

    :cond_6f
    invoke-static {v1, v4, v8, v2}, Lcom/gen5w/launcher/ThemeManagerActivity;->makeBox(IIFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 370
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->tabStoreBtn:Landroid/widget/TextView;

    if-eqz p1, :cond_7b

    goto :goto_7e

    :cond_7b
    const v3, -0x6b5c48

    :goto_7e
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    if-nez p1, :cond_8a

    .line 373
    invoke-direct {p0}, Lcom/gen5w/launcher/ThemeManagerActivity;->hideSoftKeyboard()V

    .line 374
    invoke-direct {p0}, Lcom/gen5w/launcher/ThemeManagerActivity;->reloadInstalledPacks()V

    goto :goto_95

    .line 375
    :cond_8a
    iget-boolean p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeLoadedOnce:Z

    if-nez p1, :cond_95

    iget-boolean p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeLoading:Z

    if-nez p1, :cond_95

    .line 376
    invoke-direct {p0}, Lcom/gen5w/launcher/ThemeManagerActivity;->fetchStoreCatalogAsync()V

    :cond_95
    :goto_95
    return-void
.end method

.method private triggerStoreSearch()V
    .registers 3

    .line 938
    invoke-direct {p0}, Lcom/gen5w/launcher/ThemeManagerActivity;->hideSoftKeyboard()V

    .line 939
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->searchBox:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    if-nez v0, :cond_e

    const-string v0, ""

    goto :goto_1c

    :cond_e
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->searchBox:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    :goto_1c
    iput-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->activeQuery:Ljava/lang/String;

    .line 940
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->clearSearchBtn:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->activeQuery:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2b

    const/16 v1, 0x8

    goto :goto_2c

    :cond_2b
    const/4 v1, 0x0

    :goto_2c
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 941
    invoke-direct {p0}, Lcom/gen5w/launcher/ThemeManagerActivity;->fetchStoreCatalogAsync()V

    return-void
.end method


# virtual methods
.method public onBackPressed()V
    .registers 3

    .line 236
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->themedSettingsLab:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    const/16 v1, 0x8

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->themedSettingsLab:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    invoke-virtual {v0}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->getVisibility()I

    move-result v0

    if-nez v0, :cond_14

    .line 237
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->themedSettingsLab:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->setVisibility(I)V

    return-void

    .line 240
    :cond_14
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->stockButtonsOverlay:Lcom/gen5w/launcher/StockButtonsOverlay;

    if-eqz v0, :cond_26

    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->stockButtonsOverlay:Lcom/gen5w/launcher/StockButtonsOverlay;

    invoke-virtual {v0}, Lcom/gen5w/launcher/StockButtonsOverlay;->getVisibility()I

    move-result v0

    if-nez v0, :cond_26

    .line 241
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->stockButtonsOverlay:Lcom/gen5w/launcher/StockButtonsOverlay;

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/StockButtonsOverlay;->setVisibility(I)V

    return-void

    .line 244
    :cond_26
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;

    if-eqz v0, :cond_3d

    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;

    invoke-virtual {v0}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->getVisibility()I

    move-result v0

    if-nez v0, :cond_3d

    .line 245
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->setVisibility(I)V

    .line 246
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->telemetry:Lcom/gen5w/launcher/ipc/TelemetryModel;

    invoke-virtual {v0}, Lcom/gen5w/launcher/ipc/TelemetryModel;->stop()V

    return-void

    .line 249
    :cond_3d
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailModal:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_4d

    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->detailModal:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_4d

    .line 250
    invoke-direct {p0}, Lcom/gen5w/launcher/ThemeManagerActivity;->closeDetailModal()V

    return-void

    .line 253
    :cond_4d
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 7

    const/4 v0, 0x1

    .line 149
    invoke-virtual {p0, v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->requestWindowFeature(I)Z

    .line 150
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 151
    invoke-virtual {p0}, Lcom/gen5w/launcher/ThemeManagerActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v1, 0x800

    invoke-virtual {p1, v1}, Landroid/view/Window;->addFlags(I)V

    .line 153
    new-instance p1, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    invoke-direct {p1, p0}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->soundPlayer:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    const-string p1, "gen5w_launcher_prefs"

    const/4 v1, 0x0

    .line 154
    invoke-virtual {p0, p1, v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 155
    iget-object v2, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->soundPlayer:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    const-string v3, "sound_mode"

    const-string v4, "system"

    invoke-interface {p1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->setMode(Ljava/lang/String;)V

    .line 156
    new-instance p1, Lcom/gen5w/launcher/store/StoreThumbnailLoader;

    iget-object v2, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeClient:Lcom/gen5w/launcher/store/ThemeStoreClient;

    invoke-direct {p1, p0, v2}, Lcom/gen5w/launcher/store/StoreThumbnailLoader;-><init>(Landroid/content/Context;Lcom/gen5w/launcher/store/ThemeStoreClient;)V

    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->thumbnailLoader:Lcom/gen5w/launcher/store/StoreThumbnailLoader;

    .line 157
    invoke-direct {p0}, Lcom/gen5w/launcher/ThemeManagerActivity;->resolveAppVersionName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->currentAppVersion:Ljava/lang/String;

    .line 159
    :try_start_3a
    new-instance p1, Lcom/gen5w/launcher/render/AssetResolver;

    const-string v2, ""

    invoke-direct {p1, p0, v2}, Lcom/gen5w/launcher/render/AssetResolver;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const-string v2, "icons/home.svg"

    invoke-virtual {p1, v2}, Lcom/gen5w/launcher/render/AssetResolver;->loadDrawable(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->defaultPackIcon:Landroid/graphics/drawable/Drawable;
    :try_end_49
    .catch Ljava/lang/Throwable; {:try_start_3a .. :try_end_49} :catch_49

    .line 163
    :catch_49
    new-instance p1, Landroid/widget/FrameLayout;

    invoke-direct {p1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->rootFrame:Landroid/widget/FrameLayout;

    .line 164
    iget-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->rootFrame:Landroid/widget/FrameLayout;

    const v2, -0xf8f4ee

    invoke-virtual {p1, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 166
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 167
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v0, 0x12

    const/16 v2, 0x10

    const/16 v3, 0x1c

    .line 168
    invoke-virtual {p1, v3, v0, v3, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 169
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->rootFrame:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 172
    invoke-direct {p0}, Lcom/gen5w/launcher/ThemeManagerActivity;->buildHeaderBar()Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 174
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->tabContentHost:Landroid/widget/FrameLayout;

    .line 175
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, v3, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v1, 0xc

    .line 177
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 178
    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->tabContentHost:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 180
    invoke-direct {p0}, Lcom/gen5w/launcher/ThemeManagerActivity;->buildInstalledTab()V

    .line 181
    invoke-direct {p0}, Lcom/gen5w/launcher/ThemeManagerActivity;->buildStoreTab()V

    .line 182
    iget-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->tabContentHost:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->installedRoot:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 184
    iget-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->tabContentHost:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->storeRoot:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 187
    iget-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->rootFrame:Landroid/widget/FrameLayout;

    invoke-virtual {p0, p1}, Lcom/gen5w/launcher/ThemeManagerActivity;->setContentView(Landroid/view/View;)V

    .line 188
    iget-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->telemetry:Lcom/gen5w/launcher/ipc/TelemetryModel;

    invoke-virtual {p1, p0}, Lcom/gen5w/launcher/ipc/TelemetryModel;->setListener(Lcom/gen5w/launcher/ipc/TelemetryModel$Listener;)V

    .line 190
    invoke-virtual {p0}, Lcom/gen5w/launcher/ThemeManagerActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_cb

    invoke-virtual {p0}, Lcom/gen5w/launcher/ThemeManagerActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "tab"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_cc

    :cond_cb
    const/4 p1, 0x0

    :goto_cc
    const-string v0, "store"

    .line 191
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_d7

    const-string p1, "store"

    goto :goto_d9

    :cond_d7
    const-string p1, "installed"

    :goto_d9
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/ThemeManagerActivity;->switchTab(Ljava/lang/String;)V

    return-void
.end method

.method protected onDestroy()V
    .registers 3

    const/4 v0, 0x1

    .line 224
    iput-boolean v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->downloadCancelRequested:Z

    .line 225
    iget v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->activeDownloadSeq:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->activeDownloadSeq:I

    .line 226
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->mainHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 227
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->telemetry:Lcom/gen5w/launcher/ipc/TelemetryModel;

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/ipc/TelemetryModel;->setListener(Lcom/gen5w/launcher/ipc/TelemetryModel$Listener;)V

    .line 228
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->telemetry:Lcom/gen5w/launcher/ipc/TelemetryModel;

    invoke-virtual {v0}, Lcom/gen5w/launcher/ipc/TelemetryModel;->stop()V

    .line 229
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->soundPlayer:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    invoke-virtual {v0}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->release()V

    .line 230
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->thumbnailLoader:Lcom/gen5w/launcher/store/StoreThumbnailLoader;

    invoke-virtual {v0}, Lcom/gen5w/launcher/store/StoreThumbnailLoader;->shutdown()V

    .line 231
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .registers 3

    .line 196
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    .line 197
    invoke-virtual {p0, p1}, Lcom/gen5w/launcher/ThemeManagerActivity;->setIntent(Landroid/content/Intent;)V

    if-eqz p1, :cond_f

    const-string v0, "tab"

    .line 198
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_10

    :cond_f
    const/4 p1, 0x0

    :goto_10
    const-string v0, "store"

    .line 199
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_20

    const-string v0, "installed"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_23

    .line 200
    :cond_20
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/ThemeManagerActivity;->switchTab(Ljava/lang/String;)V

    .line 202
    :cond_23
    invoke-direct {p0}, Lcom/gen5w/launcher/ThemeManagerActivity;->reloadInstalledPacks()V

    return-void
.end method

.method protected onPause()V
    .registers 3

    const/4 v0, 0x0

    .line 216
    iput-boolean v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->resumed:Z

    .line 217
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->switcherTicker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 218
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->telemetry:Lcom/gen5w/launcher/ipc/TelemetryModel;

    invoke-virtual {v0}, Lcom/gen5w/launcher/ipc/TelemetryModel;->stop()V

    .line 219
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method protected onResume()V
    .registers 3

    .line 207
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    const/4 v0, 0x1

    .line 208
    iput-boolean v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->resumed:Z

    .line 209
    invoke-direct {p0}, Lcom/gen5w/launcher/ThemeManagerActivity;->reloadInstalledPacks()V

    .line 210
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->switcherTicker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 211
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->switcherTicker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onTelemetryUpdated(Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)V
    .registers 4

    .line 258
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;

    invoke-virtual {v0}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->getVisibility()I

    move-result v0

    if-nez v0, :cond_13

    .line 259
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;

    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity;->latestSwitcherStatus:Lcom/gen5w/launcher/ipc/SwitcherClient$Status;

    invoke-virtual {v0, v1, p1}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->update(Lcom/gen5w/launcher/ipc/SwitcherClient$Status;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)V

    :cond_13
    return-void
.end method

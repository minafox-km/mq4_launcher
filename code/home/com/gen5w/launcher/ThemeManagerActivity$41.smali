.class Lcom/gen5w/launcher/ThemeManagerActivity$41;
.super Ljava/lang/Object;
.source "ThemeManagerActivity.java"

# interfaces
.implements Lcom/gen5w/launcher/SwitcherOverlayDialog$Actions;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/ThemeManagerActivity;->openSwitcherOverlay()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/ThemeManagerActivity;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/ThemeManagerActivity;)V
    .registers 2

    .line 1838
    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$41;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCurrentPack()Lcom/gen5w/launcher/model/ThemePack;
    .registers 3

    .line 1896
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$41;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    invoke-virtual {p0}, Lcom/gen5w/launcher/ThemeManagerActivity$41;->getPackSourceMode()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/ThemePackLoader;->load(Landroid/content/Context;Ljava/lang/String;)Lcom/gen5w/launcher/model/ThemePack;

    move-result-object v0

    return-object v0
.end method

.method public getPackSourceMode()Ljava/lang/String;
    .registers 4

    .line 1890
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$41;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    const-string v1, "gen5w_launcher_prefs"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/gen5w/launcher/ThemeManagerActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "theme_pack_source"

    const-string v2, "auto"

    .line 1891
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public onCloseRequested()V
    .registers 3

    .line 1882
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$41;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$100(Lcom/gen5w/launcher/ThemeManagerActivity;)Lcom/gen5w/launcher/SwitcherOverlayDialog;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 1883
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$41;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$100(Lcom/gen5w/launcher/ThemeManagerActivity;)Lcom/gen5w/launcher/SwitcherOverlayDialog;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->setVisibility(I)V

    .line 1885
    :cond_13
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$41;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->telemetry:Lcom/gen5w/launcher/ipc/TelemetryModel;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$300(Lcom/gen5w/launcher/ThemeManagerActivity;)Lcom/gen5w/launcher/ipc/TelemetryModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gen5w/launcher/ipc/TelemetryModel;->stop()V

    return-void
.end method

.method public onOpenStockTesterRequested()V
    .registers 2

    .line 1877
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$41;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # invokes: Lcom/gen5w/launcher/ThemeManagerActivity;->openStockTesterOverlay()V
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$5300(Lcom/gen5w/launcher/ThemeManagerActivity;)V

    return-void
.end method

.method public onOpenThemesRequested()V
    .registers 3

    .line 1869
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$41;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$100(Lcom/gen5w/launcher/ThemeManagerActivity;)Lcom/gen5w/launcher/SwitcherOverlayDialog;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 1870
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$41;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$100(Lcom/gen5w/launcher/ThemeManagerActivity;)Lcom/gen5w/launcher/SwitcherOverlayDialog;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->setVisibility(I)V

    .line 1872
    :cond_13
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$41;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->telemetry:Lcom/gen5w/launcher/ipc/TelemetryModel;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$300(Lcom/gen5w/launcher/ThemeManagerActivity;)Lcom/gen5w/launcher/ipc/TelemetryModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gen5w/launcher/ipc/TelemetryModel;->stop()V

    return-void
.end method

.method public onSendSwitcherCmd(Ljava/lang/String;)V
    .registers 3

    .line 1841
    new-instance v0, Lcom/gen5w/launcher/ThemeManagerActivity$41$1;

    invoke-direct {v0, p0}, Lcom/gen5w/launcher/ThemeManagerActivity$41$1;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity$41;)V

    invoke-static {p1, v0}, Lcom/gen5w/launcher/ipc/SwitcherClient;->sendAsync(Ljava/lang/String;Lcom/gen5w/launcher/ipc/SwitcherClient$Callback;)V

    return-void
.end method

.method public onSwitchPackSourceAndReload()V
    .registers 4

    .line 1857
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$41;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    const-string v1, "gen5w_launcher_prefs"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/gen5w/launcher/ThemeManagerActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "theme_pack_source"

    const-string v2, "auto"

    .line 1858
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "auto"

    .line 1859
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1c

    const-string v0, "usb"

    goto :goto_29

    :cond_1c
    const-string v1, "usb"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_27

    const-string v0, "default"

    goto :goto_29

    :cond_27
    const-string v0, "auto"

    .line 1860
    :goto_29
    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$41;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    iget-object v2, p0, Lcom/gen5w/launcher/ThemeManagerActivity$41;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    invoke-static {v2}, Lcom/gen5w/launcher/render/ThemePackManager;->getActivePackId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Lcom/gen5w/launcher/render/ThemePackManager;->setActivePack(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 1861
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$41;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # invokes: Lcom/gen5w/launcher/ThemeManagerActivity;->reloadInstalledPacks()V
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$1000(Lcom/gen5w/launcher/ThemeManagerActivity;)V

    .line 1862
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$41;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$100(Lcom/gen5w/launcher/ThemeManagerActivity;)Lcom/gen5w/launcher/SwitcherOverlayDialog;

    move-result-object v0

    if-eqz v0, :cond_5a

    .line 1863
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$41;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$100(Lcom/gen5w/launcher/ThemeManagerActivity;)Lcom/gen5w/launcher/SwitcherOverlayDialog;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$41;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->latestSwitcherStatus:Lcom/gen5w/launcher/ipc/SwitcherClient$Status;
    invoke-static {v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$200(Lcom/gen5w/launcher/ThemeManagerActivity;)Lcom/gen5w/launcher/ipc/SwitcherClient$Status;

    move-result-object v1

    iget-object v2, p0, Lcom/gen5w/launcher/ThemeManagerActivity$41;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->telemetry:Lcom/gen5w/launcher/ipc/TelemetryModel;
    invoke-static {v2}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$300(Lcom/gen5w/launcher/ThemeManagerActivity;)Lcom/gen5w/launcher/ipc/TelemetryModel;

    move-result-object v2

    invoke-virtual {v2}, Lcom/gen5w/launcher/ipc/TelemetryModel;->getLatest()Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->update(Lcom/gen5w/launcher/ipc/SwitcherClient$Status;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)V

    :cond_5a
    return-void
.end method

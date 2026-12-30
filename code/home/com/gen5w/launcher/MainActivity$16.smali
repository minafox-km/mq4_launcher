.class Lcom/gen5w/launcher/MainActivity$16;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/gen5w/launcher/SwitcherOverlayDialog$Actions;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/MainActivity;->openSwitcherOverlay()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/MainActivity;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/MainActivity;)V
    .registers 2

    .line 906
    iput-object p1, p0, Lcom/gen5w/launcher/MainActivity$16;->this$0:Lcom/gen5w/launcher/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCurrentPack()Lcom/gen5w/launcher/model/ThemePack;
    .registers 2

    .line 950
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$16;->this$0:Lcom/gen5w/launcher/MainActivity;

    # getter for: Lcom/gen5w/launcher/MainActivity;->currentPack:Lcom/gen5w/launcher/model/ThemePack;
    invoke-static {v0}, Lcom/gen5w/launcher/MainActivity;->access$1900(Lcom/gen5w/launcher/MainActivity;)Lcom/gen5w/launcher/model/ThemePack;

    move-result-object v0

    return-object v0
.end method

.method public getPackSourceMode()Ljava/lang/String;
    .registers 4

    .line 945
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$16;->this$0:Lcom/gen5w/launcher/MainActivity;

    # getter for: Lcom/gen5w/launcher/MainActivity;->prefs:Landroid/content/SharedPreferences;
    invoke-static {v0}, Lcom/gen5w/launcher/MainActivity;->access$2400(Lcom/gen5w/launcher/MainActivity;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "theme_pack_source"

    const-string v2, "auto"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public onCloseRequested()V
    .registers 3

    .line 937
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$16;->this$0:Lcom/gen5w/launcher/MainActivity;

    # getter for: Lcom/gen5w/launcher/MainActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;
    invoke-static {v0}, Lcom/gen5w/launcher/MainActivity;->access$2600(Lcom/gen5w/launcher/MainActivity;)Lcom/gen5w/launcher/SwitcherOverlayDialog;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 938
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$16;->this$0:Lcom/gen5w/launcher/MainActivity;

    # getter for: Lcom/gen5w/launcher/MainActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;
    invoke-static {v0}, Lcom/gen5w/launcher/MainActivity;->access$2600(Lcom/gen5w/launcher/MainActivity;)Lcom/gen5w/launcher/SwitcherOverlayDialog;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->setVisibility(I)V

    .line 940
    :cond_13
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$16;->this$0:Lcom/gen5w/launcher/MainActivity;

    # invokes: Lcom/gen5w/launcher/MainActivity;->syncHomeAnimationsAndOverlayState()V
    invoke-static {v0}, Lcom/gen5w/launcher/MainActivity;->access$1700(Lcom/gen5w/launcher/MainActivity;)V

    return-void
.end method

.method public onOpenStockTesterRequested()V
    .registers 2

    .line 932
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$16;->this$0:Lcom/gen5w/launcher/MainActivity;

    # invokes: Lcom/gen5w/launcher/MainActivity;->openStockTesterOverlay()V
    invoke-static {v0}, Lcom/gen5w/launcher/MainActivity;->access$2900(Lcom/gen5w/launcher/MainActivity;)V

    return-void
.end method

.method public onOpenThemesRequested()V
    .registers 1

    return-void
.end method

.method public onSendSwitcherCmd(Ljava/lang/String;)V
    .registers 3

    .line 909
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$16;->this$0:Lcom/gen5w/launcher/MainActivity;

    # invokes: Lcom/gen5w/launcher/MainActivity;->pollSwitcher(Ljava/lang/String;)V
    invoke-static {v0, p1}, Lcom/gen5w/launcher/MainActivity;->access$800(Lcom/gen5w/launcher/MainActivity;Ljava/lang/String;)V

    return-void
.end method

.method public onSwitchPackSourceAndReload()V
    .registers 4

    .line 914
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$16;->this$0:Lcom/gen5w/launcher/MainActivity;

    # getter for: Lcom/gen5w/launcher/MainActivity;->prefs:Landroid/content/SharedPreferences;
    invoke-static {v0}, Lcom/gen5w/launcher/MainActivity;->access$2400(Lcom/gen5w/launcher/MainActivity;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "theme_pack_source"

    const-string v2, "auto"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "auto"

    .line 915
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_19

    const-string v0, "usb"

    goto :goto_26

    :cond_19
    const-string v1, "usb"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24

    const-string v0, "default"

    goto :goto_26

    :cond_24
    const-string v0, "auto"

    .line 916
    :goto_26
    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity$16;->this$0:Lcom/gen5w/launcher/MainActivity;

    iget-object v2, p0, Lcom/gen5w/launcher/MainActivity$16;->this$0:Lcom/gen5w/launcher/MainActivity;

    invoke-static {v2}, Lcom/gen5w/launcher/render/ThemePackManager;->getActivePackId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Lcom/gen5w/launcher/render/ThemePackManager;->setActivePack(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 917
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$16;->this$0:Lcom/gen5w/launcher/MainActivity;

    # invokes: Lcom/gen5w/launcher/MainActivity;->reloadThemePack()V
    invoke-static {v0}, Lcom/gen5w/launcher/MainActivity;->access$2500(Lcom/gen5w/launcher/MainActivity;)V

    .line 918
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$16;->this$0:Lcom/gen5w/launcher/MainActivity;

    # getter for: Lcom/gen5w/launcher/MainActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;
    invoke-static {v0}, Lcom/gen5w/launcher/MainActivity;->access$2600(Lcom/gen5w/launcher/MainActivity;)Lcom/gen5w/launcher/SwitcherOverlayDialog;

    move-result-object v0

    if-eqz v0, :cond_57

    .line 919
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$16;->this$0:Lcom/gen5w/launcher/MainActivity;

    # getter for: Lcom/gen5w/launcher/MainActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;
    invoke-static {v0}, Lcom/gen5w/launcher/MainActivity;->access$2600(Lcom/gen5w/launcher/MainActivity;)Lcom/gen5w/launcher/SwitcherOverlayDialog;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity$16;->this$0:Lcom/gen5w/launcher/MainActivity;

    # getter for: Lcom/gen5w/launcher/MainActivity;->latestSwitcherStatus:Lcom/gen5w/launcher/ipc/SwitcherClient$Status;
    invoke-static {v1}, Lcom/gen5w/launcher/MainActivity;->access$2700(Lcom/gen5w/launcher/MainActivity;)Lcom/gen5w/launcher/ipc/SwitcherClient$Status;

    move-result-object v1

    iget-object v2, p0, Lcom/gen5w/launcher/MainActivity$16;->this$0:Lcom/gen5w/launcher/MainActivity;

    # getter for: Lcom/gen5w/launcher/MainActivity;->telemetry:Lcom/gen5w/launcher/ipc/TelemetryModel;
    invoke-static {v2}, Lcom/gen5w/launcher/MainActivity;->access$2800(Lcom/gen5w/launcher/MainActivity;)Lcom/gen5w/launcher/ipc/TelemetryModel;

    move-result-object v2

    invoke-virtual {v2}, Lcom/gen5w/launcher/ipc/TelemetryModel;->getLatest()Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->update(Lcom/gen5w/launcher/ipc/SwitcherClient$Status;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)V

    :cond_57
    return-void
.end method

.class Lcom/gen5w/launcher/ThemeManagerActivity$41$1;
.super Ljava/lang/Object;
.source "ThemeManagerActivity.java"

# interfaces
.implements Lcom/gen5w/launcher/ipc/SwitcherClient$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/ThemeManagerActivity$41;->onSendSwitcherCmd(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/gen5w/launcher/ThemeManagerActivity$41;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/ThemeManagerActivity$41;)V
    .registers 2

    .line 1841
    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$41$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$41;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(Lcom/gen5w/launcher/ipc/SwitcherClient$Status;)V
    .registers 4

    .line 1844
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$41$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$41;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$41;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # setter for: Lcom/gen5w/launcher/ThemeManagerActivity;->latestSwitcherStatus:Lcom/gen5w/launcher/ipc/SwitcherClient$Status;
    invoke-static {v0, p1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$202(Lcom/gen5w/launcher/ThemeManagerActivity;Lcom/gen5w/launcher/ipc/SwitcherClient$Status;)Lcom/gen5w/launcher/ipc/SwitcherClient$Status;

    .line 1845
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$41$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$41;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$41;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$100(Lcom/gen5w/launcher/ThemeManagerActivity;)Lcom/gen5w/launcher/SwitcherOverlayDialog;

    move-result-object v0

    if-eqz v0, :cond_28

    .line 1846
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$41$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$41;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$41;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$100(Lcom/gen5w/launcher/ThemeManagerActivity;)Lcom/gen5w/launcher/SwitcherOverlayDialog;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$41$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$41;

    iget-object v1, v1, Lcom/gen5w/launcher/ThemeManagerActivity$41;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->telemetry:Lcom/gen5w/launcher/ipc/TelemetryModel;
    invoke-static {v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$300(Lcom/gen5w/launcher/ThemeManagerActivity;)Lcom/gen5w/launcher/ipc/TelemetryModel;

    move-result-object v1

    invoke-virtual {v1}, Lcom/gen5w/launcher/ipc/TelemetryModel;->getLatest()Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->update(Lcom/gen5w/launcher/ipc/SwitcherClient$Status;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)V

    .line 1848
    :cond_28
    iget-object v0, p1, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->message:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3e

    .line 1849
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$41$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$41;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$41;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    iget-object p1, p1, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->message:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_3e
    return-void
.end method

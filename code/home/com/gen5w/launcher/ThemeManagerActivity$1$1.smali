.class Lcom/gen5w/launcher/ThemeManagerActivity$1$1;
.super Ljava/lang/Object;
.source "ThemeManagerActivity.java"

# interfaces
.implements Lcom/gen5w/launcher/ipc/SwitcherClient$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/ThemeManagerActivity$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/gen5w/launcher/ThemeManagerActivity$1;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/ThemeManagerActivity$1;)V
    .registers 2

    .line 133
    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$1$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(Lcom/gen5w/launcher/ipc/SwitcherClient$Status;)V
    .registers 4

    .line 136
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$1$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$1;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$1;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # setter for: Lcom/gen5w/launcher/ThemeManagerActivity;->latestSwitcherStatus:Lcom/gen5w/launcher/ipc/SwitcherClient$Status;
    invoke-static {v0, p1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$202(Lcom/gen5w/launcher/ThemeManagerActivity;Lcom/gen5w/launcher/ipc/SwitcherClient$Status;)Lcom/gen5w/launcher/ipc/SwitcherClient$Status;

    .line 137
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$1$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$1;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$1;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$100(Lcom/gen5w/launcher/ThemeManagerActivity;)Lcom/gen5w/launcher/SwitcherOverlayDialog;

    move-result-object v0

    if-eqz v0, :cond_36

    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$1$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$1;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$1;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$100(Lcom/gen5w/launcher/ThemeManagerActivity;)Lcom/gen5w/launcher/SwitcherOverlayDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->getVisibility()I

    move-result v0

    if-nez v0, :cond_36

    .line 138
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$1$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$1;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$1;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$100(Lcom/gen5w/launcher/ThemeManagerActivity;)Lcom/gen5w/launcher/SwitcherOverlayDialog;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$1$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$1;

    iget-object v1, v1, Lcom/gen5w/launcher/ThemeManagerActivity$1;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->telemetry:Lcom/gen5w/launcher/ipc/TelemetryModel;
    invoke-static {v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$300(Lcom/gen5w/launcher/ThemeManagerActivity;)Lcom/gen5w/launcher/ipc/TelemetryModel;

    move-result-object v1

    invoke-virtual {v1}, Lcom/gen5w/launcher/ipc/TelemetryModel;->getLatest()Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->update(Lcom/gen5w/launcher/ipc/SwitcherClient$Status;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)V

    :cond_36
    return-void
.end method

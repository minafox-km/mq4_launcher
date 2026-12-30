.class Lcom/gen5w/launcher/MainActivity$19;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/gen5w/launcher/CarControlOverlayDialog$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/MainActivity;->openCarControlOverlay()V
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

    .line 1014
    iput-object p1, p0, Lcom/gen5w/launcher/MainActivity$19;->this$0:Lcom/gen5w/launcher/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCloseRequested()V
    .registers 3

    .line 1017
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$19;->this$0:Lcom/gen5w/launcher/MainActivity;

    # getter for: Lcom/gen5w/launcher/MainActivity;->carControlDialog:Lcom/gen5w/launcher/CarControlOverlayDialog;
    invoke-static {v0}, Lcom/gen5w/launcher/MainActivity;->access$3200(Lcom/gen5w/launcher/MainActivity;)Lcom/gen5w/launcher/CarControlOverlayDialog;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 1018
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$19;->this$0:Lcom/gen5w/launcher/MainActivity;

    # getter for: Lcom/gen5w/launcher/MainActivity;->carControlDialog:Lcom/gen5w/launcher/CarControlOverlayDialog;
    invoke-static {v0}, Lcom/gen5w/launcher/MainActivity;->access$3200(Lcom/gen5w/launcher/MainActivity;)Lcom/gen5w/launcher/CarControlOverlayDialog;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setVisibility(I)V

    .line 1020
    :cond_13
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$19;->this$0:Lcom/gen5w/launcher/MainActivity;

    # invokes: Lcom/gen5w/launcher/MainActivity;->syncHomeAnimationsAndOverlayState()V
    invoke-static {v0}, Lcom/gen5w/launcher/MainActivity;->access$1700(Lcom/gen5w/launcher/MainActivity;)V

    return-void
.end method

.method public onCommandDispatched()V
    .registers 2

    .line 1025
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$19;->this$0:Lcom/gen5w/launcher/MainActivity;

    # getter for: Lcom/gen5w/launcher/MainActivity;->telemetry:Lcom/gen5w/launcher/ipc/TelemetryModel;
    invoke-static {v0}, Lcom/gen5w/launcher/MainActivity;->access$2800(Lcom/gen5w/launcher/MainActivity;)Lcom/gen5w/launcher/ipc/TelemetryModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gen5w/launcher/ipc/TelemetryModel;->requestImmediateRefresh()V

    return-void
.end method

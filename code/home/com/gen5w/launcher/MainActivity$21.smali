.class Lcom/gen5w/launcher/MainActivity$21;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/gen5w/launcher/ipc/SwitcherClient$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/MainActivity;->pollSwitcher(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/MainActivity;

.field final synthetic val$command:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/MainActivity;Ljava/lang/String;)V
    .registers 3

    .line 1115
    iput-object p1, p0, Lcom/gen5w/launcher/MainActivity$21;->this$0:Lcom/gen5w/launcher/MainActivity;

    iput-object p2, p0, Lcom/gen5w/launcher/MainActivity$21;->val$command:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(Lcom/gen5w/launcher/ipc/SwitcherClient$Status;)V
    .registers 4

    .line 1118
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$21;->this$0:Lcom/gen5w/launcher/MainActivity;

    invoke-virtual {v0}, Lcom/gen5w/launcher/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_72

    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$21;->this$0:Lcom/gen5w/launcher/MainActivity;

    invoke-virtual {v0}, Lcom/gen5w/launcher/MainActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_72

    .line 1121
    :cond_11
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$21;->this$0:Lcom/gen5w/launcher/MainActivity;

    # setter for: Lcom/gen5w/launcher/MainActivity;->latestSwitcherStatus:Lcom/gen5w/launcher/ipc/SwitcherClient$Status;
    invoke-static {v0, p1}, Lcom/gen5w/launcher/MainActivity;->access$2702(Lcom/gen5w/launcher/MainActivity;Lcom/gen5w/launcher/ipc/SwitcherClient$Status;)Lcom/gen5w/launcher/ipc/SwitcherClient$Status;

    .line 1122
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$21;->this$0:Lcom/gen5w/launcher/MainActivity;

    # getter for: Lcom/gen5w/launcher/MainActivity;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;
    invoke-static {v0}, Lcom/gen5w/launcher/MainActivity;->access$700(Lcom/gen5w/launcher/MainActivity;)Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    move-result-object v0

    if-eqz v0, :cond_27

    .line 1123
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$21;->this$0:Lcom/gen5w/launcher/MainActivity;

    # getter for: Lcom/gen5w/launcher/MainActivity;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;
    invoke-static {v0}, Lcom/gen5w/launcher/MainActivity;->access$700(Lcom/gen5w/launcher/MainActivity;)Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->updateSwitcher(Lcom/gen5w/launcher/ipc/SwitcherClient$Status;)V

    .line 1125
    :cond_27
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$21;->this$0:Lcom/gen5w/launcher/MainActivity;

    # invokes: Lcom/gen5w/launcher/MainActivity;->updateDeadmanBanner(Lcom/gen5w/launcher/ipc/SwitcherClient$Status;)V
    invoke-static {v0, p1}, Lcom/gen5w/launcher/MainActivity;->access$3300(Lcom/gen5w/launcher/MainActivity;Lcom/gen5w/launcher/ipc/SwitcherClient$Status;)V

    .line 1126
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$21;->this$0:Lcom/gen5w/launcher/MainActivity;

    # getter for: Lcom/gen5w/launcher/MainActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;
    invoke-static {v0}, Lcom/gen5w/launcher/MainActivity;->access$2600(Lcom/gen5w/launcher/MainActivity;)Lcom/gen5w/launcher/SwitcherOverlayDialog;

    move-result-object v0

    if-eqz v0, :cond_53

    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$21;->this$0:Lcom/gen5w/launcher/MainActivity;

    # getter for: Lcom/gen5w/launcher/MainActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;
    invoke-static {v0}, Lcom/gen5w/launcher/MainActivity;->access$2600(Lcom/gen5w/launcher/MainActivity;)Lcom/gen5w/launcher/SwitcherOverlayDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->getVisibility()I

    move-result v0

    if-nez v0, :cond_53

    .line 1127
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$21;->this$0:Lcom/gen5w/launcher/MainActivity;

    # getter for: Lcom/gen5w/launcher/MainActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;
    invoke-static {v0}, Lcom/gen5w/launcher/MainActivity;->access$2600(Lcom/gen5w/launcher/MainActivity;)Lcom/gen5w/launcher/SwitcherOverlayDialog;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity$21;->this$0:Lcom/gen5w/launcher/MainActivity;

    # getter for: Lcom/gen5w/launcher/MainActivity;->telemetry:Lcom/gen5w/launcher/ipc/TelemetryModel;
    invoke-static {v1}, Lcom/gen5w/launcher/MainActivity;->access$2800(Lcom/gen5w/launcher/MainActivity;)Lcom/gen5w/launcher/ipc/TelemetryModel;

    move-result-object v1

    invoke-virtual {v1}, Lcom/gen5w/launcher/ipc/TelemetryModel;->getLatest()Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->update(Lcom/gen5w/launcher/ipc/SwitcherClient$Status;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)V

    :cond_53
    const-string v0, "STATUS"

    .line 1129
    iget-object v1, p0, Lcom/gen5w/launcher/MainActivity$21;->val$command:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_71

    iget-object v0, p1, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->message:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_71

    .line 1130
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$21;->this$0:Lcom/gen5w/launcher/MainActivity;

    iget-object p1, p1, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->message:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_71
    return-void

    :cond_72
    :goto_72
    return-void
.end method

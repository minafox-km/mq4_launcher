.class Lcom/gen5w/launcher/MainActivity$20;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/gen5w/launcher/ipc/SwitcherClient$SimpleCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/MainActivity;->dispatchCarCommand(Ljava/lang/String;Ljava/lang/String;)V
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

    .line 1055
    iput-object p1, p0, Lcom/gen5w/launcher/MainActivity$20;->this$0:Lcom/gen5w/launcher/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(ZLjava/lang/String;)V
    .registers 4

    .line 1058
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$20;->this$0:Lcom/gen5w/launcher/MainActivity;

    invoke-virtual {v0}, Lcom/gen5w/launcher/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2f

    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$20;->this$0:Lcom/gen5w/launcher/MainActivity;

    invoke-virtual {v0}, Lcom/gen5w/launcher/MainActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_2f

    .line 1061
    :cond_11
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$20;->this$0:Lcom/gen5w/launcher/MainActivity;

    # getter for: Lcom/gen5w/launcher/MainActivity;->telemetry:Lcom/gen5w/launcher/ipc/TelemetryModel;
    invoke-static {v0}, Lcom/gen5w/launcher/MainActivity;->access$2800(Lcom/gen5w/launcher/MainActivity;)Lcom/gen5w/launcher/ipc/TelemetryModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gen5w/launcher/ipc/TelemetryModel;->requestImmediateRefresh()V

    if-nez p1, :cond_2e

    if-eqz p2, :cond_2e

    .line 1062
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2e

    .line 1063
    iget-object p1, p0, Lcom/gen5w/launcher/MainActivity$20;->this$0:Lcom/gen5w/launcher/MainActivity;

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_2e
    return-void

    :cond_2f
    :goto_2f
    return-void
.end method

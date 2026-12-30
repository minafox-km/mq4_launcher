.class Lcom/gen5w/launcher/ipc/TelemetryModel$1;
.super Ljava/lang/Object;
.source "TelemetryModel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/ipc/TelemetryModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/ipc/TelemetryModel;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/ipc/TelemetryModel;)V
    .registers 2

    .line 127
    iput-object p1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$1;->this$0:Lcom/gen5w/launcher/ipc/TelemetryModel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 130
    iget-object v0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$1;->this$0:Lcom/gen5w/launcher/ipc/TelemetryModel;

    # getter for: Lcom/gen5w/launcher/ipc/TelemetryModel;->uiPostPending:Ljava/util/concurrent/atomic/AtomicBoolean;
    invoke-static {v0}, Lcom/gen5w/launcher/ipc/TelemetryModel;->access$000(Lcom/gen5w/launcher/ipc/TelemetryModel;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 131
    iget-object v0, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$1;->this$0:Lcom/gen5w/launcher/ipc/TelemetryModel;

    # getter for: Lcom/gen5w/launcher/ipc/TelemetryModel;->pendingUiSnapshot:Ljava/util/concurrent/atomic/AtomicReference;
    invoke-static {v0}, Lcom/gen5w/launcher/ipc/TelemetryModel;->access$100(Lcom/gen5w/launcher/ipc/TelemetryModel;)Ljava/util/concurrent/atomic/AtomicReference;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;

    .line 132
    iget-object v1, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$1;->this$0:Lcom/gen5w/launcher/ipc/TelemetryModel;

    # getter for: Lcom/gen5w/launcher/ipc/TelemetryModel;->listener:Lcom/gen5w/launcher/ipc/TelemetryModel$Listener;
    invoke-static {v1}, Lcom/gen5w/launcher/ipc/TelemetryModel;->access$200(Lcom/gen5w/launcher/ipc/TelemetryModel;)Lcom/gen5w/launcher/ipc/TelemetryModel$Listener;

    move-result-object v1

    .line 133
    iget-object v2, p0, Lcom/gen5w/launcher/ipc/TelemetryModel$1;->this$0:Lcom/gen5w/launcher/ipc/TelemetryModel;

    # getter for: Lcom/gen5w/launcher/ipc/TelemetryModel;->polling:Z
    invoke-static {v2}, Lcom/gen5w/launcher/ipc/TelemetryModel;->access$300(Lcom/gen5w/launcher/ipc/TelemetryModel;)Z

    move-result v2

    if-eqz v2, :cond_2c

    if-eqz v0, :cond_2c

    if-eqz v1, :cond_2c

    .line 134
    invoke-interface {v1, v0}, Lcom/gen5w/launcher/ipc/TelemetryModel$Listener;->onTelemetryUpdated(Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)V

    :cond_2c
    return-void
.end method

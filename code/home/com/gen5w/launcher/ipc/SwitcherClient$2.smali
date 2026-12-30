.class Lcom/gen5w/launcher/ipc/SwitcherClient$2;
.super Ljava/lang/Object;
.source "SwitcherClient.java"

# interfaces
.implements Lcom/gen5w/launcher/ipc/SwitcherClient$RejectAwareTask;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/ipc/SwitcherClient;->sendAsync(Ljava/lang/String;Lcom/gen5w/launcher/ipc/SwitcherClient$Callback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$callback:Lcom/gen5w/launcher/ipc/SwitcherClient$Callback;

.field final synthetic val$command:Ljava/lang/String;

.field final synthetic val$isStatusPoll:Z


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/gen5w/launcher/ipc/SwitcherClient$Callback;Z)V
    .registers 4

    .line 181
    iput-object p1, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$2;->val$command:Ljava/lang/String;

    iput-object p2, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$2;->val$callback:Lcom/gen5w/launcher/ipc/SwitcherClient$Callback;

    iput-boolean p3, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$2;->val$isStatusPoll:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRejected()V
    .registers 3

    .line 203
    iget-boolean v0, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$2;->val$isStatusPoll:Z

    if-eqz v0, :cond_c

    .line 204
    # getter for: Lcom/gen5w/launcher/ipc/SwitcherClient;->STATUS_IN_FLIGHT:Ljava/util/concurrent/atomic/AtomicBoolean;
    invoke-static {}, Lcom/gen5w/launcher/ipc/SwitcherClient;->access$100()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 206
    :cond_c
    iget-object v0, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$2;->val$callback:Lcom/gen5w/launcher/ipc/SwitcherClient$Callback;

    if-eqz v0, :cond_1c

    .line 207
    # getter for: Lcom/gen5w/launcher/ipc/SwitcherClient;->MAIN:Landroid/os/Handler;
    invoke-static {}, Lcom/gen5w/launcher/ipc/SwitcherClient;->access$000()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/gen5w/launcher/ipc/SwitcherClient$2$2;

    invoke-direct {v1, p0}, Lcom/gen5w/launcher/ipc/SwitcherClient$2$2;-><init>(Lcom/gen5w/launcher/ipc/SwitcherClient$2;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1c
    return-void
.end method

.method public run()V
    .registers 5

    const/4 v0, 0x0

    .line 185
    :try_start_1
    iget-object v1, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$2;->val$command:Ljava/lang/String;

    invoke-static {v1}, Lcom/gen5w/launcher/ipc/SwitcherClient;->sendBlocking(Ljava/lang/String;)Lcom/gen5w/launcher/ipc/SwitcherClient$Status;

    move-result-object v1

    .line 186
    iget-object v2, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$2;->val$callback:Lcom/gen5w/launcher/ipc/SwitcherClient$Callback;

    if-eqz v2, :cond_17

    .line 187
    # getter for: Lcom/gen5w/launcher/ipc/SwitcherClient;->MAIN:Landroid/os/Handler;
    invoke-static {}, Lcom/gen5w/launcher/ipc/SwitcherClient;->access$000()Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lcom/gen5w/launcher/ipc/SwitcherClient$2$1;

    invoke-direct {v3, p0, v1}, Lcom/gen5w/launcher/ipc/SwitcherClient$2$1;-><init>(Lcom/gen5w/launcher/ipc/SwitcherClient$2;Lcom/gen5w/launcher/ipc/SwitcherClient$Status;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_17
    .catchall {:try_start_1 .. :try_end_17} :catchall_23

    .line 195
    :cond_17
    iget-boolean v1, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$2;->val$isStatusPoll:Z

    if-eqz v1, :cond_22

    .line 196
    # getter for: Lcom/gen5w/launcher/ipc/SwitcherClient;->STATUS_IN_FLIGHT:Ljava/util/concurrent/atomic/AtomicBoolean;
    invoke-static {}, Lcom/gen5w/launcher/ipc/SwitcherClient;->access$100()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :cond_22
    return-void

    :catchall_23
    move-exception v1

    .line 195
    iget-boolean v2, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$2;->val$isStatusPoll:Z

    if-eqz v2, :cond_2f

    .line 196
    # getter for: Lcom/gen5w/launcher/ipc/SwitcherClient;->STATUS_IN_FLIGHT:Ljava/util/concurrent/atomic/AtomicBoolean;
    invoke-static {}, Lcom/gen5w/launcher/ipc/SwitcherClient;->access$100()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 198
    :cond_2f
    throw v1
.end method

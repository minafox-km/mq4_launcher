.class Lcom/gen5w/launcher/AppDrawerOverlay$8;
.super Ljava/lang/Object;
.source "AppDrawerOverlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/AppDrawerOverlay;->reload()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/AppDrawerOverlay;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/AppDrawerOverlay;)V
    .registers 2

    .line 233
    iput-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$8;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    const/4 v0, 0x0

    .line 237
    :try_start_1
    invoke-static {}, Lcom/gen5w/launcher/ipc/SwitcherClient;->fetchHmgApiLauncherEntriesBlocking()Ljava/util/List;

    move-result-object v1

    .line 238
    iget-object v2, p0, Lcom/gen5w/launcher/AppDrawerOverlay$8;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    new-instance v3, Lcom/gen5w/launcher/AppDrawerOverlay$8$1;

    invoke-direct {v3, p0, v1}, Lcom/gen5w/launcher/AppDrawerOverlay$8$1;-><init>(Lcom/gen5w/launcher/AppDrawerOverlay$8;Ljava/util/List;)V

    invoke-virtual {v2, v3}, Lcom/gen5w/launcher/AppDrawerOverlay;->post(Ljava/lang/Runnable;)Z
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_19

    .line 249
    iget-object v1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$8;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    # getter for: Lcom/gen5w/launcher/AppDrawerOverlay;->modRefreshRunning:Ljava/util/concurrent/atomic/AtomicBoolean;
    invoke-static {v1}, Lcom/gen5w/launcher/AppDrawerOverlay;->access$700(Lcom/gen5w/launcher/AppDrawerOverlay;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void

    :catchall_19
    move-exception v1

    iget-object v2, p0, Lcom/gen5w/launcher/AppDrawerOverlay$8;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    # getter for: Lcom/gen5w/launcher/AppDrawerOverlay;->modRefreshRunning:Ljava/util/concurrent/atomic/AtomicBoolean;
    invoke-static {v2}, Lcom/gen5w/launcher/AppDrawerOverlay;->access$700(Lcom/gen5w/launcher/AppDrawerOverlay;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 250
    throw v1
.end method

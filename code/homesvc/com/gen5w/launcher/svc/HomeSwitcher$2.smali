.class Lcom/gen5w/launcher/svc/HomeSwitcher$2;
.super Ljava/lang/Thread;
.source "HomeSwitcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/svc/HomeSwitcher;->registerShutdownHook()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/svc/HomeSwitcher;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 273
    iput-object p1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$2;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    const/4 v1, 0x0

    .line 276
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$2;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # setter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->running:Z
    invoke-static {v0, v1}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$002(Lcom/gen5w/launcher/svc/HomeSwitcher;Z)Z

    .line 277
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$2;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->directCar:Lcom/gen5w/launcher/svc/DirectCarServiceBridge;
    invoke-static {v0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$100(Lcom/gen5w/launcher/svc/HomeSwitcher;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->flushDriveFuel()V

    .line 278
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$2;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # invokes: Lcom/gen5w/launcher/svc/HomeSwitcher;->closeSocketQuietly()V
    invoke-static {v0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$200(Lcom/gen5w/launcher/svc/HomeSwitcher;)V

    .line 279
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$2;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # invokes: Lcom/gen5w/launcher/svc/HomeSwitcher;->isModDisabled()Z
    invoke-static {v0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$300(Lcom/gen5w/launcher/svc/HomeSwitcher;)Z

    move-result v0

    .line 280
    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$2;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    monitor-enter v1

    .line 281
    if-eqz v0, :cond_7d

    .line 284
    :try_start_1f
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$2;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;
    invoke-static {v0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$400(Lcom/gen5w/launcher/svc/HomeSwitcher;)Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    move-result-object v0

    sget-object v2, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->STOCK_HOME:Landroid/content/ComponentName;

    invoke-virtual {v0, v2}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->setPreferredHome(Landroid/content/ComponentName;)Z

    .line 285
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$2;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;
    invoke-static {v0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$500(Lcom/gen5w/launcher/svc/HomeSwitcher;)Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    move-result-object v0

    const/4 v2, 0x0

    iput-boolean v2, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->homeEnabled:Z

    .line 286
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$2;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;
    invoke-static {v0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$500(Lcom/gen5w/launcher/svc/HomeSwitcher;)Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    move-result-object v0

    const/4 v2, 0x0

    iput-boolean v2, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->userChoseStock:Z

    .line 287
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$2;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;
    invoke-static {v0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$500(Lcom/gen5w/launcher/svc/HomeSwitcher;)Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    move-result-object v0

    const/4 v2, 0x0

    iput v2, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->strikes:I

    .line 288
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$2;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;
    invoke-static {v0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$500(Lcom/gen5w/launcher/svc/HomeSwitcher;)Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    move-result-object v0

    const-string v2, ""

    iput-object v2, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->trippedReason:Ljava/lang/String;

    .line 289
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$2;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;
    invoke-static {v0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$500(Lcom/gen5w/launcher/svc/HomeSwitcher;)Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    move-result-object v0

    const-string v2, "mod_disabled_restored_stock"

    iput-object v2, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->lastEvent:Ljava/lang/String;

    .line 290
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$2;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->store:Lcom/gen5w/launcher/svc/SwitcherStateStore;
    invoke-static {v0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$600(Lcom/gen5w/launcher/svc/HomeSwitcher;)Lcom/gen5w/launcher/svc/SwitcherStateStore;

    move-result-object v0

    iget-object v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$2;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;
    invoke-static {v2}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$500(Lcom/gen5w/launcher/svc/HomeSwitcher;)Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/gen5w/launcher/svc/SwitcherStateStore;->save(Lcom/gen5w/launcher/svc/SwitcherStateStore$State;)V

    .line 291
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$2;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # invokes: Lcom/gen5w/launcher/svc/HomeSwitcher;->isBootCompleted()Z
    invoke-static {v0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$700(Lcom/gen5w/launcher/svc/HomeSwitcher;)Z

    move-result v0

    if-eqz v0, :cond_7b

    .line 292
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$2;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->pmHelper:Lcom/gen5w/launcher/svc/PreferredHomeHelper;
    invoke-static {v0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$400(Lcom/gen5w/launcher/svc/HomeSwitcher;)Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    move-result-object v0

    sget-object v2, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->STOCK_HOME:Landroid/content/ComponentName;

    invoke-virtual {v0, v2}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->bringHomeToFront(Landroid/content/ComponentName;)Z

    .line 298
    :cond_7b
    :goto_7b
    monitor-exit v1

    .line 299
    return-void

    .line 295
    :cond_7d
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[HomeSwitcher] shutdown: preserving PackageManager HOME preference (homeEnabled="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$2;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    .line 296
    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;
    invoke-static {v3}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$500(Lcom/gen5w/launcher/svc/HomeSwitcher;)Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    move-result-object v3

    iget-boolean v3, v3, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->homeEnabled:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", userChoseStock="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$2;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->state:Lcom/gen5w/launcher/svc/SwitcherStateStore$State;
    invoke-static {v3}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$500(Lcom/gen5w/launcher/svc/HomeSwitcher;)Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    move-result-object v3

    iget-boolean v3, v3, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->userChoseStock:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 295
    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_7b

    .line 298
    :catchall_b6
    move-exception v0

    monitor-exit v1
    :try_end_b8
    .catchall {:try_start_1f .. :try_end_b8} :catchall_b6

    throw v0
.end method

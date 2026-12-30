.class Lcom/gen5w/launcher/ipc/SwitcherClient$1;
.super Ljava/lang/Object;
.source "SwitcherClient.java"

# interfaces
.implements Ljava/util/concurrent/RejectedExecutionHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/ipc/SwitcherClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 150
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public rejectedExecution(Ljava/lang/Runnable;Ljava/util/concurrent/ThreadPoolExecutor;)V
    .registers 3

    .line 153
    instance-of p2, p1, Lcom/gen5w/launcher/ipc/SwitcherClient$RejectAwareTask;

    if-eqz p2, :cond_9

    .line 154
    check-cast p1, Lcom/gen5w/launcher/ipc/SwitcherClient$RejectAwareTask;

    invoke-interface {p1}, Lcom/gen5w/launcher/ipc/SwitcherClient$RejectAwareTask;->onRejected()V

    :cond_9
    return-void
.end method

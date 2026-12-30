.class Lcom/gen5w/launcher/svc/HomeSwitcher$1;
.super Ljava/lang/Object;
.source "HomeSwitcher.java"

# interfaces
.implements Ljava/util/concurrent/RejectedExecutionHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/svc/HomeSwitcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/svc/HomeSwitcher;)V
    .registers 2

    .prologue
    .line 81
    iput-object p1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$1;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public rejectedExecution(Ljava/lang/Runnable;Ljava/util/concurrent/ThreadPoolExecutor;)V
    .registers 4

    .prologue
    .line 84
    instance-of v0, p1, Lcom/gen5w/launcher/svc/HomeSwitcher$ClientTask;

    if-eqz v0, :cond_9

    .line 85
    check-cast p1, Lcom/gen5w/launcher/svc/HomeSwitcher$ClientTask;

    invoke-virtual {p1}, Lcom/gen5w/launcher/svc/HomeSwitcher$ClientTask;->closeQuietly()V

    .line 87
    :cond_9
    return-void
.end method

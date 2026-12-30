.class Lcom/gen5w/launcher/svc/EqLiveKeeper$1;
.super Ljava/lang/Object;
.source "EqLiveKeeper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/svc/EqLiveKeeper;->startBackground()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 30
    :try_start_0
    # invokes: Lcom/gen5w/launcher/svc/EqLiveKeeper;->runLoop()V
    invoke-static {}, Lcom/gen5w/launcher/svc/EqLiveKeeper;->access$000()V
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_3} :catch_4

    .line 33
    :goto_3
    return-void

    .line 31
    :catch_4
    move-exception v0

    goto :goto_3
.end method

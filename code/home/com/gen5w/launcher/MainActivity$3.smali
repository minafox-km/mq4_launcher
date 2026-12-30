.class Lcom/gen5w/launcher/MainActivity$3;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/MainActivity;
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

    .line 125
    iput-object p1, p0, Lcom/gen5w/launcher/MainActivity$3;->this$0:Lcom/gen5w/launcher/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 128
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$3;->this$0:Lcom/gen5w/launcher/MainActivity;

    # getter for: Lcom/gen5w/launcher/MainActivity;->resumed:Z
    invoke-static {v0}, Lcom/gen5w/launcher/MainActivity;->access$600(Lcom/gen5w/launcher/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 131
    :cond_9
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$3;->this$0:Lcom/gen5w/launcher/MainActivity;

    # getter for: Lcom/gen5w/launcher/MainActivity;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;
    invoke-static {v0}, Lcom/gen5w/launcher/MainActivity;->access$700(Lcom/gen5w/launcher/MainActivity;)Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    move-result-object v0

    if-eqz v0, :cond_1a

    .line 132
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$3;->this$0:Lcom/gen5w/launcher/MainActivity;

    # getter for: Lcom/gen5w/launcher/MainActivity;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;
    invoke-static {v0}, Lcom/gen5w/launcher/MainActivity;->access$700(Lcom/gen5w/launcher/MainActivity;)Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->updateClock()V

    .line 134
    :cond_1a
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$3;->this$0:Lcom/gen5w/launcher/MainActivity;

    const-string v1, "STATUS"

    # invokes: Lcom/gen5w/launcher/MainActivity;->pollSwitcher(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/gen5w/launcher/MainActivity;->access$800(Lcom/gen5w/launcher/MainActivity;Ljava/lang/String;)V

    .line 135
    # invokes: Lcom/gen5w/launcher/MainActivity;->wantLiveEq()Z
    invoke-static {}, Lcom/gen5w/launcher/MainActivity;->access$900()Z

    move-result v0

    invoke-static {}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->isPlayingNow()Z

    move-result v1

    invoke-static {v0, v1}, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->update(ZZ)V

    .line 136
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$3;->this$0:Lcom/gen5w/launcher/MainActivity;

    # getter for: Lcom/gen5w/launcher/MainActivity;->mainHandler:Landroid/os/Handler;
    invoke-static {v0}, Lcom/gen5w/launcher/MainActivity;->access$500(Lcom/gen5w/launcher/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.class Lcom/gen5w/launcher/render/NaviStrip$1;
.super Ljava/lang/Object;
.source "NaviStrip.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/NaviStrip;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .prologue
    const/4 v1, 0x0

    .line 109
    # getter for: Lcom/gen5w/launcher/render/NaviStrip;->launcher:Z
    invoke-static {}, Lcom/gen5w/launcher/render/NaviStrip;->access$000()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 110
    # setter for: Lcom/gen5w/launcher/render/NaviStrip;->inside:Z
    invoke-static {v1}, Lcom/gen5w/launcher/render/NaviStrip;->access$102(Z)Z

    .line 111
    # setter for: Lcom/gen5w/launcher/render/NaviStrip;->dismissed:Z
    invoke-static {v1}, Lcom/gen5w/launcher/render/NaviStrip;->access$202(Z)Z

    .line 112
    # invokes: Lcom/gen5w/launcher/render/NaviStrip;->listen(Z)V
    invoke-static {v1}, Lcom/gen5w/launcher/render/NaviStrip;->access$300(Z)V

    .line 123
    :goto_10
    return-void

    .line 115
    :cond_11
    const-wide/16 v0, 0x2bc

    .line 117
    :try_start_13
    # invokes: Lcom/gen5w/launcher/render/NaviStrip;->look()J
    invoke-static {}, Lcom/gen5w/launcher/render/NaviStrip;->access$400()J
    :try_end_16
    .catch Ljava/lang/Throwable; {:try_start_13 .. :try_end_16} :catch_1f

    move-result-wide v0

    .line 122
    :goto_17
    # getter for: Lcom/gen5w/launcher/render/NaviStrip;->worker:Landroid/os/Handler;
    invoke-static {}, Lcom/gen5w/launcher/render/NaviStrip;->access$600()Landroid/os/Handler;

    move-result-object v2

    invoke-virtual {v2, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_10

    .line 118
    :catch_1f
    move-exception v2

    .line 119
    const-string v3, "KmStrip"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "look: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    # invokes: Lcom/gen5w/launcher/render/NaviStrip;->take()V
    invoke-static {}, Lcom/gen5w/launcher/render/NaviStrip;->access$500()V

    goto :goto_17
.end method

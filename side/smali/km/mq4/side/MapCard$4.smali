.class Lkm/mq4/side/MapCard$4;
.super Ljava/lang/Object;
.source "MapCard.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkm/mq4/side/MapCard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkm/mq4/side/MapCard;


# direct methods
.method constructor <init>(Lkm/mq4/side/MapCard;)V
    .registers 2

    .prologue
    .line 160
    iput-object p1, p0, Lkm/mq4/side/MapCard$4;->this$0:Lkm/mq4/side/MapCard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 5

    .prologue
    .line 162
    iget-object v0, p0, Lkm/mq4/side/MapCard$4;->this$0:Lkm/mq4/side/MapCard;

    # setter for: Lkm/mq4/side/MapCard;->navi:Landroid/os/IBinder;
    invoke-static {v0, p2}, Lkm/mq4/side/MapCard;->access$402(Lkm/mq4/side/MapCard;Landroid/os/IBinder;)Landroid/os/IBinder;

    .line 163
    iget-object v0, p0, Lkm/mq4/side/MapCard$4;->this$0:Lkm/mq4/side/MapCard;

    const-string v1, "connected"

    # invokes: Lkm/mq4/side/MapCard;->note(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lkm/mq4/side/MapCard;->access$500(Lkm/mq4/side/MapCard;Ljava/lang/String;)V

    .line 164
    iget-object v0, p0, Lkm/mq4/side/MapCard$4;->this$0:Lkm/mq4/side/MapCard;

    # getter for: Lkm/mq4/side/MapCard;->active:Z
    invoke-static {v0}, Lkm/mq4/side/MapCard;->access$600(Lkm/mq4/side/MapCard;)Z

    move-result v0

    if-eqz v0, :cond_21

    iget-object v0, p0, Lkm/mq4/side/MapCard$4;->this$0:Lkm/mq4/side/MapCard;

    # getter for: Lkm/mq4/side/MapCard;->view:Landroid/view/TextureView;
    invoke-static {v0}, Lkm/mq4/side/MapCard;->access$700(Lkm/mq4/side/MapCard;)Landroid/view/TextureView;

    move-result-object v0

    if-nez v0, :cond_21

    iget-object v0, p0, Lkm/mq4/side/MapCard$4;->this$0:Lkm/mq4/side/MapCard;

    # invokes: Lkm/mq4/side/MapCard;->surfaceView()V
    invoke-static {v0}, Lkm/mq4/side/MapCard;->access$800(Lkm/mq4/side/MapCard;)V

    .line 165
    :cond_21
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .registers 10

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 168
    iget-object v0, p0, Lkm/mq4/side/MapCard$4;->this$0:Lkm/mq4/side/MapCard;

    const/4 v3, 0x0

    # setter for: Lkm/mq4/side/MapCard;->navi:Landroid/os/IBinder;
    invoke-static {v0, v3}, Lkm/mq4/side/MapCard;->access$402(Lkm/mq4/side/MapCard;Landroid/os/IBinder;)Landroid/os/IBinder;

    .line 169
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iget-object v0, p0, Lkm/mq4/side/MapCard$4;->this$0:Lkm/mq4/side/MapCard;

    # getter for: Lkm/mq4/side/MapCard;->handedAt:J
    invoke-static {v0}, Lkm/mq4/side/MapCard;->access$900(Lkm/mq4/side/MapCard;)J

    move-result-wide v6

    sub-long/2addr v4, v6

    .line 170
    iget-object v0, p0, Lkm/mq4/side/MapCard$4;->this$0:Lkm/mq4/side/MapCard;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "navigation went away, "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, " ms after "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    # getter for: Lkm/mq4/side/MapCard;->WAY:[Ljava/lang/String;
    invoke-static {}, Lkm/mq4/side/MapCard;->access$1000()[Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lkm/mq4/side/MapCard$4;->this$0:Lkm/mq4/side/MapCard;

    # getter for: Lkm/mq4/side/MapCard;->way:I
    invoke-static {v7}, Lkm/mq4/side/MapCard;->access$1100(Lkm/mq4/side/MapCard;)I

    move-result v7

    aget-object v6, v6, v7

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    # invokes: Lkm/mq4/side/MapCard;->note(Ljava/lang/String;)V
    invoke-static {v0, v3}, Lkm/mq4/side/MapCard;->access$500(Lkm/mq4/side/MapCard;Ljava/lang/String;)V

    .line 171
    iget-object v0, p0, Lkm/mq4/side/MapCard$4;->this$0:Lkm/mq4/side/MapCard;

    # getter for: Lkm/mq4/side/MapCard;->active:Z
    invoke-static {v0}, Lkm/mq4/side/MapCard;->access$600(Lkm/mq4/side/MapCard;)Z

    move-result v0

    if-eqz v0, :cond_af

    iget-object v0, p0, Lkm/mq4/side/MapCard$4;->this$0:Lkm/mq4/side/MapCard;

    # getter for: Lkm/mq4/side/MapCard;->view:Landroid/view/TextureView;
    invoke-static {v0}, Lkm/mq4/side/MapCard;->access$700(Lkm/mq4/side/MapCard;)Landroid/view/TextureView;

    move-result-object v0

    if-eqz v0, :cond_af

    const-wide/16 v6, 0x4e20

    cmp-long v0, v4, v6

    if-gez v0, :cond_af

    move v0, v1

    .line 172
    :goto_58
    if-eqz v0, :cond_8c

    .line 173
    iget-object v3, p0, Lkm/mq4/side/MapCard$4;->this$0:Lkm/mq4/side/MapCard;

    # invokes: Lkm/mq4/side/MapCard;->prefs()Landroid/content/SharedPreferences;
    invoke-static {v3}, Lkm/mq4/side/MapCard;->access$1200(Lkm/mq4/side/MapCard;)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "map_bad"

    iget-object v5, p0, Lkm/mq4/side/MapCard$4;->this$0:Lkm/mq4/side/MapCard;

    # invokes: Lkm/mq4/side/MapCard;->prefs()Landroid/content/SharedPreferences;
    invoke-static {v5}, Lkm/mq4/side/MapCard;->access$1200(Lkm/mq4/side/MapCard;)Landroid/content/SharedPreferences;

    move-result-object v5

    const-string v6, "map_bad"

    invoke-interface {v5, v6, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    iget-object v6, p0, Lkm/mq4/side/MapCard$4;->this$0:Lkm/mq4/side/MapCard;

    # getter for: Lkm/mq4/side/MapCard;->way:I
    invoke-static {v6}, Lkm/mq4/side/MapCard;->access$1100(Lkm/mq4/side/MapCard;)I

    move-result v6

    shl-int/2addr v1, v6

    or-int/2addr v1, v5

    invoke-interface {v3, v4, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v3, "map_way"

    invoke-interface {v1, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 174
    iget-object v1, p0, Lkm/mq4/side/MapCard$4;->this$0:Lkm/mq4/side/MapCard;

    # setter for: Lkm/mq4/side/MapCard;->live:Z
    invoke-static {v1, v2}, Lkm/mq4/side/MapCard;->access$1302(Lkm/mq4/side/MapCard;Z)Z

    .line 176
    :cond_8c
    # getter for: Lkm/mq4/side/MapCard;->MAIN:Landroid/os/Handler;
    invoke-static {}, Lkm/mq4/side/MapCard;->access$200()Landroid/os/Handler;

    move-result-object v1

    iget-object v2, p0, Lkm/mq4/side/MapCard$4;->this$0:Lkm/mq4/side/MapCard;

    # getter for: Lkm/mq4/side/MapCard;->check:Ljava/lang/Runnable;
    invoke-static {v2}, Lkm/mq4/side/MapCard;->access$1400(Lkm/mq4/side/MapCard;)Ljava/lang/Runnable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 177
    iget-object v1, p0, Lkm/mq4/side/MapCard$4;->this$0:Lkm/mq4/side/MapCard;

    # invokes: Lkm/mq4/side/MapCard;->drop()V
    invoke-static {v1}, Lkm/mq4/side/MapCard;->access$1500(Lkm/mq4/side/MapCard;)V

    .line 178
    iget-object v1, p0, Lkm/mq4/side/MapCard$4;->this$0:Lkm/mq4/side/MapCard;

    # getter for: Lkm/mq4/side/MapCard;->active:Z
    invoke-static {v1}, Lkm/mq4/side/MapCard;->access$600(Lkm/mq4/side/MapCard;)Z

    move-result v1

    if-eqz v1, :cond_ae

    iget-object v1, p0, Lkm/mq4/side/MapCard$4;->this$0:Lkm/mq4/side/MapCard;

    # getter for: Lkm/mq4/side/MapCard;->flat:Z
    invoke-static {v1}, Lkm/mq4/side/MapCard;->access$1600(Lkm/mq4/side/MapCard;)Z

    move-result v1

    if-eqz v1, :cond_b1

    .line 181
    :cond_ae
    :goto_ae
    return-void

    :cond_af
    move v0, v2

    .line 171
    goto :goto_58

    .line 179
    :cond_b1
    iget-object v1, p0, Lkm/mq4/side/MapCard$4;->this$0:Lkm/mq4/side/MapCard;

    # getter for: Lkm/mq4/side/MapCard;->cover:Lkm/mq4/side/MapCard$Cover;
    invoke-static {v1}, Lkm/mq4/side/MapCard;->access$1700(Lkm/mq4/side/MapCard;)Lkm/mq4/side/MapCard$Cover;

    move-result-object v1

    const-string v2, "\uc9c0\ub3c4\ub97c \ubd88\ub7ec\uc624\ub294 \uc911"

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Lkm/mq4/side/MapCard$Cover;->say(Ljava/lang/String;Ljava/lang/String;)V

    .line 180
    if-eqz v0, :cond_ae

    iget-object v0, p0, Lkm/mq4/side/MapCard$4;->this$0:Lkm/mq4/side/MapCard;

    # invokes: Lkm/mq4/side/MapCard;->next()V
    invoke-static {v0}, Lkm/mq4/side/MapCard;->access$1800(Lkm/mq4/side/MapCard;)V

    goto :goto_ae
.end method

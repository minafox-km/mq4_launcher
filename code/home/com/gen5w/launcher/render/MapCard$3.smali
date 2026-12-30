.class Lcom/gen5w/launcher/render/MapCard$3;
.super Ljava/lang/Object;
.source "MapCard.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/MapCard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/render/MapCard;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/MapCard;)V
    .registers 2

    .prologue
    .line 207
    iput-object p1, p0, Lcom/gen5w/launcher/render/MapCard$3;->this$0:Lcom/gen5w/launcher/render/MapCard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 5

    .prologue
    .line 209
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$3;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # setter for: Lcom/gen5w/launcher/render/MapCard;->navi:Landroid/os/IBinder;
    invoke-static {v0, p2}, Lcom/gen5w/launcher/render/MapCard;->access$302(Lcom/gen5w/launcher/render/MapCard;Landroid/os/IBinder;)Landroid/os/IBinder;

    .line 210
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$3;->this$0:Lcom/gen5w/launcher/render/MapCard;

    const-string v1, "connected"

    # invokes: Lcom/gen5w/launcher/render/MapCard;->note(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/MapCard;->access$400(Lcom/gen5w/launcher/render/MapCard;Ljava/lang/String;)V

    .line 211
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$3;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # getter for: Lcom/gen5w/launcher/render/MapCard;->active:Z
    invoke-static {v0}, Lcom/gen5w/launcher/render/MapCard;->access$500(Lcom/gen5w/launcher/render/MapCard;)Z

    move-result v0

    if-eqz v0, :cond_21

    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$3;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # getter for: Lcom/gen5w/launcher/render/MapCard;->view:Landroid/view/TextureView;
    invoke-static {v0}, Lcom/gen5w/launcher/render/MapCard;->access$600(Lcom/gen5w/launcher/render/MapCard;)Landroid/view/TextureView;

    move-result-object v0

    if-nez v0, :cond_21

    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$3;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # invokes: Lcom/gen5w/launcher/render/MapCard;->surfaceView()V
    invoke-static {v0}, Lcom/gen5w/launcher/render/MapCard;->access$700(Lcom/gen5w/launcher/render/MapCard;)V

    .line 212
    :cond_21
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .registers 10

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 215
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$3;->this$0:Lcom/gen5w/launcher/render/MapCard;

    const/4 v3, 0x0

    # setter for: Lcom/gen5w/launcher/render/MapCard;->navi:Landroid/os/IBinder;
    invoke-static {v0, v3}, Lcom/gen5w/launcher/render/MapCard;->access$302(Lcom/gen5w/launcher/render/MapCard;Landroid/os/IBinder;)Landroid/os/IBinder;

    .line 216
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$3;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # getter for: Lcom/gen5w/launcher/render/MapCard;->handedAt:J
    invoke-static {v0}, Lcom/gen5w/launcher/render/MapCard;->access$800(Lcom/gen5w/launcher/render/MapCard;)J

    move-result-wide v6

    sub-long/2addr v4, v6

    .line 217
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$3;->this$0:Lcom/gen5w/launcher/render/MapCard;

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

    # getter for: Lcom/gen5w/launcher/render/MapCard;->WAY:[Ljava/lang/String;
    invoke-static {}, Lcom/gen5w/launcher/render/MapCard;->access$900()[Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lcom/gen5w/launcher/render/MapCard$3;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # getter for: Lcom/gen5w/launcher/render/MapCard;->way:I
    invoke-static {v7}, Lcom/gen5w/launcher/render/MapCard;->access$1000(Lcom/gen5w/launcher/render/MapCard;)I

    move-result v7

    aget-object v6, v6, v7

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    # invokes: Lcom/gen5w/launcher/render/MapCard;->note(Ljava/lang/String;)V
    invoke-static {v0, v3}, Lcom/gen5w/launcher/render/MapCard;->access$400(Lcom/gen5w/launcher/render/MapCard;Ljava/lang/String;)V

    .line 218
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$3;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # getter for: Lcom/gen5w/launcher/render/MapCard;->active:Z
    invoke-static {v0}, Lcom/gen5w/launcher/render/MapCard;->access$500(Lcom/gen5w/launcher/render/MapCard;)Z

    move-result v0

    if-eqz v0, :cond_af

    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$3;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # getter for: Lcom/gen5w/launcher/render/MapCard;->view:Landroid/view/TextureView;
    invoke-static {v0}, Lcom/gen5w/launcher/render/MapCard;->access$600(Lcom/gen5w/launcher/render/MapCard;)Landroid/view/TextureView;

    move-result-object v0

    if-eqz v0, :cond_af

    const-wide/16 v6, 0x4e20

    cmp-long v0, v4, v6

    if-gez v0, :cond_af

    move v0, v1

    .line 219
    :goto_58
    if-eqz v0, :cond_8c

    .line 220
    iget-object v3, p0, Lcom/gen5w/launcher/render/MapCard$3;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # invokes: Lcom/gen5w/launcher/render/MapCard;->prefs()Landroid/content/SharedPreferences;
    invoke-static {v3}, Lcom/gen5w/launcher/render/MapCard;->access$1100(Lcom/gen5w/launcher/render/MapCard;)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "map_bad"

    iget-object v5, p0, Lcom/gen5w/launcher/render/MapCard$3;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # invokes: Lcom/gen5w/launcher/render/MapCard;->prefs()Landroid/content/SharedPreferences;
    invoke-static {v5}, Lcom/gen5w/launcher/render/MapCard;->access$1100(Lcom/gen5w/launcher/render/MapCard;)Landroid/content/SharedPreferences;

    move-result-object v5

    const-string v6, "map_bad"

    invoke-interface {v5, v6, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    iget-object v6, p0, Lcom/gen5w/launcher/render/MapCard$3;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # getter for: Lcom/gen5w/launcher/render/MapCard;->way:I
    invoke-static {v6}, Lcom/gen5w/launcher/render/MapCard;->access$1000(Lcom/gen5w/launcher/render/MapCard;)I

    move-result v6

    shl-int/2addr v1, v6

    or-int/2addr v1, v5

    invoke-interface {v3, v4, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v3, "map_way"

    invoke-interface {v1, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 221
    iget-object v1, p0, Lcom/gen5w/launcher/render/MapCard$3;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # setter for: Lcom/gen5w/launcher/render/MapCard;->live:Z
    invoke-static {v1, v2}, Lcom/gen5w/launcher/render/MapCard;->access$1202(Lcom/gen5w/launcher/render/MapCard;Z)Z

    .line 223
    :cond_8c
    # getter for: Lcom/gen5w/launcher/render/MapCard;->MAIN:Landroid/os/Handler;
    invoke-static {}, Lcom/gen5w/launcher/render/MapCard;->access$200()Landroid/os/Handler;

    move-result-object v1

    iget-object v2, p0, Lcom/gen5w/launcher/render/MapCard$3;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # getter for: Lcom/gen5w/launcher/render/MapCard;->check:Ljava/lang/Runnable;
    invoke-static {v2}, Lcom/gen5w/launcher/render/MapCard;->access$1300(Lcom/gen5w/launcher/render/MapCard;)Ljava/lang/Runnable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 224
    iget-object v1, p0, Lcom/gen5w/launcher/render/MapCard$3;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # invokes: Lcom/gen5w/launcher/render/MapCard;->drop()V
    invoke-static {v1}, Lcom/gen5w/launcher/render/MapCard;->access$1400(Lcom/gen5w/launcher/render/MapCard;)V

    .line 225
    iget-object v1, p0, Lcom/gen5w/launcher/render/MapCard$3;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # getter for: Lcom/gen5w/launcher/render/MapCard;->active:Z
    invoke-static {v1}, Lcom/gen5w/launcher/render/MapCard;->access$500(Lcom/gen5w/launcher/render/MapCard;)Z

    move-result v1

    if-eqz v1, :cond_ae

    iget-object v1, p0, Lcom/gen5w/launcher/render/MapCard$3;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # getter for: Lcom/gen5w/launcher/render/MapCard;->flat:Z
    invoke-static {v1}, Lcom/gen5w/launcher/render/MapCard;->access$1500(Lcom/gen5w/launcher/render/MapCard;)Z

    move-result v1

    if-eqz v1, :cond_b1

    .line 228
    :cond_ae
    :goto_ae
    return-void

    :cond_af
    move v0, v2

    .line 218
    goto :goto_58

    .line 226
    :cond_b1
    iget-object v1, p0, Lcom/gen5w/launcher/render/MapCard$3;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # getter for: Lcom/gen5w/launcher/render/MapCard;->cover:Lcom/gen5w/launcher/render/MapCard$Cover;
    invoke-static {v1}, Lcom/gen5w/launcher/render/MapCard;->access$1600(Lcom/gen5w/launcher/render/MapCard;)Lcom/gen5w/launcher/render/MapCard$Cover;

    move-result-object v1

    const-string v2, "\uc9c0\ub3c4\ub97c \ubd88\ub7ec\uc624\ub294 \uc911"

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Lcom/gen5w/launcher/render/MapCard$Cover;->say(Ljava/lang/String;Ljava/lang/String;)V

    .line 227
    if-eqz v0, :cond_ae

    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$3;->this$0:Lcom/gen5w/launcher/render/MapCard;

    # invokes: Lcom/gen5w/launcher/render/MapCard;->next()V
    invoke-static {v0}, Lcom/gen5w/launcher/render/MapCard;->access$1700(Lcom/gen5w/launcher/render/MapCard;)V

    goto :goto_ae
.end method

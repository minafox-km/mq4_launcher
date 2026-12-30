.class Lcom/gen5w/launcher/render/SkyScene$1;
.super Ljava/lang/Object;
.source "SkyScene.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/SkyScene;-><init>(Landroid/content/Context;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/render/SkyScene;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/SkyScene;)V
    .registers 2

    .prologue
    .line 137
    iput-object p1, p0, Lcom/gen5w/launcher/render/SkyScene$1;->this$0:Lcom/gen5w/launcher/render/SkyScene;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 11

    .prologue
    .line 140
    iget-object v0, p0, Lcom/gen5w/launcher/render/SkyScene$1;->this$0:Lcom/gen5w/launcher/render/SkyScene;

    iget-object v1, p0, Lcom/gen5w/launcher/render/SkyScene$1;->this$0:Lcom/gen5w/launcher/render/SkyScene;

    invoke-virtual {v1}, Lcom/gen5w/launcher/render/SkyScene;->wanted()Z

    move-result v1

    # setter for: Lcom/gen5w/launcher/render/SkyScene;->going:Z
    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/SkyScene;->access$002(Lcom/gen5w/launcher/render/SkyScene;Z)Z

    .line 141
    iget-object v0, p0, Lcom/gen5w/launcher/render/SkyScene$1;->this$0:Lcom/gen5w/launcher/render/SkyScene;

    # getter for: Lcom/gen5w/launcher/render/SkyScene;->going:Z
    invoke-static {v0}, Lcom/gen5w/launcher/render/SkyScene;->access$000(Lcom/gen5w/launcher/render/SkyScene;)Z

    move-result v0

    if-eqz v0, :cond_56

    .line 142
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 143
    const-wide/16 v0, 0x28

    .line 144
    iget-object v4, p0, Lcom/gen5w/launcher/render/SkyScene$1;->this$0:Lcom/gen5w/launcher/render/SkyScene;

    invoke-virtual {v4, v2, v3}, Lcom/gen5w/launcher/render/SkyScene;->step(J)Z

    move-result v4

    if-eqz v4, :cond_5f

    .line 145
    iget-object v4, p0, Lcom/gen5w/launcher/render/SkyScene$1;->this$0:Lcom/gen5w/launcher/render/SkyScene;

    invoke-virtual {v4}, Lcom/gen5w/launcher/render/SkyScene;->invalidate()V

    .line 146
    iget-object v4, p0, Lcom/gen5w/launcher/render/SkyScene$1;->this$0:Lcom/gen5w/launcher/render/SkyScene;

    # operator++ for: Lcom/gen5w/launcher/render/SkyScene;->pictures:I
    invoke-static {v4}, Lcom/gen5w/launcher/render/SkyScene;->access$108(Lcom/gen5w/launcher/render/SkyScene;)I

    .line 147
    iget-object v4, p0, Lcom/gen5w/launcher/render/SkyScene$1;->this$0:Lcom/gen5w/launcher/render/SkyScene;

    # invokes: Lcom/gen5w/launcher/render/SkyScene;->early()Z
    invoke-static {v4}, Lcom/gen5w/launcher/render/SkyScene;->access$200(Lcom/gen5w/launcher/render/SkyScene;)Z

    move-result v4

    .line 148
    iget-object v5, p0, Lcom/gen5w/launcher/render/SkyScene$1;->this$0:Lcom/gen5w/launcher/render/SkyScene;

    # invokes: Lcom/gen5w/launcher/render/SkyScene;->calm()Z
    invoke-static {v5}, Lcom/gen5w/launcher/render/SkyScene;->access$300(Lcom/gen5w/launcher/render/SkyScene;)Z

    move-result v5

    if-eqz v5, :cond_5a

    .line 149
    if-eqz v4, :cond_57

    const-wide/16 v0, 0x7d0

    .line 156
    :cond_3d
    :goto_3d
    iget-object v4, p0, Lcom/gen5w/launcher/render/SkyScene$1;->this$0:Lcom/gen5w/launcher/render/SkyScene;

    # invokes: Lcom/gen5w/launcher/render/SkyScene;->tell(J)V
    invoke-static {v4, v2, v3}, Lcom/gen5w/launcher/render/SkyScene;->access$400(Lcom/gen5w/launcher/render/SkyScene;J)V

    .line 157
    # getter for: Lcom/gen5w/launcher/render/SkyScene;->MAIN:Landroid/os/Handler;
    invoke-static {}, Lcom/gen5w/launcher/render/SkyScene;->access$500()Landroid/os/Handler;

    move-result-object v4

    const-wide/16 v6, 0x5

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    sub-long v2, v8, v2

    sub-long/2addr v0, v2

    invoke-static {v6, v7, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    invoke-virtual {v4, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 159
    :cond_56
    return-void

    .line 149
    :cond_57
    const-wide/16 v0, 0xc8

    goto :goto_3d

    .line 150
    :cond_5a
    if-eqz v4, :cond_3d

    .line 151
    const-wide/16 v0, 0x64

    goto :goto_3d

    .line 154
    :cond_5f
    const-wide/16 v0, 0x190

    goto :goto_3d
.end method

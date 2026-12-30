.class Lcom/gen5w/launcher/render/FlatMap$3$1$1;
.super Ljava/lang/Object;
.source "FlatMap.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/FlatMap$3$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/gen5w/launcher/render/FlatMap$3$1;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/FlatMap$3$1;)V
    .registers 2

    .prologue
    .line 213
    iput-object p1, p0, Lcom/gen5w/launcher/render/FlatMap$3$1$1;->this$2:Lcom/gen5w/launcher/render/FlatMap$3$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 215
    iget-object v0, p0, Lcom/gen5w/launcher/render/FlatMap$3$1$1;->this$2:Lcom/gen5w/launcher/render/FlatMap$3$1;

    iget-object v0, v0, Lcom/gen5w/launcher/render/FlatMap$3$1;->this$1:Lcom/gen5w/launcher/render/FlatMap$3;

    iget-object v0, v0, Lcom/gen5w/launcher/render/FlatMap$3;->this$0:Lcom/gen5w/launcher/render/FlatMap;

    # getter for: Lcom/gen5w/launcher/render/FlatMap;->running:Z
    invoke-static {v0}, Lcom/gen5w/launcher/render/FlatMap;->access$000(Lcom/gen5w/launcher/render/FlatMap;)Z

    move-result v0

    if-nez v0, :cond_d

    .line 218
    :goto_c
    return-void

    .line 216
    :cond_d
    iget-object v0, p0, Lcom/gen5w/launcher/render/FlatMap$3$1$1;->this$2:Lcom/gen5w/launcher/render/FlatMap$3$1;

    iget-object v0, v0, Lcom/gen5w/launcher/render/FlatMap$3$1;->this$1:Lcom/gen5w/launcher/render/FlatMap$3;

    iget-object v0, v0, Lcom/gen5w/launcher/render/FlatMap$3;->this$0:Lcom/gen5w/launcher/render/FlatMap;

    # getter for: Lcom/gen5w/launcher/render/FlatMap;->pack:Lcom/gen5w/launcher/render/MapPack;
    invoke-static {v0}, Lcom/gen5w/launcher/render/FlatMap;->access$100(Lcom/gen5w/launcher/render/FlatMap;)Lcom/gen5w/launcher/render/MapPack;

    move-result-object v0

    if-eqz v0, :cond_2c

    iget-object v0, p0, Lcom/gen5w/launcher/render/FlatMap$3$1$1;->this$2:Lcom/gen5w/launcher/render/FlatMap$3$1;

    iget-object v0, v0, Lcom/gen5w/launcher/render/FlatMap$3$1;->this$1:Lcom/gen5w/launcher/render/FlatMap$3;

    iget-object v0, v0, Lcom/gen5w/launcher/render/FlatMap$3;->this$0:Lcom/gen5w/launcher/render/FlatMap;

    # invokes: Lcom/gen5w/launcher/render/FlatMap;->want()V
    invoke-static {v0}, Lcom/gen5w/launcher/render/FlatMap;->access$400(Lcom/gen5w/launcher/render/FlatMap;)V

    .line 217
    :goto_22
    iget-object v0, p0, Lcom/gen5w/launcher/render/FlatMap$3$1$1;->this$2:Lcom/gen5w/launcher/render/FlatMap$3$1;

    iget-object v0, v0, Lcom/gen5w/launcher/render/FlatMap$3$1;->this$1:Lcom/gen5w/launcher/render/FlatMap$3;

    iget-object v0, v0, Lcom/gen5w/launcher/render/FlatMap$3;->this$0:Lcom/gen5w/launcher/render/FlatMap;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/FlatMap;->invalidate()V

    goto :goto_c

    .line 216
    :cond_2c
    iget-object v0, p0, Lcom/gen5w/launcher/render/FlatMap$3$1$1;->this$2:Lcom/gen5w/launcher/render/FlatMap$3$1;

    iget-object v0, v0, Lcom/gen5w/launcher/render/FlatMap$3$1;->this$1:Lcom/gen5w/launcher/render/FlatMap$3;

    iget-object v0, v0, Lcom/gen5w/launcher/render/FlatMap$3;->this$0:Lcom/gen5w/launcher/render/FlatMap;

    # getter for: Lcom/gen5w/launcher/render/FlatMap;->screen:Landroid/os/Handler;
    invoke-static {v0}, Lcom/gen5w/launcher/render/FlatMap;->access$600(Lcom/gen5w/launcher/render/FlatMap;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/render/FlatMap$3$1$1;->this$2:Lcom/gen5w/launcher/render/FlatMap$3$1;

    iget-object v1, v1, Lcom/gen5w/launcher/render/FlatMap$3$1;->this$1:Lcom/gen5w/launcher/render/FlatMap$3;

    iget-object v1, v1, Lcom/gen5w/launcher/render/FlatMap$3;->this$0:Lcom/gen5w/launcher/render/FlatMap;

    # getter for: Lcom/gen5w/launcher/render/FlatMap;->open:Ljava/lang/Runnable;
    invoke-static {v1}, Lcom/gen5w/launcher/render/FlatMap;->access$500(Lcom/gen5w/launcher/render/FlatMap;)Ljava/lang/Runnable;

    move-result-object v1

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_22
.end method

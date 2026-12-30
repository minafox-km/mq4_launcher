.class Lcom/gen5w/launcher/render/FlatMap$2;
.super Ljava/lang/Object;
.source "FlatMap.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/FlatMap;->run(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/render/FlatMap;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/FlatMap;)V
    .registers 2

    .prologue
    .line 184
    iput-object p1, p0, Lcom/gen5w/launcher/render/FlatMap$2;->this$0:Lcom/gen5w/launcher/render/FlatMap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 186
    iget-object v0, p0, Lcom/gen5w/launcher/render/FlatMap$2;->this$0:Lcom/gen5w/launcher/render/FlatMap;

    # getter for: Lcom/gen5w/launcher/render/FlatMap;->running:Z
    invoke-static {v0}, Lcom/gen5w/launcher/render/FlatMap;->access$000(Lcom/gen5w/launcher/render/FlatMap;)Z

    move-result v0

    if-nez v0, :cond_10

    iget-object v0, p0, Lcom/gen5w/launcher/render/FlatMap$2;->this$0:Lcom/gen5w/launcher/render/FlatMap;

    # getter for: Lcom/gen5w/launcher/render/FlatMap;->pack:Lcom/gen5w/launcher/render/MapPack;
    invoke-static {v0}, Lcom/gen5w/launcher/render/FlatMap;->access$100(Lcom/gen5w/launcher/render/FlatMap;)Lcom/gen5w/launcher/render/MapPack;

    move-result-object v0

    if-nez v0, :cond_11

    .line 189
    :cond_10
    :goto_10
    return-void

    .line 187
    :cond_11
    iget-object v0, p0, Lcom/gen5w/launcher/render/FlatMap$2;->this$0:Lcom/gen5w/launcher/render/FlatMap;

    # getter for: Lcom/gen5w/launcher/render/FlatMap;->pack:Lcom/gen5w/launcher/render/MapPack;
    invoke-static {v0}, Lcom/gen5w/launcher/render/FlatMap;->access$100(Lcom/gen5w/launcher/render/FlatMap;)Lcom/gen5w/launcher/render/MapPack;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/MapPack;->close()V

    .line 188
    iget-object v0, p0, Lcom/gen5w/launcher/render/FlatMap$2;->this$0:Lcom/gen5w/launcher/render/FlatMap;

    const/4 v1, 0x0

    # setter for: Lcom/gen5w/launcher/render/FlatMap;->pack:Lcom/gen5w/launcher/render/MapPack;
    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/FlatMap;->access$102(Lcom/gen5w/launcher/render/FlatMap;Lcom/gen5w/launcher/render/MapPack;)Lcom/gen5w/launcher/render/MapPack;

    goto :goto_10
.end method

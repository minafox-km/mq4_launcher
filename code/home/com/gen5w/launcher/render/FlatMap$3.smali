.class Lcom/gen5w/launcher/render/FlatMap$3;
.super Ljava/lang/Object;
.source "FlatMap.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/FlatMap;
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
    .line 197
    iput-object p1, p0, Lcom/gen5w/launcher/render/FlatMap$3;->this$0:Lcom/gen5w/launcher/render/FlatMap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 199
    # getter for: Lcom/gen5w/launcher/render/FlatMap;->worker:Landroid/os/Handler;
    invoke-static {}, Lcom/gen5w/launcher/render/FlatMap;->access$700()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/gen5w/launcher/render/FlatMap$3$1;

    invoke-direct {v1, p0}, Lcom/gen5w/launcher/render/FlatMap$3$1;-><init>(Lcom/gen5w/launcher/render/FlatMap$3;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 222
    return-void
.end method

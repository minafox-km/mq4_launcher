.class Lcom/gen5w/launcher/render/FlatMap$5;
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
    .line 285
    iput-object p1, p0, Lcom/gen5w/launcher/render/FlatMap$5;->this$0:Lcom/gen5w/launcher/render/FlatMap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 286
    iget-object v0, p0, Lcom/gen5w/launcher/render/FlatMap$5;->this$0:Lcom/gen5w/launcher/render/FlatMap;

    # invokes: Lcom/gen5w/launcher/render/FlatMap;->want()V
    invoke-static {v0}, Lcom/gen5w/launcher/render/FlatMap;->access$400(Lcom/gen5w/launcher/render/FlatMap;)V

    return-void
.end method

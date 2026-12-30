.class Lkm/mq4/side/FlatMap$5;
.super Ljava/lang/Object;
.source "FlatMap.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkm/mq4/side/FlatMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkm/mq4/side/FlatMap;


# direct methods
.method constructor <init>(Lkm/mq4/side/FlatMap;)V
    .registers 2

    .prologue
    .line 285
    iput-object p1, p0, Lkm/mq4/side/FlatMap$5;->this$0:Lkm/mq4/side/FlatMap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 286
    iget-object v0, p0, Lkm/mq4/side/FlatMap$5;->this$0:Lkm/mq4/side/FlatMap;

    # invokes: Lkm/mq4/side/FlatMap;->want()V
    invoke-static {v0}, Lkm/mq4/side/FlatMap;->access$400(Lkm/mq4/side/FlatMap;)V

    return-void
.end method

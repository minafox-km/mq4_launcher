.class Lkm/mq4/side/CarPage$2;
.super Ljava/lang/Object;
.source "CarPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkm/mq4/side/CarPage;->say(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkm/mq4/side/CarPage;


# direct methods
.method constructor <init>(Lkm/mq4/side/CarPage;)V
    .registers 2

    .prologue
    .line 112
    iput-object p1, p0, Lkm/mq4/side/CarPage$2;->this$0:Lkm/mq4/side/CarPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 113
    iget-object v0, p0, Lkm/mq4/side/CarPage$2;->this$0:Lkm/mq4/side/CarPage;

    # getter for: Lkm/mq4/side/CarPage;->head:Lkm/mq4/side/CarPage$Head;
    invoke-static {v0}, Lkm/mq4/side/CarPage;->access$100(Lkm/mq4/side/CarPage;)Lkm/mq4/side/CarPage$Head;

    move-result-object v0

    invoke-virtual {v0}, Lkm/mq4/side/CarPage$Head;->invalidate()V

    return-void
.end method

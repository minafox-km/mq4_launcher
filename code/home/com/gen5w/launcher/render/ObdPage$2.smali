.class Lcom/gen5w/launcher/render/ObdPage$2;
.super Ljava/lang/Object;
.source "ObdPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/ObdPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/render/ObdPage;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/ObdPage;)V
    .registers 2

    .prologue
    .line 382
    iput-object p1, p0, Lcom/gen5w/launcher/render/ObdPage$2;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 384
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$2;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    # invokes: Lcom/gen5w/launcher/render/ObdPage;->checking()Z
    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->access$1000(Lcom/gen5w/launcher/render/ObdPage;)Z

    move-result v0

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$2;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    # getter for: Lcom/gen5w/launcher/render/ObdPage;->obd:Z
    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->access$1100(Lcom/gen5w/launcher/render/ObdPage;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 387
    :cond_10
    :goto_10
    return-void

    .line 385
    :cond_11
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$2;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    # getter for: Lcom/gen5w/launcher/render/ObdPage;->checker:Lcom/gen5w/launcher/render/ObdPage$Card;
    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->access$1200(Lcom/gen5w/launcher/render/ObdPage;)Lcom/gen5w/launcher/render/ObdPage$Card;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/ObdPage$Card;->invalidate()V

    .line 386
    # getter for: Lcom/gen5w/launcher/render/ObdPage;->phase:I
    invoke-static {}, Lcom/gen5w/launcher/render/ObdPage;->access$200()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_10

    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$2;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    const-wide/16 v2, 0x190

    invoke-virtual {v0, p0, v2, v3}, Lcom/gen5w/launcher/render/ObdPage;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_10
.end method

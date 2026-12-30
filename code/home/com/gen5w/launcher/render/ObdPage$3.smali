.class Lcom/gen5w/launcher/render/ObdPage$3;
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
    .line 533
    iput-object p1, p0, Lcom/gen5w/launcher/render/ObdPage$3;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 535
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$3;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    # getter for: Lcom/gen5w/launcher/render/ObdPage;->tracking:Z
    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->access$1300(Lcom/gen5w/launcher/render/ObdPage;)Z

    move-result v0

    if-eqz v0, :cond_20

    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$3;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    # getter for: Lcom/gen5w/launcher/render/ObdPage;->dragging:Z
    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->access$1400(Lcom/gen5w/launcher/render/ObdPage;)Z

    move-result v0

    if-nez v0, :cond_20

    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$3;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    # getter for: Lcom/gen5w/launcher/render/ObdPage;->obd:Z
    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->access$1100(Lcom/gen5w/launcher/render/ObdPage;)Z

    move-result v0

    if-eqz v0, :cond_20

    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$3;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    # invokes: Lcom/gen5w/launcher/render/ObdPage;->over()Z
    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->access$1500(Lcom/gen5w/launcher/render/ObdPage;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 540
    :cond_20
    :goto_20
    return-void

    .line 536
    :cond_21
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$3;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    # getter for: Lcom/gen5w/launcher/render/ObdPage;->downX:F
    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->access$1600(Lcom/gen5w/launcher/render/ObdPage;)F

    move-result v0

    iget-object v1, p0, Lcom/gen5w/launcher/render/ObdPage$3;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    # invokes: Lcom/gen5w/launcher/render/ObdPage;->s()F
    invoke-static {v1}, Lcom/gen5w/launcher/render/ObdPage;->access$1700(Lcom/gen5w/launcher/render/ObdPage;)F

    move-result v1

    div-float/2addr v0, v1

    iget-object v1, p0, Lcom/gen5w/launcher/render/ObdPage$3;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    # getter for: Lcom/gen5w/launcher/render/ObdPage;->downY:F
    invoke-static {v1}, Lcom/gen5w/launcher/render/ObdPage;->access$1800(Lcom/gen5w/launcher/render/ObdPage;)F

    move-result v1

    iget-object v2, p0, Lcom/gen5w/launcher/render/ObdPage$3;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    # invokes: Lcom/gen5w/launcher/render/ObdPage;->s()F
    invoke-static {v2}, Lcom/gen5w/launcher/render/ObdPage;->access$1700(Lcom/gen5w/launcher/render/ObdPage;)F

    move-result v2

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/ObdPage;->slotAt(FF)I

    move-result v0

    .line 537
    if-ltz v0, :cond_20

    .line 538
    iget-object v1, p0, Lcom/gen5w/launcher/render/ObdPage$3;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    const/4 v2, 0x0

    # setter for: Lcom/gen5w/launcher/render/ObdPage;->tracking:Z
    invoke-static {v1, v2}, Lcom/gen5w/launcher/render/ObdPage;->access$1302(Lcom/gen5w/launcher/render/ObdPage;Z)Z

    .line 539
    iget-object v1, p0, Lcom/gen5w/launcher/render/ObdPage$3;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    # invokes: Lcom/gen5w/launcher/render/ObdPage;->list(I)V
    invoke-static {v1, v0}, Lcom/gen5w/launcher/render/ObdPage;->access$1900(Lcom/gen5w/launcher/render/ObdPage;I)V

    goto :goto_20
.end method

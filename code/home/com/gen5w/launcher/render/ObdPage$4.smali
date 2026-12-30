.class Lcom/gen5w/launcher/render/ObdPage$4;
.super Ljava/lang/Object;
.source "ObdPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/ObdPage;->onLayout(ZIIII)V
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
    .line 604
    iput-object p1, p0, Lcom/gen5w/launcher/render/ObdPage$4;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 605
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$4;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    # getter for: Lcom/gen5w/launcher/render/ObdPage;->page:I
    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->access$2000(Lcom/gen5w/launcher/render/ObdPage;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_17

    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$4;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    # invokes: Lcom/gen5w/launcher/render/ObdPage;->gather()Z
    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->access$2100(Lcom/gen5w/launcher/render/ObdPage;)Z

    move-result v0

    if-eqz v0, :cond_17

    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$4;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    const/4 v1, 0x2

    # invokes: Lcom/gen5w/launcher/render/ObdPage;->finish(I)V
    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/ObdPage;->access$2200(Lcom/gen5w/launcher/render/ObdPage;I)V

    :cond_17
    return-void
.end method

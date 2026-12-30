.class Lcom/gen5w/launcher/render/Glass$1;
.super Ljava/lang/Object;
.source "Glass.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/Glass;->schedule(Landroid/view/View;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$root:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 87
    iput-object p1, p0, Lcom/gen5w/launcher/render/Glass$1;->val$root:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 89
    const/4 v0, 0x0

    # setter for: Lcom/gen5w/launcher/render/Glass;->pending:Z
    invoke-static {v0}, Lcom/gen5w/launcher/render/Glass;->access$002(Z)Z

    .line 90
    iget-object v0, p0, Lcom/gen5w/launcher/render/Glass$1;->val$root:Landroid/view/View;

    # invokes: Lcom/gen5w/launcher/render/Glass;->capture(Landroid/view/View;)Z
    invoke-static {v0}, Lcom/gen5w/launcher/render/Glass;->access$100(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_32

    .line 91
    iget-object v0, p0, Lcom/gen5w/launcher/render/Glass$1;->val$root:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    .line 92
    iget-object v0, p0, Lcom/gen5w/launcher/render/Glass$1;->val$root:Landroid/view/View;

    # invokes: Lcom/gen5w/launcher/render/Glass;->invalidateAll(Landroid/view/View;)V
    invoke-static {v0}, Lcom/gen5w/launcher/render/Glass;->access$200(Landroid/view/View;)V

    .line 94
    # getter for: Lcom/gen5w/launcher/render/Glass;->main:Landroid/os/Handler;
    invoke-static {}, Lcom/gen5w/launcher/render/Glass;->access$300()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/gen5w/launcher/render/Glass$1$1;

    invoke-direct {v1, p0}, Lcom/gen5w/launcher/render/Glass$1$1;-><init>(Lcom/gen5w/launcher/render/Glass$1;)V

    const-wide/16 v2, 0x5dc

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 95
    # getter for: Lcom/gen5w/launcher/render/Glass;->main:Landroid/os/Handler;
    invoke-static {}, Lcom/gen5w/launcher/render/Glass;->access$300()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/gen5w/launcher/render/Glass$1$2;

    invoke-direct {v1, p0}, Lcom/gen5w/launcher/render/Glass$1$2;-><init>(Lcom/gen5w/launcher/render/Glass$1;)V

    const-wide/16 v2, 0x1388

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 97
    :cond_32
    return-void
.end method

.class Lcom/gen5w/launcher/render/DockPull$2;
.super Ljava/lang/Object;
.source "DockPull.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/DockPull;->move(FZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/render/DockPull;

.field final synthetic val$d:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/DockPull;Landroid/view/View;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 88
    iput-object p1, p0, Lcom/gen5w/launcher/render/DockPull$2;->this$0:Lcom/gen5w/launcher/render/DockPull;

    iput-object p2, p0, Lcom/gen5w/launcher/render/DockPull$2;->val$d:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 90
    iget-object v0, p0, Lcom/gen5w/launcher/render/DockPull$2;->this$0:Lcom/gen5w/launcher/render/DockPull;

    # getter for: Lcom/gen5w/launcher/render/DockPull;->shown:Z
    invoke-static {v0}, Lcom/gen5w/launcher/render/DockPull;->access$400(Lcom/gen5w/launcher/render/DockPull;)Z

    move-result v0

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/gen5w/launcher/render/DockPull$2;->val$d:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    .line 92
    :cond_d
    :goto_d
    return-void

    .line 91
    :cond_e
    iget-object v0, p0, Lcom/gen5w/launcher/render/DockPull$2;->this$0:Lcom/gen5w/launcher/render/DockPull;

    # getter for: Lcom/gen5w/launcher/render/DockPull;->pulling:Z
    invoke-static {v0}, Lcom/gen5w/launcher/render/DockPull;->access$500(Lcom/gen5w/launcher/render/DockPull;)Z

    move-result v0

    if-nez v0, :cond_d

    iget-object v0, p0, Lcom/gen5w/launcher/render/DockPull$2;->val$d:Landroid/view/View;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_d
.end method

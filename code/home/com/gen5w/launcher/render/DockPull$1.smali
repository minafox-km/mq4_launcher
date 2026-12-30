.class Lcom/gen5w/launcher/render/DockPull$1;
.super Ljava/lang/Object;
.source "DockPull.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/DockPull;->find(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/render/DockPull;

.field final synthetic val$times:I


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/DockPull;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 43
    iput-object p1, p0, Lcom/gen5w/launcher/render/DockPull$1;->this$0:Lcom/gen5w/launcher/render/DockPull;

    iput p2, p0, Lcom/gen5w/launcher/render/DockPull$1;->val$times:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .prologue
    const/4 v4, 0x0

    .line 45
    iget-object v0, p0, Lcom/gen5w/launcher/render/DockPull$1;->this$0:Lcom/gen5w/launcher/render/DockPull;

    # getter for: Lcom/gen5w/launcher/render/DockPull;->dock:Landroid/view/View;
    invoke-static {v0}, Lcom/gen5w/launcher/render/DockPull;->access$000(Lcom/gen5w/launcher/render/DockPull;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_13

    iget-object v0, p0, Lcom/gen5w/launcher/render/DockPull$1;->this$0:Lcom/gen5w/launcher/render/DockPull;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/DockPull;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-nez v0, :cond_14

    .line 56
    :cond_13
    :goto_13
    return-void

    .line 46
    :cond_14
    iget-object v0, p0, Lcom/gen5w/launcher/render/DockPull$1;->this$0:Lcom/gen5w/launcher/render/DockPull;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/DockPull;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 47
    iget-object v1, p0, Lcom/gen5w/launcher/render/DockPull$1;->this$0:Lcom/gen5w/launcher/render/DockPull;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 48
    if-eqz v0, :cond_3e

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v1

    if-gtz v1, :cond_3e

    iget v1, p0, Lcom/gen5w/launcher/render/DockPull$1;->val$times:I

    if-lez v1, :cond_3e

    .line 49
    iget-object v0, p0, Lcom/gen5w/launcher/render/DockPull$1;->this$0:Lcom/gen5w/launcher/render/DockPull;

    iget v1, p0, Lcom/gen5w/launcher/render/DockPull$1;->val$times:I

    add-int/lit8 v1, v1, -0x1

    # invokes: Lcom/gen5w/launcher/render/DockPull;->find(I)V
    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/DockPull;->access$100(Lcom/gen5w/launcher/render/DockPull;I)V

    goto :goto_13

    .line 52
    :cond_3e
    if-eqz v0, :cond_13

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v1

    if-lez v1, :cond_13

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v1

    iget-object v2, p0, Lcom/gen5w/launcher/render/DockPull$1;->this$0:Lcom/gen5w/launcher/render/DockPull;

    invoke-virtual {v2}, Lcom/gen5w/launcher/render/DockPull;->getHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x4

    if-gt v1, v2, :cond_13

    .line 53
    iget-object v1, p0, Lcom/gen5w/launcher/render/DockPull$1;->this$0:Lcom/gen5w/launcher/render/DockPull;

    # setter for: Lcom/gen5w/launcher/render/DockPull;->dock:Landroid/view/View;
    invoke-static {v1, v0}, Lcom/gen5w/launcher/render/DockPull;->access$002(Lcom/gen5w/launcher/render/DockPull;Landroid/view/View;)Landroid/view/View;

    .line 54
    # getter for: Lcom/gen5w/launcher/render/DockPull;->fresh:Z
    invoke-static {}, Lcom/gen5w/launcher/render/DockPull;->access$200()Z

    move-result v0

    if-eqz v0, :cond_6c

    iget-object v0, p0, Lcom/gen5w/launcher/render/DockPull$1;->this$0:Lcom/gen5w/launcher/render/DockPull;

    iget-object v1, p0, Lcom/gen5w/launcher/render/DockPull$1;->this$0:Lcom/gen5w/launcher/render/DockPull;

    const-wide/16 v2, 0xdac

    invoke-virtual {v0, v1, v2, v3}, Lcom/gen5w/launcher/render/DockPull;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 55
    :goto_68
    # setter for: Lcom/gen5w/launcher/render/DockPull;->fresh:Z
    invoke-static {v4}, Lcom/gen5w/launcher/render/DockPull;->access$202(Z)Z

    goto :goto_13

    .line 54
    :cond_6c
    iget-object v0, p0, Lcom/gen5w/launcher/render/DockPull$1;->this$0:Lcom/gen5w/launcher/render/DockPull;

    # invokes: Lcom/gen5w/launcher/render/DockPull;->hide(Z)V
    invoke-static {v0, v4}, Lcom/gen5w/launcher/render/DockPull;->access$300(Lcom/gen5w/launcher/render/DockPull;Z)V

    goto :goto_68
.end method

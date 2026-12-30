.class Lcom/gen5w/launcher/render/LayoutEngine$3;
.super Ljava/lang/Object;
.source "LayoutEngine.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/LayoutEngine;->bindClickAndAnim(Landroid/view/View;Lcom/gen5w/launcher/model/LayoutNode;Lcom/gen5w/launcher/model/ActionSpec;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/render/LayoutEngine;

.field final synthetic val$node:Lcom/gen5w/launcher/model/LayoutNode;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/LayoutEngine;Lcom/gen5w/launcher/model/LayoutNode;)V
    .registers 3

    .line 2040
    iput-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$3;->this$0:Lcom/gen5w/launcher/render/LayoutEngine;

    iput-object p2, p0, Lcom/gen5w/launcher/render/LayoutEngine$3;->val$node:Lcom/gen5w/launcher/model/LayoutNode;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .registers 5

    .line 2043
    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$3;->this$0:Lcom/gen5w/launcher/render/LayoutEngine;

    # getter for: Lcom/gen5w/launcher/render/LayoutEngine;->handler:Lcom/gen5w/launcher/render/LayoutEngine$ActionHandler;
    invoke-static {v0}, Lcom/gen5w/launcher/render/LayoutEngine;->access$300(Lcom/gen5w/launcher/render/LayoutEngine;)Lcom/gen5w/launcher/render/LayoutEngine$ActionHandler;

    move-result-object v0

    if-nez v0, :cond_a

    const/4 p1, 0x0

    return p1

    .line 2044
    :cond_a
    new-instance v0, Lcom/gen5w/launcher/model/ActionSpec;

    invoke-direct {v0}, Lcom/gen5w/launcher/model/ActionSpec;-><init>()V

    const-string v1, "edit_shortcut"

    .line 2045
    iput-object v1, v0, Lcom/gen5w/launcher/model/ActionSpec;->type:Ljava/lang/String;

    .line 2046
    iget-object v1, p0, Lcom/gen5w/launcher/render/LayoutEngine$3;->val$node:Lcom/gen5w/launcher/model/LayoutNode;

    iget-object v1, v1, Lcom/gen5w/launcher/model/LayoutNode;->slot:Ljava/lang/String;

    iput-object v1, v0, Lcom/gen5w/launcher/model/ActionSpec;->cmd:Ljava/lang/String;

    .line 2047
    iget-object v1, p0, Lcom/gen5w/launcher/render/LayoutEngine$3;->this$0:Lcom/gen5w/launcher/render/LayoutEngine;

    # getter for: Lcom/gen5w/launcher/render/LayoutEngine;->handler:Lcom/gen5w/launcher/render/LayoutEngine$ActionHandler;
    invoke-static {v1}, Lcom/gen5w/launcher/render/LayoutEngine;->access$300(Lcom/gen5w/launcher/render/LayoutEngine;)Lcom/gen5w/launcher/render/LayoutEngine$ActionHandler;

    move-result-object v1

    iget-object v2, p0, Lcom/gen5w/launcher/render/LayoutEngine$3;->val$node:Lcom/gen5w/launcher/model/LayoutNode;

    invoke-interface {v1, p1, v2, v0}, Lcom/gen5w/launcher/render/LayoutEngine$ActionHandler;->onAction(Landroid/view/View;Lcom/gen5w/launcher/model/LayoutNode;Lcom/gen5w/launcher/model/ActionSpec;)V

    const/4 p1, 0x1

    return p1
.end method

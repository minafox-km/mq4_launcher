.class Lcom/gen5w/launcher/render/LayoutEngine$2;
.super Ljava/lang/Object;
.source "LayoutEngine.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

.field final synthetic val$action:Lcom/gen5w/launcher/model/ActionSpec;

.field final synthetic val$node:Lcom/gen5w/launcher/model/LayoutNode;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/LayoutEngine;Lcom/gen5w/launcher/model/LayoutNode;Lcom/gen5w/launcher/model/ActionSpec;)V
    .registers 4

    .line 2031
    iput-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$2;->this$0:Lcom/gen5w/launcher/render/LayoutEngine;

    iput-object p2, p0, Lcom/gen5w/launcher/render/LayoutEngine$2;->val$node:Lcom/gen5w/launcher/model/LayoutNode;

    iput-object p3, p0, Lcom/gen5w/launcher/render/LayoutEngine$2;->val$action:Lcom/gen5w/launcher/model/ActionSpec;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 2034
    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$2;->this$0:Lcom/gen5w/launcher/render/LayoutEngine;

    # getter for: Lcom/gen5w/launcher/render/LayoutEngine;->handler:Lcom/gen5w/launcher/render/LayoutEngine$ActionHandler;
    invoke-static {v0}, Lcom/gen5w/launcher/render/LayoutEngine;->access$300(Lcom/gen5w/launcher/render/LayoutEngine;)Lcom/gen5w/launcher/render/LayoutEngine$ActionHandler;

    move-result-object v0

    if-eqz v0, :cond_15

    .line 2035
    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$2;->this$0:Lcom/gen5w/launcher/render/LayoutEngine;

    # getter for: Lcom/gen5w/launcher/render/LayoutEngine;->handler:Lcom/gen5w/launcher/render/LayoutEngine$ActionHandler;
    invoke-static {v0}, Lcom/gen5w/launcher/render/LayoutEngine;->access$300(Lcom/gen5w/launcher/render/LayoutEngine;)Lcom/gen5w/launcher/render/LayoutEngine$ActionHandler;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/render/LayoutEngine$2;->val$node:Lcom/gen5w/launcher/model/LayoutNode;

    iget-object v2, p0, Lcom/gen5w/launcher/render/LayoutEngine$2;->val$action:Lcom/gen5w/launcher/model/ActionSpec;

    invoke-interface {v0, p1, v1, v2}, Lcom/gen5w/launcher/render/LayoutEngine$ActionHandler;->onAction(Landroid/view/View;Lcom/gen5w/launcher/model/LayoutNode;Lcom/gen5w/launcher/model/ActionSpec;)V

    :cond_15
    return-void
.end method

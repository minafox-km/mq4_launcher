.class Lcom/gen5w/launcher/render/Glass$1$1;
.super Ljava/lang/Object;
.source "Glass.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/Glass$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/render/Glass$1;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/Glass$1;)V
    .registers 2

    .prologue
    .line 94
    iput-object p1, p0, Lcom/gen5w/launcher/render/Glass$1$1;->this$0:Lcom/gen5w/launcher/render/Glass$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 94
    iget-object v0, p0, Lcom/gen5w/launcher/render/Glass$1$1;->this$0:Lcom/gen5w/launcher/render/Glass$1;

    iget-object v0, v0, Lcom/gen5w/launcher/render/Glass$1;->val$root:Landroid/view/View;

    # invokes: Lcom/gen5w/launcher/render/Glass;->capture(Landroid/view/View;)Z
    invoke-static {v0}, Lcom/gen5w/launcher/render/Glass;->access$100(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/gen5w/launcher/render/Glass$1$1;->this$0:Lcom/gen5w/launcher/render/Glass$1;

    iget-object v0, v0, Lcom/gen5w/launcher/render/Glass$1;->val$root:Landroid/view/View;

    # invokes: Lcom/gen5w/launcher/render/Glass;->invalidateAll(Landroid/view/View;)V
    invoke-static {v0}, Lcom/gen5w/launcher/render/Glass;->access$200(Landroid/view/View;)V

    :cond_11
    return-void
.end method

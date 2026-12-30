.class Lcom/gen5w/launcher/AppDrawerOverlay$8$1;
.super Ljava/lang/Object;
.source "AppDrawerOverlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/AppDrawerOverlay$8;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/gen5w/launcher/AppDrawerOverlay$8;

.field final synthetic val$fresh:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/AppDrawerOverlay$8;Ljava/util/List;)V
    .registers 3

    .line 238
    iput-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$8$1;->this$1:Lcom/gen5w/launcher/AppDrawerOverlay$8;

    iput-object p2, p0, Lcom/gen5w/launcher/AppDrawerOverlay$8$1;->val$fresh:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 241
    iget-object v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay$8$1;->val$fresh:Ljava/util/List;

    if-eqz v0, :cond_37

    iget-object v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay$8$1;->val$fresh:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_16

    iget-object v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay$8$1;->this$1:Lcom/gen5w/launcher/AppDrawerOverlay$8;

    iget-object v0, v0, Lcom/gen5w/launcher/AppDrawerOverlay$8;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    # getter for: Lcom/gen5w/launcher/AppDrawerOverlay;->cachedModEntries:Ljava/util/List;
    invoke-static {v0}, Lcom/gen5w/launcher/AppDrawerOverlay;->access$500(Lcom/gen5w/launcher/AppDrawerOverlay;)Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_37

    .line 242
    :cond_16
    iget-object v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay$8$1;->this$1:Lcom/gen5w/launcher/AppDrawerOverlay$8;

    iget-object v0, v0, Lcom/gen5w/launcher/AppDrawerOverlay$8;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    # getter for: Lcom/gen5w/launcher/AppDrawerOverlay;->cachedModEntries:Ljava/util/List;
    invoke-static {v0}, Lcom/gen5w/launcher/AppDrawerOverlay;->access$500(Lcom/gen5w/launcher/AppDrawerOverlay;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$8$1;->val$fresh:Ljava/util/List;

    # invokes: Lcom/gen5w/launcher/AppDrawerOverlay;->sameModSignature(Ljava/util/List;Ljava/util/List;)Z
    invoke-static {v0, v1}, Lcom/gen5w/launcher/AppDrawerOverlay;->access$600(Ljava/util/List;Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_27

    return-void

    .line 243
    :cond_27
    iget-object v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay$8$1;->this$1:Lcom/gen5w/launcher/AppDrawerOverlay$8;

    iget-object v0, v0, Lcom/gen5w/launcher/AppDrawerOverlay$8;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    iget-object v1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$8$1;->val$fresh:Ljava/util/List;

    # setter for: Lcom/gen5w/launcher/AppDrawerOverlay;->cachedModEntries:Ljava/util/List;
    invoke-static {v0, v1}, Lcom/gen5w/launcher/AppDrawerOverlay;->access$502(Lcom/gen5w/launcher/AppDrawerOverlay;Ljava/util/List;)Ljava/util/List;

    .line 244
    iget-object v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay$8$1;->this$1:Lcom/gen5w/launcher/AppDrawerOverlay$8;

    iget-object v0, v0, Lcom/gen5w/launcher/AppDrawerOverlay$8;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    # invokes: Lcom/gen5w/launcher/AppDrawerOverlay;->refreshFromCatalog()V
    invoke-static {v0}, Lcom/gen5w/launcher/AppDrawerOverlay;->access$400(Lcom/gen5w/launcher/AppDrawerOverlay;)V

    :cond_37
    return-void
.end method

.class Lcom/gen5w/launcher/StockButtonsOverlay$6$1;
.super Ljava/lang/Object;
.source "StockButtonsOverlay.java"

# interfaces
.implements Lcom/gen5w/launcher/ipc/SwitcherClient$SimpleCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/StockButtonsOverlay$6;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/gen5w/launcher/StockButtonsOverlay$6;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/StockButtonsOverlay$6;)V
    .registers 2

    .line 346
    iput-object p1, p0, Lcom/gen5w/launcher/StockButtonsOverlay$6$1;->this$1:Lcom/gen5w/launcher/StockButtonsOverlay$6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(ZLjava/lang/String;)V
    .registers 6

    .line 349
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p1, :cond_a

    const-string p1, "OK: "

    goto :goto_c

    :cond_a
    const-string p1, "ERR: "

    :goto_c
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 350
    iget-object p2, p0, Lcom/gen5w/launcher/StockButtonsOverlay$6$1;->this$1:Lcom/gen5w/launcher/StockButtonsOverlay$6;

    iget-object p2, p2, Lcom/gen5w/launcher/StockButtonsOverlay$6;->this$0:Lcom/gen5w/launcher/StockButtonsOverlay;

    iget-object v0, p0, Lcom/gen5w/launcher/StockButtonsOverlay$6$1;->this$1:Lcom/gen5w/launcher/StockButtonsOverlay$6;

    iget-object v0, v0, Lcom/gen5w/launcher/StockButtonsOverlay$6;->val$item:Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[ROOT am] "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lcom/gen5w/launcher/StockButtonsOverlay$6$1;->this$1:Lcom/gen5w/launcher/StockButtonsOverlay$6;

    iget-object v1, v1, Lcom/gen5w/launcher/StockButtonsOverlay$6;->val$inlineResult:Landroid/widget/TextView;

    # invokes: Lcom/gen5w/launcher/StockButtonsOverlay;->recordResult(Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Landroid/widget/TextView;)V
    invoke-static {p2, v0, p1, v1}, Lcom/gen5w/launcher/StockButtonsOverlay;->access$600(Lcom/gen5w/launcher/StockButtonsOverlay;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Landroid/widget/TextView;)V

    return-void
.end method

.class Lcom/gen5w/launcher/StockButtonsOverlay$5;
.super Ljava/lang/Object;
.source "StockButtonsOverlay.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/StockButtonsOverlay;->buildItemCard(Landroid/content/Context;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/StockButtonsOverlay;

.field final synthetic val$inlineResult:Landroid/widget/TextView;

.field final synthetic val$item:Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/StockButtonsOverlay;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Landroid/widget/TextView;)V
    .registers 4

    .line 326
    iput-object p1, p0, Lcom/gen5w/launcher/StockButtonsOverlay$5;->this$0:Lcom/gen5w/launcher/StockButtonsOverlay;

    iput-object p2, p0, Lcom/gen5w/launcher/StockButtonsOverlay$5;->val$item:Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    iput-object p3, p0, Lcom/gen5w/launcher/StockButtonsOverlay$5;->val$inlineResult:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    .line 329
    iget-object v0, p0, Lcom/gen5w/launcher/StockButtonsOverlay$5;->this$0:Lcom/gen5w/launcher/StockButtonsOverlay;

    # getter for: Lcom/gen5w/launcher/StockButtonsOverlay;->sound:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;
    invoke-static {v0}, Lcom/gen5w/launcher/StockButtonsOverlay;->access$000(Lcom/gen5w/launcher/StockButtonsOverlay;)Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->playClick(Landroid/view/View;)V

    .line 330
    iget-object p1, p0, Lcom/gen5w/launcher/StockButtonsOverlay$5;->val$item:Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    iget-object v0, p0, Lcom/gen5w/launcher/StockButtonsOverlay$5;->this$0:Lcom/gen5w/launcher/StockButtonsOverlay;

    invoke-virtual {v0}, Lcom/gen5w/launcher/StockButtonsOverlay;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->triggerViaApp(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    .line 331
    iget-object v0, p0, Lcom/gen5w/launcher/StockButtonsOverlay$5;->this$0:Lcom/gen5w/launcher/StockButtonsOverlay;

    iget-object v1, p0, Lcom/gen5w/launcher/StockButtonsOverlay$5;->val$item:Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[APP] "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v2, p0, Lcom/gen5w/launcher/StockButtonsOverlay$5;->val$inlineResult:Landroid/widget/TextView;

    # invokes: Lcom/gen5w/launcher/StockButtonsOverlay;->recordResult(Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Landroid/widget/TextView;)V
    invoke-static {v0, v1, p1, v2}, Lcom/gen5w/launcher/StockButtonsOverlay;->access$600(Lcom/gen5w/launcher/StockButtonsOverlay;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Landroid/widget/TextView;)V

    return-void
.end method

.class Lcom/gen5w/launcher/StockButtonsOverlay$3;
.super Ljava/lang/Object;
.source "StockButtonsOverlay.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/StockButtonsOverlay;->rebuildFilters()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/StockButtonsOverlay;

.field final synthetic val$cat:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/StockButtonsOverlay;Ljava/lang/String;)V
    .registers 3

    .line 176
    iput-object p1, p0, Lcom/gen5w/launcher/StockButtonsOverlay$3;->this$0:Lcom/gen5w/launcher/StockButtonsOverlay;

    iput-object p2, p0, Lcom/gen5w/launcher/StockButtonsOverlay$3;->val$cat:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 179
    iget-object v0, p0, Lcom/gen5w/launcher/StockButtonsOverlay$3;->this$0:Lcom/gen5w/launcher/StockButtonsOverlay;

    # getter for: Lcom/gen5w/launcher/StockButtonsOverlay;->sound:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;
    invoke-static {v0}, Lcom/gen5w/launcher/StockButtonsOverlay;->access$000(Lcom/gen5w/launcher/StockButtonsOverlay;)Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->playClick(Landroid/view/View;)V

    .line 180
    iget-object p1, p0, Lcom/gen5w/launcher/StockButtonsOverlay$3;->this$0:Lcom/gen5w/launcher/StockButtonsOverlay;

    iget-object v0, p0, Lcom/gen5w/launcher/StockButtonsOverlay$3;->val$cat:Ljava/lang/String;

    # setter for: Lcom/gen5w/launcher/StockButtonsOverlay;->selectedCategory:Ljava/lang/String;
    invoke-static {p1, v0}, Lcom/gen5w/launcher/StockButtonsOverlay;->access$202(Lcom/gen5w/launcher/StockButtonsOverlay;Ljava/lang/String;)Ljava/lang/String;

    .line 181
    iget-object p1, p0, Lcom/gen5w/launcher/StockButtonsOverlay$3;->this$0:Lcom/gen5w/launcher/StockButtonsOverlay;

    # invokes: Lcom/gen5w/launcher/StockButtonsOverlay;->rebuildFilters()V
    invoke-static {p1}, Lcom/gen5w/launcher/StockButtonsOverlay;->access$300(Lcom/gen5w/launcher/StockButtonsOverlay;)V

    .line 182
    iget-object p1, p0, Lcom/gen5w/launcher/StockButtonsOverlay$3;->this$0:Lcom/gen5w/launcher/StockButtonsOverlay;

    # invokes: Lcom/gen5w/launcher/StockButtonsOverlay;->rebuildList()V
    invoke-static {p1}, Lcom/gen5w/launcher/StockButtonsOverlay;->access$400(Lcom/gen5w/launcher/StockButtonsOverlay;)V

    return-void
.end method

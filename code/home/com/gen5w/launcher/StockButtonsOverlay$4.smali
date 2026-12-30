.class Lcom/gen5w/launcher/StockButtonsOverlay$4;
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


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/StockButtonsOverlay;)V
    .registers 2

    .line 197
    iput-object p1, p0, Lcom/gen5w/launcher/StockButtonsOverlay$4;->this$0:Lcom/gen5w/launcher/StockButtonsOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 200
    iget-object v0, p0, Lcom/gen5w/launcher/StockButtonsOverlay$4;->this$0:Lcom/gen5w/launcher/StockButtonsOverlay;

    # getter for: Lcom/gen5w/launcher/StockButtonsOverlay;->sound:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;
    invoke-static {v0}, Lcom/gen5w/launcher/StockButtonsOverlay;->access$000(Lcom/gen5w/launcher/StockButtonsOverlay;)Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->playClick(Landroid/view/View;)V

    .line 201
    iget-object p1, p0, Lcom/gen5w/launcher/StockButtonsOverlay$4;->this$0:Lcom/gen5w/launcher/StockButtonsOverlay;

    iget-object v0, p0, Lcom/gen5w/launcher/StockButtonsOverlay$4;->this$0:Lcom/gen5w/launcher/StockButtonsOverlay;

    # getter for: Lcom/gen5w/launcher/StockButtonsOverlay;->hideMissing:Z
    invoke-static {v0}, Lcom/gen5w/launcher/StockButtonsOverlay;->access$500(Lcom/gen5w/launcher/StockButtonsOverlay;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    # setter for: Lcom/gen5w/launcher/StockButtonsOverlay;->hideMissing:Z
    invoke-static {p1, v0}, Lcom/gen5w/launcher/StockButtonsOverlay;->access$502(Lcom/gen5w/launcher/StockButtonsOverlay;Z)Z

    .line 202
    iget-object p1, p0, Lcom/gen5w/launcher/StockButtonsOverlay$4;->this$0:Lcom/gen5w/launcher/StockButtonsOverlay;

    # invokes: Lcom/gen5w/launcher/StockButtonsOverlay;->rebuildFilters()V
    invoke-static {p1}, Lcom/gen5w/launcher/StockButtonsOverlay;->access$300(Lcom/gen5w/launcher/StockButtonsOverlay;)V

    .line 203
    iget-object p1, p0, Lcom/gen5w/launcher/StockButtonsOverlay$4;->this$0:Lcom/gen5w/launcher/StockButtonsOverlay;

    # invokes: Lcom/gen5w/launcher/StockButtonsOverlay;->rebuildList()V
    invoke-static {p1}, Lcom/gen5w/launcher/StockButtonsOverlay;->access$400(Lcom/gen5w/launcher/StockButtonsOverlay;)V

    return-void
.end method

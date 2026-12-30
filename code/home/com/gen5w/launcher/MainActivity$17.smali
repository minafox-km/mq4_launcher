.class Lcom/gen5w/launcher/MainActivity$17;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/gen5w/launcher/StockButtonsOverlay$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/MainActivity;->openStockTesterOverlay()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/MainActivity;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/MainActivity;)V
    .registers 2

    .line 964
    iput-object p1, p0, Lcom/gen5w/launcher/MainActivity$17;->this$0:Lcom/gen5w/launcher/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCloseRequested()V
    .registers 3

    .line 967
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$17;->this$0:Lcom/gen5w/launcher/MainActivity;

    # getter for: Lcom/gen5w/launcher/MainActivity;->stockButtonsOverlay:Lcom/gen5w/launcher/StockButtonsOverlay;
    invoke-static {v0}, Lcom/gen5w/launcher/MainActivity;->access$3000(Lcom/gen5w/launcher/MainActivity;)Lcom/gen5w/launcher/StockButtonsOverlay;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 968
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$17;->this$0:Lcom/gen5w/launcher/MainActivity;

    # getter for: Lcom/gen5w/launcher/MainActivity;->stockButtonsOverlay:Lcom/gen5w/launcher/StockButtonsOverlay;
    invoke-static {v0}, Lcom/gen5w/launcher/MainActivity;->access$3000(Lcom/gen5w/launcher/MainActivity;)Lcom/gen5w/launcher/StockButtonsOverlay;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/StockButtonsOverlay;->setVisibility(I)V

    .line 970
    :cond_13
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$17;->this$0:Lcom/gen5w/launcher/MainActivity;

    # invokes: Lcom/gen5w/launcher/MainActivity;->syncHomeAnimationsAndOverlayState()V
    invoke-static {v0}, Lcom/gen5w/launcher/MainActivity;->access$1700(Lcom/gen5w/launcher/MainActivity;)V

    return-void
.end method

.method public onOpenThemedSettingsLabRequested()V
    .registers 3

    .line 975
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$17;->this$0:Lcom/gen5w/launcher/MainActivity;

    # getter for: Lcom/gen5w/launcher/MainActivity;->stockButtonsOverlay:Lcom/gen5w/launcher/StockButtonsOverlay;
    invoke-static {v0}, Lcom/gen5w/launcher/MainActivity;->access$3000(Lcom/gen5w/launcher/MainActivity;)Lcom/gen5w/launcher/StockButtonsOverlay;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 976
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$17;->this$0:Lcom/gen5w/launcher/MainActivity;

    # getter for: Lcom/gen5w/launcher/MainActivity;->stockButtonsOverlay:Lcom/gen5w/launcher/StockButtonsOverlay;
    invoke-static {v0}, Lcom/gen5w/launcher/MainActivity;->access$3000(Lcom/gen5w/launcher/MainActivity;)Lcom/gen5w/launcher/StockButtonsOverlay;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/StockButtonsOverlay;->setVisibility(I)V

    .line 978
    :cond_13
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$17;->this$0:Lcom/gen5w/launcher/MainActivity;

    # invokes: Lcom/gen5w/launcher/MainActivity;->openThemedSettingsLabOverlay()V
    invoke-static {v0}, Lcom/gen5w/launcher/MainActivity;->access$2300(Lcom/gen5w/launcher/MainActivity;)V

    return-void
.end method

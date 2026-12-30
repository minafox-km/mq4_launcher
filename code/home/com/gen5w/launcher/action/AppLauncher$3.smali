.class Lcom/gen5w/launcher/action/AppLauncher$3;
.super Ljava/lang/Object;
.source "AppLauncher.java"

# interfaces
.implements Lcom/gen5w/launcher/ipc/SwitcherClient$SimpleCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/action/AppLauncher;->launchStockItem(Landroid/content/Context;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$item:Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;)V
    .registers 3

    .line 309
    iput-object p1, p0, Lcom/gen5w/launcher/action/AppLauncher$3;->val$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/gen5w/launcher/action/AppLauncher$3;->val$item:Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(ZLjava/lang/String;)V
    .registers 4

    if-nez p1, :cond_21

    .line 313
    iget-object p1, p0, Lcom/gen5w/launcher/action/AppLauncher$3;->val$context:Landroid/content/Context;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/gen5w/launcher/action/AppLauncher$3;->val$item:Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    iget-object v0, v0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->title:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " unavailable on this car"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_21
    return-void
.end method

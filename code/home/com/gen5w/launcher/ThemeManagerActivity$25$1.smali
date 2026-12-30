.class Lcom/gen5w/launcher/ThemeManagerActivity$25$1;
.super Ljava/lang/Object;
.source "ThemeManagerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/ThemeManagerActivity$25;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/gen5w/launcher/ThemeManagerActivity$25;

.field final synthetic val$res:Lcom/gen5w/launcher/store/StoreThemeListing$CatalogResult;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/ThemeManagerActivity$25;Lcom/gen5w/launcher/store/StoreThemeListing$CatalogResult;)V
    .registers 3

    .line 981
    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$25$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$25;

    iput-object p2, p0, Lcom/gen5w/launcher/ThemeManagerActivity$25$1;->val$res:Lcom/gen5w/launcher/store/StoreThemeListing$CatalogResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 984
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$25$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$25;

    iget v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$25;->val$seq:I

    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$25$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$25;

    iget-object v1, v1, Lcom/gen5w/launcher/ThemeManagerActivity$25;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->catalogRequestSeq:I
    invoke-static {v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$3300(Lcom/gen5w/launcher/ThemeManagerActivity;)I

    move-result v1

    if-ne v0, v1, :cond_ec

    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$25$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$25;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$25;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    invoke-virtual {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_ec

    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$25$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$25;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$25;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    invoke-virtual {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_24

    goto/16 :goto_ec

    .line 987
    :cond_24
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$25$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$25;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$25;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    const/4 v1, 0x0

    # setter for: Lcom/gen5w/launcher/ThemeManagerActivity;->storeLoading:Z
    invoke-static {v0, v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$3402(Lcom/gen5w/launcher/ThemeManagerActivity;Z)Z

    .line 988
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$25$1;->val$res:Lcom/gen5w/launcher/store/StoreThemeListing$CatalogResult;

    iget-boolean v0, v0, Lcom/gen5w/launcher/store/StoreThemeListing$CatalogResult;->ok:Z

    if-nez v0, :cond_51

    .line 989
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$25$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$25;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$25;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$25$1;->val$res:Lcom/gen5w/launcher/store/StoreThemeListing$CatalogResult;

    iget-object v1, v1, Lcom/gen5w/launcher/store/StoreThemeListing$CatalogResult;->errorMessage:Ljava/lang/String;

    # setter for: Lcom/gen5w/launcher/ThemeManagerActivity;->storeErrorMsg:Ljava/lang/String;
    invoke-static {v0, v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$3502(Lcom/gen5w/launcher/ThemeManagerActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 990
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$25$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$25;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$25;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    # setter for: Lcom/gen5w/launcher/ThemeManagerActivity;->currentStoreThemes:Ljava/util/List;
    invoke-static {v0, v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$3602(Lcom/gen5w/launcher/ThemeManagerActivity;Ljava/util/List;)Ljava/util/List;

    .line 991
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$25$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$25;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$25;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # invokes: Lcom/gen5w/launcher/ThemeManagerActivity;->renderStoreCards()V
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$2100(Lcom/gen5w/launcher/ThemeManagerActivity;)V

    return-void

    .line 994
    :cond_51
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$25$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$25;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$25;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    const/4 v1, 0x1

    # setter for: Lcom/gen5w/launcher/ThemeManagerActivity;->storeLoadedOnce:Z
    invoke-static {v0, v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$2002(Lcom/gen5w/launcher/ThemeManagerActivity;Z)Z

    .line 995
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$25$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$25;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$25;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    const-string v1, ""

    # setter for: Lcom/gen5w/launcher/ThemeManagerActivity;->storeErrorMsg:Ljava/lang/String;
    invoke-static {v0, v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$3502(Lcom/gen5w/launcher/ThemeManagerActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 996
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$25$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$25;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$25;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->serverCategories:Ljava/util/List;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$3700(Lcom/gen5w/launcher/ThemeManagerActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 997
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$25$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$25;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$25;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->serverCategories:Ljava/util/List;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$3700(Lcom/gen5w/launcher/ThemeManagerActivity;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$25$1;->val$res:Lcom/gen5w/launcher/store/StoreThemeListing$CatalogResult;

    iget-object v1, v1, Lcom/gen5w/launcher/store/StoreThemeListing$CatalogResult;->categories:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    const-string v0, "All Categories"

    .line 998
    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$25$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$25;

    iget-object v1, v1, Lcom/gen5w/launcher/ThemeManagerActivity$25;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->selectedCategory:Ljava/lang/String;
    invoke-static {v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$3000(Lcom/gen5w/launcher/ThemeManagerActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_d4

    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$25$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$25;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$25;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    .line 999
    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->serverCategories:Ljava/util/List;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$3700(Lcom/gen5w/launcher/ThemeManagerActivity;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$25$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$25;

    iget-object v1, v1, Lcom/gen5w/launcher/ThemeManagerActivity$25;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->selectedCategory:Ljava/lang/String;
    invoke-static {v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$3000(Lcom/gen5w/launcher/ThemeManagerActivity;)Ljava/lang/String;

    move-result-object v1

    # invokes: Lcom/gen5w/launcher/ThemeManagerActivity;->containsCategoryIgnoreCase(Ljava/util/List;Ljava/lang/String;)Z
    invoke-static {v0, v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$3800(Ljava/util/List;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_d4

    .line 1000
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$25$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$25;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$25;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    const-string v1, "All Categories"

    # setter for: Lcom/gen5w/launcher/ThemeManagerActivity;->selectedCategory:Ljava/lang/String;
    invoke-static {v0, v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$3002(Lcom/gen5w/launcher/ThemeManagerActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 1001
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$25$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$25;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$25;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->categoryPickerBtn:Landroid/widget/TextView;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$3100(Lcom/gen5w/launcher/ThemeManagerActivity;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Category: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/gen5w/launcher/ThemeManagerActivity$25$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$25;

    iget-object v2, v2, Lcom/gen5w/launcher/ThemeManagerActivity$25;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->selectedCategory:Ljava/lang/String;
    invoke-static {v2}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$3000(Lcom/gen5w/launcher/ThemeManagerActivity;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u25bc"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1003
    :cond_d4
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$25$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$25;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$25;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/gen5w/launcher/ThemeManagerActivity$25$1;->val$res:Lcom/gen5w/launcher/store/StoreThemeListing$CatalogResult;

    iget-object v2, v2, Lcom/gen5w/launcher/store/StoreThemeListing$CatalogResult;->themes:Ljava/util/List;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    # setter for: Lcom/gen5w/launcher/ThemeManagerActivity;->currentStoreThemes:Ljava/util/List;
    invoke-static {v0, v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$3602(Lcom/gen5w/launcher/ThemeManagerActivity;Ljava/util/List;)Ljava/util/List;

    .line 1004
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$25$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$25;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$25;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # invokes: Lcom/gen5w/launcher/ThemeManagerActivity;->renderStoreCards()V
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$2100(Lcom/gen5w/launcher/ThemeManagerActivity;)V

    return-void

    :cond_ec
    :goto_ec
    return-void
.end method

.class Lcom/gen5w/launcher/ThemeManagerActivity$40$4;
.super Ljava/lang/Object;
.source "ThemeManagerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/ThemeManagerActivity$40;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

.field final synthetic val$installed:Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/ThemeManagerActivity$40;Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;)V
    .registers 3

    .line 1753
    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$4;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iput-object p2, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$4;->val$installed:Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 1756
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$4;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->val$dlSeq:I

    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$4;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget-object v1, v1, Lcom/gen5w/launcher/ThemeManagerActivity$40;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->activeDownloadSeq:I
    invoke-static {v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$4600(Lcom/gen5w/launcher/ThemeManagerActivity;)I

    move-result v1

    if-eq v0, v1, :cond_f

    return-void

    .line 1759
    :cond_f
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$4;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    const/4 v1, 0x0

    # setter for: Lcom/gen5w/launcher/ThemeManagerActivity;->downloadInFlight:Z
    invoke-static {v0, v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$4902(Lcom/gen5w/launcher/ThemeManagerActivity;Z)Z

    .line 1760
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$4;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    invoke-virtual {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_b5

    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$4;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    invoke-virtual {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_2d

    goto/16 :goto_b5

    .line 1763
    :cond_2d
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$4;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->detailProgressArea:Landroid/widget/LinearLayout;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$4700(Lcom/gen5w/launcher/ThemeManagerActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-eqz v0, :cond_44

    .line 1764
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$4;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->detailProgressArea:Landroid/widget/LinearLayout;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$4700(Lcom/gen5w/launcher/ThemeManagerActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1766
    :cond_44
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$4;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    const/4 v2, 0x1

    # invokes: Lcom/gen5w/launcher/ThemeManagerActivity;->setDetailDownloadButtonsEnabled(Z)V
    invoke-static {v0, v2}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$5000(Lcom/gen5w/launcher/ThemeManagerActivity;Z)V

    .line 1767
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$4;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # invokes: Lcom/gen5w/launcher/ThemeManagerActivity;->reloadInstalledPacks()V
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$1000(Lcom/gen5w/launcher/ThemeManagerActivity;)V

    .line 1768
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$4;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # invokes: Lcom/gen5w/launcher/ThemeManagerActivity;->renderStoreCards()V
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$2100(Lcom/gen5w/launcher/ThemeManagerActivity;)V

    .line 1769
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$4;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 1771
    iget-object v3, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$4;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget-boolean v3, v3, Lcom/gen5w/launcher/ThemeManagerActivity$40;->val$activateNow:Z

    if-eqz v3, :cond_6c

    const-string v3, "Installed & activated "

    goto :goto_6e

    :cond_6c
    const-string v3, "Installed "

    :goto_6e
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$4;->val$installed:Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;

    iget-object v3, v3, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1769
    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 1772
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1773
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$4;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->detailModal:Landroid/widget/FrameLayout;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$5100(Lcom/gen5w/launcher/ThemeManagerActivity;)Landroid/widget/FrameLayout;

    move-result-object v0

    if-eqz v0, :cond_b4

    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$4;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->detailModal:Landroid/widget/FrameLayout;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$5100(Lcom/gen5w/launcher/ThemeManagerActivity;)Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_b4

    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$4;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    .line 1774
    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->detailStoreListing:Lcom/gen5w/launcher/store/StoreThemeListing;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$5200(Lcom/gen5w/launcher/ThemeManagerActivity;)Lcom/gen5w/launcher/store/StoreThemeListing;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$4;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget-object v1, v1, Lcom/gen5w/launcher/ThemeManagerActivity$40;->val$listing:Lcom/gen5w/launcher/store/StoreThemeListing;

    if-ne v0, v1, :cond_b4

    .line 1775
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$4;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$4;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget-object v1, v1, Lcom/gen5w/launcher/ThemeManagerActivity$40;->val$listing:Lcom/gen5w/launcher/store/StoreThemeListing;

    # invokes: Lcom/gen5w/launcher/ThemeManagerActivity;->openStoreDetailModal(Lcom/gen5w/launcher/store/StoreThemeListing;)V
    invoke-static {v0, v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$4000(Lcom/gen5w/launcher/ThemeManagerActivity;Lcom/gen5w/launcher/store/StoreThemeListing;)V

    :cond_b4
    return-void

    :cond_b5
    :goto_b5
    return-void
.end method

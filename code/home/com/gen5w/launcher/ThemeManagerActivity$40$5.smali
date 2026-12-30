.class Lcom/gen5w/launcher/ThemeManagerActivity$40$5;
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

.field final synthetic val$ex:Ljava/lang/Throwable;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/ThemeManagerActivity$40;Ljava/lang/Throwable;)V
    .registers 3

    .line 1780
    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$5;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iput-object p2, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$5;->val$ex:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 1783
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$5;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->val$dlSeq:I

    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$5;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget-object v1, v1, Lcom/gen5w/launcher/ThemeManagerActivity$40;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->activeDownloadSeq:I
    invoke-static {v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$4600(Lcom/gen5w/launcher/ThemeManagerActivity;)I

    move-result v1

    if-eq v0, v1, :cond_f

    return-void

    .line 1786
    :cond_f
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$5;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    const/4 v1, 0x0

    # setter for: Lcom/gen5w/launcher/ThemeManagerActivity;->downloadInFlight:Z
    invoke-static {v0, v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$4902(Lcom/gen5w/launcher/ThemeManagerActivity;Z)Z

    .line 1787
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$5;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    invoke-virtual {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_6e

    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$5;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    invoke-virtual {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_2c

    goto :goto_6e

    .line 1790
    :cond_2c
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$5;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    const/4 v1, 0x1

    # invokes: Lcom/gen5w/launcher/ThemeManagerActivity;->setDetailDownloadButtonsEnabled(Z)V
    invoke-static {v0, v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$5000(Lcom/gen5w/launcher/ThemeManagerActivity;Z)V

    .line 1791
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$5;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->detailProgressArea:Landroid/widget/LinearLayout;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$4700(Lcom/gen5w/launcher/ThemeManagerActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-eqz v0, :cond_4b

    .line 1792
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$5;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->detailProgressArea:Landroid/widget/LinearLayout;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$4700(Lcom/gen5w/launcher/ThemeManagerActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1794
    :cond_4b
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$5;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Store install failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$5;->val$ex:Ljava/lang/Throwable;

    .line 1795
    invoke-virtual {v3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1794
    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 1796
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_6e
    :goto_6e
    return-void
.end method

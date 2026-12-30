.class Lcom/gen5w/launcher/ThemeManagerActivity$40$3;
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


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/ThemeManagerActivity$40;)V
    .registers 2

    .line 1735
    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$3;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 1738
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$3;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->val$dlSeq:I

    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$3;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget-object v1, v1, Lcom/gen5w/launcher/ThemeManagerActivity$40;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->activeDownloadSeq:I
    invoke-static {v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$4600(Lcom/gen5w/launcher/ThemeManagerActivity;)I

    move-result v1

    if-ne v0, v1, :cond_53

    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$3;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    invoke-virtual {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_53

    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$3;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    invoke-virtual {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_23

    goto :goto_53

    .line 1739
    :cond_23
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$3;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->detailProgressArea:Landroid/widget/LinearLayout;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$4700(Lcom/gen5w/launcher/ThemeManagerActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-eqz v0, :cond_52

    .line 1740
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$3;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->detailProgressBar:Landroid/widget/ProgressBar;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$4800(Lcom/gen5w/launcher/ThemeManagerActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 1741
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$3;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->detailProgressText:Landroid/widget/TextView;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$4400(Lcom/gen5w/launcher/ThemeManagerActivity;)Landroid/widget/TextView;

    move-result-object v0

    const-string v1, "Verifying archive & installing theme..."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1742
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$3;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->detailCancelBtn:Landroid/widget/TextView;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$4300(Lcom/gen5w/launcher/ThemeManagerActivity;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    :cond_52
    return-void

    :cond_53
    :goto_53
    return-void
.end method

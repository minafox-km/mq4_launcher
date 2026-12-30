.class Lcom/gen5w/launcher/ThemeManagerActivity$40$1$1;
.super Ljava/lang/Object;
.source "ThemeManagerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/ThemeManagerActivity$40$1;->onProgress(JJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/gen5w/launcher/ThemeManagerActivity$40$1;

.field final synthetic val$bytesRead:J

.field final synthetic val$totalBytes:J


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/ThemeManagerActivity$40$1;JJ)V
    .registers 6

    .line 1706
    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$1$1;->this$2:Lcom/gen5w/launcher/ThemeManagerActivity$40$1;

    iput-wide p2, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$1$1;->val$totalBytes:J

    iput-wide p4, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$1$1;->val$bytesRead:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 1709
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$1$1;->this$2:Lcom/gen5w/launcher/ThemeManagerActivity$40$1;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$40$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->val$dlSeq:I

    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$1$1;->this$2:Lcom/gen5w/launcher/ThemeManagerActivity$40$1;

    iget-object v1, v1, Lcom/gen5w/launcher/ThemeManagerActivity$40$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget-object v1, v1, Lcom/gen5w/launcher/ThemeManagerActivity$40;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->activeDownloadSeq:I
    invoke-static {v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$4600(Lcom/gen5w/launcher/ThemeManagerActivity;)I

    move-result v1

    if-ne v0, v1, :cond_ec

    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$1$1;->this$2:Lcom/gen5w/launcher/ThemeManagerActivity$40$1;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$40$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->detailProgressArea:Landroid/widget/LinearLayout;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$4700(Lcom/gen5w/launcher/ThemeManagerActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-eqz v0, :cond_ec

    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$1$1;->this$2:Lcom/gen5w/launcher/ThemeManagerActivity$40$1;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$40$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    invoke-virtual {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_ec

    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$1$1;->this$2:Lcom/gen5w/launcher/ThemeManagerActivity$40$1;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$40$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    invoke-virtual {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_38

    goto/16 :goto_ec

    .line 1710
    :cond_38
    iget-wide v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$1$1;->val$totalBytes:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_43

    iget-wide v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$1$1;->val$totalBytes:J

    goto :goto_4b

    :cond_43
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$1$1;->this$2:Lcom/gen5w/launcher/ThemeManagerActivity$40$1;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$40$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->val$listing:Lcom/gen5w/launcher/store/StoreThemeListing;

    iget-wide v0, v0, Lcom/gen5w/launcher/store/StoreThemeListing;->fileSizeBytes:J

    :goto_4b
    cmp-long v4, v0, v2

    if-lez v4, :cond_b4

    .line 1712
    iget-object v2, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$1$1;->this$2:Lcom/gen5w/launcher/ThemeManagerActivity$40$1;

    iget-object v2, v2, Lcom/gen5w/launcher/ThemeManagerActivity$40$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget-object v2, v2, Lcom/gen5w/launcher/ThemeManagerActivity$40;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->detailProgressBar:Landroid/widget/ProgressBar;
    invoke-static {v2}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$4800(Lcom/gen5w/launcher/ThemeManagerActivity;)Landroid/widget/ProgressBar;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 1713
    iget-wide v2, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$1$1;->val$bytesRead:J

    const-wide/16 v4, 0x64

    mul-long v2, v2, v4

    div-long/2addr v2, v0

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int v2, v2

    .line 1714
    iget-object v3, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$1$1;->this$2:Lcom/gen5w/launcher/ThemeManagerActivity$40$1;

    iget-object v3, v3, Lcom/gen5w/launcher/ThemeManagerActivity$40$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget-object v3, v3, Lcom/gen5w/launcher/ThemeManagerActivity$40;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->detailProgressBar:Landroid/widget/ProgressBar;
    invoke-static {v3}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$4800(Lcom/gen5w/launcher/ThemeManagerActivity;)Landroid/widget/ProgressBar;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 1715
    iget-object v3, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$1$1;->this$2:Lcom/gen5w/launcher/ThemeManagerActivity$40$1;

    iget-object v3, v3, Lcom/gen5w/launcher/ThemeManagerActivity$40$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget-object v3, v3, Lcom/gen5w/launcher/ThemeManagerActivity$40;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->detailProgressText:Landroid/widget/TextView;
    invoke-static {v3}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$4400(Lcom/gen5w/launcher/ThemeManagerActivity;)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Downloading "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v5, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$1$1;->val$bytesRead:J

    .line 1716
    invoke-static {v5, v6}, Lcom/gen5w/launcher/store/StoreThemeListing;->formatByteSize(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " / "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1717
    invoke-static {v0, v1}, Lcom/gen5w/launcher/store/StoreThemeListing;->formatByteSize(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ("

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "%)"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1715
    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_eb

    .line 1720
    :cond_b4
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$1$1;->this$2:Lcom/gen5w/launcher/ThemeManagerActivity$40$1;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$40$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->detailProgressBar:Landroid/widget/ProgressBar;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$4800(Lcom/gen5w/launcher/ThemeManagerActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 1721
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$1$1;->this$2:Lcom/gen5w/launcher/ThemeManagerActivity$40$1;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$40$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->detailProgressText:Landroid/widget/TextView;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$4400(Lcom/gen5w/launcher/ThemeManagerActivity;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Downloading "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$1$1;->val$bytesRead:J

    .line 1722
    invoke-static {v2, v3}, Lcom/gen5w/launcher/store/StoreThemeListing;->formatByteSize(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "..."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1721
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_eb
    return-void

    :cond_ec
    :goto_ec
    return-void
.end method

.class Lcom/gen5w/launcher/ThemeManagerActivity$8$1;
.super Ljava/lang/Object;
.source "ThemeManagerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/ThemeManagerActivity$8;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/gen5w/launcher/ThemeManagerActivity$8;

.field final synthetic val$activePack:Lcom/gen5w/launcher/model/ThemePack;

.field final synthetic val$freeMb:J

.field final synthetic val$packs:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/ThemeManagerActivity$8;Lcom/gen5w/launcher/model/ThemePack;JLjava/util/List;)V
    .registers 6

    .line 442
    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$8$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$8;

    iput-object p2, p0, Lcom/gen5w/launcher/ThemeManagerActivity$8$1;->val$activePack:Lcom/gen5w/launcher/model/ThemePack;

    iput-wide p3, p0, Lcom/gen5w/launcher/ThemeManagerActivity$8$1;->val$freeMb:J

    iput-object p5, p0, Lcom/gen5w/launcher/ThemeManagerActivity$8$1;->val$packs:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 445
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$8$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$8;

    iget v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$8;->val$seq:I

    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$8$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$8;

    iget-object v1, v1, Lcom/gen5w/launcher/ThemeManagerActivity$8;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->installedReloadSeq:I
    invoke-static {v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$1100(Lcom/gen5w/launcher/ThemeManagerActivity;)I

    move-result v1

    if-ne v0, v1, :cond_98

    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$8$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$8;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$8;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    invoke-virtual {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_98

    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$8$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$8;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$8;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    invoke-virtual {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_23

    goto :goto_98

    .line 448
    :cond_23
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$8$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$8;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$8;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->activeSummaryView:Landroid/widget/TextView;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$1200(Lcom/gen5w/launcher/ThemeManagerActivity;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Active: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/gen5w/launcher/ThemeManagerActivity$8$1;->val$activePack:Lcom/gen5w/launcher/model/ThemePack;

    iget-object v2, v2, Lcom/gen5w/launcher/model/ThemePack;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "  ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/gen5w/launcher/ThemeManagerActivity$8$1;->val$activePack:Lcom/gen5w/launcher/model/ThemePack;

    iget-object v2, v2, Lcom/gen5w/launcher/model/ThemePack;->sourceLabel:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 449
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$8$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$8;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$8;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->freeSpaceView:Landroid/widget/TextView;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$1300(Lcom/gen5w/launcher/ThemeManagerActivity;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unit Free: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/gen5w/launcher/ThemeManagerActivity$8$1;->val$freeMb:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " MB"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 450
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$8$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$8;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$8;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->themedSettingsLab:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$1400(Lcom/gen5w/launcher/ThemeManagerActivity;)Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    move-result-object v0

    if-eqz v0, :cond_8e

    .line 451
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$8$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$8;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$8;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->themedSettingsLab:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$1400(Lcom/gen5w/launcher/ThemeManagerActivity;)Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$8$1;->val$activePack:Lcom/gen5w/launcher/model/ThemePack;

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->updateActiveThemePack(Lcom/gen5w/launcher/model/ThemePack;)V

    .line 453
    :cond_8e
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$8$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$8;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$8;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$8$1;->val$packs:Ljava/util/List;

    # invokes: Lcom/gen5w/launcher/ThemeManagerActivity;->renderInstalledPackCards(Ljava/util/List;)V
    invoke-static {v0, v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$1500(Lcom/gen5w/launcher/ThemeManagerActivity;Ljava/util/List;)V

    return-void

    :cond_98
    :goto_98
    return-void
.end method

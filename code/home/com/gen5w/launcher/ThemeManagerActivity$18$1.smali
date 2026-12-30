.class Lcom/gen5w/launcher/ThemeManagerActivity$18$1;
.super Ljava/lang/Object;
.source "ThemeManagerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/ThemeManagerActivity$18;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/gen5w/launcher/ThemeManagerActivity$18;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/ThemeManagerActivity$18;)V
    .registers 2

    .line 748
    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$18$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$18;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 751
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$18$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$18;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$18;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    const/4 v1, 0x0

    # setter for: Lcom/gen5w/launcher/ThemeManagerActivity;->usbImportInFlight:Z
    invoke-static {v0, v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$2202(Lcom/gen5w/launcher/ThemeManagerActivity;Z)Z

    .line 752
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$18$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$18;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$18;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    invoke-virtual {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_47

    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$18$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$18;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$18;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    invoke-virtual {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_1d

    goto :goto_47

    .line 753
    :cond_1d
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$18$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$18;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$18;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Imported & activated "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/gen5w/launcher/ThemeManagerActivity$18$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$18;

    iget-object v3, v3, Lcom/gen5w/launcher/ThemeManagerActivity$18;->val$entry:Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;

    iget-object v3, v3, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 754
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$18$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$18;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$18;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # invokes: Lcom/gen5w/launcher/ThemeManagerActivity;->reloadInstalledPacks()V
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$1000(Lcom/gen5w/launcher/ThemeManagerActivity;)V

    return-void

    :cond_47
    :goto_47
    return-void
.end method

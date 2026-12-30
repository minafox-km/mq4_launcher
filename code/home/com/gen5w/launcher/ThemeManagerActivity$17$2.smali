.class Lcom/gen5w/launcher/ThemeManagerActivity$17$2;
.super Ljava/lang/Object;
.source "ThemeManagerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/ThemeManagerActivity$17;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/gen5w/launcher/ThemeManagerActivity$17;

.field final synthetic val$ex:Ljava/lang/Throwable;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/ThemeManagerActivity$17;Ljava/lang/Throwable;)V
    .registers 3

    .line 721
    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$17$2;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$17;

    iput-object p2, p0, Lcom/gen5w/launcher/ThemeManagerActivity$17$2;->val$ex:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 724
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$17$2;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$17;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$17;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    const/4 v1, 0x0

    # setter for: Lcom/gen5w/launcher/ThemeManagerActivity;->usbImportInFlight:Z
    invoke-static {v0, v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$2202(Lcom/gen5w/launcher/ThemeManagerActivity;Z)Z

    .line 725
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$17$2;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$17;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$17;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    invoke-virtual {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_41

    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$17$2;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$17;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$17;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    invoke-virtual {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_1d

    goto :goto_41

    .line 726
    :cond_1d
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$17$2;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$17;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$17;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "USB import failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/gen5w/launcher/ThemeManagerActivity$17$2;->val$ex:Ljava/lang/Throwable;

    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_41
    :goto_41
    return-void
.end method

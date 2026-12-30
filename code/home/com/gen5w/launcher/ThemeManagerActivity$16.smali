.class Lcom/gen5w/launcher/ThemeManagerActivity$16;
.super Ljava/lang/Object;
.source "ThemeManagerActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/ThemeManagerActivity;->confirmDeleteInstalledPack(Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

.field final synthetic val$entry:Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/ThemeManagerActivity;Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;)V
    .registers 3

    .line 685
    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$16;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    iput-object p2, p0, Lcom/gen5w/launcher/ThemeManagerActivity$16;->val$entry:Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 688
    iget-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$16;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    iget-object p2, p0, Lcom/gen5w/launcher/ThemeManagerActivity$16;->val$entry:Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;

    iget-object p2, p2, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->id:Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/gen5w/launcher/render/ThemePackManager;->deleteInstalledPack(Landroid/content/Context;Ljava/lang/String;)Z

    .line 689
    iget-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$16;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # invokes: Lcom/gen5w/launcher/ThemeManagerActivity;->reloadInstalledPacks()V
    invoke-static {p1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$1000(Lcom/gen5w/launcher/ThemeManagerActivity;)V

    .line 690
    iget-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$16;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->storeLoadedOnce:Z
    invoke-static {p1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$2000(Lcom/gen5w/launcher/ThemeManagerActivity;)Z

    move-result p1

    if-eqz p1, :cond_1b

    .line 691
    iget-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$16;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # invokes: Lcom/gen5w/launcher/ThemeManagerActivity;->renderStoreCards()V
    invoke-static {p1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$2100(Lcom/gen5w/launcher/ThemeManagerActivity;)V

    .line 693
    :cond_1b
    iget-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$16;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Deleted "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$16;->val$entry:Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;

    iget-object v0, v0, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->name:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

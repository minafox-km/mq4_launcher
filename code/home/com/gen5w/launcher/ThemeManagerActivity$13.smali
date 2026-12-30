.class Lcom/gen5w/launcher/ThemeManagerActivity$13;
.super Ljava/lang/Object;
.source "ThemeManagerActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/ThemeManagerActivity;->buildInstalledPackCard(Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;)Landroid/view/View;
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

    .line 642
    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$13;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    iput-object p2, p0, Lcom/gen5w/launcher/ThemeManagerActivity$13;->val$entry:Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 645
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$13;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->soundPlayer:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$500(Lcom/gen5w/launcher/ThemeManagerActivity;)Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->playClick(Landroid/view/View;)V

    .line 646
    iget-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$13;->val$entry:Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;

    iget-object p1, p1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->sourceType:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    sget-object v0, Lcom/gen5w/launcher/render/ThemePackManager$SourceType;->BUNDLED:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    if-ne p1, v0, :cond_14

    const-string p1, "default"

    goto :goto_16

    :cond_14
    const-string p1, "auto"

    .line 647
    :goto_16
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$13;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$13;->val$entry:Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;

    iget-object v1, v1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->id:Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lcom/gen5w/launcher/render/ThemePackManager;->setActivePack(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 648
    iget-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$13;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # invokes: Lcom/gen5w/launcher/ThemeManagerActivity;->reloadInstalledPacks()V
    invoke-static {p1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$1000(Lcom/gen5w/launcher/ThemeManagerActivity;)V

    .line 649
    iget-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$13;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Activated "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$13;->val$entry:Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;

    iget-object v1, v1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

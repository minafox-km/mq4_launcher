.class Lcom/gen5w/launcher/ThemeManagerActivity$7;
.super Ljava/lang/Object;
.source "ThemeManagerActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/ThemeManagerActivity;->buildInstalledTab()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/ThemeManagerActivity;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/ThemeManagerActivity;)V
    .registers 2

    .line 410
    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$7;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 413
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$7;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->soundPlayer:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$500(Lcom/gen5w/launcher/ThemeManagerActivity;)Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->playClick(Landroid/view/View;)V

    .line 414
    iget-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$7;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # invokes: Lcom/gen5w/launcher/ThemeManagerActivity;->reloadInstalledPacks()V
    invoke-static {p1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$1000(Lcom/gen5w/launcher/ThemeManagerActivity;)V

    .line 415
    iget-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$7;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    const-string v0, "Rescanned local & USB themes"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

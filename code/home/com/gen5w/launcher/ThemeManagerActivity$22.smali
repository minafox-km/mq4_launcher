.class Lcom/gen5w/launcher/ThemeManagerActivity$22;
.super Ljava/lang/Object;
.source "ThemeManagerActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/ThemeManagerActivity;->buildStoreTab()V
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

    .line 843
    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$22;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 846
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$22;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->soundPlayer:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$500(Lcom/gen5w/launcher/ThemeManagerActivity;)Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->playClick(Landroid/view/View;)V

    .line 847
    iget-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$22;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->searchBox:Landroid/widget/EditText;
    invoke-static {p1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$2500(Lcom/gen5w/launcher/ThemeManagerActivity;)Landroid/widget/EditText;

    move-result-object p1

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 848
    iget-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$22;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    const-string v0, ""

    # setter for: Lcom/gen5w/launcher/ThemeManagerActivity;->activeQuery:Ljava/lang/String;
    invoke-static {p1, v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$2602(Lcom/gen5w/launcher/ThemeManagerActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 849
    iget-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$22;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->clearSearchBtn:Landroid/widget/TextView;
    invoke-static {p1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$2700(Lcom/gen5w/launcher/ThemeManagerActivity;)Landroid/widget/TextView;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 850
    iget-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$22;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # invokes: Lcom/gen5w/launcher/ThemeManagerActivity;->hideSoftKeyboard()V
    invoke-static {p1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$2800(Lcom/gen5w/launcher/ThemeManagerActivity;)V

    .line 851
    iget-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$22;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # invokes: Lcom/gen5w/launcher/ThemeManagerActivity;->fetchStoreCatalogAsync()V
    invoke-static {p1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$2900(Lcom/gen5w/launcher/ThemeManagerActivity;)V

    return-void
.end method

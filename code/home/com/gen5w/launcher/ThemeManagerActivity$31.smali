.class Lcom/gen5w/launcher/ThemeManagerActivity$31;
.super Ljava/lang/Object;
.source "ThemeManagerActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/ThemeManagerActivity;->showDetailModalInternal()V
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

    .line 1442
    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$31;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 1445
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$31;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->soundPlayer:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$500(Lcom/gen5w/launcher/ThemeManagerActivity;)Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->playClick(Landroid/view/View;)V

    .line 1446
    iget-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$31;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    const/4 v0, 0x1

    # setter for: Lcom/gen5w/launcher/ThemeManagerActivity;->downloadCancelRequested:Z
    invoke-static {p1, v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$4202(Lcom/gen5w/launcher/ThemeManagerActivity;Z)Z

    .line 1447
    iget-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$31;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->detailCancelBtn:Landroid/widget/TextView;
    invoke-static {p1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$4300(Lcom/gen5w/launcher/ThemeManagerActivity;)Landroid/widget/TextView;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 1448
    iget-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$31;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->detailProgressText:Landroid/widget/TextView;
    invoke-static {p1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$4400(Lcom/gen5w/launcher/ThemeManagerActivity;)Landroid/widget/TextView;

    move-result-object p1

    const-string v0, "Cancelling..."

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

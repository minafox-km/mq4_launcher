.class Lcom/gen5w/launcher/ThemeManagerActivity$4;
.super Ljava/lang/Object;
.source "ThemeManagerActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/ThemeManagerActivity;->buildHeaderBar()Landroid/view/View;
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

    .line 324
    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$4;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 327
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$4;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->soundPlayer:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$500(Lcom/gen5w/launcher/ThemeManagerActivity;)Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->playClick(Landroid/view/View;)V

    .line 328
    iget-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$4;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # invokes: Lcom/gen5w/launcher/ThemeManagerActivity;->openSwitcherOverlay()V
    invoke-static {p1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$700(Lcom/gen5w/launcher/ThemeManagerActivity;)V

    return-void
.end method

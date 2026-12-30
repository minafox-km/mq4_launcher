.class Lcom/gen5w/launcher/ThemeManagerActivity$2;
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

    .line 295
    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$2;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 298
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$2;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->soundPlayer:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$500(Lcom/gen5w/launcher/ThemeManagerActivity;)Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->playClick(Landroid/view/View;)V

    .line 299
    iget-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$2;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    const-string v0, "installed"

    # invokes: Lcom/gen5w/launcher/ThemeManagerActivity;->switchTab(Ljava/lang/String;)V
    invoke-static {p1, v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$600(Lcom/gen5w/launcher/ThemeManagerActivity;Ljava/lang/String;)V

    return-void
.end method

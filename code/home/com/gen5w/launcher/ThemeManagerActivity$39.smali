.class Lcom/gen5w/launcher/ThemeManagerActivity$39;
.super Ljava/lang/Object;
.source "ThemeManagerActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/ThemeManagerActivity;->populateLocalDetailRightPane(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;)V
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

    .line 1654
    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$39;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    iput-object p2, p0, Lcom/gen5w/launcher/ThemeManagerActivity$39;->val$entry:Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 1657
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$39;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->soundPlayer:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$500(Lcom/gen5w/launcher/ThemeManagerActivity;)Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->playClick(Landroid/view/View;)V

    .line 1658
    iget-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$39;->val$entry:Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;

    iget-boolean p1, p1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->isActive:Z

    if-nez p1, :cond_25

    .line 1659
    iget-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$39;->val$entry:Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;

    iget-object p1, p1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->sourceType:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    sget-object v0, Lcom/gen5w/launcher/render/ThemePackManager$SourceType;->BUNDLED:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    if-ne p1, v0, :cond_1a

    const-string p1, "default"

    goto :goto_1c

    :cond_1a
    const-string p1, "auto"

    .line 1660
    :goto_1c
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$39;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$39;->val$entry:Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;

    iget-object v1, v1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->id:Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lcom/gen5w/launcher/render/ThemePackManager;->setActivePack(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 1662
    :cond_25
    iget-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$39;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # invokes: Lcom/gen5w/launcher/ThemeManagerActivity;->openGen5WHome()V
    invoke-static {p1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$800(Lcom/gen5w/launcher/ThemeManagerActivity;)V

    return-void
.end method

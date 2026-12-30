.class Lcom/gen5w/launcher/ThemeManagerActivity$38;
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

    .line 1642
    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$38;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    iput-object p2, p0, Lcom/gen5w/launcher/ThemeManagerActivity$38;->val$entry:Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 1645
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$38;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->soundPlayer:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$500(Lcom/gen5w/launcher/ThemeManagerActivity;)Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->playClick(Landroid/view/View;)V

    .line 1646
    iget-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$38;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # invokes: Lcom/gen5w/launcher/ThemeManagerActivity;->closeDetailModal()V
    invoke-static {p1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$4100(Lcom/gen5w/launcher/ThemeManagerActivity;)V

    .line 1647
    iget-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$38;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$38;->val$entry:Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;

    # invokes: Lcom/gen5w/launcher/ThemeManagerActivity;->importUsbDirAsync(Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;)V
    invoke-static {p1, v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$1800(Lcom/gen5w/launcher/ThemeManagerActivity;Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;)V

    return-void
.end method

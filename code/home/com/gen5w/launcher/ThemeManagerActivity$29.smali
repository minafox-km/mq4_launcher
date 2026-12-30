.class Lcom/gen5w/launcher/ThemeManagerActivity$29;
.super Ljava/lang/Object;
.source "ThemeManagerActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/ThemeManagerActivity;->buildStoreThemeCard(Lcom/gen5w/launcher/store/StoreThemeListing;Ljava/util/Map;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

.field final synthetic val$listing:Lcom/gen5w/launcher/store/StoreThemeListing;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/ThemeManagerActivity;Lcom/gen5w/launcher/store/StoreThemeListing;)V
    .registers 3

    .line 1303
    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$29;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    iput-object p2, p0, Lcom/gen5w/launcher/ThemeManagerActivity$29;->val$listing:Lcom/gen5w/launcher/store/StoreThemeListing;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 1306
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$29;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->soundPlayer:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$500(Lcom/gen5w/launcher/ThemeManagerActivity;)Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->playClick(Landroid/view/View;)V

    .line 1307
    iget-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$29;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$29;->val$listing:Lcom/gen5w/launcher/store/StoreThemeListing;

    # invokes: Lcom/gen5w/launcher/ThemeManagerActivity;->openStoreDetailModal(Lcom/gen5w/launcher/store/StoreThemeListing;)V
    invoke-static {p1, v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$4000(Lcom/gen5w/launcher/ThemeManagerActivity;Lcom/gen5w/launcher/store/StoreThemeListing;)V

    return-void
.end method

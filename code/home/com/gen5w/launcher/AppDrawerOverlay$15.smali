.class Lcom/gen5w/launcher/AppDrawerOverlay$15;
.super Ljava/lang/Object;
.source "AppDrawerOverlay.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/AppDrawerOverlay;->openCustomizeModal(Lcom/gen5w/launcher/action/AppLauncher$AppEntry;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

.field final synthetic val$app:Lcom/gen5w/launcher/action/AppLauncher$AppEntry;

.field final synthetic val$draftIconMode:[Ljava/lang/String;

.field final synthetic val$ic:Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;

.field final synthetic val$iconRefreshers:Ljava/util/List;

.field final synthetic val$previewIcon:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/AppDrawerOverlay;[Ljava/lang/String;Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;Ljava/util/List;Landroid/widget/ImageView;Lcom/gen5w/launcher/action/AppLauncher$AppEntry;)V
    .registers 7

    .line 661
    iput-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$15;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    iput-object p2, p0, Lcom/gen5w/launcher/AppDrawerOverlay$15;->val$draftIconMode:[Ljava/lang/String;

    iput-object p3, p0, Lcom/gen5w/launcher/AppDrawerOverlay$15;->val$ic:Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;

    iput-object p4, p0, Lcom/gen5w/launcher/AppDrawerOverlay$15;->val$iconRefreshers:Ljava/util/List;

    iput-object p5, p0, Lcom/gen5w/launcher/AppDrawerOverlay$15;->val$previewIcon:Landroid/widget/ImageView;

    iput-object p6, p0, Lcom/gen5w/launcher/AppDrawerOverlay$15;->val$app:Lcom/gen5w/launcher/action/AppLauncher$AppEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    .line 664
    iget-object v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay$15;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    # getter for: Lcom/gen5w/launcher/AppDrawerOverlay;->sound:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;
    invoke-static {v0}, Lcom/gen5w/launcher/AppDrawerOverlay;->access$000(Lcom/gen5w/launcher/AppDrawerOverlay;)Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->playClick(Landroid/view/View;)V

    .line 665
    iget-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$15;->val$draftIconMode:[Ljava/lang/String;

    iget-object v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay$15;->val$ic:Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;

    iget-object v0, v0, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;->svgPath:Ljava/lang/String;

    const/4 v1, 0x0

    aput-object v0, p1, v1

    .line 666
    iget-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$15;->val$iconRefreshers:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_18
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_28

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_18

    .line 667
    :cond_28
    iget-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$15;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    iget-object v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay$15;->val$previewIcon:Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/gen5w/launcher/AppDrawerOverlay$15;->val$app:Lcom/gen5w/launcher/action/AppLauncher$AppEntry;

    iget-object v3, p0, Lcom/gen5w/launcher/AppDrawerOverlay$15;->val$draftIconMode:[Ljava/lang/String;

    aget-object v1, v3, v1

    # invokes: Lcom/gen5w/launcher/AppDrawerOverlay;->updateModalPreviewIcon(Landroid/widget/ImageView;Lcom/gen5w/launcher/action/AppLauncher$AppEntry;Ljava/lang/String;)V
    invoke-static {p1, v0, v2, v1}, Lcom/gen5w/launcher/AppDrawerOverlay;->access$1100(Lcom/gen5w/launcher/AppDrawerOverlay;Landroid/widget/ImageView;Lcom/gen5w/launcher/action/AppLauncher$AppEntry;Ljava/lang/String;)V

    return-void
.end method

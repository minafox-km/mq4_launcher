.class Lcom/gen5w/launcher/AppDrawerOverlay$16;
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


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/AppDrawerOverlay;Lcom/gen5w/launcher/action/AppLauncher$AppEntry;)V
    .registers 3

    .line 689
    iput-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$16;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    iput-object p2, p0, Lcom/gen5w/launcher/AppDrawerOverlay$16;->val$app:Lcom/gen5w/launcher/action/AppLauncher$AppEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 692
    iget-object v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay$16;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    # getter for: Lcom/gen5w/launcher/AppDrawerOverlay;->sound:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;
    invoke-static {v0}, Lcom/gen5w/launcher/AppDrawerOverlay;->access$000(Lcom/gen5w/launcher/AppDrawerOverlay;)Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->playClick(Landroid/view/View;)V

    .line 693
    iget-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$16;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    invoke-virtual {p1}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay$16;->val$app:Lcom/gen5w/launcher/action/AppLauncher$AppEntry;

    iget-object v0, v0, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->entryKey:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->clearEntryOverride(Landroid/content/Context;Ljava/lang/String;)V

    .line 694
    iget-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$16;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    # invokes: Lcom/gen5w/launcher/AppDrawerOverlay;->dismissCustomizeModal()V
    invoke-static {p1}, Lcom/gen5w/launcher/AppDrawerOverlay;->access$100(Lcom/gen5w/launcher/AppDrawerOverlay;)V

    .line 695
    iget-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$16;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    # invokes: Lcom/gen5w/launcher/AppDrawerOverlay;->refreshFromCatalog()V
    invoke-static {p1}, Lcom/gen5w/launcher/AppDrawerOverlay;->access$400(Lcom/gen5w/launcher/AppDrawerOverlay;)V

    return-void
.end method

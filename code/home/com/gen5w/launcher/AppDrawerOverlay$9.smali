.class Lcom/gen5w/launcher/AppDrawerOverlay$9;
.super Ljava/lang/Object;
.source "AppDrawerOverlay.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/AppDrawerOverlay;->createAppTile(Lcom/gen5w/launcher/action/AppLauncher$AppEntry;)Landroid/view/View;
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

    .line 422
    iput-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$9;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    iput-object p2, p0, Lcom/gen5w/launcher/AppDrawerOverlay$9;->val$app:Lcom/gen5w/launcher/action/AppLauncher$AppEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 425
    iget-object v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay$9;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    # getter for: Lcom/gen5w/launcher/AppDrawerOverlay;->sound:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;
    invoke-static {v0}, Lcom/gen5w/launcher/AppDrawerOverlay;->access$000(Lcom/gen5w/launcher/AppDrawerOverlay;)Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->playClick(Landroid/view/View;)V

    .line 426
    iget-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$9;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    invoke-virtual {p1}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay$9;->val$app:Lcom/gen5w/launcher/action/AppLauncher$AppEntry;

    iget-object v0, v0, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->entryKey:Ljava/lang/String;

    iget-object v1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$9;->val$app:Lcom/gen5w/launcher/action/AppLauncher$AppEntry;

    iget-boolean v1, v1, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->hidden:Z

    xor-int/lit8 v1, v1, 0x1

    invoke-static {p1, v0, v1}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->setHidden(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 427
    iget-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$9;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    # invokes: Lcom/gen5w/launcher/AppDrawerOverlay;->refreshFromCatalog()V
    invoke-static {p1}, Lcom/gen5w/launcher/AppDrawerOverlay;->access$400(Lcom/gen5w/launcher/AppDrawerOverlay;)V

    return-void
.end method

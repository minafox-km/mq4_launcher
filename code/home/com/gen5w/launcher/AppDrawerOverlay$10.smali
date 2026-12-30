.class Lcom/gen5w/launcher/AppDrawerOverlay$10;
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

    .line 436
    iput-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$10;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    iput-object p2, p0, Lcom/gen5w/launcher/AppDrawerOverlay$10;->val$app:Lcom/gen5w/launcher/action/AppLauncher$AppEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 439
    iget-object v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay$10;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    # getter for: Lcom/gen5w/launcher/AppDrawerOverlay;->sound:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;
    invoke-static {v0}, Lcom/gen5w/launcher/AppDrawerOverlay;->access$000(Lcom/gen5w/launcher/AppDrawerOverlay;)Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->playClick(Landroid/view/View;)V

    .line 440
    iget-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$10;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    # getter for: Lcom/gen5w/launcher/AppDrawerOverlay;->manageMode:Z
    invoke-static {p1}, Lcom/gen5w/launcher/AppDrawerOverlay;->access$200(Lcom/gen5w/launcher/AppDrawerOverlay;)Z

    move-result p1

    if-eqz p1, :cond_19

    .line 441
    iget-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$10;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    iget-object v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay$10;->val$app:Lcom/gen5w/launcher/action/AppLauncher$AppEntry;

    # invokes: Lcom/gen5w/launcher/AppDrawerOverlay;->openCustomizeModal(Lcom/gen5w/launcher/action/AppLauncher$AppEntry;)V
    invoke-static {p1, v0}, Lcom/gen5w/launcher/AppDrawerOverlay;->access$800(Lcom/gen5w/launcher/AppDrawerOverlay;Lcom/gen5w/launcher/action/AppLauncher$AppEntry;)V

    return-void

    .line 444
    :cond_19
    iget-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$10;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    invoke-virtual {p1}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay$10;->val$app:Lcom/gen5w/launcher/action/AppLauncher$AppEntry;

    invoke-static {p1, v0}, Lcom/gen5w/launcher/action/AppLauncher;->launchEntry(Landroid/content/Context;Lcom/gen5w/launcher/action/AppLauncher$AppEntry;)Z

    move-result p1

    if-eqz p1, :cond_38

    .line 445
    iget-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$10;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    # getter for: Lcom/gen5w/launcher/AppDrawerOverlay;->listener:Lcom/gen5w/launcher/AppDrawerOverlay$Listener;
    invoke-static {p1}, Lcom/gen5w/launcher/AppDrawerOverlay;->access$300(Lcom/gen5w/launcher/AppDrawerOverlay;)Lcom/gen5w/launcher/AppDrawerOverlay$Listener;

    move-result-object p1

    if-eqz p1, :cond_38

    .line 446
    iget-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$10;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    # getter for: Lcom/gen5w/launcher/AppDrawerOverlay;->listener:Lcom/gen5w/launcher/AppDrawerOverlay$Listener;
    invoke-static {p1}, Lcom/gen5w/launcher/AppDrawerOverlay;->access$300(Lcom/gen5w/launcher/AppDrawerOverlay;)Lcom/gen5w/launcher/AppDrawerOverlay$Listener;

    move-result-object p1

    invoke-interface {p1}, Lcom/gen5w/launcher/AppDrawerOverlay$Listener;->onCloseRequested()V

    :cond_38
    return-void
.end method

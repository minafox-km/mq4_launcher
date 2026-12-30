.class Lcom/gen5w/launcher/AppDrawerOverlay$11;
.super Ljava/lang/Object;
.source "AppDrawerOverlay.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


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

    .line 451
    iput-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$11;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    iput-object p2, p0, Lcom/gen5w/launcher/AppDrawerOverlay$11;->val$app:Lcom/gen5w/launcher/action/AppLauncher$AppEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .registers 3

    .line 454
    iget-object v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay$11;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    # getter for: Lcom/gen5w/launcher/AppDrawerOverlay;->sound:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;
    invoke-static {v0}, Lcom/gen5w/launcher/AppDrawerOverlay;->access$000(Lcom/gen5w/launcher/AppDrawerOverlay;)Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->playClick(Landroid/view/View;)V

    .line 455
    iget-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$11;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    iget-object v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay$11;->val$app:Lcom/gen5w/launcher/action/AppLauncher$AppEntry;

    # invokes: Lcom/gen5w/launcher/AppDrawerOverlay;->openCustomizeModal(Lcom/gen5w/launcher/action/AppLauncher$AppEntry;)V
    invoke-static {p1, v0}, Lcom/gen5w/launcher/AppDrawerOverlay;->access$800(Lcom/gen5w/launcher/AppDrawerOverlay;Lcom/gen5w/launcher/action/AppLauncher$AppEntry;)V

    const/4 p1, 0x1

    return p1
.end method

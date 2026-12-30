.class Lcom/gen5w/launcher/AppDrawerOverlay$12;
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

.field final synthetic val$draftHidden:[Z

.field final synthetic val$visBtn:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/AppDrawerOverlay;[ZLandroid/widget/TextView;)V
    .registers 4

    .line 511
    iput-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$12;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    iput-object p2, p0, Lcom/gen5w/launcher/AppDrawerOverlay$12;->val$draftHidden:[Z

    iput-object p3, p0, Lcom/gen5w/launcher/AppDrawerOverlay$12;->val$visBtn:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 514
    iget-object v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay$12;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    # getter for: Lcom/gen5w/launcher/AppDrawerOverlay;->sound:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;
    invoke-static {v0}, Lcom/gen5w/launcher/AppDrawerOverlay;->access$000(Lcom/gen5w/launcher/AppDrawerOverlay;)Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->playClick(Landroid/view/View;)V

    .line 515
    iget-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$12;->val$draftHidden:[Z

    iget-object v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay$12;->val$draftHidden:[Z

    const/4 v1, 0x0

    aget-boolean v0, v0, v1

    xor-int/lit8 v0, v0, 0x1

    aput-boolean v0, p1, v1

    .line 516
    iget-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$12;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    iget-object v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay$12;->val$visBtn:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/gen5w/launcher/AppDrawerOverlay$12;->val$draftHidden:[Z

    aget-boolean v1, v2, v1

    # invokes: Lcom/gen5w/launcher/AppDrawerOverlay;->syncVisibilityPill(Landroid/widget/TextView;Z)V
    invoke-static {p1, v0, v1}, Lcom/gen5w/launcher/AppDrawerOverlay;->access$900(Lcom/gen5w/launcher/AppDrawerOverlay;Landroid/widget/TextView;Z)V

    return-void
.end method

.class Lcom/gen5w/launcher/AppDrawerOverlay$18;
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

.field final synthetic val$draftHidden:[Z

.field final synthetic val$draftIconMode:[Ljava/lang/String;

.field final synthetic val$nameInput:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/AppDrawerOverlay;Landroid/widget/EditText;Lcom/gen5w/launcher/action/AppLauncher$AppEntry;[Z[Ljava/lang/String;)V
    .registers 6

    .line 716
    iput-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$18;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    iput-object p2, p0, Lcom/gen5w/launcher/AppDrawerOverlay$18;->val$nameInput:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/gen5w/launcher/AppDrawerOverlay$18;->val$app:Lcom/gen5w/launcher/action/AppLauncher$AppEntry;

    iput-object p4, p0, Lcom/gen5w/launcher/AppDrawerOverlay$18;->val$draftHidden:[Z

    iput-object p5, p0, Lcom/gen5w/launcher/AppDrawerOverlay$18;->val$draftIconMode:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 7

    .line 719
    iget-object v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay$18;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    # getter for: Lcom/gen5w/launcher/AppDrawerOverlay;->sound:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;
    invoke-static {v0}, Lcom/gen5w/launcher/AppDrawerOverlay;->access$000(Lcom/gen5w/launcher/AppDrawerOverlay;)Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->playClick(Landroid/view/View;)V

    .line 720
    iget-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$18;->val$nameInput:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    if-nez p1, :cond_14

    const-string p1, ""

    goto :goto_22

    :cond_14
    iget-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$18;->val$nameInput:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 721
    :goto_22
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_32

    iget-object v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay$18;->val$app:Lcom/gen5w/launcher/action/AppLauncher$AppEntry;

    iget-object v0, v0, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->defaultLabel:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_34

    :cond_32
    const-string p1, ""

    .line 722
    :cond_34
    iget-object v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay$18;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    .line 723
    invoke-virtual {v0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$18;->val$app:Lcom/gen5w/launcher/action/AppLauncher$AppEntry;

    iget-object v1, v1, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->entryKey:Ljava/lang/String;

    iget-object v2, p0, Lcom/gen5w/launcher/AppDrawerOverlay$18;->val$draftHidden:[Z

    const/4 v3, 0x0

    aget-boolean v2, v2, v3

    iget-object v4, p0, Lcom/gen5w/launcher/AppDrawerOverlay$18;->val$draftIconMode:[Ljava/lang/String;

    aget-object v3, v4, v3

    .line 722
    invoke-static {v0, v1, v2, p1, v3}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->setCustomization(Landroid/content/Context;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)V

    .line 724
    iget-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$18;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    # invokes: Lcom/gen5w/launcher/AppDrawerOverlay;->dismissCustomizeModal()V
    invoke-static {p1}, Lcom/gen5w/launcher/AppDrawerOverlay;->access$100(Lcom/gen5w/launcher/AppDrawerOverlay;)V

    .line 725
    iget-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$18;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    # invokes: Lcom/gen5w/launcher/AppDrawerOverlay;->refreshFromCatalog()V
    invoke-static {p1}, Lcom/gen5w/launcher/AppDrawerOverlay;->access$400(Lcom/gen5w/launcher/AppDrawerOverlay;)V

    return-void
.end method

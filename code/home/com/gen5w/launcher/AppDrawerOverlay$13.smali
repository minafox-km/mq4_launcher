.class Lcom/gen5w/launcher/AppDrawerOverlay$13;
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

.field final synthetic val$nameInput:Landroid/widget/EditText;

.field final synthetic val$suggestion:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/AppDrawerOverlay;Landroid/widget/EditText;Ljava/lang/String;)V
    .registers 4

    .line 576
    iput-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$13;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    iput-object p2, p0, Lcom/gen5w/launcher/AppDrawerOverlay$13;->val$nameInput:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/gen5w/launcher/AppDrawerOverlay$13;->val$suggestion:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 579
    iget-object v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay$13;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    # getter for: Lcom/gen5w/launcher/AppDrawerOverlay;->sound:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;
    invoke-static {v0}, Lcom/gen5w/launcher/AppDrawerOverlay;->access$000(Lcom/gen5w/launcher/AppDrawerOverlay;)Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->playClick(Landroid/view/View;)V

    .line 580
    iget-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$13;->val$nameInput:Landroid/widget/EditText;

    iget-object v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay$13;->val$suggestion:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 581
    iget-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$13;->val$nameInput:Landroid/widget/EditText;

    iget-object v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay$13;->val$suggestion:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setSelection(I)V

    return-void
.end method

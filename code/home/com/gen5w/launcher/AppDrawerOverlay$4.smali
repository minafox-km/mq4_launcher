.class Lcom/gen5w/launcher/AppDrawerOverlay$4;
.super Ljava/lang/Object;
.source "AppDrawerOverlay.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/AppDrawerOverlay;-><init>(Landroid/content/Context;Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;Lcom/gen5w/launcher/AppDrawerOverlay$Listener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/AppDrawerOverlay;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/AppDrawerOverlay;)V
    .registers 2

    .line 149
    iput-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$4;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 152
    iget-object v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay$4;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    # getter for: Lcom/gen5w/launcher/AppDrawerOverlay;->sound:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;
    invoke-static {v0}, Lcom/gen5w/launcher/AppDrawerOverlay;->access$000(Lcom/gen5w/launcher/AppDrawerOverlay;)Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->playClick(Landroid/view/View;)V

    .line 153
    iget-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$4;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    invoke-virtual {p1}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->resetAllOverrides(Landroid/content/Context;)V

    .line 154
    iget-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$4;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    # invokes: Lcom/gen5w/launcher/AppDrawerOverlay;->refreshFromCatalog()V
    invoke-static {p1}, Lcom/gen5w/launcher/AppDrawerOverlay;->access$400(Lcom/gen5w/launcher/AppDrawerOverlay;)V

    .line 155
    iget-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$4;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    invoke-virtual {p1}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "App names, icons & hidden defaults restored"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

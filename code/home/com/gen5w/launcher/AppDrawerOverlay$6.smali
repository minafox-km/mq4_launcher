.class Lcom/gen5w/launcher/AppDrawerOverlay$6;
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

    .line 178
    iput-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$6;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 181
    iget-object v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay$6;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    # getter for: Lcom/gen5w/launcher/AppDrawerOverlay;->sound:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;
    invoke-static {v0}, Lcom/gen5w/launcher/AppDrawerOverlay;->access$000(Lcom/gen5w/launcher/AppDrawerOverlay;)Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->playClick(Landroid/view/View;)V

    .line 182
    iget-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$6;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    # invokes: Lcom/gen5w/launcher/AppDrawerOverlay;->dismissCustomizeModal()V
    invoke-static {p1}, Lcom/gen5w/launcher/AppDrawerOverlay;->access$100(Lcom/gen5w/launcher/AppDrawerOverlay;)V

    .line 183
    iget-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$6;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    const/4 v0, 0x0

    # setter for: Lcom/gen5w/launcher/AppDrawerOverlay;->manageMode:Z
    invoke-static {p1, v0}, Lcom/gen5w/launcher/AppDrawerOverlay;->access$202(Lcom/gen5w/launcher/AppDrawerOverlay;Z)Z

    .line 184
    iget-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$6;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    # getter for: Lcom/gen5w/launcher/AppDrawerOverlay;->listener:Lcom/gen5w/launcher/AppDrawerOverlay$Listener;
    invoke-static {p1}, Lcom/gen5w/launcher/AppDrawerOverlay;->access$300(Lcom/gen5w/launcher/AppDrawerOverlay;)Lcom/gen5w/launcher/AppDrawerOverlay$Listener;

    move-result-object p1

    if-eqz p1, :cond_25

    .line 185
    iget-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$6;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    # getter for: Lcom/gen5w/launcher/AppDrawerOverlay;->listener:Lcom/gen5w/launcher/AppDrawerOverlay$Listener;
    invoke-static {p1}, Lcom/gen5w/launcher/AppDrawerOverlay;->access$300(Lcom/gen5w/launcher/AppDrawerOverlay;)Lcom/gen5w/launcher/AppDrawerOverlay$Listener;

    move-result-object p1

    invoke-interface {p1}, Lcom/gen5w/launcher/AppDrawerOverlay$Listener;->onCloseRequested()V

    :cond_25
    return-void
.end method

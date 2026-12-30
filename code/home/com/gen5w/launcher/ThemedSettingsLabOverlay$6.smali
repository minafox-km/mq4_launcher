.class Lcom/gen5w/launcher/ThemedSettingsLabOverlay$6;
.super Ljava/lang/Object;
.source "ThemedSettingsLabOverlay.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/ThemedSettingsLabOverlay;-><init>(Landroid/content/Context;Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;Lcom/gen5w/launcher/ThemedSettingsLabOverlay$Listener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;)V
    .registers 2

    .line 288
    iput-object p1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$6;->this$0:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 291
    iget-object v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$6;->this$0:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    # getter for: Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->sound:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->access$000(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;)Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->playClick(Landroid/view/View;)V

    .line 292
    iget-object p1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$6;->this$0:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    # getter for: Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->listener:Lcom/gen5w/launcher/ThemedSettingsLabOverlay$Listener;
    invoke-static {p1}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->access$900(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;)Lcom/gen5w/launcher/ThemedSettingsLabOverlay$Listener;

    move-result-object p1

    if-eqz p1, :cond_1a

    .line 293
    iget-object p1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$6;->this$0:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    # getter for: Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->listener:Lcom/gen5w/launcher/ThemedSettingsLabOverlay$Listener;
    invoke-static {p1}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->access$900(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;)Lcom/gen5w/launcher/ThemedSettingsLabOverlay$Listener;

    move-result-object p1

    invoke-interface {p1}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$Listener;->onCloseRequested()V

    :cond_1a
    return-void
.end method

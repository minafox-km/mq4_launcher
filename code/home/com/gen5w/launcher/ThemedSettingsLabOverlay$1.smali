.class Lcom/gen5w/launcher/ThemedSettingsLabOverlay$1;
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

    .line 232
    iput-object p1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$1;->this$0:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 235
    iget-object v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$1;->this$0:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    # getter for: Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->sound:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->access$000(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;)Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->playClick(Landroid/view/View;)V

    .line 236
    iget-object p1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$1;->this$0:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    iget-object v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$1;->this$0:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    # getter for: Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->sourceMode:I
    invoke-static {v0}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->access$100(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    rem-int/lit8 v0, v0, 0x2

    # setter for: Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->sourceMode:I
    invoke-static {p1, v0}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->access$102(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;I)I

    .line 237
    iget-object p1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$1;->this$0:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    invoke-virtual {p1}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->reload()V

    return-void
.end method

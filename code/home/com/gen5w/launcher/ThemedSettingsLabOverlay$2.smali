.class Lcom/gen5w/launcher/ThemedSettingsLabOverlay$2;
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

    .line 243
    iput-object p1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$2;->this$0:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 246
    iget-object v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$2;->this$0:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    # getter for: Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->sound:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->access$000(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;)Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->playClick(Landroid/view/View;)V

    .line 247
    iget-object p1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$2;->this$0:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    iget-object v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$2;->this$0:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    # getter for: Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->paletteIdx:I
    invoke-static {v0}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->access$200(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$2;->this$0:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    # getter for: Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->fixedPresets:Ljava/util/List;
    invoke-static {v1}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->access$300(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    rem-int/2addr v0, v1

    # setter for: Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->paletteIdx:I
    invoke-static {p1, v0}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->access$202(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;I)I

    .line 248
    iget-object p1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$2;->this$0:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    invoke-virtual {p1}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->reload()V

    return-void
.end method

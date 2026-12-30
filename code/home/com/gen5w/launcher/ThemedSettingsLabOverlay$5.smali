.class Lcom/gen5w/launcher/ThemedSettingsLabOverlay$5;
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

    .line 276
    iput-object p1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$5;->this$0:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 279
    iget-object v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$5;->this$0:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    # getter for: Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->sound:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->access$000(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;)Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->playClick(Landroid/view/View;)V

    .line 280
    iget-object p1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$5;->this$0:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    iget-object v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$5;->this$0:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    # getter for: Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->forceRootAm:Z
    invoke-static {v0}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->access$600(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    # setter for: Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->forceRootAm:Z
    invoke-static {p1, v0}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->access$602(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;Z)Z

    .line 281
    iget-object p1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$5;->this$0:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    iget-object v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$5;->this$0:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    # invokes: Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->resolveCurrentPalette()Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->access$700(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;)Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;

    move-result-object v0

    # invokes: Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->updateToolbarLabels(Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;)V
    invoke-static {p1, v0}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->access$800(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;)V

    return-void
.end method

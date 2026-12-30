.class Lcom/gen5w/launcher/ThemedSettingsLabOverlay$7;
.super Ljava/lang/Object;
.source "ThemedSettingsLabOverlay.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->buildTile(Landroid/content/Context;Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;Lcom/gen5w/launcher/ThemedSettingsLabOverlay$ExtractedResult;Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

.field final synthetic val$ex:Lcom/gen5w/launcher/ThemedSettingsLabOverlay$ExtractedResult;

.field final synthetic val$spec:Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;Lcom/gen5w/launcher/ThemedSettingsLabOverlay$ExtractedResult;)V
    .registers 4

    .line 590
    iput-object p1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$7;->this$0:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    iput-object p2, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$7;->val$spec:Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;

    iput-object p3, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$7;->val$ex:Lcom/gen5w/launcher/ThemedSettingsLabOverlay$ExtractedResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 593
    iget-object v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$7;->this$0:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    # getter for: Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->sound:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->access$000(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;)Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->playClick(Landroid/view/View;)V

    .line 594
    iget-object p1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$7;->this$0:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    iget-object v0, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$7;->val$spec:Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;

    iget-object v1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$7;->val$ex:Lcom/gen5w/launcher/ThemedSettingsLabOverlay$ExtractedResult;

    iget-object v1, v1, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$ExtractedResult;->label:Ljava/lang/String;

    # invokes: Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->launchEntry(Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;Ljava/lang/String;)V
    invoke-static {p1, v0, v1}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->access$1100(Lcom/gen5w/launcher/ThemedSettingsLabOverlay;Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;Ljava/lang/String;)V

    return-void
.end method

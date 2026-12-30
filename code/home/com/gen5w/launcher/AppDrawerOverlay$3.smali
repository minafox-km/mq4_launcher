.class Lcom/gen5w/launcher/AppDrawerOverlay$3;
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

    .line 134
    iput-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$3;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 137
    iget-object v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay$3;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    # getter for: Lcom/gen5w/launcher/AppDrawerOverlay;->sound:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;
    invoke-static {v0}, Lcom/gen5w/launcher/AppDrawerOverlay;->access$000(Lcom/gen5w/launcher/AppDrawerOverlay;)Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->playClick(Landroid/view/View;)V

    .line 138
    iget-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$3;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    invoke-virtual {p1}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->isPreferSvgIcons(Landroid/content/Context;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    .line 139
    iget-object v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay$3;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    invoke-virtual {v0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->setPreferSvgIcons(Landroid/content/Context;Z)V

    .line 140
    iget-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$3;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    # invokes: Lcom/gen5w/launcher/AppDrawerOverlay;->refreshFromCatalog()V
    invoke-static {p1}, Lcom/gen5w/launcher/AppDrawerOverlay;->access$400(Lcom/gen5w/launcher/AppDrawerOverlay;)V

    return-void
.end method

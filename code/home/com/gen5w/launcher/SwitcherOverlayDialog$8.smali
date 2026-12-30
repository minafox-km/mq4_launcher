.class Lcom/gen5w/launcher/SwitcherOverlayDialog$8;
.super Ljava/lang/Object;
.source "SwitcherOverlayDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/SwitcherOverlayDialog;-><init>(Landroid/content/Context;Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;Lcom/gen5w/launcher/SwitcherOverlayDialog$Actions;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/SwitcherOverlayDialog;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/SwitcherOverlayDialog;)V
    .registers 2

    .line 178
    iput-object p1, p0, Lcom/gen5w/launcher/SwitcherOverlayDialog$8;->this$0:Lcom/gen5w/launcher/SwitcherOverlayDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 181
    iget-object v0, p0, Lcom/gen5w/launcher/SwitcherOverlayDialog$8;->this$0:Lcom/gen5w/launcher/SwitcherOverlayDialog;

    # getter for: Lcom/gen5w/launcher/SwitcherOverlayDialog;->sound:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;
    invoke-static {v0}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->access$000(Lcom/gen5w/launcher/SwitcherOverlayDialog;)Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->playClick(Landroid/view/View;)V

    .line 182
    iget-object p1, p0, Lcom/gen5w/launcher/SwitcherOverlayDialog$8;->this$0:Lcom/gen5w/launcher/SwitcherOverlayDialog;

    # getter for: Lcom/gen5w/launcher/SwitcherOverlayDialog;->actions:Lcom/gen5w/launcher/SwitcherOverlayDialog$Actions;
    invoke-static {p1}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->access$100(Lcom/gen5w/launcher/SwitcherOverlayDialog;)Lcom/gen5w/launcher/SwitcherOverlayDialog$Actions;

    move-result-object p1

    invoke-interface {p1}, Lcom/gen5w/launcher/SwitcherOverlayDialog$Actions;->onCloseRequested()V

    .line 183
    iget-object p1, p0, Lcom/gen5w/launcher/SwitcherOverlayDialog$8;->this$0:Lcom/gen5w/launcher/SwitcherOverlayDialog;

    # getter for: Lcom/gen5w/launcher/SwitcherOverlayDialog;->actions:Lcom/gen5w/launcher/SwitcherOverlayDialog$Actions;
    invoke-static {p1}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->access$100(Lcom/gen5w/launcher/SwitcherOverlayDialog;)Lcom/gen5w/launcher/SwitcherOverlayDialog$Actions;

    move-result-object p1

    invoke-interface {p1}, Lcom/gen5w/launcher/SwitcherOverlayDialog$Actions;->onOpenStockTesterRequested()V

    return-void
.end method

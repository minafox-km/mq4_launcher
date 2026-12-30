.class Lcom/gen5w/launcher/CarControlOverlayDialog$1;
.super Ljava/lang/Object;
.source "CarControlOverlayDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/CarControlOverlayDialog;-><init>(Landroid/content/Context;Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;Lcom/gen5w/launcher/CarControlOverlayDialog$Listener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/CarControlOverlayDialog;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/CarControlOverlayDialog;)V
    .registers 2

    .line 154
    iput-object p1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$1;->this$0:Lcom/gen5w/launcher/CarControlOverlayDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 157
    iget-object v0, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$1;->this$0:Lcom/gen5w/launcher/CarControlOverlayDialog;

    # getter for: Lcom/gen5w/launcher/CarControlOverlayDialog;->sound:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;
    invoke-static {v0}, Lcom/gen5w/launcher/CarControlOverlayDialog;->access$000(Lcom/gen5w/launcher/CarControlOverlayDialog;)Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->playClick(Landroid/view/View;)V

    .line 158
    iget-object p1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$1;->this$0:Lcom/gen5w/launcher/CarControlOverlayDialog;

    # getter for: Lcom/gen5w/launcher/CarControlOverlayDialog;->listener:Lcom/gen5w/launcher/CarControlOverlayDialog$Listener;
    invoke-static {p1}, Lcom/gen5w/launcher/CarControlOverlayDialog;->access$100(Lcom/gen5w/launcher/CarControlOverlayDialog;)Lcom/gen5w/launcher/CarControlOverlayDialog$Listener;

    move-result-object p1

    if-eqz p1, :cond_1a

    .line 159
    iget-object p1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$1;->this$0:Lcom/gen5w/launcher/CarControlOverlayDialog;

    # getter for: Lcom/gen5w/launcher/CarControlOverlayDialog;->listener:Lcom/gen5w/launcher/CarControlOverlayDialog$Listener;
    invoke-static {p1}, Lcom/gen5w/launcher/CarControlOverlayDialog;->access$100(Lcom/gen5w/launcher/CarControlOverlayDialog;)Lcom/gen5w/launcher/CarControlOverlayDialog$Listener;

    move-result-object p1

    invoke-interface {p1}, Lcom/gen5w/launcher/CarControlOverlayDialog$Listener;->onCloseRequested()V

    :cond_1a
    return-void
.end method

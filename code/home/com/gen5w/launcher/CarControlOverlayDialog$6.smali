.class Lcom/gen5w/launcher/CarControlOverlayDialog$6;
.super Ljava/lang/Object;
.source "CarControlOverlayDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/CarControlOverlayDialog;->makeMiniStepBtn(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/CarControlOverlayDialog;

.field final synthetic val$cmd:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/CarControlOverlayDialog;Ljava/lang/String;)V
    .registers 3

    .line 640
    iput-object p1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$6;->this$0:Lcom/gen5w/launcher/CarControlOverlayDialog;

    iput-object p2, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$6;->val$cmd:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 643
    iget-object v0, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$6;->this$0:Lcom/gen5w/launcher/CarControlOverlayDialog;

    # getter for: Lcom/gen5w/launcher/CarControlOverlayDialog;->sound:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;
    invoke-static {v0}, Lcom/gen5w/launcher/CarControlOverlayDialog;->access$000(Lcom/gen5w/launcher/CarControlOverlayDialog;)Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->playClick(Landroid/view/View;)V

    .line 644
    iget-object p1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$6;->this$0:Lcom/gen5w/launcher/CarControlOverlayDialog;

    iget-object v0, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$6;->val$cmd:Ljava/lang/String;

    const-string v1, ""

    # invokes: Lcom/gen5w/launcher/CarControlOverlayDialog;->dispatchCommand(Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {p1, v0, v1}, Lcom/gen5w/launcher/CarControlOverlayDialog;->access$300(Lcom/gen5w/launcher/CarControlOverlayDialog;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

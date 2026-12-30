.class Lcom/gen5w/launcher/CarControlOverlayDialog$4;
.super Ljava/lang/Object;
.source "CarControlOverlayDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/CarControlOverlayDialog;->addCommandTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/CarControlOverlayDialog;

.field final synthetic val$arg:Ljava/lang/String;

.field final synthetic val$cmd:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/CarControlOverlayDialog;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 566
    iput-object p1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$4;->this$0:Lcom/gen5w/launcher/CarControlOverlayDialog;

    iput-object p2, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$4;->val$cmd:Ljava/lang/String;

    iput-object p3, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$4;->val$arg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 569
    iget-object v0, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$4;->this$0:Lcom/gen5w/launcher/CarControlOverlayDialog;

    # getter for: Lcom/gen5w/launcher/CarControlOverlayDialog;->sound:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;
    invoke-static {v0}, Lcom/gen5w/launcher/CarControlOverlayDialog;->access$000(Lcom/gen5w/launcher/CarControlOverlayDialog;)Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->playClick(Landroid/view/View;)V

    .line 570
    iget-object p1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$4;->this$0:Lcom/gen5w/launcher/CarControlOverlayDialog;

    iget-object v0, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$4;->val$cmd:Ljava/lang/String;

    iget-object v1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$4;->val$arg:Ljava/lang/String;

    # invokes: Lcom/gen5w/launcher/CarControlOverlayDialog;->dispatchCommand(Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {p1, v0, v1}, Lcom/gen5w/launcher/CarControlOverlayDialog;->access$300(Lcom/gen5w/launcher/CarControlOverlayDialog;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

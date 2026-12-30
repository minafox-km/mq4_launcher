.class Lcom/gen5w/launcher/CarControlOverlayDialog$2;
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

.field final synthetic val$idx:I


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/CarControlOverlayDialog;I)V
    .registers 3

    .line 234
    iput-object p1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$2;->this$0:Lcom/gen5w/launcher/CarControlOverlayDialog;

    iput p2, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$2;->val$idx:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 237
    iget-object v0, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$2;->this$0:Lcom/gen5w/launcher/CarControlOverlayDialog;

    # getter for: Lcom/gen5w/launcher/CarControlOverlayDialog;->sound:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;
    invoke-static {v0}, Lcom/gen5w/launcher/CarControlOverlayDialog;->access$000(Lcom/gen5w/launcher/CarControlOverlayDialog;)Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->playClick(Landroid/view/View;)V

    .line 238
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    .line 239
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_14

    check-cast p1, Ljava/lang/String;

    goto :goto_1e

    :cond_14
    iget-object p1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$2;->this$0:Lcom/gen5w/launcher/CarControlOverlayDialog;

    # getter for: Lcom/gen5w/launcher/CarControlOverlayDialog;->tempArgsF:[Ljava/lang/String;
    invoke-static {p1}, Lcom/gen5w/launcher/CarControlOverlayDialog;->access$200(Lcom/gen5w/launcher/CarControlOverlayDialog;)[Ljava/lang/String;

    move-result-object p1

    iget v0, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$2;->val$idx:I

    aget-object p1, p1, v0

    .line 240
    :goto_1e
    iget-object v0, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$2;->this$0:Lcom/gen5w/launcher/CarControlOverlayDialog;

    const-string v1, "climate_set_temp"

    # invokes: Lcom/gen5w/launcher/CarControlOverlayDialog;->dispatchCommand(Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, v1, p1}, Lcom/gen5w/launcher/CarControlOverlayDialog;->access$300(Lcom/gen5w/launcher/CarControlOverlayDialog;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

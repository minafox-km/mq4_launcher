.class Lcom/gen5w/launcher/CarControlOverlayDialog$3;
.super Ljava/lang/Object;
.source "CarControlOverlayDialog.java"

# interfaces
.implements Lcom/gen5w/launcher/ipc/SwitcherClient$SimpleCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/CarControlOverlayDialog;->dispatchCommand(Ljava/lang/String;Ljava/lang/String;)V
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

    .line 501
    iput-object p1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$3;->this$0:Lcom/gen5w/launcher/CarControlOverlayDialog;

    iput-object p2, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$3;->val$cmd:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(ZLjava/lang/String;)V
    .registers 6

    if-eqz p2, :cond_38

    .line 504
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_38

    .line 505
    iget-object v0, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$3;->this$0:Lcom/gen5w/launcher/CarControlOverlayDialog;

    # getter for: Lcom/gen5w/launcher/CarControlOverlayDialog;->statusLine:Landroid/widget/TextView;
    invoke-static {v0}, Lcom/gen5w/launcher/CarControlOverlayDialog;->access$400(Lcom/gen5w/launcher/CarControlOverlayDialog;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p1, :cond_18

    const-string v2, "OK: "

    goto :goto_1a

    :cond_18
    const-string v2, "Refused: "

    :goto_1a
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-nez p1, :cond_5f

    .line 507
    iget-object p1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$3;->this$0:Lcom/gen5w/launcher/CarControlOverlayDialog;

    invoke-virtual {p1}, Lcom/gen5w/launcher/CarControlOverlayDialog;->getContext()Landroid/content/Context;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_5f

    .line 510
    :cond_38
    iget-object p2, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$3;->this$0:Lcom/gen5w/launcher/CarControlOverlayDialog;

    # getter for: Lcom/gen5w/launcher/CarControlOverlayDialog;->statusLine:Landroid/widget/TextView;
    invoke-static {p2}, Lcom/gen5w/launcher/CarControlOverlayDialog;->access$400(Lcom/gen5w/launcher/CarControlOverlayDialog;)Landroid/widget/TextView;

    move-result-object p2

    if-eqz p1, :cond_54

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Executed "

    :goto_47
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$3;->val$cmd:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_5c

    :cond_54
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Failed: "

    goto :goto_47

    :goto_5c
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 512
    :cond_5f
    :goto_5f
    iget-object p1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$3;->this$0:Lcom/gen5w/launcher/CarControlOverlayDialog;

    # getter for: Lcom/gen5w/launcher/CarControlOverlayDialog;->listener:Lcom/gen5w/launcher/CarControlOverlayDialog$Listener;
    invoke-static {p1}, Lcom/gen5w/launcher/CarControlOverlayDialog;->access$100(Lcom/gen5w/launcher/CarControlOverlayDialog;)Lcom/gen5w/launcher/CarControlOverlayDialog$Listener;

    move-result-object p1

    if-eqz p1, :cond_70

    .line 513
    iget-object p1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$3;->this$0:Lcom/gen5w/launcher/CarControlOverlayDialog;

    # getter for: Lcom/gen5w/launcher/CarControlOverlayDialog;->listener:Lcom/gen5w/launcher/CarControlOverlayDialog$Listener;
    invoke-static {p1}, Lcom/gen5w/launcher/CarControlOverlayDialog;->access$100(Lcom/gen5w/launcher/CarControlOverlayDialog;)Lcom/gen5w/launcher/CarControlOverlayDialog$Listener;

    move-result-object p1

    invoke-interface {p1}, Lcom/gen5w/launcher/CarControlOverlayDialog$Listener;->onCommandDispatched()V

    :cond_70
    return-void
.end method

.class Lcom/gen5w/launcher/MainActivity$2;
.super Landroid/content/BroadcastReceiver;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/MainActivity;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/MainActivity;)V
    .registers 2

    .line 110
    iput-object p1, p0, Lcom/gen5w/launcher/MainActivity$2;->this$0:Lcom/gen5w/launcher/MainActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    .line 113
    iget-object p1, p0, Lcom/gen5w/launcher/MainActivity$2;->this$0:Lcom/gen5w/launcher/MainActivity;

    const-string v0, "on"

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    # setter for: Lcom/gen5w/launcher/MainActivity;->engineOn:Z
    invoke-static {p1, v0}, Lcom/gen5w/launcher/MainActivity;->access$102(Lcom/gen5w/launcher/MainActivity;Z)Z

    .line 114
    iget-object p1, p0, Lcom/gen5w/launcher/MainActivity$2;->this$0:Lcom/gen5w/launcher/MainActivity;

    # getter for: Lcom/gen5w/launcher/MainActivity;->engineLed:Lcom/gen5w/launcher/EngineRemote$Led;
    invoke-static {p1}, Lcom/gen5w/launcher/MainActivity;->access$200(Lcom/gen5w/launcher/MainActivity;)Lcom/gen5w/launcher/EngineRemote$Led;

    move-result-object p1

    if-eqz p1, :cond_23

    iget-object p1, p0, Lcom/gen5w/launcher/MainActivity$2;->this$0:Lcom/gen5w/launcher/MainActivity;

    # getter for: Lcom/gen5w/launcher/MainActivity;->engineLed:Lcom/gen5w/launcher/EngineRemote$Led;
    invoke-static {p1}, Lcom/gen5w/launcher/MainActivity;->access$200(Lcom/gen5w/launcher/MainActivity;)Lcom/gen5w/launcher/EngineRemote$Led;

    move-result-object p1

    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$2;->this$0:Lcom/gen5w/launcher/MainActivity;

    # getter for: Lcom/gen5w/launcher/MainActivity;->engineOn:Z
    invoke-static {v0}, Lcom/gen5w/launcher/MainActivity;->access$100(Lcom/gen5w/launcher/MainActivity;)Z

    move-result v0

    invoke-virtual {p1, v0}, Lcom/gen5w/launcher/EngineRemote$Led;->setOn(Z)V

    .line 115
    :cond_23
    iget-object p1, p0, Lcom/gen5w/launcher/MainActivity$2;->this$0:Lcom/gen5w/launcher/MainActivity;

    # getter for: Lcom/gen5w/launcher/MainActivity;->enginePanel:Lcom/gen5w/launcher/EngineRemote$Panel;
    invoke-static {p1}, Lcom/gen5w/launcher/MainActivity;->access$300(Lcom/gen5w/launcher/MainActivity;)Lcom/gen5w/launcher/EngineRemote$Panel;

    move-result-object p1

    if-eqz p1, :cond_38

    iget-object p1, p0, Lcom/gen5w/launcher/MainActivity$2;->this$0:Lcom/gen5w/launcher/MainActivity;

    # getter for: Lcom/gen5w/launcher/MainActivity;->enginePanel:Lcom/gen5w/launcher/EngineRemote$Panel;
    invoke-static {p1}, Lcom/gen5w/launcher/MainActivity;->access$300(Lcom/gen5w/launcher/MainActivity;)Lcom/gen5w/launcher/EngineRemote$Panel;

    move-result-object p1

    invoke-virtual {p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/gen5w/launcher/EngineRemote$Panel;->apply(Landroid/os/Bundle;)V

    .line 116
    :cond_38
    iget-object p1, p0, Lcom/gen5w/launcher/MainActivity$2;->this$0:Lcom/gen5w/launcher/MainActivity;

    # getter for: Lcom/gen5w/launcher/MainActivity;->engineAwaitingReply:Z
    invoke-static {p1}, Lcom/gen5w/launcher/MainActivity;->access$000(Lcom/gen5w/launcher/MainActivity;)Z

    move-result p1

    if-eqz p1, :cond_6a

    .line 117
    iget-object p1, p0, Lcom/gen5w/launcher/MainActivity$2;->this$0:Lcom/gen5w/launcher/MainActivity;

    # setter for: Lcom/gen5w/launcher/MainActivity;->engineAwaitingReply:Z
    invoke-static {p1, v1}, Lcom/gen5w/launcher/MainActivity;->access$002(Lcom/gen5w/launcher/MainActivity;Z)Z

    .line 118
    iget-object p1, p0, Lcom/gen5w/launcher/MainActivity$2;->this$0:Lcom/gen5w/launcher/MainActivity;

    # getter for: Lcom/gen5w/launcher/MainActivity;->mainHandler:Landroid/os/Handler;
    invoke-static {p1}, Lcom/gen5w/launcher/MainActivity;->access$500(Lcom/gen5w/launcher/MainActivity;)Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/gen5w/launcher/MainActivity$2;->this$0:Lcom/gen5w/launcher/MainActivity;

    # getter for: Lcom/gen5w/launcher/MainActivity;->engineNoReply:Ljava/lang/Runnable;
    invoke-static {p2}, Lcom/gen5w/launcher/MainActivity;->access$400(Lcom/gen5w/launcher/MainActivity;)Ljava/lang/Runnable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 119
    iget-object p1, p0, Lcom/gen5w/launcher/MainActivity$2;->this$0:Lcom/gen5w/launcher/MainActivity;

    iget-object p2, p0, Lcom/gen5w/launcher/MainActivity$2;->this$0:Lcom/gen5w/launcher/MainActivity;

    # getter for: Lcom/gen5w/launcher/MainActivity;->engineOn:Z
    invoke-static {p2}, Lcom/gen5w/launcher/MainActivity;->access$100(Lcom/gen5w/launcher/MainActivity;)Z

    move-result p2

    if-eqz p2, :cond_61

    const-string p2, "\uc5d4\uc9c4 \uc0ac\uc6b4\ub4dc \ucf1c\uc9d0"

    goto :goto_63

    :cond_61
    const-string p2, "\uc5d4\uc9c4 \uc0ac\uc6b4\ub4dc \uaebc\uc9d0"

    :goto_63
    invoke-static {p1, p2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 120
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_6a
    return-void
.end method

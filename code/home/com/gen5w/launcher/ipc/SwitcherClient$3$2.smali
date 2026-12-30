.class Lcom/gen5w/launcher/ipc/SwitcherClient$3$2;
.super Ljava/lang/Object;
.source "SwitcherClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/ipc/SwitcherClient$3;->onRejected()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/ipc/SwitcherClient$3;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/ipc/SwitcherClient$3;)V
    .registers 2

    .line 275
    iput-object p1, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$3$2;->this$0:Lcom/gen5w/launcher/ipc/SwitcherClient$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 278
    iget-object v0, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$3$2;->this$0:Lcom/gen5w/launcher/ipc/SwitcherClient$3;

    iget-object v0, v0, Lcom/gen5w/launcher/ipc/SwitcherClient$3;->val$callback:Lcom/gen5w/launcher/ipc/SwitcherClient$SimpleCallback;

    const-string v1, "Busy: too many commands queued"

    const/4 v2, 0x0

    invoke-interface {v0, v2, v1}, Lcom/gen5w/launcher/ipc/SwitcherClient$SimpleCallback;->onResult(ZLjava/lang/String;)V

    return-void
.end method

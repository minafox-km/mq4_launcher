.class Lcom/gen5w/launcher/ipc/SwitcherClient$2$2;
.super Ljava/lang/Object;
.source "SwitcherClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/ipc/SwitcherClient$2;->onRejected()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/ipc/SwitcherClient$2;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/ipc/SwitcherClient$2;)V
    .registers 2

    .line 207
    iput-object p1, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$2$2;->this$0:Lcom/gen5w/launcher/ipc/SwitcherClient$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 210
    new-instance v0, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;

    invoke-direct {v0}, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;-><init>()V

    const/4 v1, 0x0

    .line 211
    iput-boolean v1, v0, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->ok:Z

    const-string v1, "Command queue busy"

    .line 212
    iput-object v1, v0, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->message:Ljava/lang/String;

    .line 213
    iget-object v1, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$2$2;->this$0:Lcom/gen5w/launcher/ipc/SwitcherClient$2;

    iget-object v1, v1, Lcom/gen5w/launcher/ipc/SwitcherClient$2;->val$callback:Lcom/gen5w/launcher/ipc/SwitcherClient$Callback;

    invoke-interface {v1, v0}, Lcom/gen5w/launcher/ipc/SwitcherClient$Callback;->onResult(Lcom/gen5w/launcher/ipc/SwitcherClient$Status;)V

    return-void
.end method

.class Lcom/gen5w/launcher/ipc/SwitcherClient$2$1;
.super Ljava/lang/Object;
.source "SwitcherClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/ipc/SwitcherClient$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/ipc/SwitcherClient$2;

.field final synthetic val$st:Lcom/gen5w/launcher/ipc/SwitcherClient$Status;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/ipc/SwitcherClient$2;Lcom/gen5w/launcher/ipc/SwitcherClient$Status;)V
    .registers 3

    .line 187
    iput-object p1, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$2$1;->this$0:Lcom/gen5w/launcher/ipc/SwitcherClient$2;

    iput-object p2, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$2$1;->val$st:Lcom/gen5w/launcher/ipc/SwitcherClient$Status;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 190
    iget-object v0, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$2$1;->this$0:Lcom/gen5w/launcher/ipc/SwitcherClient$2;

    iget-object v0, v0, Lcom/gen5w/launcher/ipc/SwitcherClient$2;->val$callback:Lcom/gen5w/launcher/ipc/SwitcherClient$Callback;

    iget-object v1, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$2$1;->val$st:Lcom/gen5w/launcher/ipc/SwitcherClient$Status;

    invoke-interface {v0, v1}, Lcom/gen5w/launcher/ipc/SwitcherClient$Callback;->onResult(Lcom/gen5w/launcher/ipc/SwitcherClient$Status;)V

    return-void
.end method

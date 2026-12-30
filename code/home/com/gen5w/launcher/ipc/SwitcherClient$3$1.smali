.class Lcom/gen5w/launcher/ipc/SwitcherClient$3$1;
.super Ljava/lang/Object;
.source "SwitcherClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/ipc/SwitcherClient$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/ipc/SwitcherClient$3;

.field final synthetic val$fMsg:Ljava/lang/String;

.field final synthetic val$fOk:Z


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/ipc/SwitcherClient$3;ZLjava/lang/String;)V
    .registers 4

    .line 263
    iput-object p1, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$3$1;->this$0:Lcom/gen5w/launcher/ipc/SwitcherClient$3;

    iput-boolean p2, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$3$1;->val$fOk:Z

    iput-object p3, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$3$1;->val$fMsg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 266
    iget-object v0, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$3$1;->this$0:Lcom/gen5w/launcher/ipc/SwitcherClient$3;

    iget-object v0, v0, Lcom/gen5w/launcher/ipc/SwitcherClient$3;->val$callback:Lcom/gen5w/launcher/ipc/SwitcherClient$SimpleCallback;

    iget-boolean v1, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$3$1;->val$fOk:Z

    iget-object v2, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$3$1;->val$fMsg:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Lcom/gen5w/launcher/ipc/SwitcherClient$SimpleCallback;->onResult(ZLjava/lang/String;)V

    return-void
.end method

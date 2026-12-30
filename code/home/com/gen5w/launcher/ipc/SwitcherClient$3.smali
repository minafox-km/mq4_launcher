.class Lcom/gen5w/launcher/ipc/SwitcherClient$3;
.super Ljava/lang/Object;
.source "SwitcherClient.java"

# interfaces
.implements Lcom/gen5w/launcher/ipc/SwitcherClient$RejectAwareTask;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/ipc/SwitcherClient;->sendSimpleWireAsync(Ljava/lang/String;ILcom/gen5w/launcher/ipc/SwitcherClient$SimpleCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$callback:Lcom/gen5w/launcher/ipc/SwitcherClient$SimpleCallback;

.field final synthetic val$timeoutMs:I

.field final synthetic val$wire:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;ILcom/gen5w/launcher/ipc/SwitcherClient$SimpleCallback;)V
    .registers 4

    .line 247
    iput-object p1, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$3;->val$wire:Ljava/lang/String;

    iput p2, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$3;->val$timeoutMs:I

    iput-object p3, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$3;->val$callback:Lcom/gen5w/launcher/ipc/SwitcherClient$SimpleCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRejected()V
    .registers 3

    .line 274
    iget-object v0, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$3;->val$callback:Lcom/gen5w/launcher/ipc/SwitcherClient$SimpleCallback;

    if-eqz v0, :cond_10

    .line 275
    # getter for: Lcom/gen5w/launcher/ipc/SwitcherClient;->MAIN:Landroid/os/Handler;
    invoke-static {}, Lcom/gen5w/launcher/ipc/SwitcherClient;->access$000()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/gen5w/launcher/ipc/SwitcherClient$3$2;

    invoke-direct {v1, p0}, Lcom/gen5w/launcher/ipc/SwitcherClient$3$2;-><init>(Lcom/gen5w/launcher/ipc/SwitcherClient$3;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_10
    return-void
.end method

.method public run()V
    .registers 6

    const/4 v0, 0x0

    .line 253
    :try_start_1
    iget-object v1, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$3;->val$wire:Ljava/lang/String;

    iget v2, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$3;->val$timeoutMs:I

    # invokes: Lcom/gen5w/launcher/ipc/SwitcherClient;->sendRawCommandBlocking(Ljava/lang/String;I)Ljava/lang/String;
    invoke-static {v1, v2}, Lcom/gen5w/launcher/ipc/SwitcherClient;->access$200(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    .line 254
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v1, "ok"

    .line 255
    invoke-virtual {v2, v1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1
    :try_end_14
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_14} :catch_2a

    :try_start_14
    const-string v0, "message"

    if-eqz v1, :cond_1b

    const-string v3, "ok"

    goto :goto_1d

    :cond_1b
    const-string v3, "failed"

    .line 256
    :goto_1d
    invoke-virtual {v2, v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_21
    .catch Ljava/lang/Throwable; {:try_start_14 .. :try_end_21} :catch_25

    move v4, v1

    move-object v1, v0

    move v0, v4

    goto :goto_40

    :catch_25
    move-exception v0

    move v4, v1

    move-object v1, v0

    move v0, v4

    goto :goto_2b

    :catch_2a
    move-exception v1

    .line 258
    :goto_2b
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "IPC error: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 262
    :goto_40
    iget-object v2, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$3;->val$callback:Lcom/gen5w/launcher/ipc/SwitcherClient$SimpleCallback;

    if-eqz v2, :cond_50

    .line 263
    # getter for: Lcom/gen5w/launcher/ipc/SwitcherClient;->MAIN:Landroid/os/Handler;
    invoke-static {}, Lcom/gen5w/launcher/ipc/SwitcherClient;->access$000()Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lcom/gen5w/launcher/ipc/SwitcherClient$3$1;

    invoke-direct {v3, p0, v0, v1}, Lcom/gen5w/launcher/ipc/SwitcherClient$3$1;-><init>(Lcom/gen5w/launcher/ipc/SwitcherClient$3;ZLjava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_50
    return-void
.end method

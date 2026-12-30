.class Lcom/gen5w/launcher/ipc/CarPlayFix$2;
.super Ljava/lang/Thread;
.source "CarPlayFix.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/ipc/CarPlayFix;->sendToggle()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$r:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 3

    .prologue
    .line 97
    iput-object p2, p0, Lcom/gen5w/launcher/ipc/CarPlayFix$2;->val$r:Ljava/lang/Object;

    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 100
    :try_start_2
    iget-object v2, p0, Lcom/gen5w/launcher/ipc/CarPlayFix$2;->val$r:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "sendCommand"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v4, v5

    const/4 v5, 0x1

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v4, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    iget-object v3, p0, Lcom/gen5w/launcher/ipc/CarPlayFix$2;->val$r:Ljava/lang/Object;

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    const/4 v6, 0x3

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v5

    const/4 v5, 0x1

    const/4 v6, 0x0

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 101
    sget-boolean v2, Lcom/gen5w/launcher/ipc/CarPlayFix;->carplayPlaying:Z

    if-nez v2, :cond_3a

    :goto_37
    sput-boolean v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->carplayPlaying:Z
    :try_end_39
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_39} :catch_3c

    .line 105
    :goto_39
    return-void

    :cond_3a
    move v0, v1

    .line 101
    goto :goto_37

    .line 102
    :catch_3c
    move-exception v0

    .line 103
    const/4 v0, 0x0

    # setter for: Lcom/gen5w/launcher/ipc/CarPlayFix;->remote:Ljava/lang/Object;
    invoke-static {v0}, Lcom/gen5w/launcher/ipc/CarPlayFix;->access$002(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_39
.end method

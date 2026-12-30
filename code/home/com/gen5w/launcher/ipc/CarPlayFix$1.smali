.class Lcom/gen5w/launcher/ipc/CarPlayFix$1;
.super Ljava/lang/Object;
.source "CarPlayFix.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/ipc/CarPlayFix;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 10

    .prologue
    const/4 v6, 0x0

    const/4 v5, 0x0

    .line 56
    :try_start_2
    const-string v0, "com.hkmc.remote.media.IRemoteCarPlayService$Stub"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 57
    const-string v1, "asInterface"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const/4 v3, 0x0

    const-class v4, Landroid/os/IBinder;

    aput-object v4, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p2, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    # setter for: Lcom/gen5w/launcher/ipc/CarPlayFix;->remote:Ljava/lang/Object;
    invoke-static {v0}, Lcom/gen5w/launcher/ipc/CarPlayFix;->access$002(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_24
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_24} :catch_34

    .line 61
    :goto_24
    # setter for: Lcom/gen5w/launcher/ipc/CarPlayFix;->binding:Z
    invoke-static {v5}, Lcom/gen5w/launcher/ipc/CarPlayFix;->access$102(Z)Z

    .line 62
    invoke-static {}, Lcom/gen5w/launcher/ipc/CarPlayFix;->wanted()Z

    move-result v0

    if-eqz v0, :cond_33

    .line 64
    # invokes: Lcom/gen5w/launcher/ipc/CarPlayFix;->sendToggle()V
    invoke-static {}, Lcom/gen5w/launcher/ipc/CarPlayFix;->access$300()V

    .line 66
    :cond_33
    return-void

    .line 58
    :catch_34
    move-exception v0

    .line 59
    # setter for: Lcom/gen5w/launcher/ipc/CarPlayFix;->remote:Ljava/lang/Object;
    invoke-static {v6}, Lcom/gen5w/launcher/ipc/CarPlayFix;->access$002(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_24
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .registers 3

    .prologue
    .line 69
    const/4 v0, 0x0

    # setter for: Lcom/gen5w/launcher/ipc/CarPlayFix;->remote:Ljava/lang/Object;
    invoke-static {v0}, Lcom/gen5w/launcher/ipc/CarPlayFix;->access$002(Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    const/4 v0, 0x0

    # setter for: Lcom/gen5w/launcher/ipc/CarPlayFix;->binding:Z
    invoke-static {v0}, Lcom/gen5w/launcher/ipc/CarPlayFix;->access$102(Z)Z

    .line 71
    return-void
.end method

.class Lcom/gen5w/launcher/render/KmName$2;
.super Ljava/lang/Object;
.source "KmName.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/KmName;->ask(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 8

    .prologue
    .line 78
    # getter for: Lcom/gen5w/launcher/render/KmName;->link:Landroid/content/ServiceConnection;
    invoke-static {}, Lcom/gen5w/launcher/render/KmName;->access$000()Landroid/content/ServiceConnection;

    move-result-object v0

    if-eq v0, p0, :cond_7

    .line 91
    :goto_6
    return-void

    .line 82
    :cond_7
    :try_start_7
    sget-object v0, Lcom/gen5w/launcher/render/KmName;->library:Ljava/lang/ClassLoader;

    if-nez v0, :cond_18

    .line 83
    new-instance v0, Ldalvik/system/PathClassLoader;

    const-string v1, "/system/framework/com.tcc.iap2.jar"

    invoke-static {}, Ljava/lang/ClassLoader;->getSystemClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ldalvik/system/PathClassLoader;-><init>(Ljava/lang/String;Ljava/lang/ClassLoader;)V

    sput-object v0, Lcom/gen5w/launcher/render/KmName;->library:Ljava/lang/ClassLoader;

    .line 85
    :cond_18
    sget-object v0, Lcom/gen5w/launcher/render/KmName;->library:Ljava/lang/ClassLoader;

    const-string v1, "com.tcc.iap2.IIap2Service$Stub"

    invoke-virtual {v0, v1}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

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

    # setter for: Lcom/gen5w/launcher/render/KmName;->server:Ljava/lang/Object;
    invoke-static {v0}, Lcom/gen5w/launcher/render/KmName;->access$102(Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    const/4 v0, 0x1

    # setter for: Lcom/gen5w/launcher/render/KmName;->asked:Z
    invoke-static {v0}, Lcom/gen5w/launcher/render/KmName;->access$202(Z)Z

    .line 87
    const-string v0, "Iap2SvcTelephonyStartCallState"

    # getter for: Lcom/gen5w/launcher/render/KmName;->server:Ljava/lang/Object;
    invoke-static {}, Lcom/gen5w/launcher/render/KmName;->access$100()Ljava/lang/Object;

    move-result-object v1

    # invokes: Lcom/gen5w/launcher/render/KmName;->call(Ljava/lang/String;Ljava/lang/Object;)V
    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/KmName;->access$300(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_49
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_49} :catch_4a

    goto :goto_6

    .line 88
    :catch_4a
    move-exception v0

    .line 89
    const-string v1, "KmName"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ask: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_6
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .registers 3

    .prologue
    .line 95
    const/4 v0, 0x0

    # setter for: Lcom/gen5w/launcher/render/KmName;->server:Ljava/lang/Object;
    invoke-static {v0}, Lcom/gen5w/launcher/render/KmName;->access$102(Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    return-void
.end method

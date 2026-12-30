.class Lcom/gen5w/launcher/action/AppLauncher$5;
.super Ljava/lang/Object;
.source "AppLauncher.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/action/AppLauncher;->launchNemesisEntry(Landroid/content/Context;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$main:Landroid/os/Handler;


# direct methods
.method constructor <init>(Landroid/os/Handler;Landroid/content/Context;)V
    .registers 3

    .line 364
    iput-object p1, p0, Lcom/gen5w/launcher/action/AppLauncher$5;->val$main:Landroid/os/Handler;

    iput-object p2, p0, Lcom/gen5w/launcher/action/AppLauncher$5;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 367
    invoke-static {}, Lcom/gen5w/launcher/ipc/SwitcherClient;->fetchHmgApiLauncherEntriesBlocking()Ljava/util/List;

    move-result-object v0

    .line 368
    iget-object v1, p0, Lcom/gen5w/launcher/action/AppLauncher$5;->val$main:Landroid/os/Handler;

    new-instance v2, Lcom/gen5w/launcher/action/AppLauncher$5$1;

    invoke-direct {v2, p0, v0}, Lcom/gen5w/launcher/action/AppLauncher$5$1;-><init>(Lcom/gen5w/launcher/action/AppLauncher$5;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

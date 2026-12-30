.class Lcom/gen5w/launcher/action/AppLauncher$5$1;
.super Ljava/lang/Object;
.source "AppLauncher.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/action/AppLauncher$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/action/AppLauncher$5;

.field final synthetic val$mods:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/action/AppLauncher$5;Ljava/util/List;)V
    .registers 3

    .line 368
    iput-object p1, p0, Lcom/gen5w/launcher/action/AppLauncher$5$1;->this$0:Lcom/gen5w/launcher/action/AppLauncher$5;

    iput-object p2, p0, Lcom/gen5w/launcher/action/AppLauncher$5$1;->val$mods:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    .line 371
    iget-object v0, p0, Lcom/gen5w/launcher/action/AppLauncher$5$1;->val$mods:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_61

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;

    .line 372
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, v1, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->modId:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v1, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->packageName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v1, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->className:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v1, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->title:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "nemesis"

    .line 373
    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 374
    iget-object v2, p0, Lcom/gen5w/launcher/action/AppLauncher$5$1;->this$0:Lcom/gen5w/launcher/action/AppLauncher$5;

    iget-object v3, v2, Lcom/gen5w/launcher/action/AppLauncher$5;->val$context:Landroid/content/Context;

    iget-object v4, v1, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->packageName:Ljava/lang/String;

    iget-object v5, v1, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->className:Ljava/lang/String;

    const-string v6, ""

    const-string v7, ""

    const-string v8, ""

    invoke-static/range {v3 .. v8}, Lcom/gen5w/launcher/action/AppLauncher;->launchComponentOrPackage(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    return-void

    .line 379
    :cond_61
    iget-object v0, p0, Lcom/gen5w/launcher/action/AppLauncher$5$1;->this$0:Lcom/gen5w/launcher/action/AppLauncher$5;

    iget-object v0, v0, Lcom/gen5w/launcher/action/AppLauncher$5;->val$context:Landroid/content/Context;

    const-string v1, "NEMESIS Manager shortcut is not installed on this car"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

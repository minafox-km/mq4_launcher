.class Lcom/gen5w/launcher/action/AppLauncher$2;
.super Ljava/lang/Object;
.source "AppLauncher.java"

# interfaces
.implements Lcom/gen5w/launcher/ipc/SwitcherClient$SimpleCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/action/AppLauncher;->sendCarCommand(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 285
    iput-object p1, p0, Lcom/gen5w/launcher/action/AppLauncher$2;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(ZLjava/lang/String;)V
    .registers 4

    if-nez p1, :cond_14

    if-eqz p2, :cond_14

    .line 288
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_14

    .line 289
    iget-object p1, p0, Lcom/gen5w/launcher/action/AppLauncher$2;->val$context:Landroid/content/Context;

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_14
    return-void
.end method

.class Lcom/gen5w/launcher/MainActivity$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/MainActivity;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/MainActivity;)V
    .registers 2

    .line 103
    iput-object p1, p0, Lcom/gen5w/launcher/MainActivity$1;->this$0:Lcom/gen5w/launcher/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 106
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$1;->this$0:Lcom/gen5w/launcher/MainActivity;

    const/4 v1, 0x0

    # setter for: Lcom/gen5w/launcher/MainActivity;->engineAwaitingReply:Z
    invoke-static {v0, v1}, Lcom/gen5w/launcher/MainActivity;->access$002(Lcom/gen5w/launcher/MainActivity;Z)Z

    .line 107
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$1;->this$0:Lcom/gen5w/launcher/MainActivity;

    const-string v2, "\uc0ac\uc774\ub4dc \ub7f0\ucc98\uac00 \ud544\uc694\ud574\uc694"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

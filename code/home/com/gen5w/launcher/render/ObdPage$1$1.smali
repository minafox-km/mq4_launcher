.class Lcom/gen5w/launcher/render/ObdPage$1$1;
.super Ljava/lang/Object;
.source "ObdPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/ObdPage$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/render/ObdPage$1;

.field final synthetic val$v:Lcom/gen5w/launcher/render/ObdPage;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/ObdPage$1;Lcom/gen5w/launcher/render/ObdPage;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 369
    iput-object p1, p0, Lcom/gen5w/launcher/render/ObdPage$1$1;->this$0:Lcom/gen5w/launcher/render/ObdPage$1;

    iput-object p2, p0, Lcom/gen5w/launcher/render/ObdPage$1$1;->val$v:Lcom/gen5w/launcher/render/ObdPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 371
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$1$1;->val$v:Lcom/gen5w/launcher/render/ObdPage;

    # getter for: Lcom/gen5w/launcher/render/ObdPage;->choosing:I
    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->access$700(Lcom/gen5w/launcher/render/ObdPage;)I

    move-result v0

    if-gez v0, :cond_15

    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$1$1;->val$v:Lcom/gen5w/launcher/render/ObdPage;

    # getter for: Lcom/gen5w/launcher/render/ObdPage;->viewing:Z
    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->access$800(Lcom/gen5w/launcher/render/ObdPage;)Z

    move-result v0

    if-nez v0, :cond_15

    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$1$1;->val$v:Lcom/gen5w/launcher/render/ObdPage;

    # invokes: Lcom/gen5w/launcher/render/ObdPage;->layer()V
    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->access$900(Lcom/gen5w/launcher/render/ObdPage;)V

    .line 372
    :cond_15
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$1$1;->val$v:Lcom/gen5w/launcher/render/ObdPage;

    # invokes: Lcom/gen5w/launcher/render/ObdPage;->checking()Z
    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->access$1000(Lcom/gen5w/launcher/render/ObdPage;)Z

    move-result v0

    if-nez v0, :cond_46

    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$1$1;->val$v:Lcom/gen5w/launcher/render/ObdPage;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/ObdPage;->getContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$1$1;->this$0:Lcom/gen5w/launcher/render/ObdPage$1;

    iget-boolean v0, v0, Lcom/gen5w/launcher/render/ObdPage$1;->val$clear:Z

    if-eqz v0, :cond_47

    const-string v0, "\uace0\uc7a5\ucf54\ub4dc \uc9c0\uc6b0\uae30\uac00"

    :goto_30
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \ub05d\ub0ac\uc5b4\uc694. \uba54\ub274\uc758 \ucc28\ub7c9 \uc810\uac80\uc744 \ub204\ub974\uba74 \uacb0\uacfc\uac00 \ub098\uc640\uc694"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    invoke-static {v1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 373
    :cond_46
    return-void

    .line 372
    :cond_47
    const-string v0, "\ucc28\ub7c9 \uc810\uac80\uc774"

    goto :goto_30
.end method

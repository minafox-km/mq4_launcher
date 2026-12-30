.class Lcom/gen5w/launcher/render/ObdPage$1;
.super Ljava/lang/Thread;
.source "ObdPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/ObdPage;->check(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$clear:Z


# direct methods
.method constructor <init>(Ljava/lang/String;Z)V
    .registers 3

    .prologue
    .line 360
    iput-boolean p2, p0, Lcom/gen5w/launcher/render/ObdPage$1;->val$clear:Z

    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    const/4 v3, 0x1

    .line 362
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage$1;->val$clear:Z

    # invokes: Lcom/gen5w/launcher/render/ObdPage;->follow(Z)[Ljava/lang/String;
    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->access$000(Z)[Ljava/lang/String;

    move-result-object v0

    .line 363
    aget-object v1, v0, v3

    # setter for: Lcom/gen5w/launcher/render/ObdPage;->words:Ljava/lang/String;
    invoke-static {v1}, Lcom/gen5w/launcher/render/ObdPage;->access$102(Ljava/lang/String;)Ljava/lang/String;

    .line 364
    const-string v1, "2"

    const/4 v2, 0x0

    aget-object v0, v0, v2

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_47

    const/4 v0, 0x2

    :goto_18
    # setter for: Lcom/gen5w/launcher/render/ObdPage;->phase:I
    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->access$202(I)I

    .line 365
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    # setter for: Lcom/gen5w/launcher/render/ObdPage;->doneAt:J
    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/ObdPage;->access$302(J)J

    .line 366
    const/4 v0, -0x1

    # setter for: Lcom/gen5w/launcher/render/ObdPage;->asked:I
    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->access$402(I)I

    .line 367
    # setter for: Lcom/gen5w/launcher/render/ObdPage;->window:Z
    invoke-static {v3}, Lcom/gen5w/launcher/render/ObdPage;->access$502(Z)Z

    .line 368
    # getter for: Lcom/gen5w/launcher/render/ObdPage;->last:Ljava/lang/ref/WeakReference;
    invoke-static {}, Lcom/gen5w/launcher/render/ObdPage;->access$600()Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gen5w/launcher/render/ObdPage;

    .line 369
    if-eqz v0, :cond_46

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lcom/gen5w/launcher/render/ObdPage$1$1;

    invoke-direct {v2, p0, v0}, Lcom/gen5w/launcher/render/ObdPage$1$1;-><init>(Lcom/gen5w/launcher/render/ObdPage$1;Lcom/gen5w/launcher/render/ObdPage;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 375
    :cond_46
    return-void

    .line 364
    :cond_47
    const/4 v0, 0x3

    goto :goto_18
.end method

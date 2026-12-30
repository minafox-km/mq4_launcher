.class Lcom/gen5w/launcher/render/KmFrom$1;
.super Ljava/lang/Object;
.source "KmFrom.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/KmFrom;->look(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$of:I

.field final synthetic val$step:I


# direct methods
.method constructor <init>(II)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 64
    iput p1, p0, Lcom/gen5w/launcher/render/KmFrom$1;->val$of:I

    iput p2, p0, Lcom/gen5w/launcher/render/KmFrom$1;->val$step:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    .prologue
    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v0, 0x0

    .line 67
    iget v1, p0, Lcom/gen5w/launcher/render/KmFrom$1;->val$of:I

    # getter for: Lcom/gen5w/launcher/render/KmFrom;->turn:I
    invoke-static {}, Lcom/gen5w/launcher/render/KmFrom;->access$000()I

    move-result v2

    if-ne v1, v2, :cond_11

    # getter for: Lcom/gen5w/launcher/render/KmFrom;->kept:Landroid/os/Bundle;
    invoke-static {}, Lcom/gen5w/launcher/render/KmFrom;->access$100()Landroid/os/Bundle;

    move-result-object v1

    if-nez v1, :cond_12

    .line 90
    :cond_11
    :goto_11
    return-void

    .line 70
    :cond_12
    # invokes: Lcom/gen5w/launcher/render/KmFrom;->mode()I
    invoke-static {}, Lcom/gen5w/launcher/render/KmFrom;->access$200()I

    move-result v1

    .line 71
    const/16 v2, 0x73

    if-eq v1, v2, :cond_1e

    const/16 v2, 0x74

    if-ne v1, v2, :cond_33

    .line 72
    :cond_1e
    iget v0, p0, Lcom/gen5w/launcher/render/KmFrom$1;->val$step:I

    add-int/lit8 v0, v0, 0x1

    # getter for: Lcom/gen5w/launcher/render/KmFrom;->AGAIN:[J
    invoke-static {}, Lcom/gen5w/launcher/render/KmFrom;->access$300()[J

    move-result-object v1

    array-length v1, v1

    if-ge v0, v1, :cond_11

    .line 73
    iget v0, p0, Lcom/gen5w/launcher/render/KmFrom$1;->val$step:I

    add-int/lit8 v0, v0, 0x1

    iget v1, p0, Lcom/gen5w/launcher/render/KmFrom$1;->val$of:I

    # invokes: Lcom/gen5w/launcher/render/KmFrom;->look(II)V
    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/KmFrom;->access$400(II)V

    goto :goto_11

    .line 77
    :cond_33
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.hkmc.audio.btaudio.widgetupdate"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 78
    # getter for: Lcom/gen5w/launcher/render/KmFrom;->kept:Landroid/os/Bundle;
    invoke-static {}, Lcom/gen5w/launcher/render/KmFrom;->access$100()Landroid/os/Bundle;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 79
    # setter for: Lcom/gen5w/launcher/render/KmFrom;->kept:Landroid/os/Bundle;
    invoke-static {v3}, Lcom/gen5w/launcher/render/KmFrom;->access$102(Landroid/os/Bundle;)Landroid/os/Bundle;

    .line 80
    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "com.gen5w.launcher.ipc.MediaInfoStore"

    aput-object v3, v2, v0

    const-string v3, "com.mq4.sidewidget.MediaFeed"

    aput-object v3, v2, v4

    array-length v3, v2

    :goto_50
    if-ge v0, v3, :cond_11

    aget-object v4, v2, v0

    .line 82
    :try_start_54
    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    const-string v5, "handle"

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/Class;

    const/4 v7, 0x0

    const-class v8, Landroid/content/Intent;

    aput-object v8, v6, v7

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 83
    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 84
    const/4 v5, 0x0

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/Object;

    const/4 v7, 0x0

    aput-object v1, v6, v7

    invoke-virtual {v4, v5, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_74
    .catch Ljava/lang/Throwable; {:try_start_54 .. :try_end_74} :catch_75

    goto :goto_11

    .line 86
    :catch_75
    move-exception v4

    .line 80
    add-int/lit8 v0, v0, 0x1

    goto :goto_50
.end method

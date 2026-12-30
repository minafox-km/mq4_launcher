.class Lcom/gen5w/launcher/render/KmPan$1;
.super Ljava/lang/Thread;
.source "KmPan.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/KmPan;->set(Landroid/content/Context;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$mine:I

.field final synthetic val$on:Z


# direct methods
.method constructor <init>(Ljava/lang/String;ILandroid/content/Context;Z)V
    .registers 5

    .prologue
    .line 54
    iput p2, p0, Lcom/gen5w/launcher/render/KmPan$1;->val$mine:I

    iput-object p3, p0, Lcom/gen5w/launcher/render/KmPan$1;->val$app:Landroid/content/Context;

    iput-boolean p4, p0, Lcom/gen5w/launcher/render/KmPan$1;->val$on:Z

    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 57
    # invokes: Lcom/gen5w/launcher/render/KmPan;->ask()Ljava/lang/String;
    invoke-static {}, Lcom/gen5w/launcher/render/KmPan;->access$000()Ljava/lang/String;

    move-result-object v0

    .line 58
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lcom/gen5w/launcher/render/KmPan$1$1;

    invoke-direct {v2, p0, v0}, Lcom/gen5w/launcher/render/KmPan$1$1;-><init>(Lcom/gen5w/launcher/render/KmPan$1;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 67
    return-void
.end method

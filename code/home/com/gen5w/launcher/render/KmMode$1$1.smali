.class Lcom/gen5w/launcher/render/KmMode$1$1;
.super Ljava/lang/Object;
.source "KmMode.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/KmMode$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/render/KmMode$1;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/KmMode$1;)V
    .registers 2

    .prologue
    .line 68
    iput-object p1, p0, Lcom/gen5w/launcher/render/KmMode$1$1;->this$0:Lcom/gen5w/launcher/render/KmMode$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 71
    # getter for: Lcom/gen5w/launcher/render/KmMode;->host:Ljava/lang/ref/WeakReference;
    invoke-static {}, Lcom/gen5w/launcher/render/KmMode;->access$000()Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 72
    if-eqz v0, :cond_10

    .line 73
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/KmMode;->apply(Landroid/app/Activity;Ljava/lang/String;)V

    .line 75
    :cond_10
    return-void
.end method

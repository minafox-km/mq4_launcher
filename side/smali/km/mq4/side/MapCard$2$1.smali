.class Lkm/mq4/side/MapCard$2$1;
.super Ljava/lang/Object;
.source "MapCard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkm/mq4/side/MapCard$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lkm/mq4/side/MapCard$2;


# direct methods
.method constructor <init>(Lkm/mq4/side/MapCard$2;)V
    .registers 2

    .prologue
    .line 108
    iput-object p1, p0, Lkm/mq4/side/MapCard$2$1;->this$1:Lkm/mq4/side/MapCard$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 110
    :try_start_0
    iget-object v0, p0, Lkm/mq4/side/MapCard$2$1;->this$1:Lkm/mq4/side/MapCard$2;

    iget-object v0, v0, Lkm/mq4/side/MapCard$2;->val$app:Landroid/content/Context;

    iget-object v1, p0, Lkm/mq4/side/MapCard$2$1;->this$1:Lkm/mq4/side/MapCard$2;

    iget-object v1, v1, Lkm/mq4/side/MapCard$2;->this$0:Lkm/mq4/side/MapCard;

    # getter for: Lkm/mq4/side/MapCard;->link:Landroid/content/ServiceConnection;
    invoke-static {v1}, Lkm/mq4/side/MapCard;->access$100(Lkm/mq4/side/MapCard;)Landroid/content/ServiceConnection;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_f
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_f} :catch_10

    .line 111
    :goto_f
    return-void

    .line 110
    :catch_10
    move-exception v0

    goto :goto_f
.end method

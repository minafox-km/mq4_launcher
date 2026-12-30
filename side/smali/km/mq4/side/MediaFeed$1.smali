.class Lkm/mq4/side/MediaFeed$1;
.super Landroid/content/BroadcastReceiver;
.source "MediaFeed.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkm/mq4/side/MediaFeed;->start(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 74
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .prologue
    .line 77
    :try_start_0
    # invokes: Lkm/mq4/side/MediaFeed;->handle(Landroid/content/Intent;)V
    invoke-static {p2}, Lkm/mq4/side/MediaFeed;->access$000(Landroid/content/Intent;)V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_4

    .line 80
    :goto_3
    return-void

    .line 78
    :catch_4
    move-exception v0

    goto :goto_3
.end method

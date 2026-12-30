.class Lkm/mq4/side/MediaFeed$3;
.super Ljava/lang/Thread;
.source "MediaFeed.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkm/mq4/side/MediaFeed;->playPause()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 308
    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 309
    const-string v0, "volume_mute_toggle"

    const-string v1, ""

    invoke-static {v0, v1}, Lkm/mq4/side/HomeCar;->command(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

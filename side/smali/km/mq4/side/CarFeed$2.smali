.class Lkm/mq4/side/CarFeed$2;
.super Ljava/lang/Thread;
.source "CarFeed.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkm/mq4/side/CarFeed;->threads()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 84
    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 1

    .prologue
    .line 85
    # invokes: Lkm/mq4/side/CarFeed;->values()V
    invoke-static {}, Lkm/mq4/side/CarFeed;->access$100()V

    return-void
.end method

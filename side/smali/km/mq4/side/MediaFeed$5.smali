.class Lkm/mq4/side/MediaFeed$5;
.super Ljava/lang/Thread;
.source "MediaFeed.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkm/mq4/side/MediaFeed;->send(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cmd:I

.field final synthetic val$r:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/Object;I)V
    .registers 4

    .prologue
    .line 366
    iput-object p2, p0, Lkm/mq4/side/MediaFeed$5;->val$r:Ljava/lang/Object;

    iput p3, p0, Lkm/mq4/side/MediaFeed$5;->val$cmd:I

    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .prologue
    .line 369
    :try_start_0
    iget-object v0, p0, Lkm/mq4/side/MediaFeed$5;->val$r:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "sendCommand"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Class;

    const/4 v3, 0x0

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v2, v3

    const/4 v3, 0x1

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v1, p0, Lkm/mq4/side/MediaFeed$5;->val$r:Ljava/lang/Object;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    iget v4, p0, Lkm/mq4/side/MediaFeed$5;->val$cmd:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_32
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_32} :catch_33

    .line 373
    :goto_32
    return-void

    .line 370
    :catch_33
    move-exception v0

    .line 371
    const/4 v0, 0x0

    # setter for: Lkm/mq4/side/MediaFeed;->remote:Ljava/lang/Object;
    invoke-static {v0}, Lkm/mq4/side/MediaFeed;->access$302(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_32
.end method

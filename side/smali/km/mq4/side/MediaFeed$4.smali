.class Lkm/mq4/side/MediaFeed$4;
.super Ljava/lang/Object;
.source "MediaFeed.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkm/mq4/side/MediaFeed;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 324
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 10

    .prologue
    const/4 v6, 0x0

    const/4 v5, 0x0

    .line 327
    :try_start_2
    const-string v0, "com.hkmc.remote.media.IRemoteCarPlayService$Stub"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 328
    const-string v1, "asInterface"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const/4 v3, 0x0

    const-class v4, Landroid/os/IBinder;

    aput-object v4, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p2, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    # setter for: Lkm/mq4/side/MediaFeed;->remote:Ljava/lang/Object;
    invoke-static {v0}, Lkm/mq4/side/MediaFeed;->access$302(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_24
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_24} :catch_34

    .line 332
    :goto_24
    # setter for: Lkm/mq4/side/MediaFeed;->binding:Z
    invoke-static {v5}, Lkm/mq4/side/MediaFeed;->access$402(Z)Z

    .line 333
    # getter for: Lkm/mq4/side/MediaFeed;->pending:I
    invoke-static {}, Lkm/mq4/side/MediaFeed;->access$500()I

    move-result v0

    .line 334
    # setter for: Lkm/mq4/side/MediaFeed;->pending:I
    invoke-static {v5}, Lkm/mq4/side/MediaFeed;->access$502(I)I

    .line 335
    if-eqz v0, :cond_33

    # invokes: Lkm/mq4/side/MediaFeed;->send(I)V
    invoke-static {v0}, Lkm/mq4/side/MediaFeed;->access$600(I)V

    .line 336
    :cond_33
    return-void

    .line 329
    :catch_34
    move-exception v0

    .line 330
    # setter for: Lkm/mq4/side/MediaFeed;->remote:Ljava/lang/Object;
    invoke-static {v6}, Lkm/mq4/side/MediaFeed;->access$302(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_24
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .registers 3

    .prologue
    .line 339
    const/4 v0, 0x0

    # setter for: Lkm/mq4/side/MediaFeed;->remote:Ljava/lang/Object;
    invoke-static {v0}, Lkm/mq4/side/MediaFeed;->access$302(Ljava/lang/Object;)Ljava/lang/Object;

    .line 340
    const/4 v0, 0x0

    # setter for: Lkm/mq4/side/MediaFeed;->binding:Z
    invoke-static {v0}, Lkm/mq4/side/MediaFeed;->access$402(Z)Z

    .line 341
    return-void
.end method

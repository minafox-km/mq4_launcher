.class Lkm/mq4/side/DialPage$Clock$1;
.super Ljava/lang/Object;
.source "DialPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkm/mq4/side/DialPage$Clock;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkm/mq4/side/DialPage$Clock;


# direct methods
.method constructor <init>(Lkm/mq4/side/DialPage$Clock;)V
    .registers 2

    .prologue
    .line 211
    iput-object p1, p0, Lkm/mq4/side/DialPage$Clock$1;->this$0:Lkm/mq4/side/DialPage$Clock;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .prologue
    const-wide/16 v4, 0xc8

    .line 213
    iget-object v0, p0, Lkm/mq4/side/DialPage$Clock$1;->this$0:Lkm/mq4/side/DialPage$Clock;

    # getter for: Lkm/mq4/side/DialPage$Clock;->on:Z
    invoke-static {v0}, Lkm/mq4/side/DialPage$Clock;->access$200(Lkm/mq4/side/DialPage$Clock;)Z

    move-result v0

    if-nez v0, :cond_b

    .line 216
    :goto_a
    return-void

    .line 214
    :cond_b
    iget-object v0, p0, Lkm/mq4/side/DialPage$Clock$1;->this$0:Lkm/mq4/side/DialPage$Clock;

    invoke-virtual {v0}, Lkm/mq4/side/DialPage$Clock;->invalidate()V

    .line 215
    iget-object v0, p0, Lkm/mq4/side/DialPage$Clock$1;->this$0:Lkm/mq4/side/DialPage$Clock;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    rem-long/2addr v2, v4

    sub-long v2, v4, v2

    invoke-virtual {v0, p0, v2, v3}, Lkm/mq4/side/DialPage$Clock;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_a
.end method

.class Lcom/gen5w/launcher/render/AnalogClock$1;
.super Ljava/lang/Object;
.source "AnalogClock.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/AnalogClock;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/render/AnalogClock;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/AnalogClock;)V
    .registers 2

    .prologue
    .line 156
    iput-object p1, p0, Lcom/gen5w/launcher/render/AnalogClock$1;->this$0:Lcom/gen5w/launcher/render/AnalogClock;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .prologue
    .line 158
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock$1;->this$0:Lcom/gen5w/launcher/render/AnalogClock;

    # getter for: Lcom/gen5w/launcher/render/AnalogClock;->running:Z
    invoke-static {v0}, Lcom/gen5w/launcher/render/AnalogClock;->access$100(Lcom/gen5w/launcher/render/AnalogClock;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 162
    :goto_8
    return-void

    .line 159
    :cond_9
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock$1;->this$0:Lcom/gen5w/launcher/render/AnalogClock;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/AnalogClock;->invalidate()V

    .line 160
    const-wide/16 v0, 0xc8

    .line 161
    iget-object v2, p0, Lcom/gen5w/launcher/render/AnalogClock$1;->this$0:Lcom/gen5w/launcher/render/AnalogClock;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    rem-long/2addr v4, v0

    sub-long/2addr v0, v4

    invoke-virtual {v2, p0, v0, v1}, Lcom/gen5w/launcher/render/AnalogClock;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_8
.end method

.class Lkm/mq4/side/MusicSource$1;
.super Ljava/lang/Object;
.source "MusicSource.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkm/mq4/side/MusicSource;->swipe(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$id:I

.field final synthetic val$to:I


# direct methods
.method constructor <init>(II)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 156
    iput p1, p0, Lkm/mq4/side/MusicSource$1;->val$to:I

    iput p2, p0, Lkm/mq4/side/MusicSource$1;->val$id:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .prologue
    const/4 v5, 0x0

    .line 158
    # invokes: Lkm/mq4/side/MusicSource;->look()V
    invoke-static {}, Lkm/mq4/side/MusicSource;->access$000()V

    .line 159
    iget v0, p0, Lkm/mq4/side/MusicSource$1;->val$to:I

    # getter for: Lkm/mq4/side/MusicSource;->modes:[I
    invoke-static {}, Lkm/mq4/side/MusicSource;->access$100()[I

    move-result-object v1

    # getter for: Lkm/mq4/side/MusicSource;->now:I
    invoke-static {}, Lkm/mq4/side/MusicSource;->access$200()I

    move-result v2

    invoke-static {v0, v1, v2}, Lkm/mq4/side/MusicSource;->modeOf(I[II)I

    move-result v0

    .line 160
    if-eqz v0, :cond_1a

    # invokes: Lkm/mq4/side/MusicSource;->launch(IZ)Z
    invoke-static {v0, v5}, Lkm/mq4/side/MusicSource;->access$300(IZ)Z

    move-result v1

    if-nez v1, :cond_22

    .line 161
    :cond_1a
    iget v0, p0, Lkm/mq4/side/MusicSource$1;->val$id:I

    iget v1, p0, Lkm/mq4/side/MusicSource$1;->val$to:I

    # invokes: Lkm/mq4/side/MusicSource;->done(IIZ)V
    invoke-static {v0, v1, v5}, Lkm/mq4/side/MusicSource;->access$400(IIZ)V

    .line 165
    :goto_21
    return-void

    .line 164
    :cond_22
    # getter for: Lkm/mq4/side/MusicSource;->worker:Landroid/os/Handler;
    invoke-static {}, Lkm/mq4/side/MusicSource;->access$500()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lkm/mq4/side/MusicSource$Check;

    iget v3, p0, Lkm/mq4/side/MusicSource$1;->val$id:I

    iget v4, p0, Lkm/mq4/side/MusicSource$1;->val$to:I

    invoke-direct {v2, v3, v4, v0, v5}, Lkm/mq4/side/MusicSource$Check;-><init>(IIII)V

    const-wide/16 v4, 0x514

    invoke-virtual {v1, v2, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_21
.end method

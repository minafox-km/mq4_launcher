.class Lcom/gen5w/launcher/render/MusicSource$2;
.super Ljava/lang/Object;
.source "MusicSource.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/MusicSource;->swipe(I)V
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
    .line 199
    iput p1, p0, Lcom/gen5w/launcher/render/MusicSource$2;->val$to:I

    iput p2, p0, Lcom/gen5w/launcher/render/MusicSource$2;->val$id:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .prologue
    const/4 v5, 0x0

    .line 201
    # invokes: Lcom/gen5w/launcher/render/MusicSource;->look()V
    invoke-static {}, Lcom/gen5w/launcher/render/MusicSource;->access$000()V

    .line 202
    iget v0, p0, Lcom/gen5w/launcher/render/MusicSource$2;->val$to:I

    # getter for: Lcom/gen5w/launcher/render/MusicSource;->modes:[I
    invoke-static {}, Lcom/gen5w/launcher/render/MusicSource;->access$100()[I

    move-result-object v1

    # getter for: Lcom/gen5w/launcher/render/MusicSource;->now:I
    invoke-static {}, Lcom/gen5w/launcher/render/MusicSource;->access$200()I

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/gen5w/launcher/render/MusicSource;->modeOf(I[II)I

    move-result v0

    .line 203
    if-eqz v0, :cond_1a

    # invokes: Lcom/gen5w/launcher/render/MusicSource;->launch(IZ)Z
    invoke-static {v0, v5}, Lcom/gen5w/launcher/render/MusicSource;->access$300(IZ)Z

    move-result v1

    if-nez v1, :cond_22

    .line 204
    :cond_1a
    iget v0, p0, Lcom/gen5w/launcher/render/MusicSource$2;->val$id:I

    iget v1, p0, Lcom/gen5w/launcher/render/MusicSource$2;->val$to:I

    # invokes: Lcom/gen5w/launcher/render/MusicSource;->done(IIZ)V
    invoke-static {v0, v1, v5}, Lcom/gen5w/launcher/render/MusicSource;->access$400(IIZ)V

    .line 208
    :goto_21
    return-void

    .line 207
    :cond_22
    # getter for: Lcom/gen5w/launcher/render/MusicSource;->worker:Landroid/os/Handler;
    invoke-static {}, Lcom/gen5w/launcher/render/MusicSource;->access$500()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/gen5w/launcher/render/MusicSource$Check;

    iget v3, p0, Lcom/gen5w/launcher/render/MusicSource$2;->val$id:I

    iget v4, p0, Lcom/gen5w/launcher/render/MusicSource$2;->val$to:I

    invoke-direct {v2, v3, v4, v0, v5}, Lcom/gen5w/launcher/render/MusicSource$Check;-><init>(IIII)V

    const-wide/16 v4, 0x514

    invoke-virtual {v1, v2, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_21
.end method

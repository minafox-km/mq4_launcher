.class Lkm/mq4/side/MusicSource$2;
.super Ljava/lang/Object;
.source "MusicSource.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkm/mq4/side/MusicSource;->done(IIZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$id:I

.field final synthetic val$ok:Z

.field final synthetic val$to:I


# direct methods
.method constructor <init>(IZI)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 198
    iput p1, p0, Lkm/mq4/side/MusicSource$2;->val$id:I

    iput-boolean p2, p0, Lkm/mq4/side/MusicSource$2;->val$ok:Z

    iput p3, p0, Lkm/mq4/side/MusicSource$2;->val$to:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 200
    iget v0, p0, Lkm/mq4/side/MusicSource$2;->val$id:I

    # getter for: Lkm/mq4/side/MusicSource;->turn:I
    invoke-static {}, Lkm/mq4/side/MusicSource;->access$600()I

    move-result v1

    if-eq v0, v1, :cond_9

    .line 208
    :cond_8
    :goto_8
    return-void

    .line 201
    :cond_9
    # getter for: Lkm/mq4/side/MusicSource;->hint:Ljava/lang/ref/WeakReference;
    invoke-static {}, Lkm/mq4/side/MusicSource;->access$900()Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkm/mq4/side/MusicSource$Hint;

    .line 202
    iget-boolean v1, p0, Lkm/mq4/side/MusicSource$2;->val$ok:Z

    if-eqz v1, :cond_21

    .line 203
    if-eqz v0, :cond_8

    iget v1, p0, Lkm/mq4/side/MusicSource$2;->val$to:I

    const-wide/16 v2, 0x384

    invoke-virtual {v0, v1, v2, v3}, Lkm/mq4/side/MusicSource$Hint;->show(IJ)V

    goto :goto_8

    .line 205
    :cond_21
    const/4 v1, -0x1

    # setter for: Lkm/mq4/side/MusicSource;->wanted:I
    invoke-static {v1}, Lkm/mq4/side/MusicSource;->access$1002(I)I

    .line 206
    if-eqz v0, :cond_8

    const-string v1, "\uc804\ud658\ub418\uc9c0 \uc54a\uc558\uc5b4\uc694"

    invoke-virtual {v0, v1}, Lkm/mq4/side/MusicSource$Hint;->say(Ljava/lang/String;)V

    goto :goto_8
.end method

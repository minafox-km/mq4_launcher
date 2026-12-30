.class Lcom/gen5w/launcher/render/MusicSource$3;
.super Ljava/lang/Object;
.source "MusicSource.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/MusicSource;->done(IIZ)V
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
    .line 241
    iput p1, p0, Lcom/gen5w/launcher/render/MusicSource$3;->val$id:I

    iput-boolean p2, p0, Lcom/gen5w/launcher/render/MusicSource$3;->val$ok:Z

    iput p3, p0, Lcom/gen5w/launcher/render/MusicSource$3;->val$to:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 243
    iget v0, p0, Lcom/gen5w/launcher/render/MusicSource$3;->val$id:I

    # getter for: Lcom/gen5w/launcher/render/MusicSource;->turn:I
    invoke-static {}, Lcom/gen5w/launcher/render/MusicSource;->access$600()I

    move-result v1

    if-eq v0, v1, :cond_9

    .line 250
    :goto_8
    return-void

    .line 244
    :cond_9
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/MusicSource$3;->val$ok:Z

    if-eqz v0, :cond_15

    .line 245
    iget v0, p0, Lcom/gen5w/launcher/render/MusicSource$3;->val$to:I

    const-wide/16 v2, 0x384

    # invokes: Lcom/gen5w/launcher/render/MusicSource;->show(IJ)V
    invoke-static {v0, v2, v3}, Lcom/gen5w/launcher/render/MusicSource;->access$900(IJ)V

    goto :goto_8

    .line 247
    :cond_15
    const/4 v0, -0x1

    # setter for: Lcom/gen5w/launcher/render/MusicSource;->wanted:I
    invoke-static {v0}, Lcom/gen5w/launcher/render/MusicSource;->access$1002(I)I

    .line 248
    const-string v0, "\uc804\ud658\ub418\uc9c0 \uc54a\uc558\uc5b4\uc694"

    # invokes: Lcom/gen5w/launcher/render/MusicSource;->say(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/gen5w/launcher/render/MusicSource;->access$1100(Ljava/lang/String;)V

    goto :goto_8
.end method

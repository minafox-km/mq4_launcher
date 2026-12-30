.class Lkm/mq4/side/MusicSource$3;
.super Ljava/lang/Object;
.source "MusicSource.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkm/mq4/side/MusicSource;->open(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$src:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 221
    iput-object p1, p0, Lkm/mq4/side/MusicSource$3;->val$src:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    const/4 v0, 0x2

    .line 223
    # invokes: Lkm/mq4/side/MusicSource;->look()V
    invoke-static {}, Lkm/mq4/side/MusicSource;->access$000()V

    .line 224
    const-string v1, "usb"

    iget-object v2, p0, Lkm/mq4/side/MusicSource$3;->val$src:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_26

    const/16 v0, 0x31

    .line 226
    :cond_10
    :goto_10
    const/4 v1, 0x1

    # invokes: Lkm/mq4/side/MusicSource;->launch(IZ)Z
    invoke-static {v0, v1}, Lkm/mq4/side/MusicSource;->access$300(IZ)Z

    move-result v1

    .line 227
    # getter for: Lkm/mq4/side/MusicSource;->MAIN:Landroid/os/Handler;
    invoke-static {}, Lkm/mq4/side/MusicSource;->access$1300()Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lkm/mq4/side/MusicSource$3$1;

    invoke-direct {v3, p0, v0}, Lkm/mq4/side/MusicSource$3$1;-><init>(Lkm/mq4/side/MusicSource$3;I)V

    .line 231
    if-eqz v1, :cond_73

    const-wide/16 v0, 0x708

    .line 227
    :goto_22
    invoke-virtual {v2, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 232
    return-void

    .line 224
    :cond_26
    const-string v1, "aa"

    iget-object v2, p0, Lkm/mq4/side/MusicSource$3;->val$src:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_33

    const/16 v0, 0x74

    goto :goto_10

    :cond_33
    const-string v1, "carplay"

    iget-object v2, p0, Lkm/mq4/side/MusicSource$3;->val$src:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_40

    const/16 v0, 0x73

    goto :goto_10

    :cond_40
    const-string v1, "bt"

    iget-object v2, p0, Lkm/mq4/side/MusicSource$3;->val$src:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4d

    const/16 v0, 0x36

    goto :goto_10

    .line 225
    :cond_4d
    const-string v1, "radio"

    iget-object v2, p0, Lkm/mq4/side/MusicSource$3;->val$src:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_64

    # getter for: Lkm/mq4/side/MusicSource;->modes:[I
    invoke-static {}, Lkm/mq4/side/MusicSource;->access$100()[I

    move-result-object v1

    # getter for: Lkm/mq4/side/MusicSource;->now:I
    invoke-static {}, Lkm/mq4/side/MusicSource;->access$200()I

    move-result v2

    invoke-static {v0, v1, v2}, Lkm/mq4/side/MusicSource;->modeOf(I[II)I

    move-result v0

    goto :goto_10

    :cond_64
    # getter for: Lkm/mq4/side/MusicSource;->now:I
    invoke-static {}, Lkm/mq4/side/MusicSource;->access$200()I

    move-result v1

    invoke-static {v1}, Lkm/mq4/side/MusicSource;->slotOf(I)I

    move-result v1

    if-ltz v1, :cond_10

    # getter for: Lkm/mq4/side/MusicSource;->now:I
    invoke-static {}, Lkm/mq4/side/MusicSource;->access$200()I

    move-result v0

    goto :goto_10

    .line 231
    :cond_73
    const-wide/16 v0, 0x0

    goto :goto_22
.end method

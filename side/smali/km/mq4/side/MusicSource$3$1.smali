.class Lkm/mq4/side/MusicSource$3$1;
.super Ljava/lang/Object;
.source "MusicSource.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkm/mq4/side/MusicSource$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkm/mq4/side/MusicSource$3;

.field final synthetic val$mode:I


# direct methods
.method constructor <init>(Lkm/mq4/side/MusicSource$3;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 227
    iput-object p1, p0, Lkm/mq4/side/MusicSource$3$1;->this$0:Lkm/mq4/side/MusicSource$3;

    iput p2, p0, Lkm/mq4/side/MusicSource$3$1;->val$mode:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 229
    iget v0, p0, Lkm/mq4/side/MusicSource$3$1;->val$mode:I

    # invokes: Lkm/mq4/side/MusicSource;->seen(I)Z
    invoke-static {v0}, Lkm/mq4/side/MusicSource;->access$1100(I)Z

    move-result v0

    if-nez v0, :cond_d

    iget v0, p0, Lkm/mq4/side/MusicSource$3$1;->val$mode:I

    # invokes: Lkm/mq4/side/MusicSource;->screen(I)V
    invoke-static {v0}, Lkm/mq4/side/MusicSource;->access$1200(I)V

    .line 230
    :cond_d
    return-void
.end method

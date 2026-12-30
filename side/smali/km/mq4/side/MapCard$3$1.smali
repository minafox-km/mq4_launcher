.class Lkm/mq4/side/MapCard$3$1;
.super Ljava/lang/Object;
.source "MapCard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkm/mq4/side/MapCard$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lkm/mq4/side/MapCard$3;

.field final synthetic val$k:I


# direct methods
.method constructor <init>(Lkm/mq4/side/MapCard$3;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 136
    iput-object p1, p0, Lkm/mq4/side/MapCard$3$1;->this$1:Lkm/mq4/side/MapCard$3;

    iput p2, p0, Lkm/mq4/side/MapCard$3$1;->val$k:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    const/4 v0, 0x1

    .line 137
    iget-object v1, p0, Lkm/mq4/side/MapCard$3$1;->this$1:Lkm/mq4/side/MapCard$3;

    iget-object v1, v1, Lkm/mq4/side/MapCard$3;->this$0:Lkm/mq4/side/MapCard;

    iget v2, p0, Lkm/mq4/side/MapCard$3$1;->val$k:I

    if-ne v2, v0, :cond_d

    :goto_9
    # invokes: Lkm/mq4/side/MapCard;->kind(Z)V
    invoke-static {v1, v0}, Lkm/mq4/side/MapCard;->access$300(Lkm/mq4/side/MapCard;Z)V

    return-void

    :cond_d
    const/4 v0, 0x0

    goto :goto_9
.end method

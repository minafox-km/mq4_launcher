.class Lkm/mq4/side/MapCard$3;
.super Ljava/lang/Thread;
.source "MapCard.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkm/mq4/side/MapCard;->sync()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkm/mq4/side/MapCard;


# direct methods
.method constructor <init>(Lkm/mq4/side/MapCard;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 133
    iput-object p1, p0, Lkm/mq4/side/MapCard$3;->this$0:Lkm/mq4/side/MapCard;

    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 135
    invoke-static {}, Lkm/mq4/side/HomeCar;->mapKind()I

    move-result v0

    .line 136
    if-ltz v0, :cond_12

    # getter for: Lkm/mq4/side/MapCard;->MAIN:Landroid/os/Handler;
    invoke-static {}, Lkm/mq4/side/MapCard;->access$200()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lkm/mq4/side/MapCard$3$1;

    invoke-direct {v2, p0, v0}, Lkm/mq4/side/MapCard$3$1;-><init>(Lkm/mq4/side/MapCard$3;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 139
    :cond_12
    return-void
.end method

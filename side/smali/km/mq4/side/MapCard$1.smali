.class Lkm/mq4/side/MapCard$1;
.super Ljava/lang/Object;
.source "MapCard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkm/mq4/side/MapCard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkm/mq4/side/MapCard;


# direct methods
.method constructor <init>(Lkm/mq4/side/MapCard;)V
    .registers 2

    .prologue
    .line 95
    iput-object p1, p0, Lkm/mq4/side/MapCard$1;->this$0:Lkm/mq4/side/MapCard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 96
    iget-object v0, p0, Lkm/mq4/side/MapCard$1;->this$0:Lkm/mq4/side/MapCard;

    # invokes: Lkm/mq4/side/MapCard;->sync()V
    invoke-static {v0}, Lkm/mq4/side/MapCard;->access$000(Lkm/mq4/side/MapCard;)V

    return-void
.end method

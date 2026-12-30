.class Lkm/mq4/side/MapCard$2;
.super Ljava/lang/Object;
.source "MapCard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkm/mq4/side/MapCard;->onDetachedFromWindow()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkm/mq4/side/MapCard;

.field final synthetic val$app:Landroid/content/Context;


# direct methods
.method constructor <init>(Lkm/mq4/side/MapCard;Landroid/content/Context;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 106
    iput-object p1, p0, Lkm/mq4/side/MapCard$2;->this$0:Lkm/mq4/side/MapCard;

    iput-object p2, p0, Lkm/mq4/side/MapCard$2;->val$app:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 108
    # getter for: Lkm/mq4/side/MapCard;->MAIN:Landroid/os/Handler;
    invoke-static {}, Lkm/mq4/side/MapCard;->access$200()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lkm/mq4/side/MapCard$2$1;

    invoke-direct {v1, p0}, Lkm/mq4/side/MapCard$2$1;-><init>(Lkm/mq4/side/MapCard$2;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 113
    return-void
.end method

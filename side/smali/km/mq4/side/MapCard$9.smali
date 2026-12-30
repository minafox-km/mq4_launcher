.class Lkm/mq4/side/MapCard$9;
.super Ljava/lang/Object;
.source "MapCard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkm/mq4/side/MapCard;->drop()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkm/mq4/side/MapCard;

.field final synthetic val$v:Landroid/view/TextureView;


# direct methods
.method constructor <init>(Lkm/mq4/side/MapCard;Landroid/view/TextureView;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 326
    iput-object p1, p0, Lkm/mq4/side/MapCard$9;->this$0:Lkm/mq4/side/MapCard;

    iput-object p2, p0, Lkm/mq4/side/MapCard$9;->val$v:Landroid/view/TextureView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 327
    iget-object v0, p0, Lkm/mq4/side/MapCard$9;->this$0:Lkm/mq4/side/MapCard;

    iget-object v1, p0, Lkm/mq4/side/MapCard$9;->val$v:Landroid/view/TextureView;

    invoke-virtual {v0, v1}, Lkm/mq4/side/MapCard;->removeView(Landroid/view/View;)V

    return-void
.end method

.class Lkm/mq4/side/CarPage$Tiles$1;
.super Ljava/lang/Object;
.source "CarPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkm/mq4/side/CarPage$Tiles;->tap(Lkm/mq4/side/CarPage$Tile;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lkm/mq4/side/CarPage$Tiles;

.field final synthetic val$x:Lkm/mq4/side/CarPage$Tile;


# direct methods
.method constructor <init>(Lkm/mq4/side/CarPage$Tiles;Lkm/mq4/side/CarPage$Tile;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 285
    iput-object p1, p0, Lkm/mq4/side/CarPage$Tiles$1;->this$1:Lkm/mq4/side/CarPage$Tiles;

    iput-object p2, p0, Lkm/mq4/side/CarPage$Tiles$1;->val$x:Lkm/mq4/side/CarPage$Tile;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 286
    iget-object v0, p0, Lkm/mq4/side/CarPage$Tiles$1;->val$x:Lkm/mq4/side/CarPage$Tile;

    const/4 v1, 0x0

    iput v1, v0, Lkm/mq4/side/CarPage$Tile;->level:I

    iget-object v0, p0, Lkm/mq4/side/CarPage$Tiles$1;->this$1:Lkm/mq4/side/CarPage$Tiles;

    invoke-virtual {v0}, Lkm/mq4/side/CarPage$Tiles;->invalidate()V

    return-void
.end method

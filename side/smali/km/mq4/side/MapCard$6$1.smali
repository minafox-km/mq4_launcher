.class Lkm/mq4/side/MapCard$6$1;
.super Ljava/lang/Object;
.source "MapCard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkm/mq4/side/MapCard$6;->onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lkm/mq4/side/MapCard$6;

.field final synthetic val$st:Landroid/graphics/SurfaceTexture;


# direct methods
.method constructor <init>(Lkm/mq4/side/MapCard$6;Landroid/graphics/SurfaceTexture;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 278
    iput-object p1, p0, Lkm/mq4/side/MapCard$6$1;->this$1:Lkm/mq4/side/MapCard$6;

    iput-object p2, p0, Lkm/mq4/side/MapCard$6$1;->val$st:Landroid/graphics/SurfaceTexture;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 280
    :try_start_0
    iget-object v0, p0, Lkm/mq4/side/MapCard$6$1;->val$st:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->release()V
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_5} :catch_6

    .line 281
    :goto_5
    return-void

    .line 280
    :catch_6
    move-exception v0

    goto :goto_5
.end method

.class Lcom/gen5w/launcher/render/MapCard$5$1;
.super Ljava/lang/Object;
.source "MapCard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/MapCard$5;->onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/gen5w/launcher/render/MapCard$5;

.field final synthetic val$st:Landroid/graphics/SurfaceTexture;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/MapCard$5;Landroid/graphics/SurfaceTexture;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 329
    iput-object p1, p0, Lcom/gen5w/launcher/render/MapCard$5$1;->this$1:Lcom/gen5w/launcher/render/MapCard$5;

    iput-object p2, p0, Lcom/gen5w/launcher/render/MapCard$5$1;->val$st:Landroid/graphics/SurfaceTexture;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 331
    :try_start_0
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$5$1;->val$st:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->release()V
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_5} :catch_6

    .line 332
    :goto_5
    return-void

    .line 331
    :catch_6
    move-exception v0

    goto :goto_5
.end method

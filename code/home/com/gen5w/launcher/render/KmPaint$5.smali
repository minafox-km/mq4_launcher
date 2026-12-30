.class Lcom/gen5w/launcher/render/KmPaint$5;
.super Ljava/lang/Object;
.source "KmPaint.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/KmPaint;->onFrameAvailable(Landroid/graphics/SurfaceTexture;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/render/KmPaint;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/KmPaint;)V
    .registers 2

    .prologue
    .line 354
    iput-object p1, p0, Lcom/gen5w/launcher/render/KmPaint$5;->this$0:Lcom/gen5w/launcher/render/KmPaint;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 358
    :try_start_0
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPaint$5;->this$0:Lcom/gen5w/launcher/render/KmPaint;

    # invokes: Lcom/gen5w/launcher/render/KmPaint;->draw()V
    invoke-static {v0}, Lcom/gen5w/launcher/render/KmPaint;->access$1100(Lcom/gen5w/launcher/render/KmPaint;)V
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_5} :catch_6

    .line 362
    :goto_5
    return-void

    .line 359
    :catch_6
    move-exception v0

    .line 360
    iget-object v1, p0, Lcom/gen5w/launcher/render/KmPaint$5;->this$0:Lcom/gen5w/launcher/render/KmPaint;

    # getter for: Lcom/gen5w/launcher/render/KmPaint;->card:Landroid/view/View;
    invoke-static {v1}, Lcom/gen5w/launcher/render/KmPaint;->access$900(Lcom/gen5w/launcher/render/KmPaint;)Landroid/view/View;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "draw: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lcom/gen5w/launcher/render/KmPaint;->fail(Landroid/view/View;Ljava/lang/String;)V
    invoke-static {v1, v0}, Lcom/gen5w/launcher/render/KmPaint;->access$1000(Landroid/view/View;Ljava/lang/String;)V

    goto :goto_5
.end method

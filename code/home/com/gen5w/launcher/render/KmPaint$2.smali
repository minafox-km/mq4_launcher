.class Lcom/gen5w/launcher/render/KmPaint$2;
.super Ljava/lang/Object;
.source "KmPaint.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/KmPaint;->open(Landroid/view/View;Landroid/graphics/SurfaceTexture;II)Landroid/view/Surface;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$p:Lcom/gen5w/launcher/render/KmPaint;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/KmPaint;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 231
    iput-object p1, p0, Lcom/gen5w/launcher/render/KmPaint$2;->val$p:Lcom/gen5w/launcher/render/KmPaint;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 234
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPaint$2;->val$p:Lcom/gen5w/launcher/render/KmPaint;

    # getter for: Lcom/gen5w/launcher/render/KmPaint;->over:Z
    invoke-static {v0}, Lcom/gen5w/launcher/render/KmPaint;->access$200(Lcom/gen5w/launcher/render/KmPaint;)Z

    move-result v0

    if-nez v0, :cond_16

    # getter for: Lcom/gen5w/launcher/render/KmPaint;->broken:Z
    invoke-static {}, Lcom/gen5w/launcher/render/KmPaint;->access$300()Z

    move-result v0

    if-eqz v0, :cond_17

    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPaint$2;->val$p:Lcom/gen5w/launcher/render/KmPaint;

    # getter for: Lcom/gen5w/launcher/render/KmPaint;->frames:I
    invoke-static {v0}, Lcom/gen5w/launcher/render/KmPaint;->access$400(Lcom/gen5w/launcher/render/KmPaint;)I

    move-result v0

    if-nez v0, :cond_17

    .line 243
    :cond_16
    :goto_16
    return-void

    .line 237
    :cond_17
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPaint$2;->val$p:Lcom/gen5w/launcher/render/KmPaint;

    # getter for: Lcom/gen5w/launcher/render/KmPaint;->frames:I
    invoke-static {v0}, Lcom/gen5w/launcher/render/KmPaint;->access$400(Lcom/gen5w/launcher/render/KmPaint;)I

    move-result v0

    if-lez v0, :cond_24

    .line 238
    const/4 v0, 0x0

    # setter for: Lcom/gen5w/launcher/render/KmPaint;->silent:I
    invoke-static {v0}, Lcom/gen5w/launcher/render/KmPaint;->access$502(I)I

    goto :goto_16

    .line 239
    :cond_24
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPaint$2;->val$p:Lcom/gen5w/launcher/render/KmPaint;

    # getter for: Lcom/gen5w/launcher/render/KmPaint;->came:I
    invoke-static {v0}, Lcom/gen5w/launcher/render/KmPaint;->access$600(Lcom/gen5w/launcher/render/KmPaint;)I

    move-result v0

    if-gtz v0, :cond_41

    # ++operator for: Lcom/gen5w/launcher/render/KmPaint;->silent:I
    invoke-static {}, Lcom/gen5w/launcher/render/KmPaint;->access$504()I

    move-result v1

    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPaint$2;->val$p:Lcom/gen5w/launcher/render/KmPaint;

    # getter for: Lcom/gen5w/launcher/render/KmPaint;->inWide:I
    invoke-static {v0}, Lcom/gen5w/launcher/render/KmPaint;->access$700(Lcom/gen5w/launcher/render/KmPaint;)I

    move-result v0

    iget-object v2, p0, Lcom/gen5w/launcher/render/KmPaint$2;->val$p:Lcom/gen5w/launcher/render/KmPaint;

    # getter for: Lcom/gen5w/launcher/render/KmPaint;->wide:I
    invoke-static {v2}, Lcom/gen5w/launcher/render/KmPaint;->access$800(Lcom/gen5w/launcher/render/KmPaint;)I

    move-result v2

    if-eq v0, v2, :cond_4d

    const/4 v0, 0x5

    :goto_3f
    if-lt v1, v0, :cond_16

    .line 241
    :cond_41
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPaint$2;->val$p:Lcom/gen5w/launcher/render/KmPaint;

    # getter for: Lcom/gen5w/launcher/render/KmPaint;->card:Landroid/view/View;
    invoke-static {v0}, Lcom/gen5w/launcher/render/KmPaint;->access$900(Lcom/gen5w/launcher/render/KmPaint;)Landroid/view/View;

    move-result-object v0

    const-string v1, "no picture came through"

    # invokes: Lcom/gen5w/launcher/render/KmPaint;->fail(Landroid/view/View;Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/KmPaint;->access$1000(Landroid/view/View;Ljava/lang/String;)V

    goto :goto_16

    .line 239
    :cond_4d
    const/4 v0, 0x2

    goto :goto_3f
.end method

.class Lkm/mq4/side/KmPaint$2;
.super Ljava/lang/Object;
.source "KmPaint.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkm/mq4/side/KmPaint;->open(Landroid/view/View;Landroid/graphics/SurfaceTexture;II)Landroid/view/Surface;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$p:Lkm/mq4/side/KmPaint;


# direct methods
.method constructor <init>(Lkm/mq4/side/KmPaint;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 231
    iput-object p1, p0, Lkm/mq4/side/KmPaint$2;->val$p:Lkm/mq4/side/KmPaint;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 234
    iget-object v0, p0, Lkm/mq4/side/KmPaint$2;->val$p:Lkm/mq4/side/KmPaint;

    # getter for: Lkm/mq4/side/KmPaint;->over:Z
    invoke-static {v0}, Lkm/mq4/side/KmPaint;->access$200(Lkm/mq4/side/KmPaint;)Z

    move-result v0

    if-nez v0, :cond_16

    # getter for: Lkm/mq4/side/KmPaint;->broken:Z
    invoke-static {}, Lkm/mq4/side/KmPaint;->access$300()Z

    move-result v0

    if-eqz v0, :cond_17

    iget-object v0, p0, Lkm/mq4/side/KmPaint$2;->val$p:Lkm/mq4/side/KmPaint;

    # getter for: Lkm/mq4/side/KmPaint;->frames:I
    invoke-static {v0}, Lkm/mq4/side/KmPaint;->access$400(Lkm/mq4/side/KmPaint;)I

    move-result v0

    if-nez v0, :cond_17

    .line 243
    :cond_16
    :goto_16
    return-void

    .line 237
    :cond_17
    iget-object v0, p0, Lkm/mq4/side/KmPaint$2;->val$p:Lkm/mq4/side/KmPaint;

    # getter for: Lkm/mq4/side/KmPaint;->frames:I
    invoke-static {v0}, Lkm/mq4/side/KmPaint;->access$400(Lkm/mq4/side/KmPaint;)I

    move-result v0

    if-lez v0, :cond_24

    .line 238
    const/4 v0, 0x0

    # setter for: Lkm/mq4/side/KmPaint;->silent:I
    invoke-static {v0}, Lkm/mq4/side/KmPaint;->access$502(I)I

    goto :goto_16

    .line 239
    :cond_24
    iget-object v0, p0, Lkm/mq4/side/KmPaint$2;->val$p:Lkm/mq4/side/KmPaint;

    # getter for: Lkm/mq4/side/KmPaint;->came:I
    invoke-static {v0}, Lkm/mq4/side/KmPaint;->access$600(Lkm/mq4/side/KmPaint;)I

    move-result v0

    if-gtz v0, :cond_41

    # ++operator for: Lkm/mq4/side/KmPaint;->silent:I
    invoke-static {}, Lkm/mq4/side/KmPaint;->access$504()I

    move-result v1

    iget-object v0, p0, Lkm/mq4/side/KmPaint$2;->val$p:Lkm/mq4/side/KmPaint;

    # getter for: Lkm/mq4/side/KmPaint;->inWide:I
    invoke-static {v0}, Lkm/mq4/side/KmPaint;->access$700(Lkm/mq4/side/KmPaint;)I

    move-result v0

    iget-object v2, p0, Lkm/mq4/side/KmPaint$2;->val$p:Lkm/mq4/side/KmPaint;

    # getter for: Lkm/mq4/side/KmPaint;->wide:I
    invoke-static {v2}, Lkm/mq4/side/KmPaint;->access$800(Lkm/mq4/side/KmPaint;)I

    move-result v2

    if-eq v0, v2, :cond_4d

    const/4 v0, 0x5

    :goto_3f
    if-lt v1, v0, :cond_16

    .line 241
    :cond_41
    iget-object v0, p0, Lkm/mq4/side/KmPaint$2;->val$p:Lkm/mq4/side/KmPaint;

    # getter for: Lkm/mq4/side/KmPaint;->card:Landroid/view/View;
    invoke-static {v0}, Lkm/mq4/side/KmPaint;->access$900(Lkm/mq4/side/KmPaint;)Landroid/view/View;

    move-result-object v0

    const-string v1, "no picture came through"

    # invokes: Lkm/mq4/side/KmPaint;->fail(Landroid/view/View;Ljava/lang/String;)V
    invoke-static {v0, v1}, Lkm/mq4/side/KmPaint;->access$1000(Landroid/view/View;Ljava/lang/String;)V

    goto :goto_16

    .line 239
    :cond_4d
    const/4 v0, 0x2

    goto :goto_3f
.end method

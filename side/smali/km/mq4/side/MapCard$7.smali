.class Lkm/mq4/side/MapCard$7;
.super Ljava/lang/Object;
.source "MapCard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkm/mq4/side/MapCard;->hand(Landroid/graphics/SurfaceTexture;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkm/mq4/side/MapCard;

.field final synthetic val$h:I

.field final synthetic val$m:I

.field final synthetic val$name:Ljava/lang/String;

.field final synthetic val$s:Landroid/view/Surface;

.field final synthetic val$w:I


# direct methods
.method constructor <init>(Lkm/mq4/side/MapCard;IIILandroid/view/Surface;Ljava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 301
    iput-object p1, p0, Lkm/mq4/side/MapCard$7;->this$0:Lkm/mq4/side/MapCard;

    iput p2, p0, Lkm/mq4/side/MapCard$7;->val$m:I

    iput p3, p0, Lkm/mq4/side/MapCard$7;->val$w:I

    iput p4, p0, Lkm/mq4/side/MapCard$7;->val$h:I

    iput-object p5, p0, Lkm/mq4/side/MapCard$7;->val$s:Landroid/view/Surface;

    iput-object p6, p0, Lkm/mq4/side/MapCard$7;->val$name:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 12

    .prologue
    const/4 v10, 0x3

    const/4 v9, 0x2

    const/4 v8, 0x4

    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 303
    iget-object v0, p0, Lkm/mq4/side/MapCard$7;->this$0:Lkm/mq4/side/MapCard;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    # getter for: Lkm/mq4/side/MapCard;->WAY:[Ljava/lang/String;
    invoke-static {}, Lkm/mq4/side/MapCard;->access$1000()[Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Lkm/mq4/side/MapCard$7;->val$m:I

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lkm/mq4/side/MapCard$7;->val$w:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lkm/mq4/side/MapCard$7;->val$h:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", navi state "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lkm/mq4/side/MapCard$7;->this$0:Lkm/mq4/side/MapCard;

    const/4 v3, 0x7

    new-array v4, v6, [Ljava/lang/Object;

    # invokes: Lkm/mq4/side/MapCard;->call(I[Ljava/lang/Object;)Ljava/lang/String;
    invoke-static {v2, v3, v4}, Lkm/mq4/side/MapCard;->access$2400(Lkm/mq4/side/MapCard;I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", draw "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lkm/mq4/side/MapCard$7;->this$0:Lkm/mq4/side/MapCard;

    const/16 v3, 0xd

    new-array v4, v6, [Ljava/lang/Object;

    # invokes: Lkm/mq4/side/MapCard;->call(I[Ljava/lang/Object;)Ljava/lang/String;
    invoke-static {v2, v3, v4}, Lkm/mq4/side/MapCard;->access$2400(Lkm/mq4/side/MapCard;I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    # invokes: Lkm/mq4/side/MapCard;->note(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lkm/mq4/side/MapCard;->access$500(Lkm/mq4/side/MapCard;Ljava/lang/String;)V

    .line 304
    iget v0, p0, Lkm/mq4/side/MapCard$7;->val$m:I

    if-nez v0, :cond_b3

    iget-object v0, p0, Lkm/mq4/side/MapCard$7;->this$0:Lkm/mq4/side/MapCard;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "created "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lkm/mq4/side/MapCard$7;->this$0:Lkm/mq4/side/MapCard;

    new-array v3, v7, [Ljava/lang/Object;

    iget-object v4, p0, Lkm/mq4/side/MapCard$7;->val$s:Landroid/view/Surface;

    aput-object v4, v3, v6

    # invokes: Lkm/mq4/side/MapCard;->call(I[Ljava/lang/Object;)Ljava/lang/String;
    invoke-static {v2, v7, v3}, Lkm/mq4/side/MapCard;->access$2400(Lkm/mq4/side/MapCard;I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", changed "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lkm/mq4/side/MapCard$7;->this$0:Lkm/mq4/side/MapCard;

    new-array v3, v8, [Ljava/lang/Object;

    iget-object v4, p0, Lkm/mq4/side/MapCard$7;->val$name:Ljava/lang/String;

    aput-object v4, v3, v6

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v7

    iget v4, p0, Lkm/mq4/side/MapCard$7;->val$w:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v9

    iget v4, p0, Lkm/mq4/side/MapCard$7;->val$h:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v10

    # invokes: Lkm/mq4/side/MapCard;->call(I[Ljava/lang/Object;)Ljava/lang/String;
    invoke-static {v2, v9, v3}, Lkm/mq4/side/MapCard;->access$2400(Lkm/mq4/side/MapCard;I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    # invokes: Lkm/mq4/side/MapCard;->note(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lkm/mq4/side/MapCard;->access$500(Lkm/mq4/side/MapCard;Ljava/lang/String;)V

    .line 307
    :goto_b2
    return-void

    .line 305
    :cond_b3
    iget v0, p0, Lkm/mq4/side/MapCard$7;->val$m:I

    if-ne v0, v7, :cond_11c

    iget-object v0, p0, Lkm/mq4/side/MapCard$7;->this$0:Lkm/mq4/side/MapCard;

    invoke-static {v0}, Lkm/mq4/side/KmNames;->before(Lkm/mq4/side/MapCard;)V

    iget-object v0, p0, Lkm/mq4/side/MapCard$7;->this$0:Lkm/mq4/side/MapCard;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "created "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lkm/mq4/side/MapCard$7;->this$0:Lkm/mq4/side/MapCard;

    const/16 v3, 0x16

    new-array v4, v10, [Ljava/lang/Object;

    iget-object v5, p0, Lkm/mq4/side/MapCard$7;->val$s:Landroid/view/Surface;

    aput-object v5, v4, v6

    iget v5, p0, Lkm/mq4/side/MapCard$7;->val$w:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v7

    iget v5, p0, Lkm/mq4/side/MapCard$7;->val$h:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v9

    # invokes: Lkm/mq4/side/MapCard;->call(I[Ljava/lang/Object;)Ljava/lang/String;
    invoke-static {v2, v3, v4}, Lkm/mq4/side/MapCard;->access$2400(Lkm/mq4/side/MapCard;I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", changed "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lkm/mq4/side/MapCard$7;->this$0:Lkm/mq4/side/MapCard;

    const/16 v3, 0xf

    new-array v4, v8, [Ljava/lang/Object;

    iget-object v5, p0, Lkm/mq4/side/MapCard$7;->val$name:Ljava/lang/String;

    aput-object v5, v4, v6

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v7

    iget v5, p0, Lkm/mq4/side/MapCard$7;->val$w:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v9

    iget v5, p0, Lkm/mq4/side/MapCard$7;->val$h:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v10

    # invokes: Lkm/mq4/side/MapCard;->call(I[Ljava/lang/Object;)Ljava/lang/String;
    invoke-static {v2, v3, v4}, Lkm/mq4/side/MapCard;->access$2400(Lkm/mq4/side/MapCard;I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    # invokes: Lkm/mq4/side/MapCard;->note(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lkm/mq4/side/MapCard;->access$500(Lkm/mq4/side/MapCard;Ljava/lang/String;)V

    goto :goto_b2

    .line 306
    :cond_11c
    iget-object v0, p0, Lkm/mq4/side/MapCard$7;->this$0:Lkm/mq4/side/MapCard;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "created "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lkm/mq4/side/MapCard$7;->this$0:Lkm/mq4/side/MapCard;

    const/16 v3, 0xe

    new-array v4, v7, [Ljava/lang/Object;

    iget-object v5, p0, Lkm/mq4/side/MapCard$7;->val$s:Landroid/view/Surface;

    aput-object v5, v4, v6

    # invokes: Lkm/mq4/side/MapCard;->call(I[Ljava/lang/Object;)Ljava/lang/String;
    invoke-static {v2, v3, v4}, Lkm/mq4/side/MapCard;->access$2400(Lkm/mq4/side/MapCard;I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", changed "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lkm/mq4/side/MapCard$7;->this$0:Lkm/mq4/side/MapCard;

    const/16 v3, 0xf

    new-array v4, v8, [Ljava/lang/Object;

    iget-object v5, p0, Lkm/mq4/side/MapCard$7;->val$name:Ljava/lang/String;

    aput-object v5, v4, v6

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v7

    iget v5, p0, Lkm/mq4/side/MapCard$7;->val$w:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v9

    iget v5, p0, Lkm/mq4/side/MapCard$7;->val$h:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v10

    # invokes: Lkm/mq4/side/MapCard;->call(I[Ljava/lang/Object;)Ljava/lang/String;
    invoke-static {v2, v3, v4}, Lkm/mq4/side/MapCard;->access$2400(Lkm/mq4/side/MapCard;I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    # invokes: Lkm/mq4/side/MapCard;->note(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lkm/mq4/side/MapCard;->access$500(Lkm/mq4/side/MapCard;Ljava/lang/String;)V

    goto/16 :goto_b2
.end method

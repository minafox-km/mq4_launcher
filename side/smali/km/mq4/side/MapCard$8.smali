.class Lkm/mq4/side/MapCard$8;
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

.field final synthetic val$m:I

.field final synthetic val$name:Ljava/lang/String;

.field final synthetic val$s:Landroid/view/Surface;


# direct methods
.method constructor <init>(Lkm/mq4/side/MapCard;ILjava/lang/String;Landroid/view/Surface;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 320
    iput-object p1, p0, Lkm/mq4/side/MapCard$8;->this$0:Lkm/mq4/side/MapCard;

    iput p2, p0, Lkm/mq4/side/MapCard$8;->val$m:I

    iput-object p3, p0, Lkm/mq4/side/MapCard$8;->val$name:Ljava/lang/String;

    iput-object p4, p0, Lkm/mq4/side/MapCard$8;->val$s:Landroid/view/Surface;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .prologue
    .line 322
    iget-object v1, p0, Lkm/mq4/side/MapCard$8;->this$0:Lkm/mq4/side/MapCard;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "back: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lkm/mq4/side/MapCard$8;->this$0:Lkm/mq4/side/MapCard;

    iget v0, p0, Lkm/mq4/side/MapCard$8;->val$m:I

    if-nez v0, :cond_31

    const/4 v0, 0x3

    :goto_14
    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    iget-object v6, p0, Lkm/mq4/side/MapCard$8;->val$name:Ljava/lang/String;

    aput-object v6, v4, v5

    # invokes: Lkm/mq4/side/MapCard;->call(I[Ljava/lang/Object;)Ljava/lang/String;
    invoke-static {v3, v0, v4}, Lkm/mq4/side/MapCard;->access$2400(Lkm/mq4/side/MapCard;I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lkm/mq4/side/MapCard;->note(Ljava/lang/String;)V
    invoke-static {v1, v0}, Lkm/mq4/side/MapCard;->access$500(Lkm/mq4/side/MapCard;Ljava/lang/String;)V

    .line 323
    :try_start_2b
    # KM: the mark for the map with names is not needed any more
    iget-object v0, p0, Lkm/mq4/side/MapCard$8;->this$0:Lkm/mq4/side/MapCard;

    invoke-static {v0}, Lkm/mq4/side/KmNames;->after(Lkm/mq4/side/MapCard;)V

    iget-object v0, p0, Lkm/mq4/side/MapCard$8;->val$s:Landroid/view/Surface;

    invoke-static {v0}, Lkm/mq4/side/KmPaint;->close(Landroid/view/Surface;)V
    :try_end_30
    .catch Ljava/lang/Throwable; {:try_start_2b .. :try_end_30} :catch_34

    .line 324
    :goto_30
    return-void

    .line 322
    :cond_31
    const/16 v0, 0x10

    goto :goto_14

    .line 323
    :catch_34
    move-exception v0

    goto :goto_30
.end method

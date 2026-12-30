.class Lcom/gen5w/launcher/render/MapCard$7;
.super Ljava/lang/Object;
.source "MapCard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/MapCard;->drop()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/render/MapCard;

.field final synthetic val$m:I

.field final synthetic val$name:Ljava/lang/String;

.field final synthetic val$s:Landroid/view/Surface;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/MapCard;ILjava/lang/String;Landroid/view/Surface;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 371
    iput-object p1, p0, Lcom/gen5w/launcher/render/MapCard$7;->this$0:Lcom/gen5w/launcher/render/MapCard;

    iput p2, p0, Lcom/gen5w/launcher/render/MapCard$7;->val$m:I

    iput-object p3, p0, Lcom/gen5w/launcher/render/MapCard$7;->val$name:Ljava/lang/String;

    iput-object p4, p0, Lcom/gen5w/launcher/render/MapCard$7;->val$s:Landroid/view/Surface;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .prologue
    .line 373
    iget-object v1, p0, Lcom/gen5w/launcher/render/MapCard$7;->this$0:Lcom/gen5w/launcher/render/MapCard;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "back: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/gen5w/launcher/render/MapCard$7;->this$0:Lcom/gen5w/launcher/render/MapCard;

    iget v0, p0, Lcom/gen5w/launcher/render/MapCard$7;->val$m:I

    if-nez v0, :cond_31

    const/4 v0, 0x3

    :goto_14
    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    iget-object v6, p0, Lcom/gen5w/launcher/render/MapCard$7;->val$name:Ljava/lang/String;

    aput-object v6, v4, v5

    # invokes: Lcom/gen5w/launcher/render/MapCard;->call(I[Ljava/lang/Object;)Ljava/lang/String;
    invoke-static {v3, v0, v4}, Lcom/gen5w/launcher/render/MapCard;->access$2300(Lcom/gen5w/launcher/render/MapCard;I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lcom/gen5w/launcher/render/MapCard;->note(Ljava/lang/String;)V
    invoke-static {v1, v0}, Lcom/gen5w/launcher/render/MapCard;->access$400(Lcom/gen5w/launcher/render/MapCard;Ljava/lang/String;)V

    .line 374
    :try_start_2b
    # KM: the mark for the map with names is not needed any more
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$7;->this$0:Lcom/gen5w/launcher/render/MapCard;

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmNames;->after(Lcom/gen5w/launcher/render/MapCard;)V

    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard$7;->val$s:Landroid/view/Surface;

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmPaint;->close(Landroid/view/Surface;)V
    :try_end_30
    .catch Ljava/lang/Throwable; {:try_start_2b .. :try_end_30} :catch_34

    .line 375
    :goto_30
    return-void

    .line 373
    :cond_31
    const/16 v0, 0x10

    goto :goto_14

    .line 374
    :catch_34
    move-exception v0

    goto :goto_30
.end method

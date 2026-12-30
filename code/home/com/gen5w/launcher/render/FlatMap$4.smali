.class Lcom/gen5w/launcher/render/FlatMap$4;
.super Ljava/lang/Object;
.source "FlatMap.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/FlatMap;->want()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/render/FlatMap;

.field final synthetic val$day:Z

.field final synthetic val$h:I

.field final synthetic val$lv:I

.field final synthetic val$plain:Z

.field final synthetic val$use:Landroid/graphics/Bitmap;

.field final synthetic val$w:I

.field final synthetic val$x:D

.field final synthetic val$y:D


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/FlatMap;DDIZIILandroid/graphics/Bitmap;Z)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 251
    iput-object p1, p0, Lcom/gen5w/launcher/render/FlatMap$4;->this$0:Lcom/gen5w/launcher/render/FlatMap;

    iput-wide p2, p0, Lcom/gen5w/launcher/render/FlatMap$4;->val$x:D

    iput-wide p4, p0, Lcom/gen5w/launcher/render/FlatMap$4;->val$y:D

    iput p6, p0, Lcom/gen5w/launcher/render/FlatMap$4;->val$lv:I

    iput-boolean p7, p0, Lcom/gen5w/launcher/render/FlatMap$4;->val$day:Z

    iput p8, p0, Lcom/gen5w/launcher/render/FlatMap$4;->val$w:I

    iput p9, p0, Lcom/gen5w/launcher/render/FlatMap$4;->val$h:I

    iput-object p10, p0, Lcom/gen5w/launcher/render/FlatMap$4;->val$use:Landroid/graphics/Bitmap;

    iput-boolean p11, p0, Lcom/gen5w/launcher/render/FlatMap$4;->val$plain:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 13

    .prologue
    const/4 v11, 0x0

    .line 253
    .line 256
    :try_start_1
    iget-object v0, p0, Lcom/gen5w/launcher/render/FlatMap$4;->this$0:Lcom/gen5w/launcher/render/FlatMap;

    # getter for: Lcom/gen5w/launcher/render/FlatMap;->pack:Lcom/gen5w/launcher/render/MapPack;
    invoke-static {v0}, Lcom/gen5w/launcher/render/FlatMap;->access$100(Lcom/gen5w/launcher/render/FlatMap;)Lcom/gen5w/launcher/render/MapPack;

    move-result-object v0

    if-eqz v0, :cond_7c

    iget-object v0, p0, Lcom/gen5w/launcher/render/FlatMap$4;->this$0:Lcom/gen5w/launcher/render/FlatMap;

    # getter for: Lcom/gen5w/launcher/render/FlatMap;->pack:Lcom/gen5w/launcher/render/MapPack;
    invoke-static {v0}, Lcom/gen5w/launcher/render/FlatMap;->access$100(Lcom/gen5w/launcher/render/FlatMap;)Lcom/gen5w/launcher/render/MapPack;

    move-result-object v1

    iget-wide v2, p0, Lcom/gen5w/launcher/render/FlatMap$4;->val$x:D

    iget-wide v4, p0, Lcom/gen5w/launcher/render/FlatMap$4;->val$y:D

    iget v6, p0, Lcom/gen5w/launcher/render/FlatMap$4;->val$lv:I

    iget-boolean v7, p0, Lcom/gen5w/launcher/render/FlatMap$4;->val$day:Z

    iget v0, p0, Lcom/gen5w/launcher/render/FlatMap$4;->val$w:I

    iget v8, p0, Lcom/gen5w/launcher/render/FlatMap$4;->val$h:I

    # invokes: Lcom/gen5w/launcher/render/FlatMap;->side(II)I
    invoke-static {v0, v8}, Lcom/gen5w/launcher/render/FlatMap;->access$800(II)I

    move-result v8

    iget-object v9, p0, Lcom/gen5w/launcher/render/FlatMap$4;->val$use:Landroid/graphics/Bitmap;

    iget-boolean v10, p0, Lcom/gen5w/launcher/render/FlatMap$4;->val$plain:Z

    invoke-static/range {v1 .. v10}, Lcom/gen5w/launcher/render/FlatMap;->draw(Lcom/gen5w/launcher/render/MapPack;DDIZILandroid/graphics/Bitmap;Z)Lcom/gen5w/launcher/render/FlatMap$Sheet;
    :try_end_26
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_26} :catch_38

    move-result-object v0

    :goto_27
    move-object v1, v11

    move-object v2, v0

    .line 263
    :goto_29
    iget-object v0, p0, Lcom/gen5w/launcher/render/FlatMap$4;->this$0:Lcom/gen5w/launcher/render/FlatMap;

    # getter for: Lcom/gen5w/launcher/render/FlatMap;->screen:Landroid/os/Handler;
    invoke-static {v0}, Lcom/gen5w/launcher/render/FlatMap;->access$600(Lcom/gen5w/launcher/render/FlatMap;)Landroid/os/Handler;

    move-result-object v0

    new-instance v3, Lcom/gen5w/launcher/render/FlatMap$4$1;

    invoke-direct {v3, p0, v2, v1}, Lcom/gen5w/launcher/render/FlatMap$4$1;-><init>(Lcom/gen5w/launcher/render/FlatMap$4;Lcom/gen5w/launcher/render/FlatMap$Sheet;Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 281
    return-void

    .line 257
    :catch_38
    move-exception v0

    .line 258
    const-string v1, "KmFlat"

    const-string v2, "draw: "

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 259
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_64

    const-string v0, ""

    :goto_59
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    move-object v2, v11

    goto :goto_29

    :cond_64
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_59

    :cond_7c
    move-object v0, v11

    goto :goto_27
.end method

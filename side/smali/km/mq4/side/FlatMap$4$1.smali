.class Lkm/mq4/side/FlatMap$4$1;
.super Ljava/lang/Object;
.source "FlatMap.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkm/mq4/side/FlatMap$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lkm/mq4/side/FlatMap$4;

.field final synthetic val$done:Lkm/mq4/side/FlatMap$Sheet;

.field final synthetic val$why:Ljava/lang/String;


# direct methods
.method constructor <init>(Lkm/mq4/side/FlatMap$4;Lkm/mq4/side/FlatMap$Sheet;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 263
    iput-object p1, p0, Lkm/mq4/side/FlatMap$4$1;->this$1:Lkm/mq4/side/FlatMap$4;

    iput-object p2, p0, Lkm/mq4/side/FlatMap$4$1;->val$done:Lkm/mq4/side/FlatMap$Sheet;

    iput-object p3, p0, Lkm/mq4/side/FlatMap$4$1;->val$why:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .prologue
    const/16 v5, 0x2e

    const/4 v4, 0x0

    .line 265
    iget-object v0, p0, Lkm/mq4/side/FlatMap$4$1;->this$1:Lkm/mq4/side/FlatMap$4;

    iget-object v0, v0, Lkm/mq4/side/FlatMap$4;->this$0:Lkm/mq4/side/FlatMap;

    # setter for: Lkm/mq4/side/FlatMap;->asking:Z
    invoke-static {v0, v4}, Lkm/mq4/side/FlatMap;->access$902(Lkm/mq4/side/FlatMap;Z)Z

    .line 266
    iget-object v0, p0, Lkm/mq4/side/FlatMap$4$1;->this$1:Lkm/mq4/side/FlatMap$4;

    iget-object v0, v0, Lkm/mq4/side/FlatMap$4;->this$0:Lkm/mq4/side/FlatMap;

    # getter for: Lkm/mq4/side/FlatMap;->running:Z
    invoke-static {v0}, Lkm/mq4/side/FlatMap;->access$000(Lkm/mq4/side/FlatMap;)Z

    move-result v0

    if-nez v0, :cond_15

    .line 279
    :cond_14
    :goto_14
    return-void

    .line 267
    :cond_15
    iget-object v0, p0, Lkm/mq4/side/FlatMap$4$1;->val$done:Lkm/mq4/side/FlatMap$Sheet;

    if-nez v0, :cond_67

    .line 268
    iget-object v0, p0, Lkm/mq4/side/FlatMap$4$1;->val$why:Ljava/lang/String;

    if-eqz v0, :cond_14

    .line 269
    iget-object v0, p0, Lkm/mq4/side/FlatMap$4$1;->this$1:Lkm/mq4/side/FlatMap$4;

    iget-object v1, v0, Lkm/mq4/side/FlatMap$4;->this$0:Lkm/mq4/side/FlatMap;

    const/4 v0, 0x2

    new-array v2, v0, [Ljava/lang/String;

    const-string v0, "2D \uc9c0\ub3c4\ub97c \uadf8\ub9ac\uc9c0 \ubabb\ud588\uc5b4\uc694"

    aput-object v0, v2, v4

    const/4 v3, 0x1

    iget-object v0, p0, Lkm/mq4/side/FlatMap$4$1;->val$why:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-le v0, v5, :cond_64

    iget-object v0, p0, Lkm/mq4/side/FlatMap$4$1;->val$why:Ljava/lang/String;

    invoke-virtual {v0, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :goto_37
    aput-object v0, v2, v3

    # invokes: Lkm/mq4/side/FlatMap;->say([Ljava/lang/String;)V
    invoke-static {v1, v2}, Lkm/mq4/side/FlatMap;->access$300(Lkm/mq4/side/FlatMap;[Ljava/lang/String;)V

    .line 270
    iget-object v0, p0, Lkm/mq4/side/FlatMap$4$1;->this$1:Lkm/mq4/side/FlatMap$4;

    iget-object v0, v0, Lkm/mq4/side/FlatMap$4;->this$0:Lkm/mq4/side/FlatMap;

    invoke-virtual {v0}, Lkm/mq4/side/FlatMap;->invalidate()V

    .line 271
    iget-object v0, p0, Lkm/mq4/side/FlatMap$4$1;->this$1:Lkm/mq4/side/FlatMap$4;

    iget-object v0, v0, Lkm/mq4/side/FlatMap$4;->this$0:Lkm/mq4/side/FlatMap;

    # ++operator for: Lkm/mq4/side/FlatMap;->failed:I
    invoke-static {v0}, Lkm/mq4/side/FlatMap;->access$1004(Lkm/mq4/side/FlatMap;)I

    move-result v0

    const/4 v1, 0x5

    if-gt v0, v1, :cond_14

    iget-object v0, p0, Lkm/mq4/side/FlatMap$4$1;->this$1:Lkm/mq4/side/FlatMap$4;

    iget-object v0, v0, Lkm/mq4/side/FlatMap$4;->this$0:Lkm/mq4/side/FlatMap;

    # getter for: Lkm/mq4/side/FlatMap;->screen:Landroid/os/Handler;
    invoke-static {v0}, Lkm/mq4/side/FlatMap;->access$600(Lkm/mq4/side/FlatMap;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lkm/mq4/side/FlatMap$4$1;->this$1:Lkm/mq4/side/FlatMap$4;

    iget-object v1, v1, Lkm/mq4/side/FlatMap$4;->this$0:Lkm/mq4/side/FlatMap;

    # getter for: Lkm/mq4/side/FlatMap;->again:Ljava/lang/Runnable;
    invoke-static {v1}, Lkm/mq4/side/FlatMap;->access$1100(Lkm/mq4/side/FlatMap;)Ljava/lang/Runnable;

    move-result-object v1

    const-wide/16 v2, 0xbb8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_14

    .line 269
    :cond_64
    iget-object v0, p0, Lkm/mq4/side/FlatMap$4$1;->val$why:Ljava/lang/String;

    goto :goto_37

    .line 274
    :cond_67
    iget-object v0, p0, Lkm/mq4/side/FlatMap$4$1;->this$1:Lkm/mq4/side/FlatMap$4;

    iget-object v0, v0, Lkm/mq4/side/FlatMap$4;->this$0:Lkm/mq4/side/FlatMap;

    # setter for: Lkm/mq4/side/FlatMap;->failed:I
    invoke-static {v0, v4}, Lkm/mq4/side/FlatMap;->access$1002(Lkm/mq4/side/FlatMap;I)I

    .line 275
    iget-object v0, p0, Lkm/mq4/side/FlatMap$4$1;->this$1:Lkm/mq4/side/FlatMap$4;

    iget-object v0, v0, Lkm/mq4/side/FlatMap$4;->this$0:Lkm/mq4/side/FlatMap;

    # getter for: Lkm/mq4/side/FlatMap;->sheet:Lkm/mq4/side/FlatMap$Sheet;
    invoke-static {v0}, Lkm/mq4/side/FlatMap;->access$1200(Lkm/mq4/side/FlatMap;)Lkm/mq4/side/FlatMap$Sheet;

    move-result-object v0

    if-eqz v0, :cond_89

    iget-object v0, p0, Lkm/mq4/side/FlatMap$4$1;->this$1:Lkm/mq4/side/FlatMap$4;

    iget-object v0, v0, Lkm/mq4/side/FlatMap$4;->this$0:Lkm/mq4/side/FlatMap;

    iget-object v1, p0, Lkm/mq4/side/FlatMap$4$1;->this$1:Lkm/mq4/side/FlatMap$4;

    iget-object v1, v1, Lkm/mq4/side/FlatMap$4;->this$0:Lkm/mq4/side/FlatMap;

    # getter for: Lkm/mq4/side/FlatMap;->sheet:Lkm/mq4/side/FlatMap$Sheet;
    invoke-static {v1}, Lkm/mq4/side/FlatMap;->access$1200(Lkm/mq4/side/FlatMap;)Lkm/mq4/side/FlatMap$Sheet;

    move-result-object v1

    iget-object v1, v1, Lkm/mq4/side/FlatMap$Sheet;->b:Landroid/graphics/Bitmap;

    # setter for: Lkm/mq4/side/FlatMap;->spare:Landroid/graphics/Bitmap;
    invoke-static {v0, v1}, Lkm/mq4/side/FlatMap;->access$1302(Lkm/mq4/side/FlatMap;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    .line 276
    :cond_89
    iget-object v0, p0, Lkm/mq4/side/FlatMap$4$1;->this$1:Lkm/mq4/side/FlatMap$4;

    iget-object v0, v0, Lkm/mq4/side/FlatMap$4;->this$0:Lkm/mq4/side/FlatMap;

    iget-object v1, p0, Lkm/mq4/side/FlatMap$4$1;->val$done:Lkm/mq4/side/FlatMap$Sheet;

    # setter for: Lkm/mq4/side/FlatMap;->sheet:Lkm/mq4/side/FlatMap$Sheet;
    invoke-static {v0, v1}, Lkm/mq4/side/FlatMap;->access$1202(Lkm/mq4/side/FlatMap;Lkm/mq4/side/FlatMap$Sheet;)Lkm/mq4/side/FlatMap$Sheet;

    .line 277
    iget-object v0, p0, Lkm/mq4/side/FlatMap$4$1;->this$1:Lkm/mq4/side/FlatMap$4;

    iget-object v0, v0, Lkm/mq4/side/FlatMap$4;->this$0:Lkm/mq4/side/FlatMap;

    invoke-virtual {v0}, Lkm/mq4/side/FlatMap;->invalidate()V

    .line 278
    iget-object v0, p0, Lkm/mq4/side/FlatMap$4$1;->this$1:Lkm/mq4/side/FlatMap$4;

    iget-object v0, v0, Lkm/mq4/side/FlatMap$4;->this$0:Lkm/mq4/side/FlatMap;

    # invokes: Lkm/mq4/side/FlatMap;->want()V
    invoke-static {v0}, Lkm/mq4/side/FlatMap;->access$400(Lkm/mq4/side/FlatMap;)V

    goto/16 :goto_14
.end method

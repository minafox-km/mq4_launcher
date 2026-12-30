.class Lcom/gen5w/launcher/render/FrontPage$1$1;
.super Ljava/lang/Object;
.source "FrontPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/FrontPage$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/gen5w/launcher/render/FrontPage$1;

.field final synthetic val$b:Landroid/graphics/Bitmap;

.field final synthetic val$other:Z

.field final synthetic val$p:Lcom/gen5w/launcher/render/Playing;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/FrontPage$1;Lcom/gen5w/launcher/render/Playing;ZLandroid/graphics/Bitmap;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 187
    iput-object p1, p0, Lcom/gen5w/launcher/render/FrontPage$1$1;->this$1:Lcom/gen5w/launcher/render/FrontPage$1;

    iput-object p2, p0, Lcom/gen5w/launcher/render/FrontPage$1$1;->val$p:Lcom/gen5w/launcher/render/Playing;

    iput-boolean p3, p0, Lcom/gen5w/launcher/render/FrontPage$1$1;->val$other:Z

    iput-object p4, p0, Lcom/gen5w/launcher/render/FrontPage$1$1;->val$b:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 189
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$1$1;->this$1:Lcom/gen5w/launcher/render/FrontPage$1;

    iget-object v0, v0, Lcom/gen5w/launcher/render/FrontPage$1;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->reader:Ljava/lang/Thread;
    invoke-static {v0}, Lcom/gen5w/launcher/render/FrontPage;->access$000(Lcom/gen5w/launcher/render/FrontPage;)Ljava/lang/Thread;

    move-result-object v0

    if-nez v0, :cond_d

    .line 196
    :goto_c
    return-void

    .line 190
    :cond_d
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$1$1;->val$p:Lcom/gen5w/launcher/render/Playing;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/Playing;->key()Ljava/lang/String;

    move-result-object v0

    iget-object v3, p0, Lcom/gen5w/launcher/render/FrontPage$1$1;->this$1:Lcom/gen5w/launcher/render/FrontPage$1;

    iget-object v3, v3, Lcom/gen5w/launcher/render/FrontPage$1;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->now:Lcom/gen5w/launcher/render/Playing;
    invoke-static {v3}, Lcom/gen5w/launcher/render/FrontPage;->access$100(Lcom/gen5w/launcher/render/FrontPage;)Lcom/gen5w/launcher/render/Playing;

    move-result-object v3

    invoke-virtual {v3}, Lcom/gen5w/launcher/render/Playing;->key()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9d

    move v0, v1

    :goto_26
    iget-object v3, p0, Lcom/gen5w/launcher/render/FrontPage$1$1;->val$p:Lcom/gen5w/launcher/render/Playing;

    iget v3, v3, Lcom/gen5w/launcher/render/Playing;->part:I

    iget-object v4, p0, Lcom/gen5w/launcher/render/FrontPage$1$1;->this$1:Lcom/gen5w/launcher/render/FrontPage$1;

    iget-object v4, v4, Lcom/gen5w/launcher/render/FrontPage$1;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->now:Lcom/gen5w/launcher/render/Playing;
    invoke-static {v4}, Lcom/gen5w/launcher/render/FrontPage;->access$100(Lcom/gen5w/launcher/render/FrontPage;)Lcom/gen5w/launcher/render/Playing;

    move-result-object v4

    iget v4, v4, Lcom/gen5w/launcher/render/Playing;->part:I

    if-ne v3, v4, :cond_5e

    iget-object v3, p0, Lcom/gen5w/launcher/render/FrontPage$1$1;->val$p:Lcom/gen5w/launcher/render/Playing;

    iget-object v3, v3, Lcom/gen5w/launcher/render/Playing;->now:Ljava/lang/String;

    iget-object v4, p0, Lcom/gen5w/launcher/render/FrontPage$1$1;->this$1:Lcom/gen5w/launcher/render/FrontPage$1;

    iget-object v4, v4, Lcom/gen5w/launcher/render/FrontPage$1;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->now:Lcom/gen5w/launcher/render/Playing;
    invoke-static {v4}, Lcom/gen5w/launcher/render/FrontPage;->access$100(Lcom/gen5w/launcher/render/FrontPage;)Lcom/gen5w/launcher/render/Playing;

    move-result-object v4

    iget-object v4, v4, Lcom/gen5w/launcher/render/Playing;->now:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5e

    iget-object v3, p0, Lcom/gen5w/launcher/render/FrontPage$1$1;->val$p:Lcom/gen5w/launcher/render/Playing;

    iget-object v3, v3, Lcom/gen5w/launcher/render/Playing;->end:Ljava/lang/String;

    iget-object v4, p0, Lcom/gen5w/launcher/render/FrontPage$1$1;->this$1:Lcom/gen5w/launcher/render/FrontPage$1;

    iget-object v4, v4, Lcom/gen5w/launcher/render/FrontPage$1;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->now:Lcom/gen5w/launcher/render/Playing;
    invoke-static {v4}, Lcom/gen5w/launcher/render/FrontPage;->access$100(Lcom/gen5w/launcher/render/FrontPage;)Lcom/gen5w/launcher/render/Playing;

    move-result-object v4

    iget-object v4, v4, Lcom/gen5w/launcher/render/Playing;->end:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9f

    .line 191
    :cond_5e
    :goto_5e
    iget-object v3, p0, Lcom/gen5w/launcher/render/FrontPage$1$1;->this$1:Lcom/gen5w/launcher/render/FrontPage$1;

    iget-object v3, v3, Lcom/gen5w/launcher/render/FrontPage$1;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    iget-object v4, p0, Lcom/gen5w/launcher/render/FrontPage$1$1;->val$p:Lcom/gen5w/launcher/render/Playing;

    # setter for: Lcom/gen5w/launcher/render/FrontPage;->now:Lcom/gen5w/launcher/render/Playing;
    invoke-static {v3, v4}, Lcom/gen5w/launcher/render/FrontPage;->access$102(Lcom/gen5w/launcher/render/FrontPage;Lcom/gen5w/launcher/render/Playing;)Lcom/gen5w/launcher/render/Playing;

    .line 192
    iget-boolean v3, p0, Lcom/gen5w/launcher/render/FrontPage$1$1;->val$other:Z

    if-eqz v3, :cond_74

    iget-object v3, p0, Lcom/gen5w/launcher/render/FrontPage$1$1;->this$1:Lcom/gen5w/launcher/render/FrontPage$1;

    iget-object v3, v3, Lcom/gen5w/launcher/render/FrontPage$1;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    iget-object v4, p0, Lcom/gen5w/launcher/render/FrontPage$1$1;->val$b:Landroid/graphics/Bitmap;

    # setter for: Lcom/gen5w/launcher/render/FrontPage;->cover:Landroid/graphics/Bitmap;
    invoke-static {v3, v4}, Lcom/gen5w/launcher/render/FrontPage;->access$202(Lcom/gen5w/launcher/render/FrontPage;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    .line 193
    :cond_74
    if-nez v0, :cond_7a

    iget-boolean v3, p0, Lcom/gen5w/launcher/render/FrontPage$1$1;->val$other:Z

    if-eqz v3, :cond_85

    :cond_7a
    iget-object v3, p0, Lcom/gen5w/launcher/render/FrontPage$1$1;->this$1:Lcom/gen5w/launcher/render/FrontPage$1;

    iget-object v3, v3, Lcom/gen5w/launcher/render/FrontPage$1;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->music:Lcom/gen5w/launcher/render/FrontPage$Music;
    invoke-static {v3}, Lcom/gen5w/launcher/render/FrontPage;->access$300(Lcom/gen5w/launcher/render/FrontPage;)Lcom/gen5w/launcher/render/FrontPage$Music;

    move-result-object v3

    invoke-virtual {v3}, Lcom/gen5w/launcher/render/FrontPage$Music;->invalidate()V

    .line 194
    :cond_85
    if-nez v0, :cond_89

    if-eqz v1, :cond_94

    :cond_89
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$1$1;->this$1:Lcom/gen5w/launcher/render/FrontPage$1;

    iget-object v0, v0, Lcom/gen5w/launcher/render/FrontPage$1;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->bar:Lcom/gen5w/launcher/render/FrontPage$Bar;
    invoke-static {v0}, Lcom/gen5w/launcher/render/FrontPage;->access$400(Lcom/gen5w/launcher/render/FrontPage;)Lcom/gen5w/launcher/render/FrontPage$Bar;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/FrontPage$Bar;->invalidate()V

    .line 195
    :cond_94
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$1$1;->this$1:Lcom/gen5w/launcher/render/FrontPage$1;

    iget-object v0, v0, Lcom/gen5w/launcher/render/FrontPage$1;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # invokes: Lcom/gen5w/launcher/render/FrontPage;->look(Z)V
    invoke-static {v0, v2}, Lcom/gen5w/launcher/render/FrontPage;->access$500(Lcom/gen5w/launcher/render/FrontPage;Z)V

    goto/16 :goto_c

    :cond_9d
    move v0, v2

    .line 190
    goto :goto_26

    :cond_9f
    move v1, v2

    goto :goto_5e
.end method

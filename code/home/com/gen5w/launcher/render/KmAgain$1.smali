.class Lcom/gen5w/launcher/render/KmAgain$1;
.super Ljava/lang/Object;
.source "KmAgain.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/KmAgain;->play(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/render/KmAgain;

.field final synthetic val$kind:I

.field final synthetic val$number:I


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/KmAgain;II)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 61
    iput-object p1, p0, Lcom/gen5w/launcher/render/KmAgain$1;->this$0:Lcom/gen5w/launcher/render/KmAgain;

    iput p2, p0, Lcom/gen5w/launcher/render/KmAgain$1;->val$number:I

    iput p3, p0, Lcom/gen5w/launcher/render/KmAgain$1;->val$kind:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    const/4 v3, 0x2

    .line 64
    iget v0, p0, Lcom/gen5w/launcher/render/KmAgain$1;->val$number:I

    # getter for: Lcom/gen5w/launcher/render/KmAgain;->taken:I
    invoke-static {}, Lcom/gen5w/launcher/render/KmAgain;->access$000()I

    move-result v1

    if-ne v0, v1, :cond_a

    .line 73
    :goto_9
    return-void

    .line 67
    :cond_a
    iget v0, p0, Lcom/gen5w/launcher/render/KmAgain$1;->val$number:I

    # getter for: Lcom/gen5w/launcher/render/KmAgain;->last:I
    invoke-static {}, Lcom/gen5w/launcher/render/KmAgain;->access$100()I

    move-result v1

    if-ne v0, v1, :cond_1e

    # getter for: Lcom/gen5w/launcher/render/KmAgain;->said:Ljava/lang/String;
    invoke-static {}, Lcom/gen5w/launcher/render/KmAgain;->access$200()Ljava/lang/String;

    move-result-object v0

    const-string v1, "later"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_58

    .line 68
    :cond_1e
    iget v0, p0, Lcom/gen5w/launcher/render/KmAgain$1;->val$number:I

    # setter for: Lcom/gen5w/launcher/render/KmAgain;->last:I
    invoke-static {v0}, Lcom/gen5w/launcher/render/KmAgain;->access$102(I)I

    .line 69
    iget v0, p0, Lcom/gen5w/launcher/render/KmAgain$1;->val$kind:I

    if-ne v0, v3, :cond_7f

    iget-object v0, p0, Lcom/gen5w/launcher/render/KmAgain$1;->this$0:Lcom/gen5w/launcher/render/KmAgain;

    iget v1, p0, Lcom/gen5w/launcher/render/KmAgain$1;->val$number:I

    # invokes: Lcom/gen5w/launcher/render/KmAgain;->bluetooth(I)Ljava/lang/String;
    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/KmAgain;->access$300(Lcom/gen5w/launcher/render/KmAgain;I)Ljava/lang/String;

    move-result-object v0

    :goto_2f
    # setter for: Lcom/gen5w/launcher/render/KmAgain;->said:Ljava/lang/String;
    invoke-static {v0}, Lcom/gen5w/launcher/render/KmAgain;->access$202(Ljava/lang/String;)Ljava/lang/String;

    .line 70
    const-string v1, "KmAgain"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget v0, p0, Lcom/gen5w/launcher/render/KmAgain$1;->val$kind:I

    if-ne v0, v3, :cond_86

    const-string v0, "Bluetooth"

    :goto_3f
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " plays on: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    # getter for: Lcom/gen5w/launcher/render/KmAgain;->said:Ljava/lang/String;
    invoke-static {}, Lcom/gen5w/launcher/render/KmAgain;->access$200()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 72
    :cond_58
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "K|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/gen5w/launcher/render/KmAgain$1;->val$number:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    # getter for: Lcom/gen5w/launcher/render/KmAgain;->said:Ljava/lang/String;
    invoke-static {}, Lcom/gen5w/launcher/render/KmAgain;->access$200()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmGuide;->say(Ljava/lang/String;)V

    goto :goto_9

    .line 69
    :cond_7f
    iget v0, p0, Lcom/gen5w/launcher/render/KmAgain$1;->val$number:I

    # invokes: Lcom/gen5w/launcher/render/KmAgain;->carplay(I)Ljava/lang/String;
    invoke-static {v0}, Lcom/gen5w/launcher/render/KmAgain;->access$400(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_2f

    .line 70
    :cond_86
    const-string v0, "CarPlay"

    goto :goto_3f
.end method

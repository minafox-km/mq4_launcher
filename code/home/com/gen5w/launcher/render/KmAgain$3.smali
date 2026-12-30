.class Lcom/gen5w/launcher/render/KmAgain$3;
.super Ljava/lang/Object;
.source "KmAgain.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/KmAgain;->home(IJJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/render/KmAgain;

.field final synthetic val$number:I

.field final synthetic val$until:J


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/KmAgain;IJ)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 183
    iput-object p1, p0, Lcom/gen5w/launcher/render/KmAgain$3;->this$0:Lcom/gen5w/launcher/render/KmAgain;

    iput p2, p0, Lcom/gen5w/launcher/render/KmAgain$3;->val$number:I

    iput-wide p3, p0, Lcom/gen5w/launcher/render/KmAgain$3;->val$until:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .prologue
    .line 187
    :try_start_0
    const-string v0, "com.daudio.av.app.btaudio.ui"

    iget-object v1, p0, Lcom/gen5w/launcher/render/KmAgain$3;->this$0:Lcom/gen5w/launcher/render/KmAgain;

    # invokes: Lcom/gen5w/launcher/render/KmAgain;->top()Ljava/lang/String;
    invoke-static {v1}, Lcom/gen5w/launcher/render/KmAgain;->access$500(Lcom/gen5w/launcher/render/KmAgain;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_42

    .line 188
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MAIN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.category.HOME"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/render/KmAgain$3;->this$0:Lcom/gen5w/launcher/render/KmAgain;

    # getter for: Lcom/gen5w/launcher/render/KmAgain;->context:Landroid/content/Context;
    invoke-static {v1}, Lcom/gen5w/launcher/render/KmAgain;->access$600(Lcom/gen5w/launcher/render/KmAgain;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const/high16 v1, 0x10000000

    .line 189
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    .line 190
    const-string v1, "sys.km.back"

    iget v2, p0, Lcom/gen5w/launcher/render/KmAgain$3;->val$number:I

    # invokes: Lcom/gen5w/launcher/render/KmAgain;->may(Ljava/lang/String;I)Z
    invoke-static {v1, v2}, Lcom/gen5w/launcher/render/KmAgain;->access$700(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_5f

    .line 191
    iget-object v1, p0, Lcom/gen5w/launcher/render/KmAgain$3;->this$0:Lcom/gen5w/launcher/render/KmAgain;

    # getter for: Lcom/gen5w/launcher/render/KmAgain;->context:Landroid/content/Context;
    invoke-static {v1}, Lcom/gen5w/launcher/render/KmAgain;->access$600(Lcom/gen5w/launcher/render/KmAgain;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_42
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_42} :catch_75

    .line 200
    :cond_42
    :goto_42
    const/4 v0, 0x0

    # setter for: Lcom/gen5w/launcher/render/KmAgain;->shown:Z
    invoke-static {v0}, Lcom/gen5w/launcher/render/KmAgain;->access$902(Z)Z

    .line 201
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "B|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/gen5w/launcher/render/KmAgain$3;->val$number:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmGuide;->say(Ljava/lang/String;)V

    .line 202
    :goto_5e
    return-void

    .line 192
    :cond_5f
    :try_start_5f
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/gen5w/launcher/render/KmAgain$3;->val$until:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_42

    .line 193
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmAgain$3;->this$0:Lcom/gen5w/launcher/render/KmAgain;

    iget v1, p0, Lcom/gen5w/launcher/render/KmAgain$3;->val$number:I

    iget-wide v2, p0, Lcom/gen5w/launcher/render/KmAgain$3;->val$until:J

    const-wide/16 v4, 0x12c

    # invokes: Lcom/gen5w/launcher/render/KmAgain;->home(IJJ)V
    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/KmAgain;->access$800(Lcom/gen5w/launcher/render/KmAgain;IJJ)V
    :try_end_74
    .catch Ljava/lang/Throwable; {:try_start_5f .. :try_end_74} :catch_75

    goto :goto_5e

    .line 197
    :catch_75
    move-exception v0

    .line 198
    const-string v1, "KmAgain"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "home: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_42
.end method

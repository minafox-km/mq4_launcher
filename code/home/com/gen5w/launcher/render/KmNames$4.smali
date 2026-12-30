.class Lcom/gen5w/launcher/render/KmNames$4;
.super Ljava/lang/Thread;
.source "KmNames.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/KmNames;->listen(Landroid/net/LocalSocket;Lcom/gen5w/launcher/render/MapCard;Ljava/util/concurrent/CountDownLatch;Ljava/util/concurrent/CountDownLatch;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$card:Lcom/gen5w/launcher/render/MapCard;

.field final synthetic val$end:Ljava/util/concurrent/CountDownLatch;

.field final synthetic val$first:Ljava/util/concurrent/CountDownLatch;

.field final synthetic val$s:Landroid/net/LocalSocket;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/net/LocalSocket;Lcom/gen5w/launcher/render/MapCard;Ljava/util/concurrent/CountDownLatch;Ljava/util/concurrent/CountDownLatch;)V
    .registers 6

    .prologue
    .line 206
    iput-object p2, p0, Lcom/gen5w/launcher/render/KmNames$4;->val$s:Landroid/net/LocalSocket;

    iput-object p3, p0, Lcom/gen5w/launcher/render/KmNames$4;->val$card:Lcom/gen5w/launcher/render/MapCard;

    iput-object p4, p0, Lcom/gen5w/launcher/render/KmNames$4;->val$first:Ljava/util/concurrent/CountDownLatch;

    iput-object p5, p0, Lcom/gen5w/launcher/render/KmNames$4;->val$end:Ljava/util/concurrent/CountDownLatch;

    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .prologue
    const/4 v1, 0x0

    .line 210
    :try_start_1
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v0, Ljava/io/InputStreamReader;

    iget-object v2, p0, Lcom/gen5w/launcher/render/KmNames$4;->val$s:Landroid/net/LocalSocket;

    invoke-virtual {v2}, Landroid/net/LocalSocket;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    const-string v4, "UTF-8"

    invoke-direct {v0, v2, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    const/16 v2, 0x40

    invoke-direct {v3, v0, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    .line 211
    :cond_15
    :goto_15
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_ae

    .line 212
    const-string v0, "S"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    const-string v0, "E"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    const-string v0, "R"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c4

    .line 213
    :cond_33
    const-string v0, "S"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b9

    iget-object v0, p0, Lcom/gen5w/launcher/render/KmNames$4;->val$card:Lcom/gen5w/launcher/render/MapCard;

    const/4 v4, 0x1

    # invokes: Lcom/gen5w/launcher/render/KmNames;->tell(Lcom/gen5w/launcher/render/MapCard;I)Ljava/lang/String;
    invoke-static {v0, v4}, Lcom/gen5w/launcher/render/KmNames;->access$300(Lcom/gen5w/launcher/render/MapCard;I)Ljava/lang/String;

    move-result-object v0

    .line 214
    :goto_42
    const-string v4, "R"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_68

    .line 215
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v4, p0, Lcom/gen5w/launcher/render/KmNames$4;->val$card:Lcom/gen5w/launcher/render/MapCard;

    const/4 v5, 0x1

    # invokes: Lcom/gen5w/launcher/render/KmNames;->tell(Lcom/gen5w/launcher/render/MapCard;I)Ljava/lang/String;
    invoke-static {v4, v5}, Lcom/gen5w/launcher/render/KmNames;->access$300(Lcom/gen5w/launcher/render/MapCard;I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 218
    :cond_68
    const-string v4, "1"

    invoke-virtual {v0, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    .line 219
    const-string v5, "KmMap"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "names: engine "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 220
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmNames$4;->val$s:Landroid/net/LocalSocket;

    invoke-virtual {v0}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v5

    if-eqz v4, :cond_c1

    const/16 v0, 0x73

    :goto_9a
    invoke-virtual {v5, v0}, Ljava/io/OutputStream;->write(I)V

    .line 221
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmNames$4;->val$s:Landroid/net/LocalSocket;

    invoke-virtual {v0}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    .line 222
    const-string v0, "S"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_ab
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_ab} :catch_dc

    move-result v0

    if-nez v0, :cond_15

    .line 241
    :cond_ae
    :goto_ae
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmNames$4;->val$first:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 242
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmNames$4;->val$end:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 243
    return-void

    .line 213
    :cond_b9
    :try_start_b9
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmNames$4;->val$card:Lcom/gen5w/launcher/render/MapCard;

    const/4 v4, 0x0

    # invokes: Lcom/gen5w/launcher/render/KmNames;->tell(Lcom/gen5w/launcher/render/MapCard;I)Ljava/lang/String;
    invoke-static {v0, v4}, Lcom/gen5w/launcher/render/KmNames;->access$300(Lcom/gen5w/launcher/render/MapCard;I)Ljava/lang/String;

    move-result-object v0

    goto :goto_42

    .line 220
    :cond_c1
    const/16 v0, 0x78

    goto :goto_9a

    .line 225
    :cond_c4
    const-string v0, "X"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f6

    .line 227
    const-string v0, "KmMap"

    const-string v2, "names: to the other launcher"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 228
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmNames$4;->val$card:Lcom/gen5w/launcher/render/MapCard;

    const-wide/16 v4, 0x5dc

    # invokes: Lcom/gen5w/launcher/render/KmNames;->plainly(Lcom/gen5w/launcher/render/MapCard;J)V
    invoke-static {v0, v4, v5}, Lcom/gen5w/launcher/render/KmNames;->access$400(Lcom/gen5w/launcher/render/MapCard;J)V
    :try_end_da
    .catch Ljava/lang/Throwable; {:try_start_b9 .. :try_end_da} :catch_dc

    goto/16 :goto_15

    .line 238
    :catch_dc
    move-exception v0

    .line 239
    const-string v1, "KmMap"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "names: line: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_ae

    .line 230
    :cond_f6
    :try_start_f6
    const-string v0, "1"

    invoke-virtual {v2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_13b

    move-object v0, v1

    :goto_ff
    # setter for: Lcom/gen5w/launcher/render/KmNames;->why:Ljava/lang/String;
    invoke-static {v0}, Lcom/gen5w/launcher/render/KmNames;->access$502(Ljava/lang/String;)Ljava/lang/String;

    .line 231
    const-string v0, "1 "

    invoke-virtual {v2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_13d

    const/4 v0, 0x2

    invoke-virtual {v2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    :goto_10f
    # setter for: Lcom/gen5w/launcher/render/KmNames;->plain:Ljava/lang/String;
    invoke-static {v0}, Lcom/gen5w/launcher/render/KmNames;->access$602(Ljava/lang/String;)Ljava/lang/String;

    .line 232
    # getter for: Lcom/gen5w/launcher/render/KmNames;->plain:Ljava/lang/String;
    invoke-static {}, Lcom/gen5w/launcher/render/KmNames;->access$600()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_134

    .line 233
    const-string v0, "KmMap"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "names: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    # getter for: Lcom/gen5w/launcher/render/KmNames;->plain:Ljava/lang/String;
    invoke-static {}, Lcom/gen5w/launcher/render/KmNames;->access$600()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 235
    :cond_134
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmNames$4;->val$first:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V
    :try_end_139
    .catch Ljava/lang/Throwable; {:try_start_f6 .. :try_end_139} :catch_dc

    goto/16 :goto_15

    :cond_13b
    move-object v0, v2

    .line 230
    goto :goto_ff

    :cond_13d
    move-object v0, v1

    .line 231
    goto :goto_10f
.end method

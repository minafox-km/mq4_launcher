.class Lcom/gen5w/launcher/svc/HomeSwitcher$6;
.super Ljava/lang/Object;
.source "HomeSwitcher.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/svc/HomeSwitcher;->startIpcServer()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/svc/HomeSwitcher;)V
    .registers 2

    .prologue
    .line 1267
    iput-object p1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$6;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 1271
    :try_start_0
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$6;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    new-instance v1, Landroid/net/LocalServerSocket;

    const-string v2, "gen5w_launcher_ctl"

    invoke-direct {v1, v2}, Landroid/net/LocalServerSocket;-><init>(Ljava/lang/String;)V

    # setter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->serverSocket:Landroid/net/LocalServerSocket;
    invoke-static {v0, v1}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$2802(Lcom/gen5w/launcher/svc/HomeSwitcher;Landroid/net/LocalServerSocket;)Landroid/net/LocalServerSocket;

    .line 1272
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "[HomeSwitcher] IPC listening on @gen5w_launcher_ctl"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_13} :catch_44

    .line 1278
    :goto_13
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$6;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->running:Z
    invoke-static {v0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$000(Lcom/gen5w/launcher/svc/HomeSwitcher;)Z

    move-result v0

    if-eqz v0, :cond_43

    .line 1279
    const/4 v1, 0x0

    .line 1281
    :try_start_1c
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$6;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->serverSocket:Landroid/net/LocalServerSocket;
    invoke-static {v0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$2800(Lcom/gen5w/launcher/svc/HomeSwitcher;)Landroid/net/LocalServerSocket;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/LocalServerSocket;->accept()Landroid/net/LocalSocket;

    move-result-object v1

    .line 1282
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$6;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->ipcClientPool:Ljava/util/concurrent/ExecutorService;
    invoke-static {v0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$3000(Lcom/gen5w/launcher/svc/HomeSwitcher;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v2, Lcom/gen5w/launcher/svc/HomeSwitcher$ClientTask;

    iget-object v3, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$6;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    invoke-direct {v2, v3, v1}, Lcom/gen5w/launcher/svc/HomeSwitcher$ClientTask;-><init>(Lcom/gen5w/launcher/svc/HomeSwitcher;Landroid/net/LocalSocket;)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_36
    .catch Ljava/io/IOException; {:try_start_1c .. :try_end_36} :catch_37
    .catch Ljava/lang/Throwable; {:try_start_1c .. :try_end_36} :catch_b7

    goto :goto_13

    .line 1284
    :catch_37
    move-exception v0

    .line 1285
    invoke-static {v1}, Lcom/gen5w/launcher/svc/HomeSwitcher;->closeSocketQuietly(Landroid/net/LocalSocket;)V

    .line 1286
    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$6;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->running:Z
    invoke-static {v1}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$000(Lcom/gen5w/launcher/svc/HomeSwitcher;)Z

    move-result v1

    if-nez v1, :cond_7a

    .line 1309
    :cond_43
    :goto_43
    return-void

    .line 1273
    :catch_44
    move-exception v0

    .line 1274
    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$6;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "IPC socket bind error: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    # setter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->lastError:Ljava/lang/String;
    invoke-static {v1, v2}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$2902(Lcom/gen5w/launcher/svc/HomeSwitcher;Ljava/lang/String;)Ljava/lang/String;

    .line 1275
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[HomeSwitcher] IPC bind error: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_43

    .line 1289
    :cond_7a
    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$6;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "IPC accept error: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    # setter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->lastError:Ljava/lang/String;
    invoke-static {v1, v2}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$2902(Lcom/gen5w/launcher/svc/HomeSwitcher;Ljava/lang/String;)Ljava/lang/String;

    .line 1290
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[HomeSwitcher] IPC accept error: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1292
    const-wide/16 v0, 0x64

    :try_start_b0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_b3
    .catch Ljava/lang/InterruptedException; {:try_start_b0 .. :try_end_b3} :catch_b5

    goto/16 :goto_13

    .line 1293
    :catch_b5
    move-exception v0

    goto :goto_43

    .line 1296
    :catch_b7
    move-exception v0

    .line 1297
    invoke-static {v1}, Lcom/gen5w/launcher/svc/HomeSwitcher;->closeSocketQuietly(Landroid/net/LocalSocket;)V

    .line 1298
    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$6;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->running:Z
    invoke-static {v1}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$000(Lcom/gen5w/launcher/svc/HomeSwitcher;)Z

    move-result v1

    if-eqz v1, :cond_43

    .line 1301
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[HomeSwitcher] IPC loop error: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1303
    const-wide/16 v0, 0x64

    :try_start_dd
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_e0
    .catch Ljava/lang/InterruptedException; {:try_start_dd .. :try_end_e0} :catch_e2

    goto/16 :goto_13

    .line 1304
    :catch_e2
    move-exception v0

    goto/16 :goto_43
.end method

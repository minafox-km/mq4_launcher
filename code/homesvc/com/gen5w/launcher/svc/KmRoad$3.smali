.class Lcom/gen5w/launcher/svc/KmRoad$3;
.super Ljava/lang/Thread;
.source "KmRoad.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/svc/KmRoad;->hear(Landroid/net/LocalSocket;Lcom/gen5w/launcher/svc/KmOut;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$o:Lcom/gen5w/launcher/svc/KmOut;

.field final synthetic val$s:Landroid/net/LocalSocket;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/net/LocalSocket;Lcom/gen5w/launcher/svc/KmOut;)V
    .registers 4

    .prologue
    .line 110
    iput-object p2, p0, Lcom/gen5w/launcher/svc/KmRoad$3;->val$s:Landroid/net/LocalSocket;

    iput-object p3, p0, Lcom/gen5w/launcher/svc/KmRoad$3;->val$o:Lcom/gen5w/launcher/svc/KmOut;

    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .prologue
    .line 114
    :try_start_0
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    iget-object v2, p0, Lcom/gen5w/launcher/svc/KmRoad$3;->val$s:Landroid/net/LocalSocket;

    invoke-virtual {v2}, Landroid/net/LocalSocket;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    const-string v3, "UTF-8"

    invoke-direct {v1, v2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    const/16 v2, 0x100

    invoke-direct {v0, v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    .line 115
    :cond_14
    :goto_14
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2d

    .line 116
    const-string v2, "R|home"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_45

    .line 117
    # getter for: Lcom/gen5w/launcher/svc/KmRoad;->HOMES:Ljava/util/List;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmRoad;->access$500()Ljava/util/List;

    move-result-object v1

    iget-object v2, p0, Lcom/gen5w/launcher/svc/KmRoad$3;->val$o:Lcom/gen5w/launcher/svc/KmOut;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2b
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_2b} :catch_2c

    goto :goto_14

    .line 126
    :catch_2c
    move-exception v0

    .line 129
    :cond_2d
    # getter for: Lcom/gen5w/launcher/svc/KmRoad;->HOMES:Ljava/util/List;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmRoad;->access$500()Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/svc/KmRoad$3;->val$o:Lcom/gen5w/launcher/svc/KmOut;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 130
    # getter for: Lcom/gen5w/launcher/svc/KmRoad;->CLIENTS:Ljava/util/List;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmRoad;->access$100()Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/svc/KmRoad$3;->val$o:Lcom/gen5w/launcher/svc/KmOut;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 131
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmRoad$3;->val$o:Lcom/gen5w/launcher/svc/KmOut;

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/KmOut;->close()V

    .line 132
    return-void

    .line 118
    :cond_45
    :try_start_45
    const-string v2, "K|"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5e

    .line 119
    # getter for: Lcom/gen5w/launcher/svc/KmRoad;->ASK:Lcom/gen5w/launcher/svc/KmAsk;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmRoad;->access$600()Lcom/gen5w/launcher/svc/KmAsk;

    move-result-object v2

    const/4 v3, 0x2

    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    invoke-virtual {v2, v1, v4, v5}, Lcom/gen5w/launcher/svc/KmAsk;->answer(Ljava/lang/String;J)V

    goto :goto_14

    .line 120
    :cond_5e
    const-string v2, "B|"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_73

    .line 121
    # getter for: Lcom/gen5w/launcher/svc/KmRoad;->ASK:Lcom/gen5w/launcher/svc/KmAsk;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmRoad;->access$600()Lcom/gen5w/launcher/svc/KmAsk;

    move-result-object v2

    const/4 v3, 0x2

    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/gen5w/launcher/svc/KmAsk;->closed(Ljava/lang/String;)V

    goto :goto_14

    .line 122
    :cond_73
    const-string v2, "P|"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_14

    .line 123
    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/gen5w/launcher/svc/KmRoad;->page:Ljava/lang/String;
    :try_end_82
    .catch Ljava/lang/Throwable; {:try_start_45 .. :try_end_82} :catch_2c

    goto :goto_14
.end method

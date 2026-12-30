.class Lcom/gen5w/launcher/svc/GearLive$3;
.super Ljava/lang/Thread;
.source "GearLive.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/svc/GearLive;->follow(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$mark:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 153
    iput-object p2, p0, Lcom/gen5w/launcher/svc/GearLive$3;->val$mark:Ljava/lang/String;

    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 13

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 155
    const/4 v3, 0x0

    .line 157
    :try_start_3
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    const/16 v4, 0xc

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    const-string v6, "logcat"

    aput-object v6, v4, v5

    const/4 v5, 0x1

    const-string v6, "-v"

    aput-object v6, v4, v5

    const/4 v5, 0x2

    const-string v6, "brief"

    aput-object v6, v4, v5

    const/4 v5, 0x3

    const-string v6, "-b"

    aput-object v6, v4, v5

    const/4 v5, 0x4

    const-string v6, "main"

    aput-object v6, v4, v5

    const/4 v5, 0x5

    const-string v6, "-b"

    aput-object v6, v4, v5

    const/4 v5, 0x6

    const-string v6, "system"

    aput-object v6, v4, v5

    const/4 v5, 0x7

    const-string v6, "-s"

    aput-object v6, v4, v5

    const/16 v5, 0x8

    const-string v6, "KmGear:I"

    aput-object v6, v4, v5

    const/16 v5, 0x9

    const-string v6, "VRService:D"

    aput-object v6, v4, v5

    const/16 v5, 0xa

    const-string v6, "PgsService:D"

    aput-object v6, v4, v5

    const/16 v5, 0xb

    const-string v6, "SystemService:V"

    aput-object v6, v4, v5

    invoke-virtual {v0, v4}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;
    :try_end_4e
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_4e} :catch_e8
    .catchall {:try_start_3 .. :try_end_4e} :catchall_de

    move-result-object v3

    .line 159
    :try_start_4f
    # setter for: Lcom/gen5w/launcher/svc/GearLive;->log:Ljava/lang/Process;
    invoke-static {v3}, Lcom/gen5w/launcher/svc/GearLive;->access$302(Ljava/lang/Process;)Ljava/lang/Process;

    .line 160
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    .line 161
    const-string v0, "KmGear"

    iget-object v6, p0, Lcom/gen5w/launcher/svc/GearLive$3;->val$mark:Ljava/lang/String;

    invoke-static {v0, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 163
    new-instance v6, Ljava/io/BufferedReader;

    new-instance v0, Ljava/io/InputStreamReader;

    invoke-virtual {v3}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v7

    invoke-direct {v0, v7}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    const/16 v7, 0x400

    invoke-direct {v6, v0, v7}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move v0, v1

    .line 164
    :goto_6e
    # getter for: Lcom/gen5w/launcher/svc/GearLive;->following:Z
    invoke-static {}, Lcom/gen5w/launcher/svc/GearLive;->access$400()Z

    move-result v7

    if-eqz v7, :cond_d8

    # getter for: Lcom/gen5w/launcher/svc/GearLive;->log:Ljava/lang/Process;
    invoke-static {}, Lcom/gen5w/launcher/svc/GearLive;->access$300()Ljava/lang/Process;

    move-result-object v7

    if-ne v7, v3, :cond_d8

    invoke-virtual {v6}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_d8

    .line 165
    if-nez v0, :cond_99

    .line 166
    iget-object v0, p0, Lcom/gen5w/launcher/svc/GearLive$3;->val$mark:Ljava/lang/String;

    invoke-virtual {v7, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_95

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    sub-long/2addr v8, v4

    const-wide/16 v10, 0xbb8

    cmp-long v0, v8, v10

    if-lez v0, :cond_97

    :cond_95
    move v0, v2

    goto :goto_6e

    :cond_97
    move v0, v1

    goto :goto_6e

    .line 169
    :cond_99
    # getter for: Lcom/gen5w/launcher/svc/GearLive;->STATE:Lcom/gen5w/launcher/svc/GearLive$Decide;
    invoke-static {}, Lcom/gen5w/launcher/svc/GearLive;->access$500()Lcom/gen5w/launcher/svc/GearLive$Decide;

    move-result-object v8

    monitor-enter v8
    :try_end_9e
    .catch Ljava/lang/Throwable; {:try_start_4f .. :try_end_9e} :catch_b8
    .catchall {:try_start_4f .. :try_end_9e} :catchall_de

    .line 170
    :try_start_9e
    # getter for: Lcom/gen5w/launcher/svc/GearLive;->STATE:Lcom/gen5w/launcher/svc/GearLive$Decide;
    invoke-static {}, Lcom/gen5w/launcher/svc/GearLive;->access$500()Lcom/gen5w/launcher/svc/GearLive$Decide;

    move-result-object v9

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v10

    invoke-virtual {v9, v7, v10, v11}, Lcom/gen5w/launcher/svc/GearLive$Decide;->line(Ljava/lang/String;J)Z

    move-result v7

    if-eqz v7, :cond_b3

    # getter for: Lcom/gen5w/launcher/svc/GearLive;->STATE:Lcom/gen5w/launcher/svc/GearLive$Decide;
    invoke-static {}, Lcom/gen5w/launcher/svc/GearLive;->access$500()Lcom/gen5w/launcher/svc/GearLive$Decide;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->notifyAll()V

    .line 171
    :cond_b3
    monitor-exit v8

    goto :goto_6e

    :catchall_b5
    move-exception v0

    monitor-exit v8
    :try_end_b7
    .catchall {:try_start_9e .. :try_end_b7} :catchall_b5

    :try_start_b7
    throw v0
    :try_end_b8
    .catch Ljava/lang/Throwable; {:try_start_b7 .. :try_end_b8} :catch_b8
    .catchall {:try_start_b7 .. :try_end_b8} :catchall_de

    .line 173
    :catch_b8
    move-exception v0

    move-object v1, v3

    .line 174
    :goto_ba
    :try_start_ba
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[gear] log: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_d2
    .catchall {:try_start_ba .. :try_end_d2} :catchall_e5

    .line 176
    if-eqz v1, :cond_d7

    invoke-virtual {v1}, Ljava/lang/Process;->destroy()V

    .line 178
    :cond_d7
    :goto_d7
    return-void

    .line 176
    :cond_d8
    if-eqz v3, :cond_d7

    invoke-virtual {v3}, Ljava/lang/Process;->destroy()V

    goto :goto_d7

    :catchall_de
    move-exception v0

    :goto_df
    if-eqz v3, :cond_e4

    invoke-virtual {v3}, Ljava/lang/Process;->destroy()V

    .line 177
    :cond_e4
    throw v0

    .line 176
    :catchall_e5
    move-exception v0

    move-object v3, v1

    goto :goto_df

    .line 173
    :catch_e8
    move-exception v0

    move-object v1, v3

    goto :goto_ba
.end method

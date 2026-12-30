.class final Lcom/gen5w/launcher/svc/GearLive;
.super Ljava/lang/Object;
.source "GearLive.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/svc/GearLive$Decide;,
        Lcom/gen5w/launcher/svc/GearLive$Getter;
    }
.end annotation


# static fields
.field private static final CLIENTS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Landroid/net/LocalSocket;",
            ">;"
        }
    .end annotation
.end field

.field private static final EVERY:J = 0x5aL

.field private static final NAMES:Ljava/lang/String; = "PRND"

.field static final SOCKET:Ljava/lang/String; = "gen5w_launcher_gear"

.field private static final STATE:Lcom/gen5w/launcher/svc/GearLive$Decide;

.field private static final TAG:Ljava/lang/String; = "KmGear"

.field private static volatile following:Z

.field private static volatile log:Ljava/lang/Process;

.field private static watcher:Ljava/lang/Thread;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 32
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/svc/GearLive;->CLIENTS:Ljava/util/List;

    .line 33
    new-instance v0, Lcom/gen5w/launcher/svc/GearLive$Decide;

    invoke-direct {v0}, Lcom/gen5w/launcher/svc/GearLive$Decide;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/svc/GearLive;->STATE:Lcom/gen5w/launcher/svc/GearLive$Decide;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/util/List;
    .registers 1

    .prologue
    .line 27
    sget-object v0, Lcom/gen5w/launcher/svc/GearLive;->CLIENTS:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$100()V
    .registers 0

    .prologue
    .line 27
    invoke-static {}, Lcom/gen5w/launcher/svc/GearLive;->watch()V

    return-void
.end method

.method static synthetic access$200()V
    .registers 0

    .prologue
    .line 27
    invoke-static {}, Lcom/gen5w/launcher/svc/GearLive;->loop()V

    return-void
.end method

.method static synthetic access$300()Ljava/lang/Process;
    .registers 1

    .prologue
    .line 27
    sget-object v0, Lcom/gen5w/launcher/svc/GearLive;->log:Ljava/lang/Process;

    return-object v0
.end method

.method static synthetic access$302(Ljava/lang/Process;)Ljava/lang/Process;
    .registers 1

    .prologue
    .line 27
    sput-object p0, Lcom/gen5w/launcher/svc/GearLive;->log:Ljava/lang/Process;

    return-object p0
.end method

.method static synthetic access$400()Z
    .registers 1

    .prologue
    .line 27
    sget-boolean v0, Lcom/gen5w/launcher/svc/GearLive;->following:Z

    return v0
.end method

.method static synthetic access$500()Lcom/gen5w/launcher/svc/GearLive$Decide;
    .registers 1

    .prologue
    .line 27
    sget-object v0, Lcom/gen5w/launcher/svc/GearLive;->STATE:Lcom/gen5w/launcher/svc/GearLive$Decide;

    return-object v0
.end method

.method private static declared-synchronized follow(Z)V
    .registers 5

    .prologue
    .line 147
    const-class v1, Lcom/gen5w/launcher/svc/GearLive;

    monitor-enter v1

    :try_start_3
    sput-boolean p0, Lcom/gen5w/launcher/svc/GearLive;->following:Z

    .line 148
    sget-object v0, Lcom/gen5w/launcher/svc/GearLive;->log:Ljava/lang/Process;

    .line 149
    const/4 v2, 0x0

    sput-object v2, Lcom/gen5w/launcher/svc/GearLive;->log:Ljava/lang/Process;

    .line 150
    if-eqz v0, :cond_f

    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_39

    .line 151
    :cond_f
    if-nez p0, :cond_13

    .line 182
    :goto_11
    monitor-exit v1

    return-void

    .line 152
    :cond_13
    :try_start_13
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "from here "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 153
    new-instance v2, Lcom/gen5w/launcher/svc/GearLive$3;

    const-string v3, "km-gear-log"

    invoke-direct {v2, v3, v0}, Lcom/gen5w/launcher/svc/GearLive$3;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 180
    const/4 v0, 0x1

    invoke-virtual {v2, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 181
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V
    :try_end_38
    .catchall {:try_start_13 .. :try_end_38} :catchall_39

    goto :goto_11

    .line 147
    :catchall_39
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method private static loop()V
    .registers 20

    .prologue
    .line 96
    new-instance v16, Lcom/gen5w/launcher/svc/GearLive$Getter;

    const-string v2, "com.hkmc.micom.system"

    const-string v3, "getGearPStatus"

    move-object/from16 v0, v16

    invoke-direct {v0, v2, v3}, Lcom/gen5w/launcher/svc/GearLive$Getter;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v17, Lcom/gen5w/launcher/svc/GearLive$Getter;

    const-string v2, "com.hkmc.vr"

    const-string v3, "isGearNState"

    move-object/from16 v0, v17

    invoke-direct {v0, v2, v3}, Lcom/gen5w/launcher/svc/GearLive$Getter;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 97
    new-instance v18, Lcom/gen5w/launcher/svc/GearLive$Getter;

    const-string v2, "com.hkmc.micom.pgs"

    const-string v3, "isReverseStatus"

    move-object/from16 v0, v18

    invoke-direct {v0, v2, v3}, Lcom/gen5w/launcher/svc/GearLive$Getter;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    sget-object v2, Lcom/gen5w/launcher/svc/GearLive;->STATE:Lcom/gen5w/launcher/svc/GearLive$Decide;

    invoke-virtual {v2}, Lcom/gen5w/launcher/svc/GearLive$Decide;->clear()V

    .line 99
    const/4 v2, 0x1

    invoke-static {v2}, Lcom/gen5w/launcher/svc/GearLive;->follow(Z)V

    .line 100
    const/4 v6, -0x2

    .line 101
    const-wide/16 v4, 0x0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    move-wide v12, v4

    move v9, v6

    .line 102
    :goto_33
    invoke-static {}, Lcom/gen5w/launcher/svc/GearLive;->over()Z

    move-result v4

    if-nez v4, :cond_12a

    .line 103
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v14

    .line 104
    sget-object v4, Lcom/gen5w/launcher/svc/GearLive;->STATE:Lcom/gen5w/launcher/svc/GearLive$Decide;

    iget v4, v4, Lcom/gen5w/launcher/svc/GearLive$Decide;->lever:I

    if-ltz v4, :cond_130

    sget-object v4, Lcom/gen5w/launcher/svc/GearLive;->STATE:Lcom/gen5w/launcher/svc/GearLive$Decide;

    invoke-virtual {v4, v14, v15}, Lcom/gen5w/launcher/svc/GearLive$Decide;->fresh(J)Z

    move-result v4

    if-nez v4, :cond_130

    sub-long v4, v14, v2

    const-wide/16 v6, 0x1388

    cmp-long v4, v4, v6

    if-lez v4, :cond_130

    .line 106
    const/4 v2, 0x1

    invoke-static {v2}, Lcom/gen5w/launcher/svc/GearLive;->follow(Z)V

    move-wide v10, v14

    .line 108
    :goto_58
    invoke-virtual/range {v17 .. v17}, Lcom/gen5w/launcher/svc/GearLive$Getter;->ask()Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual/range {v16 .. v16}, Lcom/gen5w/launcher/svc/GearLive$Getter;->ask()Ljava/lang/Integer;

    move-result-object v6

    sget-object v2, Lcom/gen5w/launcher/svc/GearLive;->STATE:Lcom/gen5w/launcher/svc/GearLive$Decide;

    invoke-virtual {v2, v14, v15}, Lcom/gen5w/launcher/svc/GearLive$Decide;->fresh(J)Z

    move-result v2

    if-eqz v2, :cond_11e

    const/4 v7, 0x0

    .line 110
    :goto_69
    sget-object v19, Lcom/gen5w/launcher/svc/GearLive;->STATE:Lcom/gen5w/launcher/svc/GearLive$Decide;

    monitor-enter v19

    .line 111
    :try_start_6c
    sget-object v3, Lcom/gen5w/launcher/svc/GearLive;->STATE:Lcom/gen5w/launcher/svc/GearLive$Decide;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    invoke-virtual/range {v3 .. v8}, Lcom/gen5w/launcher/svc/GearLive$Decide;->step(JLjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;)I

    move-result v2

    .line 112
    monitor-exit v19
    :try_end_77
    .catchall {:try_start_6c .. :try_end_77} :catchall_124

    .line 113
    if-eq v2, v9, :cond_dd

    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[gear] "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v9}, Lcom/gen5w/launcher/svc/GearLive;->name(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " -> "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v2}, Lcom/gen5w/launcher/svc/GearLive;->name(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " lever="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v5, Lcom/gen5w/launcher/svc/GearLive;->STATE:Lcom/gen5w/launcher/svc/GearLive$Decide;

    iget v5, v5, Lcom/gen5w/launcher/svc/GearLive$Decide;->lever:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " event="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v5, Lcom/gen5w/launcher/svc/GearLive;->STATE:Lcom/gen5w/launcher/svc/GearLive$Decide;

    iget v5, v5, Lcom/gen5w/launcher/svc/GearLive$Decide;->event:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " p="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " r="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " n="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 114
    :cond_dd
    if-ne v2, v9, :cond_e7

    sub-long v4, v14, v12

    const-wide/16 v6, 0x3e8

    cmp-long v3, v4, v6

    if-ltz v3, :cond_12d

    .line 117
    :cond_e7
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v2}, Lcom/gen5w/launcher/svc/GearLive;->name(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/gen5w/launcher/svc/GearLive;->send(Ljava/lang/String;)V

    move-wide v4, v14

    move v6, v2

    .line 119
    :goto_103
    sget-object v3, Lcom/gen5w/launcher/svc/GearLive;->STATE:Lcom/gen5w/launcher/svc/GearLive$Decide;

    monitor-enter v3

    .line 121
    :try_start_106
    sget-object v2, Lcom/gen5w/launcher/svc/GearLive;->STATE:Lcom/gen5w/launcher/svc/GearLive$Decide;

    iget-boolean v2, v2, Lcom/gen5w/launcher/svc/GearLive$Decide;->news:Z

    if-nez v2, :cond_113

    sget-object v2, Lcom/gen5w/launcher/svc/GearLive;->STATE:Lcom/gen5w/launcher/svc/GearLive$Decide;

    const-wide/16 v8, 0x5a

    invoke-virtual {v2, v8, v9}, Ljava/lang/Object;->wait(J)V
    :try_end_113
    .catch Ljava/lang/InterruptedException; {:try_start_106 .. :try_end_113} :catch_12b
    .catchall {:try_start_106 .. :try_end_113} :catchall_127

    .line 125
    :cond_113
    :goto_113
    :try_start_113
    sget-object v2, Lcom/gen5w/launcher/svc/GearLive;->STATE:Lcom/gen5w/launcher/svc/GearLive$Decide;

    const/4 v7, 0x0

    iput-boolean v7, v2, Lcom/gen5w/launcher/svc/GearLive$Decide;->news:Z

    .line 126
    monitor-exit v3
    :try_end_119
    .catchall {:try_start_113 .. :try_end_119} :catchall_127

    move-wide v2, v10

    move-wide v12, v4

    move v9, v6

    .line 127
    goto/16 :goto_33

    .line 108
    :cond_11e
    invoke-virtual/range {v18 .. v18}, Lcom/gen5w/launcher/svc/GearLive$Getter;->ask()Ljava/lang/Integer;

    move-result-object v7

    goto/16 :goto_69

    .line 112
    :catchall_124
    move-exception v2

    :try_start_125
    monitor-exit v19
    :try_end_126
    .catchall {:try_start_125 .. :try_end_126} :catchall_124

    throw v2

    .line 126
    :catchall_127
    move-exception v2

    :try_start_128
    monitor-exit v3
    :try_end_129
    .catchall {:try_start_128 .. :try_end_129} :catchall_127

    throw v2

    .line 128
    :cond_12a
    return-void

    .line 122
    :catch_12b
    move-exception v2

    goto :goto_113

    :cond_12d
    move-wide v4, v12

    move v6, v9

    goto :goto_103

    :cond_130
    move-wide v10, v2

    goto/16 :goto_58
.end method

.method static name(I)Ljava/lang/String;
    .registers 3

    .prologue
    .line 130
    if-gez p0, :cond_5

    const-string v0, "-"

    :goto_4
    return-object v0

    :cond_5
    const-string v0, "PRND"

    add-int/lit8 v1, p0, 0x1

    invoke-virtual {v0, p0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_4
.end method

.method private static declared-synchronized over()Z
    .registers 3

    .prologue
    const/4 v0, 0x0

    .line 89
    const-class v1, Lcom/gen5w/launcher/svc/GearLive;

    monitor-enter v1

    :try_start_4
    sget-object v2, Lcom/gen5w/launcher/svc/GearLive;->CLIENTS:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z
    :try_end_9
    .catchall {:try_start_4 .. :try_end_9} :catchall_17

    move-result v2

    if-nez v2, :cond_e

    .line 92
    :goto_c
    monitor-exit v1

    return v0

    .line 90
    :cond_e
    const/4 v0, 0x0

    :try_start_f
    invoke-static {v0}, Lcom/gen5w/launcher/svc/GearLive;->follow(Z)V

    .line 91
    const/4 v0, 0x0

    sput-object v0, Lcom/gen5w/launcher/svc/GearLive;->watcher:Ljava/lang/Thread;
    :try_end_15
    .catchall {:try_start_f .. :try_end_15} :catchall_17

    .line 92
    const/4 v0, 0x1

    goto :goto_c

    .line 89
    :catchall_17
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method private static send(Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 133
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    .line 134
    sget-object v0, Lcom/gen5w/launcher/svc/GearLive;->CLIENTS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_28

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/LocalSocket;

    .line 136
    :try_start_16
    invoke-virtual {v0}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/io/OutputStream;->write([B)V
    :try_end_1d
    .catch Ljava/lang/Throwable; {:try_start_16 .. :try_end_1d} :catch_1e

    goto :goto_a

    .line 137
    :catch_1e
    move-exception v3

    .line 138
    sget-object v3, Lcom/gen5w/launcher/svc/GearLive;->CLIENTS:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 139
    invoke-static {v0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->closeSocketQuietly(Landroid/net/LocalSocket;)V

    goto :goto_a

    .line 142
    :cond_28
    return-void
.end method

.method static start()V
    .registers 2

    .prologue
    .line 41
    new-instance v0, Lcom/gen5w/launcher/svc/GearLive$1;

    const-string v1, "km-gear-server"

    invoke-direct {v0, v1}, Lcom/gen5w/launcher/svc/GearLive$1;-><init>(Ljava/lang/String;)V

    .line 62
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 63
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 64
    return-void
.end method

.method private static declared-synchronized watch()V
    .registers 3

    .prologue
    .line 69
    const-class v1, Lcom/gen5w/launcher/svc/GearLive;

    monitor-enter v1

    :try_start_3
    sget-object v0, Lcom/gen5w/launcher/svc/GearLive;->watcher:Ljava/lang/Thread;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_1e

    if-eqz v0, :cond_9

    .line 85
    :goto_7
    monitor-exit v1

    return-void

    .line 70
    :cond_9
    :try_start_9
    new-instance v0, Lcom/gen5w/launcher/svc/GearLive$2;

    const-string v2, "km-gear"

    invoke-direct {v0, v2}, Lcom/gen5w/launcher/svc/GearLive$2;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/gen5w/launcher/svc/GearLive;->watcher:Ljava/lang/Thread;

    .line 83
    sget-object v0, Lcom/gen5w/launcher/svc/GearLive;->watcher:Ljava/lang/Thread;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 84
    sget-object v0, Lcom/gen5w/launcher/svc/GearLive;->watcher:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_1d
    .catchall {:try_start_9 .. :try_end_1d} :catchall_1e

    goto :goto_7

    .line 69
    :catchall_1e
    move-exception v0

    monitor-exit v1

    throw v0
.end method

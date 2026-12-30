.class final Lcom/gen5w/launcher/svc/KmPlay;
.super Ljava/lang/Object;
.source "KmPlay.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/svc/KmPlay$Rule;
    }
.end annotation


# static fields
.field private static final LAST:Ljava/io/File;

.field private static final RULE:Lcom/gen5w/launcher/svc/KmPlay$Rule;

.field private static asks:Z

.field private static kept:Z


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .prologue
    .line 13
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/local/tmp/km-carplay-music"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/gen5w/launcher/svc/KmPlay;->LAST:Ljava/io/File;

    .line 15
    new-instance v0, Lcom/gen5w/launcher/svc/KmPlay$Rule;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sget-object v1, Lcom/gen5w/launcher/svc/KmPlay;->LAST:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    invoke-direct {v0, v2, v3, v1}, Lcom/gen5w/launcher/svc/KmPlay$Rule;-><init>(JZ)V

    sput-object v0, Lcom/gen5w/launcher/svc/KmPlay;->RULE:Lcom/gen5w/launcher/svc/KmPlay$Rule;

    .line 48
    sget-object v0, Lcom/gen5w/launcher/svc/KmPlay;->LAST:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    sput-boolean v0, Lcom/gen5w/launcher/svc/KmPlay;->kept:Z

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    return-void
.end method

.method static declared-synchronized before()Z
    .registers 2

    .prologue
    .line 45
    const-class v1, Lcom/gen5w/launcher/svc/KmPlay;

    monitor-enter v1

    :try_start_3
    sget-object v0, Lcom/gen5w/launcher/svc/KmPlay;->RULE:Lcom/gen5w/launcher/svc/KmPlay$Rule;

    iget-boolean v0, v0, Lcom/gen5w/launcher/svc/KmPlay$Rule;->last:Z
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_9

    monitor-exit v1

    return v0

    :catchall_9
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method private static keep()V
    .registers 4

    .prologue
    .line 51
    sget-object v0, Lcom/gen5w/launcher/svc/KmPlay;->RULE:Lcom/gen5w/launcher/svc/KmPlay$Rule;

    iget-boolean v0, v0, Lcom/gen5w/launcher/svc/KmPlay$Rule;->last:Z

    sget-boolean v1, Lcom/gen5w/launcher/svc/KmPlay;->kept:Z

    if-ne v0, v1, :cond_9

    .line 64
    :goto_8
    return-void

    .line 54
    :cond_9
    sget-object v0, Lcom/gen5w/launcher/svc/KmPlay;->RULE:Lcom/gen5w/launcher/svc/KmPlay$Rule;

    iget-boolean v0, v0, Lcom/gen5w/launcher/svc/KmPlay$Rule;->last:Z

    sput-boolean v0, Lcom/gen5w/launcher/svc/KmPlay;->kept:Z

    .line 56
    :try_start_f
    sget-boolean v0, Lcom/gen5w/launcher/svc/KmPlay;->kept:Z

    if-eqz v0, :cond_38

    .line 57
    new-instance v0, Ljava/io/FileOutputStream;

    sget-object v1, Lcom/gen5w/launcher/svc/KmPlay;->LAST:Ljava/io/File;

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_1d
    .catch Ljava/lang/Throwable; {:try_start_f .. :try_end_1d} :catch_1e

    goto :goto_8

    .line 61
    :catch_1e
    move-exception v0

    .line 62
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[bt] music: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_8

    .line 59
    :cond_38
    :try_start_38
    sget-object v0, Lcom/gen5w/launcher/svc/KmPlay;->LAST:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_3d
    .catch Ljava/lang/Throwable; {:try_start_38 .. :try_end_3d} :catch_1e

    goto :goto_8
.end method

.method static declared-synchronized sound(I)V
    .registers 5

    .prologue
    .line 21
    const-class v1, Lcom/gen5w/launcher/svc/KmPlay;

    monitor-enter v1

    :try_start_3
    sget-object v0, Lcom/gen5w/launcher/svc/KmPlay;->RULE:Lcom/gen5w/launcher/svc/KmPlay$Rule;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3, p0}, Lcom/gen5w/launcher/svc/KmPlay$Rule;->sound(JI)V

    .line 22
    invoke-static {}, Lcom/gen5w/launcher/svc/KmPlay;->keep()V
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_11

    .line 23
    monitor-exit v1

    return-void

    .line 21
    :catchall_11
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method static declared-synchronized step()V
    .registers 9

    .prologue
    const/4 v8, 0x4

    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 27
    const-class v2, Lcom/gen5w/launcher/svc/KmPlay;

    monitor-enter v2

    :try_start_6
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    .line 28
    sget-object v3, Lcom/gen5w/launcher/svc/KmPlay;->RULE:Lcom/gen5w/launcher/svc/KmPlay$Rule;

    invoke-static {}, Lcom/gen5w/launcher/svc/KmCall;->calling()Z

    move-result v6

    invoke-virtual {v3, v4, v5, v6}, Lcom/gen5w/launcher/svc/KmPlay$Rule;->step(JZ)Z

    move-result v3

    if-eqz v3, :cond_7f

    invoke-static {}, Lcom/gen5w/launcher/svc/KmFast;->off()Z

    move-result v3

    if-nez v3, :cond_7f

    .line 29
    const/4 v3, 0x1

    sget-object v6, Lcom/gen5w/launcher/svc/KmPlay;->RULE:Lcom/gen5w/launcher/svc/KmPlay$Rule;

    invoke-virtual {v6}, Lcom/gen5w/launcher/svc/KmPlay$Rule;->until()J

    move-result-wide v6

    invoke-static {v3, v6, v7}, Lcom/gen5w/launcher/svc/KmRoad;->music(IJ)I

    move-result v3

    .line 30
    const/4 v6, 0x2

    if-eq v3, v6, :cond_7a

    if-eq v3, v8, :cond_7a

    :goto_2c
    sput-boolean v0, Lcom/gen5w/launcher/svc/KmPlay;->asks:Z

    .line 31
    sget-boolean v0, Lcom/gen5w/launcher/svc/KmPlay;->asks:Z

    if-nez v0, :cond_75

    .line 32
    sget-object v0, Lcom/gen5w/launcher/svc/KmPlay;->RULE:Lcom/gen5w/launcher/svc/KmPlay$Rule;

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/KmPlay$Rule;->done()V

    .line 33
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[bt] "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-wide/16 v6, 0x3e8

    div-long/2addr v4, v6

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " s up: music asked for"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-ne v3, v8, :cond_7c

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ": "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/gen5w/launcher/svc/KmRoad;->said()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_6a
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 40
    :cond_75
    :goto_75
    invoke-static {}, Lcom/gen5w/launcher/svc/KmPlay;->keep()V
    :try_end_78
    .catchall {:try_start_6 .. :try_end_78} :catchall_8b

    .line 41
    monitor-exit v2

    return-void

    :cond_7a
    move v0, v1

    .line 30
    goto :goto_2c

    .line 33
    :cond_7c
    :try_start_7c
    const-string v0, ""

    goto :goto_6a

    .line 35
    :cond_7f
    sget-boolean v0, Lcom/gen5w/launcher/svc/KmPlay;->asks:Z

    if-eqz v0, :cond_75

    .line 37
    const/4 v0, 0x0

    sput-boolean v0, Lcom/gen5w/launcher/svc/KmPlay;->asks:Z

    .line 38
    const/4 v0, 0x1

    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmRoad;->noMusic(I)V
    :try_end_8a
    .catchall {:try_start_7c .. :try_end_8a} :catchall_8b

    goto :goto_75

    .line 27
    :catchall_8b
    move-exception v0

    monitor-exit v2

    throw v0
.end method

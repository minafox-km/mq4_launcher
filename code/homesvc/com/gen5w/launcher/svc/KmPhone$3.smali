.class Lcom/gen5w/launcher/svc/KmPhone$3;
.super Ljava/lang/Thread;
.source "KmPhone.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/svc/KmPhone;->quiet(J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 329
    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .prologue
    .line 333
    :try_start_0
    const-string v0, "android.os.ServiceManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getService"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const/4 v3, 0x0

    const-class v4, Ljava/lang/String;

    aput-object v4, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    const-string v4, "notification"

    aput-object v4, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/IBinder;

    .line 334
    const-string v1, "android.app.INotificationManager$Stub"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "asInterface"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    const/4 v4, 0x0

    const-class v5, Landroid/os/IBinder;

    aput-object v5, v3, v4

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 335
    const-string v1, "android.app.INotificationManager"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "cancelNotificationWithTag"

    const/4 v3, 0x4

    new-array v3, v3, [Ljava/lang/Class;

    const/4 v4, 0x0

    const-class v5, Ljava/lang/String;

    aput-object v5, v3, v4

    const/4 v4, 0x1

    const-class v5, Ljava/lang/String;

    aput-object v5, v3, v4

    const/4 v4, 0x2

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v3, v4

    const/4 v4, 0x3

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v3, v4

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 338
    :goto_65
    # getter for: Lcom/gen5w/launcher/svc/KmPhone;->CLIENTS:Ljava/util/List;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmPhone;->access$000()Ljava/util/List;

    move-result-object v2

    monitor-enter v2
    :try_end_6a
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_6a} :catch_c1

    .line 339
    :try_start_6a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    # getter for: Lcom/gen5w/launcher/svc/KmPhone;->quietTo:J
    invoke-static {}, Lcom/gen5w/launcher/svc/KmPhone;->access$700()J

    move-result-wide v6

    cmp-long v3, v4, v6

    if-ltz v3, :cond_82

    .line 340
    monitor-exit v2
    :try_end_77
    .catchall {:try_start_6a .. :try_end_77} :catchall_db

    .line 354
    :goto_77
    # getter for: Lcom/gen5w/launcher/svc/KmPhone;->CLIENTS:Ljava/util/List;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmPhone;->access$000()Ljava/util/List;

    move-result-object v1

    monitor-enter v1

    .line 355
    const/4 v0, 0x0

    :try_start_7d
    # setter for: Lcom/gen5w/launcher/svc/KmPhone;->hushing:Z
    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmPhone;->access$802(Z)Z

    .line 356
    monitor-exit v1
    :try_end_81
    .catchall {:try_start_7d .. :try_end_81} :catchall_de

    .line 357
    return-void

    .line 342
    :cond_82
    :try_start_82
    monitor-exit v2
    :try_end_83
    .catchall {:try_start_82 .. :try_end_83} :catchall_db

    .line 344
    :try_start_83
    # getter for: Lcom/gen5w/launcher/svc/KmPhone;->SMALL:Lcom/gen5w/launcher/svc/KmPhone$Small;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmPhone;->access$500()Lcom/gen5w/launcher/svc/KmPhone$Small;

    move-result-object v2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Lcom/gen5w/launcher/svc/KmPhone$Small;->covers(J)Z

    move-result v2

    if-eqz v2, :cond_bb

    .line 345
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    .line 346
    const/4 v4, 0x4

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    const-string v6, "com.daudio.app.dipo"

    aput-object v6, v4, v5

    const/4 v5, 0x1

    const-string v6, "carplayphone_osd"

    aput-object v6, v4, v5

    const/4 v5, 0x2

    const/16 v6, 0x3eb

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v5

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v5

    invoke-virtual {v1, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 347
    const-string v4, "note away"

    invoke-static {v4, v2, v3}, Lcom/gen5w/launcher/svc/KmTally;->add(Ljava/lang/String;J)V

    .line 349
    :cond_bb
    const-wide/16 v2, 0x32

    invoke-static {v2, v3}, Landroid/os/SystemClock;->sleep(J)V
    :try_end_c0
    .catch Ljava/lang/Throwable; {:try_start_83 .. :try_end_c0} :catch_c1

    goto :goto_65

    .line 351
    :catch_c1
    move-exception v0

    .line 352
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[phone] quiet: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_77

    .line 342
    :catchall_db
    move-exception v0

    :try_start_dc
    monitor-exit v2
    :try_end_dd
    .catchall {:try_start_dc .. :try_end_dd} :catchall_db

    :try_start_dd
    throw v0
    :try_end_de
    .catch Ljava/lang/Throwable; {:try_start_dd .. :try_end_de} :catch_c1

    .line 356
    :catchall_de
    move-exception v0

    :try_start_df
    monitor-exit v1
    :try_end_e0
    .catchall {:try_start_df .. :try_end_e0} :catchall_de

    throw v0
.end method

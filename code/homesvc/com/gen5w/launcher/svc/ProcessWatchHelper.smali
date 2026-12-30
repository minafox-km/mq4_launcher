.class final Lcom/gen5w/launcher/svc/ProcessWatchHelper;
.super Ljava/lang/Object;
.source "ProcessWatchHelper.java"


# static fields
.field private static final CRASH_THRESHOLD:I = 0x3

.field private static final CRASH_WINDOW_MS:J = 0xea60L


# instance fields
.field private am:Ljava/lang/Object;

.field private final crashTimesMs:Ljava/util/Deque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Deque",
            "<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private lastErrorPid:I

.field private lastPid:I

.field private mGetProcessesInErrorState:Ljava/lang/reflect/Method;

.field private mGetRunningAppProcesses:Ljava/lang/reflect/Method;

.field private mPropGet:Ljava/lang/reflect/Method;


# direct methods
.method constructor <init>()V
    .registers 2

    .prologue
    const/4 v0, -0x1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput v0, p0, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->lastPid:I

    .line 25
    iput v0, p0, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->lastErrorPid:I

    .line 26
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->crashTimesMs:Ljava/util/Deque;

    return-void
.end method

.method private declared-synchronized ensureAm()Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 29
    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->am:Ljava/lang/Object;

    if-eqz v0, :cond_9

    .line 30
    iget-object v0, p0, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->am:Ljava/lang/Object;
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_41

    .line 40
    :goto_7
    monitor-exit p0

    return-object v0

    .line 32
    :cond_9
    :try_start_9
    const-string v0, "android.app.ActivityManagerNative"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 33
    const-string v1, "getDefault"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->am:Ljava/lang/Object;

    .line 34
    const-string v0, "android.app.IActivityManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 35
    const-string v1, "getRunningAppProcesses"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->mGetRunningAppProcesses:Ljava/lang/reflect/Method;
    :try_end_33
    .catchall {:try_start_9 .. :try_end_33} :catchall_41

    .line 37
    :try_start_33
    const-string v1, "getProcessesInErrorState"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->mGetProcessesInErrorState:Ljava/lang/reflect/Method;
    :try_end_3e
    .catch Ljava/lang/Throwable; {:try_start_33 .. :try_end_3e} :catch_44
    .catchall {:try_start_33 .. :try_end_3e} :catchall_41

    .line 40
    :goto_3e
    :try_start_3e
    iget-object v0, p0, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->am:Ljava/lang/Object;
    :try_end_40
    .catchall {:try_start_3e .. :try_end_40} :catchall_41

    goto :goto_7

    .line 29
    :catchall_41
    move-exception v0

    monitor-exit p0

    throw v0

    .line 38
    :catch_44
    move-exception v0

    goto :goto_3e
.end method

.method private isProcessInErrorState(Ljava/lang/String;)Z
    .registers 6

    .prologue
    const/4 v1, 0x0

    .line 81
    :try_start_1
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->ensureAm()Ljava/lang/Object;

    move-result-object v0

    .line 82
    iget-object v2, p0, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->mGetProcessesInErrorState:Ljava/lang/reflect/Method;

    if-nez v2, :cond_b

    move v0, v1

    .line 99
    :goto_a
    return v0

    .line 85
    :cond_b
    iget-object v2, p0, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->mGetProcessesInErrorState:Ljava/lang/reflect/Method;

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 86
    instance-of v2, v0, Ljava/util/List;

    if-nez v2, :cond_1a

    move v0, v1

    .line 87
    goto :goto_a

    .line 89
    :cond_1a
    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_20
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 90
    instance-of v3, v0, Landroid/app/ActivityManager$ProcessErrorStateInfo;

    if-eqz v3, :cond_20

    .line 91
    check-cast v0, Landroid/app/ActivityManager$ProcessErrorStateInfo;

    .line 92
    iget-object v0, v0, Landroid/app/ActivityManager$ProcessErrorStateInfo;->processName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_35
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_35} :catch_3a

    move-result v0

    if-eqz v0, :cond_20

    .line 93
    const/4 v0, 0x1

    goto :goto_a

    .line 97
    :catch_3a
    move-exception v0

    :cond_3b
    move v0, v1

    .line 99
    goto :goto_a
.end method

.method private pruneOld(J)V
    .registers 10

    .prologue
    .line 149
    :goto_0
    iget-object v0, p0, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->crashTimesMs:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_27

    .line 150
    iget-object v0, p0, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->crashTimesMs:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->peekFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    .line 151
    sub-long v2, p1, v0

    const-wide/32 v4, 0xea60

    cmp-long v2, v2, v4

    if-gtz v2, :cond_21

    cmp-long v0, p1, v0

    if-gez v0, :cond_27

    .line 152
    :cond_21
    iget-object v0, p0, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->crashTimesMs:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->removeFirst()Ljava/lang/Object;

    goto :goto_0

    .line 157
    :cond_27
    return-void
.end method


# virtual methods
.method findProcessPid(Ljava/lang/String;)I
    .registers 7

    .prologue
    const/4 v1, -0x1

    .line 59
    :try_start_1
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->ensureAm()Ljava/lang/Object;

    move-result-object v0

    .line 60
    iget-object v2, p0, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->mGetRunningAppProcesses:Ljava/lang/reflect/Method;

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 61
    instance-of v2, v0, Ljava/util/List;

    if-nez v2, :cond_14

    move v0, v1

    .line 75
    :goto_13
    return v0

    .line 64
    :cond_14
    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 65
    instance-of v3, v0, Landroid/app/ActivityManager$RunningAppProcessInfo;

    if-eqz v3, :cond_1a

    .line 66
    check-cast v0, Landroid/app/ActivityManager$RunningAppProcessInfo;

    .line 67
    iget-object v3, v0, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1a

    .line 68
    iget v0, v0, Landroid/app/ActivityManager$RunningAppProcessInfo;->pid:I
    :try_end_34
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_34} :catch_35

    goto :goto_13

    .line 72
    :catch_35
    move-exception v0

    .line 73
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[HomeSwitcher] getRunningAppProcesses error: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_4e
    move v0, v1

    .line 75
    goto :goto_13
.end method

.method declared-synchronized getCrashCountInWindow(J)I
    .registers 4

    .prologue
    .line 144
    monitor-enter p0

    :try_start_1
    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->pruneOld(J)V

    .line 145
    iget-object v0, p0, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->crashTimesMs:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->size()I
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_c

    move-result v0

    monitor-exit p0

    return v0

    .line 144
    :catchall_c
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized getCurrentPid()I
    .registers 2

    .prologue
    .line 140
    monitor-enter p0

    :try_start_1
    iget v0, p0, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->lastPid:I
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return v0

    :catchall_5
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method getProp(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .prologue
    .line 45
    :try_start_0
    iget-object v0, p0, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->mPropGet:Ljava/lang/reflect/Method;

    if-nez v0, :cond_1f

    .line 46
    const-string v0, "android.os.SystemProperties"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 47
    const-string v1, "get"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Class;

    const/4 v3, 0x0

    const-class v4, Ljava/lang/String;

    aput-object v4, v2, v3

    const/4 v3, 0x1

    const-class v4, Ljava/lang/String;

    aput-object v4, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->mPropGet:Ljava/lang/reflect/Method;

    .line 49
    :cond_1f
    iget-object v0, p0, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->mPropGet:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 v3, 0x1

    aput-object p2, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 50
    if-nez v0, :cond_32

    .line 52
    :goto_31
    return-object p2

    .line 50
    :cond_32
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    :try_end_35
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_35} :catch_37

    move-result-object p2

    goto :goto_31

    .line 51
    :catch_37
    move-exception v0

    goto :goto_31
.end method

.method declared-synchronized resetWatch()V
    .registers 2

    .prologue
    .line 103
    monitor-enter p0

    :try_start_1
    const-string v0, "com.gen5w.launcher"

    invoke-virtual {p0, v0}, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->findProcessPid(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->lastPid:I

    .line 104
    const/4 v0, -0x1

    iput v0, p0, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->lastErrorPid:I

    .line 105
    iget-object v0, p0, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->crashTimesMs:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->clear()V
    :try_end_11
    .catchall {:try_start_1 .. :try_end_11} :catchall_13

    .line 106
    monitor-exit p0

    return-void

    .line 103
    :catchall_13
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized sampleAndCheckCrashLoop(JZ)Z
    .registers 9

    .prologue
    const/4 v0, 0x0

    .line 115
    monitor-enter p0

    :try_start_2
    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->pruneOld(J)V

    .line 116
    const-string v1, "com.gen5w.launcher"

    invoke-virtual {p0, v1}, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->findProcessPid(Ljava/lang/String;)I

    move-result v1

    .line 117
    if-nez p3, :cond_14

    .line 118
    iput v1, p0, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->lastPid:I

    .line 119
    const/4 v1, -0x1

    iput v1, p0, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->lastErrorPid:I
    :try_end_12
    .catchall {:try_start_2 .. :try_end_12} :catchall_b9

    .line 136
    :cond_12
    :goto_12
    monitor-exit p0

    return v0

    .line 122
    :cond_14
    if-lez v1, :cond_6d

    :try_start_16
    iget v2, p0, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->lastErrorPid:I

    if-eq v1, v2, :cond_6d

    const-string v2, "com.gen5w.launcher"

    invoke-direct {p0, v2}, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->isProcessInErrorState(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6d

    .line 123
    iput v1, p0, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->lastErrorPid:I

    .line 124
    iget-object v2, p0, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->crashTimesMs:Ljava/util/Deque;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Deque;->addLast(Ljava/lang/Object;)V

    .line 125
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[HomeSwitcher] launcher in error/crash state pid="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " (events_60s="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->crashTimesMs:Ljava/util/Deque;

    .line 126
    invoke-interface {v4}, Ljava/util/Deque;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 125
    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 132
    :cond_5b
    :goto_5b
    if-gtz v1, :cond_60

    .line 133
    const/4 v2, -0x1

    iput v2, p0, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->lastErrorPid:I

    .line 135
    :cond_60
    iput v1, p0, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->lastPid:I

    .line 136
    iget-object v1, p0, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->crashTimesMs:Ljava/util/Deque;

    invoke-interface {v1}, Ljava/util/Deque;->size()I

    move-result v1

    const/4 v2, 0x3

    if-lt v1, v2, :cond_12

    const/4 v0, 0x1

    goto :goto_12

    .line 127
    :cond_6d
    iget v2, p0, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->lastPid:I

    if-lez v2, :cond_5b

    iget v2, p0, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->lastPid:I

    if-eq v1, v2, :cond_5b

    .line 128
    iget-object v2, p0, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->crashTimesMs:Ljava/util/Deque;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Deque;->addLast(Ljava/lang/Object;)V

    .line 129
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[HomeSwitcher] launcher PID transition detected: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->lastPid:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " -> "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " (events_60s="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/gen5w/launcher/svc/ProcessWatchHelper;->crashTimesMs:Ljava/util/Deque;

    .line 130
    invoke-interface {v4}, Ljava/util/Deque;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 129
    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_b8
    .catchall {:try_start_16 .. :try_end_b8} :catchall_b9

    goto :goto_5b

    .line 115
    :catchall_b9
    move-exception v0

    monitor-exit p0

    throw v0
.end method

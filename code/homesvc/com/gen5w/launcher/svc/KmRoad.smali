.class final Lcom/gen5w/launcher/svc/KmRoad;
.super Ljava/lang/Object;
.source "KmRoad.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/svc/KmRoad$Hold;,
        Lcom/gen5w/launcher/svc/KmRoad$Tyres;,
        Lcom/gen5w/launcher/svc/KmRoad$Guide;
    }
.end annotation


# static fields
.field private static final ASK:Lcom/gen5w/launcher/svc/KmAsk;

.field static final BLUETOOTH:I = 0x2

.field static final CARPLAY:I = 0x1

.field private static final CLIENTS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/gen5w/launcher/svc/KmOut;",
            ">;"
        }
    .end annotation
.end field

.field private static final FULL:I = 0x30d40

.field private static final HOMES:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/gen5w/launcher/svc/KmOut;",
            ">;"
        }
    .end annotation
.end field

.field private static final NOTE:Ljava/lang/String; = "/data/local/tmp/km-guide.txt"

.field private static final SHORT:J = 0x384L

.field static final SOCKET:Ljava/lang/String; = "gen5w_launcher_live"

.field private static final TELL:Ljava/lang/Object;

.field private static volatile asking:Z

.field private static volatile came:I

.field private static checked:Ljava/lang/String;

.field private static volatile dump:Ljava/lang/String;

.field static volatile guides:Z

.field private static noted:Ljava/lang/String;

.field static volatile page:Ljava/lang/String;

.field private static watcher:Ljava/lang/Thread;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .prologue
    .line 30
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/svc/KmRoad;->CLIENTS:Ljava/util/List;

    .line 32
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/svc/KmRoad;->HOMES:Ljava/util/List;

    .line 33
    new-instance v0, Lcom/gen5w/launcher/svc/KmAsk;

    new-instance v1, Lcom/gen5w/launcher/svc/KmRoad$1;

    invoke-direct {v1}, Lcom/gen5w/launcher/svc/KmRoad$1;-><init>()V

    .line 48
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    const-wide/32 v4, 0xf4240

    rem-long/2addr v2, v4

    long-to-int v2, v2

    mul-int/lit8 v2, v2, 0x64

    invoke-direct {v0, v1, v2}, Lcom/gen5w/launcher/svc/KmAsk;-><init>(Lcom/gen5w/launcher/svc/KmAsk$Home;I)V

    sput-object v0, Lcom/gen5w/launcher/svc/KmRoad;->ASK:Lcom/gen5w/launcher/svc/KmAsk;

    .line 50
    const-string v0, ""

    sput-object v0, Lcom/gen5w/launcher/svc/KmRoad;->page:Ljava/lang/String;

    .line 56
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/svc/KmRoad;->TELL:Ljava/lang/Object;

    .line 62
    const-string v0, ""

    sput-object v0, Lcom/gen5w/launcher/svc/KmRoad;->noted:Ljava/lang/String;

    .line 229
    const-string v0, ""

    sput-object v0, Lcom/gen5w/launcher/svc/KmRoad;->checked:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;)Z
    .registers 2

    .prologue
    .line 26
    invoke-static {p0}, Lcom/gen5w/launcher/svc/KmRoad;->home(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method static synthetic access$100()Ljava/util/List;
    .registers 1

    .prologue
    .line 26
    sget-object v0, Lcom/gen5w/launcher/svc/KmRoad;->CLIENTS:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$1400()Ljava/lang/Object;
    .registers 1

    .prologue
    .line 26
    sget-object v0, Lcom/gen5w/launcher/svc/KmRoad;->TELL:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$1500(Ljava/lang/String;)V
    .registers 1

    .prologue
    .line 26
    invoke-static {p0}, Lcom/gen5w/launcher/svc/KmRoad;->send(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(Lcom/gen5w/launcher/svc/KmOut;)V
    .registers 1

    .prologue
    .line 26
    invoke-static {p0}, Lcom/gen5w/launcher/svc/KmRoad;->greet(Lcom/gen5w/launcher/svc/KmOut;)V

    return-void
.end method

.method static synthetic access$300(Landroid/net/LocalSocket;Lcom/gen5w/launcher/svc/KmOut;)V
    .registers 2

    .prologue
    .line 26
    invoke-static {p0, p1}, Lcom/gen5w/launcher/svc/KmRoad;->hear(Landroid/net/LocalSocket;Lcom/gen5w/launcher/svc/KmOut;)V

    return-void
.end method

.method static synthetic access$400()V
    .registers 0

    .prologue
    .line 26
    invoke-static {}, Lcom/gen5w/launcher/svc/KmRoad;->watch()V

    return-void
.end method

.method static synthetic access$500()Ljava/util/List;
    .registers 1

    .prologue
    .line 26
    sget-object v0, Lcom/gen5w/launcher/svc/KmRoad;->HOMES:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$600()Lcom/gen5w/launcher/svc/KmAsk;
    .registers 1

    .prologue
    .line 26
    sget-object v0, Lcom/gen5w/launcher/svc/KmRoad;->ASK:Lcom/gen5w/launcher/svc/KmAsk;

    return-object v0
.end method

.method static synthetic access$700()V
    .registers 0

    .prologue
    .line 26
    invoke-static {}, Lcom/gen5w/launcher/svc/KmRoad;->loop()V

    return-void
.end method

.method static synthetic access$802(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .prologue
    .line 26
    sput-object p0, Lcom/gen5w/launcher/svc/KmRoad;->dump:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$902(Z)Z
    .registers 1

    .prologue
    .line 26
    sput-boolean p0, Lcom/gen5w/launcher/svc/KmRoad;->asking:Z

    return p0
.end method

.method static ask(Landroid/os/IBinder;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v0, 0x0

    const/4 v2, 0x1

    .line 319
    sget-boolean v1, Lcom/gen5w/launcher/svc/KmRoad;->asking:Z

    if-nez v1, :cond_8

    if-nez p0, :cond_9

    .line 350
    :cond_8
    :goto_8
    return-object v0

    .line 322
    :cond_9
    sput-boolean v2, Lcom/gen5w/launcher/svc/KmRoad;->asking:Z

    .line 323
    sput-object v0, Lcom/gen5w/launcher/svc/KmRoad;->dump:Ljava/lang/String;

    .line 324
    new-instance v0, Lcom/gen5w/launcher/svc/KmRoad$5;

    const-string v1, "km-road-ask"

    invoke-direct {v0, v1, p0}, Lcom/gen5w/launcher/svc/KmRoad$5;-><init>(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 347
    invoke-virtual {v0, v2}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 348
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 349
    const-wide/16 v2, 0x5dc

    invoke-virtual {v0, v2, v3}, Ljava/lang/Thread;->join(J)V

    .line 350
    sget-object v0, Lcom/gen5w/launcher/svc/KmRoad;->dump:Ljava/lang/String;

    goto :goto_8
.end method

.method private static check(Ljava/lang/String;Ljava/lang/String;)V
    .registers 14

    .prologue
    const/16 v10, 0xf

    const/4 v0, 0x0

    .line 234
    :try_start_3
    const-string v1, "\\|"

    const/4 v2, -0x1

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v1

    .line 235
    const/4 v2, 0x1

    aget-object v2, v1, v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    .line 236
    const/4 v2, 0x2

    aget-object v1, v1, v2

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    .line 237
    const/16 v1, 0x64

    if-lt v6, v1, :cond_26

    const/16 v1, 0x258

    if-gt v6, v1, :cond_26

    if-lt v5, v10, :cond_26

    const/16 v1, 0x159

    if-le v5, v1, :cond_27

    .line 263
    :cond_26
    :goto_26
    return-void

    .line 240
    :cond_27
    const-string v3, ""

    .line 241
    const/16 v1, 0x3e7

    .line 242
    const/16 v2, 0x7c

    invoke-virtual {p1, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    const-string v4, ","

    invoke-virtual {v2, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    array-length v8, v7

    move v4, v0

    :goto_3f
    if-ge v4, v8, :cond_6e

    aget-object v2, v7, v4

    .line 243
    const/16 v0, 0x3a

    invoke-virtual {v2, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v9

    .line 244
    const/4 v0, 0x0

    invoke-virtual {v2, v0, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    sub-int/2addr v0, v6

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    .line 245
    add-int/lit8 v9, v9, 0x1

    invoke-virtual {v2, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    invoke-static {v9}, Ljava/lang/Math;->abs(I)I

    move-result v9

    if-lt v9, v10, :cond_101

    if-ge v0, v1, :cond_101

    .line 242
    :goto_69
    add-int/lit8 v4, v4, 0x1

    move v1, v0

    move-object v3, v2

    goto :goto_3f

    .line 250
    :cond_6e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    div-int/lit16 v1, v6, 0x12c

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 251
    sget-object v1, Lcom/gen5w/launcher/svc/KmRoad;->checked:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_26

    new-instance v1, Ljava/io/File;

    const-string v2, "/data/local/tmp/km-guide.txt"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v8

    const-wide/32 v10, 0x30d40

    cmp-long v1, v8, v10

    if-gez v1, :cond_26

    .line 252
    sput-object v0, Lcom/gen5w/launcher/svc/KmRoad;->checked:Ljava/lang/String;

    .line 253
    new-instance v1, Ljava/io/FileWriter;

    const-string v0, "/data/local/tmp/km-guide.txt"

    const/4 v2, 0x1

    invoke-direct {v1, v0, v2}, Ljava/io/FileWriter;-><init>(Ljava/lang/String;Z)V
    :try_end_ab
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_ab} :catch_f5

    .line 255
    :try_start_ab
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    const-wide/16 v10, 0x3e8

    div-long/2addr v8, v10

    invoke-virtual {v0, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " path: turn "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " in "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " m, nearest bend "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", of "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V
    :try_end_f0
    .catchall {:try_start_ab .. :try_end_f0} :catchall_fc

    .line 257
    :try_start_f0
    invoke-virtual {v1}, Ljava/io/FileWriter;->close()V
    :try_end_f3
    .catch Ljava/lang/Throwable; {:try_start_f0 .. :try_end_f3} :catch_f5

    goto/16 :goto_26

    .line 260
    :catch_f5
    move-exception v0

    .line 261
    const-string v0, ""

    sput-object v0, Lcom/gen5w/launcher/svc/KmRoad;->checked:Ljava/lang/String;

    goto/16 :goto_26

    .line 257
    :catchall_fc
    move-exception v0

    :try_start_fd
    invoke-virtual {v1}, Ljava/io/FileWriter;->close()V

    .line 258
    throw v0
    :try_end_101
    .catch Ljava/lang/Throwable; {:try_start_fd .. :try_end_101} :catch_f5

    :cond_101
    move v0, v1

    move-object v2, v3

    goto/16 :goto_69
.end method

.method private static cluster()Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 310
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    .line 312
    :try_start_4
    const-string v0, "android.os.ServiceManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getService"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    const-class v6, Ljava/lang/String;

    aput-object v6, v4, v5

    invoke-virtual {v0, v1, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    const-string v6, "com.hkmc.micom.cluster"

    aput-object v6, v4, v5

    invoke-virtual {v0, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/IBinder;

    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmRoad;->ask(Landroid/os/IBinder;)Ljava/lang/String;
    :try_end_2a
    .catchall {:try_start_4 .. :try_end_2a} :catchall_31

    move-result-object v0

    .line 314
    const-string v1, "cluster"

    invoke-static {v1, v2, v3}, Lcom/gen5w/launcher/svc/KmTally;->add(Ljava/lang/String;J)V

    .line 312
    return-object v0

    .line 314
    :catchall_31
    move-exception v0

    const-string v1, "cluster"

    invoke-static {v1, v2, v3}, Lcom/gen5w/launcher/svc/KmTally;->add(Ljava/lang/String;J)V

    .line 315
    throw v0
.end method

.method private static greet(Lcom/gen5w/launcher/svc/KmOut;)V
    .registers 5

    .prologue
    .line 101
    sget-object v1, Lcom/gen5w/launcher/svc/KmRoad;->TELL:Ljava/lang/Object;

    monitor-enter v1

    .line 102
    :try_start_3
    sget-object v0, Lcom/gen5w/launcher/svc/KmRoad;->CLIENTS:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 103
    sget v0, Lcom/gen5w/launcher/svc/KmRoad;->came:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/gen5w/launcher/svc/KmRoad;->came:I

    .line 104
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "A|"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v2, Lcom/gen5w/launcher/svc/KmRoad$Hold;->now:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget v0, Lcom/gen5w/launcher/svc/KmRoad$Hold;->drive:I

    if-lez v0, :cond_51

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "D|"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v3, Lcom/gen5w/launcher/svc/KmRoad$Hold;->drive:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_44
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/gen5w/launcher/svc/KmOut;->say(Ljava/lang/String;)Z

    .line 105
    monitor-exit v1

    .line 106
    return-void

    .line 104
    :cond_51
    const-string v0, ""

    goto :goto_44

    .line 105
    :catchall_54
    move-exception v0

    monitor-exit v1
    :try_end_56
    .catchall {:try_start_3 .. :try_end_56} :catchall_54

    throw v0
.end method

.method private static hear(Landroid/net/LocalSocket;Lcom/gen5w/launcher/svc/KmOut;)V
    .registers 4

    .prologue
    .line 110
    new-instance v0, Lcom/gen5w/launcher/svc/KmRoad$3;

    const-string v1, "km-road-ear"

    invoke-direct {v0, v1, p0, p1}, Lcom/gen5w/launcher/svc/KmRoad$3;-><init>(Ljava/lang/String;Landroid/net/LocalSocket;Lcom/gen5w/launcher/svc/KmOut;)V

    .line 134
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 135
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 136
    return-void
.end method

.method private static home(Ljava/lang/String;)Z
    .registers 5

    .prologue
    .line 139
    const/4 v0, 0x0

    .line 140
    sget-object v1, Lcom/gen5w/launcher/svc/KmRoad;->HOMES:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v1, v0

    :goto_8
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_24

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gen5w/launcher/svc/KmOut;

    .line 141
    invoke-virtual {v0, p0}, Lcom/gen5w/launcher/svc/KmOut;->say(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1d

    .line 142
    const/4 v0, 0x1

    :goto_1b
    move v1, v0

    .line 146
    goto :goto_8

    .line 144
    :cond_1d
    sget-object v3, Lcom/gen5w/launcher/svc/KmRoad;->HOMES:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move v0, v1

    goto :goto_1b

    .line 147
    :cond_24
    return v1
.end method

.method static homeThere()Z
    .registers 1

    .prologue
    .line 151
    sget-object v0, Lcom/gen5w/launcher/svc/KmRoad;->HOMES:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_a

    const/4 v0, 0x1

    :goto_9
    return v0

    :cond_a
    const/4 v0, 0x0

    goto :goto_9
.end method

.method static hush()V
    .registers 1

    .prologue
    .line 289
    sget-object v0, Lcom/gen5w/launcher/svc/KmRoad;->ASK:Lcom/gen5w/launcher/svc/KmAsk;

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/KmAsk;->hush()V

    .line 290
    return-void
.end method

.method private static loop()V
    .registers 22

    .prologue
    .line 177
    const-wide/16 v4, 0x0

    .line 178
    const-wide/16 v14, 0x0

    .line 179
    const-wide/16 v6, 0x0

    .line 180
    const/4 v9, -0x1

    .line 181
    const-string v3, ""

    .line 182
    const/4 v8, 0x0

    .line 183
    const/4 v2, 0x0

    move-object v10, v8

    move v11, v9

    .line 184
    :goto_d
    invoke-static {}, Lcom/gen5w/launcher/svc/KmRoad;->over()Z

    move-result v8

    if-nez v8, :cond_10a

    .line 186
    :try_start_13
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    .line 187
    sget v13, Lcom/gen5w/launcher/svc/KmRoad;->came:I
    :try_end_19
    .catch Ljava/lang/Throwable; {:try_start_13 .. :try_end_19} :catch_e5

    .line 188
    if-eq v13, v11, :cond_d3

    const/4 v11, 0x1

    move/from16 v16, v11

    .line 190
    :goto_1e
    if-nez v16, :cond_2d

    sub-long v18, v8, v14

    if-nez v10, :cond_d8

    const/16 v11, 0x2710

    :goto_26
    int-to-long v0, v11

    move-wide/from16 v20, v0

    cmp-long v11, v18, v20

    if-ltz v11, :cond_11a

    .line 192
    :cond_2d
    const/16 v11, 0x5dc

    :try_start_2f
    invoke-static {v11}, Lcom/gen5w/launcher/svc/KmRoad$Tyres;->read(I)Ljava/lang/String;

    move-result-object v11

    .line 193
    if-nez v11, :cond_dc

    .line 194
    :goto_35
    if-eqz v10, :cond_53

    .line 195
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "T|"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "\n"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcom/gen5w/launcher/svc/KmRoad;->send(Ljava/lang/String;)V
    :try_end_53
    .catch Ljava/lang/Throwable; {:try_start_2f .. :try_end_53} :catch_10b

    :cond_53
    move-object v12, v10

    move-wide v14, v8

    .line 198
    :goto_55
    if-nez v16, :cond_62

    sub-long v18, v8, v4

    if-eqz v2, :cond_df

    const/16 v10, 0x384

    :goto_5d
    int-to-long v10, v10

    cmp-long v10, v18, v10

    if-ltz v10, :cond_118

    .line 200
    :cond_62
    :try_start_62
    invoke-static {}, Lcom/gen5w/launcher/svc/KmRoad;->cluster()Ljava/lang/String;

    move-result-object v5

    .line 201
    if-eqz v5, :cond_116

    .line 202
    invoke-static {v5}, Lcom/gen5w/launcher/svc/KmRoad$Guide;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 203
    const-string v10, "G|"

    invoke-virtual {v4, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_e3

    const/4 v2, 0x1

    .line 204
    :goto_75
    sput-boolean v2, Lcom/gen5w/launcher/svc/KmRoad;->guides:Z

    .line 205
    if-eqz v2, :cond_9e

    .line 206
    invoke-static {v5}, Lcom/gen5w/launcher/svc/KmRoad;->note(Ljava/lang/String;)V

    .line 207
    invoke-static {}, Lcom/gen5w/launcher/svc/KmPath;->want()V

    .line 208
    invoke-static {}, Lcom/gen5w/launcher/svc/KmPath;->told()Ljava/lang/String;

    move-result-object v5

    .line 209
    if-eqz v5, :cond_9e

    .line 210
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "\n"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/gen5w/launcher/svc/KmRoad;->send(Ljava/lang/String;)V

    .line 211
    invoke-static {v4, v5}, Lcom/gen5w/launcher/svc/KmRoad;->check(Ljava/lang/String;Ljava/lang/String;)V

    .line 214
    :cond_9e
    if-nez v16, :cond_ae

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_ae

    sub-long v10, v8, v6

    const-wide/16 v16, 0xbb8

    cmp-long v5, v10, v16

    if-lez v5, :cond_116

    .line 215
    :cond_ae
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v10, "\n"

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/gen5w/launcher/svc/KmRoad;->send(Ljava/lang/String;)V
    :try_end_c4
    .catch Ljava/lang/Throwable; {:try_start_62 .. :try_end_c4} :catch_111

    move-object v3, v4

    move-wide v6, v8

    move-wide v10, v8

    :goto_c7
    move-object v8, v12

    move v9, v13

    move-wide v4, v10

    .line 225
    :goto_ca
    const-wide/16 v10, 0x12c

    invoke-static {v10, v11}, Landroid/os/SystemClock;->sleep(J)V

    move-object v10, v8

    move v11, v9

    goto/16 :goto_d

    .line 188
    :cond_d3
    const/4 v11, 0x0

    move/from16 v16, v11

    goto/16 :goto_1e

    .line 190
    :cond_d8
    const/16 v11, 0x7530

    goto/16 :goto_26

    :cond_dc
    move-object v10, v11

    .line 193
    goto/16 :goto_35

    .line 198
    :cond_df
    const/16 v10, 0xfa0

    goto/16 :goto_5d

    .line 203
    :cond_e3
    const/4 v2, 0x0

    goto :goto_75

    .line 221
    :catch_e5
    move-exception v8

    move-object/from16 v16, v8

    .line 222
    :goto_e8
    sget-object v8, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "[road] "

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    move-object/from16 v0, v16

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 223
    const-wide/16 v8, 0xbb8

    invoke-static {v8, v9}, Landroid/os/SystemClock;->sleep(J)V

    move-object v8, v10

    move v9, v11

    goto :goto_ca

    .line 227
    :cond_10a
    return-void

    .line 221
    :catch_10b
    move-exception v12

    move-object/from16 v16, v12

    move v11, v13

    move-wide v14, v8

    goto :goto_e8

    :catch_111
    move-exception v16

    move-object v10, v12

    move v11, v13

    move-wide v4, v8

    goto :goto_e8

    :cond_116
    move-wide v10, v8

    goto :goto_c7

    :cond_118
    move-wide v10, v4

    goto :goto_c7

    :cond_11a
    move-object v12, v10

    goto/16 :goto_55
.end method

.method static music(IJ)I
    .registers 12

    .prologue
    .line 273
    sget-object v0, Lcom/gen5w/launcher/svc/KmRoad;->ASK:Lcom/gen5w/launcher/svc/KmAsk;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    const/4 v1, 0x2

    if-ne p0, v1, :cond_12

    const-wide/16 v6, 0x384

    :goto_b
    move v1, p0

    move-wide v4, p1

    invoke-virtual/range {v0 .. v7}, Lcom/gen5w/launcher/svc/KmAsk;->ask(IJJJ)I

    move-result v0

    return v0

    :cond_12
    const-wide/16 v6, 0x9c4

    goto :goto_b
.end method

.method static musicBack(Z)Z
    .registers 7

    .prologue
    .line 284
    sget-object v0, Lcom/gen5w/launcher/svc/KmRoad;->ASK:Lcom/gen5w/launcher/svc/KmAsk;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    const-wide/16 v4, 0x384

    move v1, p0

    invoke-virtual/range {v0 .. v5}, Lcom/gen5w/launcher/svc/KmAsk;->renewBack(ZJJ)Z

    move-result v0

    return v0
.end method

.method static musicStill(IJ)Z
    .registers 12

    .prologue
    .line 280
    sget-object v0, Lcom/gen5w/launcher/svc/KmRoad;->ASK:Lcom/gen5w/launcher/svc/KmAsk;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    const-wide/16 v6, 0x384

    move v1, p0

    move-wide v4, p1

    invoke-virtual/range {v0 .. v7}, Lcom/gen5w/launcher/svc/KmAsk;->renew(IJJJ)Z

    move-result v0

    return v0
.end method

.method static noMusic(I)V
    .registers 2

    .prologue
    .line 293
    sget-object v0, Lcom/gen5w/launcher/svc/KmRoad;->ASK:Lcom/gen5w/launcher/svc/KmAsk;

    invoke-virtual {v0, p0}, Lcom/gen5w/launcher/svc/KmAsk;->drop(I)V

    .line 294
    return-void
.end method

.method private static note(Ljava/lang/String;)V
    .registers 12

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 369
    :try_start_2
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 371
    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    array-length v7, v6

    move v4, v1

    move v0, v1

    :goto_10
    if-ge v4, v7, :cond_98

    aget-object v8, v6, v4

    .line 372
    const-string v3, "  TBT SubInfo"

    invoke-virtual {v8, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_112

    move v3, v2

    .line 375
    :goto_1d
    if-eqz v3, :cond_8d

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_8d

    const-string v0, "Compass"

    invoke-virtual {v8, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_8d

    .line 376
    const/16 v0, 0x3d

    invoke-virtual {v8, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v9

    .line 377
    const-string v0, "Name"

    invoke-virtual {v8, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_57

    const-string v0, "List"

    invoke-virtual {v8, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_57

    const-string v0, "LineInfo"

    invoke-virtual {v8, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_57

    const-string v0, "HighWay"

    invoke-virtual {v8, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_91

    :cond_57
    move v0, v2

    .line 378
    :goto_58
    if-eqz v0, :cond_93

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v10, v9, 0x10

    if-le v0, v10, :cond_93

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v10, 0x0

    add-int/lit8 v9, v9, 0x10

    invoke-virtual {v8, v10, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v9, ".."

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_84
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v8, " ; "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 371
    :cond_8d
    add-int/lit8 v4, v4, 0x1

    move v0, v3

    goto :goto_10

    :cond_91
    move v0, v1

    .line 377
    goto :goto_58

    .line 378
    :cond_93
    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_84

    .line 381
    :cond_98
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "[0-9.]+"

    const-string v2, "#"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 382
    new-instance v1, Ljava/io/File;

    const-string v2, "/data/local/tmp/km-guide.txt"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 383
    sget-object v2, Lcom/gen5w/launcher/svc/KmRoad;->noted:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_106

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/32 v6, 0x30d40

    cmp-long v2, v2, v6

    if-gez v2, :cond_106

    .line 384
    sput-object v0, Lcom/gen5w/launcher/svc/KmRoad;->noted:Ljava/lang/String;

    .line 385
    new-instance v2, Ljava/io/FileWriter;

    const/4 v0, 0x1

    invoke-direct {v2, v1, v0}, Ljava/io/FileWriter;-><init>(Ljava/io/File;Z)V
    :try_end_c6
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_c6} :catch_10c

    .line 387
    :try_start_c6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    const-wide/16 v8, 0x3e8

    div-long/2addr v6, v8

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/gen5w/launcher/svc/KmRoad$Guide;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "\\|[^|]*$"

    const-string v4, "|"

    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " <- "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V
    :try_end_103
    .catchall {:try_start_c6 .. :try_end_103} :catchall_107

    .line 389
    :try_start_103
    invoke-virtual {v2}, Ljava/io/FileWriter;->close()V

    .line 395
    :cond_106
    :goto_106
    return-void

    .line 389
    :catchall_107
    move-exception v0

    invoke-virtual {v2}, Ljava/io/FileWriter;->close()V

    .line 390
    throw v0
    :try_end_10c
    .catch Ljava/lang/Throwable; {:try_start_103 .. :try_end_10c} :catch_10c

    .line 392
    :catch_10c
    move-exception v0

    .line 393
    const-string v0, ""

    sput-object v0, Lcom/gen5w/launcher/svc/KmRoad;->noted:Ljava/lang/String;

    goto :goto_106

    :cond_112
    move v3, v0

    goto/16 :goto_1d
.end method

.method private static declared-synchronized over()Z
    .registers 2

    .prologue
    .line 169
    const-class v1, Lcom/gen5w/launcher/svc/KmRoad;

    monitor-enter v1

    :try_start_3
    sget-object v0, Lcom/gen5w/launcher/svc/KmRoad;->CLIENTS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 170
    const/4 v0, 0x0

    sput-object v0, Lcom/gen5w/launcher/svc/KmRoad;->watcher:Ljava/lang/Thread;
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_13

    .line 171
    const/4 v0, 0x1

    .line 173
    :goto_f
    monitor-exit v1

    return v0

    :cond_11
    const/4 v0, 0x0

    goto :goto_f

    .line 169
    :catchall_13
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method static pick(Ljava/io/BufferedReader;)Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 355
    new-instance v2, Ljava/lang/StringBuilder;

    const/16 v0, 0x1000

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    move v0, v1

    .line 357
    :cond_9
    :goto_9
    invoke-virtual {p0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_37

    .line 358
    if-eqz v0, :cond_30

    const-string v0, "  SLIF"

    invoke-virtual {v3, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2e

    const/4 v0, 0x1

    .line 359
    :goto_1a
    if-eqz v0, :cond_9

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    const/16 v5, 0x4000

    if-ge v4, v5, :cond_9

    .line 360
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0xa

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_9

    :cond_2e
    move v0, v1

    .line 358
    goto :goto_1a

    :cond_30
    const-string v0, "Navigation Cluster"

    invoke-virtual {v3, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    goto :goto_1a

    .line 363
    :cond_37
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static said()Ljava/lang/String;
    .registers 1

    .prologue
    .line 297
    sget-object v0, Lcom/gen5w/launcher/svc/KmRoad;->ASK:Lcom/gen5w/launcher/svc/KmAsk;

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/KmAsk;->said()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static send(Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 301
    sget-object v0, Lcom/gen5w/launcher/svc/KmRoad;->CLIENTS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_6
    :goto_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gen5w/launcher/svc/KmOut;

    .line 302
    invoke-virtual {v0, p0}, Lcom/gen5w/launcher/svc/KmOut;->say(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_6

    .line 303
    sget-object v2, Lcom/gen5w/launcher/svc/KmRoad;->CLIENTS:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    goto :goto_6

    .line 306
    :cond_1e
    return-void
.end method

.method static start()V
    .registers 2

    .prologue
    .line 68
    invoke-static {}, Lcom/gen5w/launcher/svc/KmScene;->start()V

    .line 69
    new-instance v0, Lcom/gen5w/launcher/svc/KmRoad$2;

    const-string v1, "km-road-server"

    invoke-direct {v0, v1}, Lcom/gen5w/launcher/svc/KmRoad$2;-><init>(Ljava/lang/String;)V

    .line 95
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 96
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 97
    return-void
.end method

.method private static declared-synchronized watch()V
    .registers 3

    .prologue
    .line 155
    const-class v1, Lcom/gen5w/launcher/svc/KmRoad;

    monitor-enter v1

    :try_start_3
    sget-object v0, Lcom/gen5w/launcher/svc/KmRoad;->watcher:Ljava/lang/Thread;

    if-nez v0, :cond_1e

    .line 156
    new-instance v0, Lcom/gen5w/launcher/svc/KmRoad$4;

    const-string v2, "km-road"

    invoke-direct {v0, v2}, Lcom/gen5w/launcher/svc/KmRoad$4;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/gen5w/launcher/svc/KmRoad;->watcher:Ljava/lang/Thread;

    .line 162
    sget-object v0, Lcom/gen5w/launcher/svc/KmRoad;->watcher:Ljava/lang/Thread;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 163
    sget-object v0, Lcom/gen5w/launcher/svc/KmRoad;->watcher:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 164
    invoke-static {}, Lcom/gen5w/launcher/svc/KmRoad$Hold;->follow()V
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_20

    .line 166
    :cond_1e
    monitor-exit v1

    return-void

    .line 155
    :catchall_20
    move-exception v0

    monitor-exit v1

    throw v0
.end method

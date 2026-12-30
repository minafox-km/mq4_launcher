.class final Lcom/gen5w/launcher/render/KmNames;
.super Ljava/lang/Object;
.source "KmNames.java"


# static fields
.field static final HIGH:I

.field static final KEY:Ljava/lang/String; = "map_names"

.field private static final MAP:I = 0x3

.field private static final PAGE:Ljava/lang/String; = "map_names_page"

.field private static final SHAPE:I = 0x5dc

.field private static final SIDE:Z

.field private static final TAG:Ljava/lang/String; = "KmMap"

.field private static final TRIES:I = 0x3

.field static final WIDE:I = 0x280

.field private static line:Landroid/net/LocalSocket;

.field private static volatile misses:I

.field private static over:Ljava/util/concurrent/CountDownLatch;

.field private static owner:Lcom/gen5w/launcher/render/MapCard;

.field private static volatile plain:Ljava/lang/String;

.field private static volatile rests:J

.field private static volatile why:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    .line 34
    const-class v0, Lcom/gen5w/launcher/render/KmNames;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.mq4.sidewidget"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/gen5w/launcher/render/KmNames;->SIDE:Z

    .line 37
    sget-boolean v0, Lcom/gen5w/launcher/render/KmNames;->SIDE:Z

    if-eqz v0, :cond_17

    const/16 v0, 0x2d0

    :goto_14
    sput v0, Lcom/gen5w/launcher/render/KmNames;->HIGH:I

    return-void

    :cond_17
    const/16 v0, 0x276

    goto :goto_14
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;)V
    .registers 1

    .prologue
    .line 27
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmNames;->back(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$100()Lcom/gen5w/launcher/render/MapCard;
    .registers 1

    .prologue
    .line 27
    sget-object v0, Lcom/gen5w/launcher/render/KmNames;->owner:Lcom/gen5w/launcher/render/MapCard;

    return-object v0
.end method

.method static synthetic access$200(Lcom/gen5w/launcher/render/MapCard;Z)Ljava/lang/String;
    .registers 3

    .prologue
    .line 27
    invoke-static {p0, p1}, Lcom/gen5w/launcher/render/KmNames;->shape(Lcom/gen5w/launcher/render/MapCard;Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$300(Lcom/gen5w/launcher/render/MapCard;I)Ljava/lang/String;
    .registers 3

    .prologue
    .line 27
    invoke-static {p0, p1}, Lcom/gen5w/launcher/render/KmNames;->tell(Lcom/gen5w/launcher/render/MapCard;I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$400(Lcom/gen5w/launcher/render/MapCard;J)V
    .registers 4

    .prologue
    .line 27
    invoke-static {p0, p1, p2}, Lcom/gen5w/launcher/render/KmNames;->plainly(Lcom/gen5w/launcher/render/MapCard;J)V

    return-void
.end method

.method static synthetic access$502(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .prologue
    .line 27
    sput-object p0, Lcom/gen5w/launcher/render/KmNames;->why:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$600()Ljava/lang/String;
    .registers 1

    .prologue
    .line 27
    sget-object v0, Lcom/gen5w/launcher/render/KmNames;->plain:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$602(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .prologue
    .line 27
    sput-object p0, Lcom/gen5w/launcher/render/KmNames;->plain:Ljava/lang/String;

    return-object p0
.end method

.method static after(Lcom/gen5w/launcher/render/MapCard;)V
    .registers 6

    .prologue
    .line 258
    const-class v1, Lcom/gen5w/launcher/render/KmNames;

    monitor-enter v1

    .line 259
    :try_start_3
    sget-object v0, Lcom/gen5w/launcher/render/KmNames;->owner:Lcom/gen5w/launcher/render/MapCard;

    if-ne v0, p0, :cond_b

    sget-object v0, Lcom/gen5w/launcher/render/KmNames;->line:Landroid/net/LocalSocket;

    if-nez v0, :cond_d

    .line 260
    :cond_b
    monitor-exit v1

    .line 287
    :goto_c
    return-void

    .line 262
    :cond_d
    sget-object v2, Lcom/gen5w/launcher/render/KmNames;->line:Landroid/net/LocalSocket;

    .line 263
    sget-object v3, Lcom/gen5w/launcher/render/KmNames;->over:Ljava/util/concurrent/CountDownLatch;

    .line 264
    const/4 v0, 0x0

    sput-object v0, Lcom/gen5w/launcher/render/KmNames;->line:Landroid/net/LocalSocket;

    .line 265
    const/4 v0, 0x0

    sput-object v0, Lcom/gen5w/launcher/render/KmNames;->owner:Lcom/gen5w/launcher/render/MapCard;

    .line 266
    monitor-exit v1
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_51

    .line 267
    sget-boolean v0, Lcom/gen5w/launcher/render/KmNames;->SIDE:Z

    if-eqz v0, :cond_20

    .line 269
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/KmNames;->shape(Lcom/gen5w/launcher/render/MapCard;Z)Ljava/lang/String;

    .line 273
    :cond_20
    :try_start_20
    invoke-static {}, Lcom/gen5w/launcher/render/KmNames;->open()Z

    move-result v0

    .line 274
    if-eqz v0, :cond_2f

    .line 276
    const-wide/16 v0, 0x190

    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    .line 277
    invoke-static {}, Lcom/gen5w/launcher/render/KmNames;->open()Z

    move-result v0

    .line 279
    :cond_2f
    invoke-virtual {v2}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    if-eqz v0, :cond_54

    const/16 v0, 0x72

    :goto_37
    invoke-virtual {v1, v0}, Ljava/io/OutputStream;->write(I)V

    .line 280
    invoke-virtual {v2}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    .line 281
    const-wide/16 v0, 0x2

    sget-object v4, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v3, v0, v1, v4}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    .line 282
    const-wide/16 v0, 0x32

    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V
    :try_end_4d
    .catch Ljava/lang/Throwable; {:try_start_20 .. :try_end_4d} :catch_57

    .line 286
    :goto_4d
    invoke-static {v2}, Lcom/gen5w/launcher/render/KmNames;->close(Landroid/net/LocalSocket;)V

    goto :goto_c

    .line 266
    :catchall_51
    move-exception v0

    :try_start_52
    monitor-exit v1
    :try_end_53
    .catchall {:try_start_52 .. :try_end_53} :catchall_51

    throw v0

    .line 279
    :cond_54
    const/16 v0, 0x65

    goto :goto_37

    .line 283
    :catch_57
    move-exception v0

    .line 284
    const-string v1, "KmMap"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "names: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4d
.end method

.method private static back(Landroid/content/Context;)V
    .registers 7

    .prologue
    .line 342
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmNames;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "map_names_page"

    const/4 v2, -0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 343
    if-gez v1, :cond_e

    .line 355
    :cond_d
    :goto_d
    return-void

    .line 346
    :cond_e
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmNames;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "map_names_page"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 348
    :try_start_1f
    invoke-static {}, Lcom/gen5w/launcher/render/KmNames;->service()Ljava/lang/Object;

    move-result-object v2

    .line 349
    if-eqz v2, :cond_d

    const-string v0, "getCurrentView"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Class;

    invoke-static {v0, v3}, Lcom/gen5w/launcher/render/KmNames;->method(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v3, 0x3

    if-ne v0, v3, :cond_d

    .line 350
    const-string v0, "setCurrentView"

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Class;

    const/4 v4, 0x0

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v3, v4

    const/4 v4, 0x1

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v5, v3, v4

    invoke-static {v0, v3}, Lcom/gen5w/launcher/render/KmNames;->method(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v3, v4

    const/4 v1, 0x1

    const/4 v4, 0x1

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    aput-object v4, v3, v1

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_66
    .catch Ljava/lang/Throwable; {:try_start_1f .. :try_end_66} :catch_67

    goto :goto_d

    .line 352
    :catch_67
    move-exception v0

    .line 353
    const-string v1, "KmMap"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "names: back: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_d
.end method

.method static before(Lcom/gen5w/launcher/render/MapCard;)V
    .registers 9

    .prologue
    .line 112
    sget-boolean v0, Lcom/gen5w/launcher/render/KmNames;->SIDE:Z

    if-eqz v0, :cond_f

    invoke-static {}, Lcom/gen5w/launcher/render/KmNames;->open()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 114
    const-wide/16 v0, 0x258

    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    .line 116
    :cond_f
    sget-boolean v0, Lcom/gen5w/launcher/render/KmNames;->SIDE:Z

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/KmNames;->shape(Lcom/gen5w/launcher/render/MapCard;Z)Ljava/lang/String;

    move-result-object v0

    .line 117
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/MapCard;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/gen5w/launcher/render/KmNames;->page(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 118
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 119
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmNames;->take(Lcom/gen5w/launcher/render/MapCard;)Z

    move-result v4

    .line 120
    const-string v5, "KmMap"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "names: size "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ", page "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mark "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-eqz v4, :cond_90

    const-string v0, "on"

    :goto_4a
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " in "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    sub-long v2, v6, v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ms"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 121
    if-eqz v4, :cond_7a

    sget-boolean v0, Lcom/gen5w/launcher/render/KmNames;->SIDE:Z

    if-eqz v0, :cond_7a

    .line 123
    const-class v1, Lcom/gen5w/launcher/render/KmNames;

    monitor-enter v1

    .line 124
    :try_start_74
    sget-object v0, Lcom/gen5w/launcher/render/KmNames;->over:Ljava/util/concurrent/CountDownLatch;

    .line 125
    monitor-exit v1
    :try_end_77
    .catchall {:try_start_74 .. :try_end_77} :catchall_93

    .line 126
    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/KmNames;->keepShape(Lcom/gen5w/launcher/render/MapCard;Ljava/util/concurrent/CountDownLatch;)V

    .line 128
    :cond_7a
    if-nez v4, :cond_8f

    .line 130
    sget v0, Lcom/gen5w/launcher/render/KmNames;->misses:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/gen5w/launcher/render/KmNames;->misses:I

    .line 131
    sget-boolean v0, Lcom/gen5w/launcher/render/KmNames;->SIDE:Z

    if-eqz v0, :cond_8a

    .line 132
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/KmNames;->shape(Lcom/gen5w/launcher/render/MapCard;Z)Ljava/lang/String;

    .line 134
    :cond_8a
    const-wide/16 v0, 0x4e20

    invoke-static {p0, v0, v1}, Lcom/gen5w/launcher/render/KmNames;->plainly(Lcom/gen5w/launcher/render/MapCard;J)V

    .line 136
    :cond_8f
    return-void

    .line 120
    :cond_90
    sget-object v0, Lcom/gen5w/launcher/render/KmNames;->why:Ljava/lang/String;

    goto :goto_4a

    .line 125
    :catchall_93
    move-exception v0

    :try_start_94
    monitor-exit v1
    :try_end_95
    .catchall {:try_start_94 .. :try_end_95} :catchall_93

    throw v0
.end method

.method private static close(Landroid/net/LocalSocket;)V
    .registers 2

    .prologue
    .line 291
    if-eqz p0, :cond_5

    .line 292
    :try_start_2
    invoke-virtual {p0}, Landroid/net/LocalSocket;->close()V
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_5} :catch_6

    .line 297
    :cond_5
    :goto_5
    return-void

    .line 294
    :catch_6
    move-exception v0

    goto :goto_5
.end method

.method static failed(I)V
    .registers 5

    .prologue
    .line 99
    const/4 v0, 0x1

    if-ne p0, v0, :cond_2d

    .line 100
    sget v0, Lcom/gen5w/launcher/render/KmNames;->misses:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/gen5w/launcher/render/KmNames;->misses:I

    .line 101
    const-string v1, "KmMap"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "names: no picture, "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v2, Lcom/gen5w/launcher/render/KmNames;->misses:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v0, Lcom/gen5w/launcher/render/KmNames;->why:Ljava/lang/String;

    if-nez v0, :cond_2e

    const-string v0, ""

    :goto_22
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 103
    :cond_2d
    return-void

    .line 101
    :cond_2e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ", "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v3, Lcom/gen5w/launcher/render/KmNames;->why:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_22
.end method

.method static fresh()V
    .registers 2

    .prologue
    .line 60
    const/4 v0, 0x0

    sput v0, Lcom/gen5w/launcher/render/KmNames;->misses:I

    .line 61
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/gen5w/launcher/render/KmNames;->rests:J

    .line 62
    return-void
.end method

.method private static keepShape(Lcom/gen5w/launcher/render/MapCard;Ljava/util/concurrent/CountDownLatch;)V
    .registers 4

    .prologue
    .line 145
    new-instance v0, Lcom/gen5w/launcher/render/KmNames$2;

    const-string v1, "km-names-shape"

    invoke-direct {v0, v1, p1, p0}, Lcom/gen5w/launcher/render/KmNames$2;-><init>(Ljava/lang/String;Ljava/util/concurrent/CountDownLatch;Lcom/gen5w/launcher/render/MapCard;)V

    .line 162
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 163
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 164
    return-void
.end method

.method static listen(Landroid/net/LocalSocket;Lcom/gen5w/launcher/render/MapCard;Ljava/util/concurrent/CountDownLatch;Ljava/util/concurrent/CountDownLatch;)V
    .registers 10

    .prologue
    .line 206
    new-instance v0, Lcom/gen5w/launcher/render/KmNames$4;

    const-string v1, "km-names-line"

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/KmNames$4;-><init>(Ljava/lang/String;Landroid/net/LocalSocket;Lcom/gen5w/launcher/render/MapCard;Ljava/util/concurrent/CountDownLatch;Ljava/util/concurrent/CountDownLatch;)V

    .line 245
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 246
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 247
    return-void
.end method

.method private static varargs method(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class",
            "<*>;)",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 316
    const-string v0, "com.hkmc.split.manager.ISplitScreenInterfaces"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    return-object v0
.end method

.method static on(Landroid/content/Context;)Z
    .registers 4

    .prologue
    const/4 v0, 0x0

    .line 65
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmNames;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "map_names"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-eqz v1, :cond_e

    const/4 v0, 0x1

    :cond_e
    return v0
.end method

.method private static open()Z
    .registers 7

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 302
    :try_start_2
    invoke-static {}, Lcom/gen5w/launcher/render/KmNames;->service()Ljava/lang/Object;

    move-result-object v0

    .line 303
    if-eqz v0, :cond_2f

    const-string v3, "isSplitScreenOn"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v6, v4, v5

    invoke-static {v3, v4}, Lcom/gen5w/launcher/render/KmNames;->method(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    aput-object v6, v4, v5

    invoke-virtual {v3, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z
    :try_end_2a
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2a} :catch_31

    move-result v0

    if-eqz v0, :cond_2f

    move v0, v1

    .line 305
    :goto_2e
    return v0

    :cond_2f
    move v0, v2

    .line 303
    goto :goto_2e

    .line 304
    :catch_31
    move-exception v0

    move v0, v2

    .line 305
    goto :goto_2e
.end method

.method private static page(Landroid/content/Context;)Ljava/lang/String;
    .registers 7

    .prologue
    const/4 v3, 0x3

    .line 322
    :try_start_1
    invoke-static {}, Lcom/gen5w/launcher/render/KmNames;->service()Ljava/lang/Object;

    move-result-object v1

    .line 323
    if-nez v1, :cond_a

    .line 324
    const-string v0, "no service"

    .line 337
    :goto_9
    return-object v0

    .line 326
    :cond_a
    const-string v0, "getCurrentView"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Class;

    invoke-static {v0, v2}, Lcom/gen5w/launcher/render/KmNames;->method(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 327
    if-ne v0, v3, :cond_25

    .line 328
    const-string v0, "map"

    goto :goto_9

    .line 330
    :cond_25
    sget-boolean v2, Lcom/gen5w/launcher/render/KmNames;->SIDE:Z

    if-nez v2, :cond_46

    invoke-static {p0}, Lcom/gen5w/launcher/render/KmNames;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "map_names_page"

    invoke-interface {v2, v3}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_46

    .line 331
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmNames;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "map_names_page"

    invoke-interface {v2, v3, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 333
    :cond_46
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " to map: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "setCurrentView"

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Class;

    const/4 v4, 0x0

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v3, v4

    const/4 v4, 0x1

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v5, v3, v4

    invoke-static {v2, v3}, Lcom/gen5w/launcher/render/KmNames;->method(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    const/4 v5, 0x3

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    const/4 v4, 0x1

    const/4 v5, 0x1

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-virtual {v2, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_86
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_1 .. :try_end_86} :catch_88
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_86} :catch_93

    move-result-object v0

    goto :goto_9

    .line 334
    :catch_88
    move-exception v0

    .line 335
    invoke-virtual {v0}, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_9

    .line 336
    :catch_93
    move-exception v0

    .line 337
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_9
.end method

.method private static plainly(Lcom/gen5w/launcher/render/MapCard;J)V
    .registers 6

    .prologue
    .line 168
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    add-long/2addr v0, p1

    sput-wide v0, Lcom/gen5w/launcher/render/KmNames;->rests:J

    .line 169
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/gen5w/launcher/render/KmNames$3;

    invoke-direct {v1, p0}, Lcom/gen5w/launcher/render/KmNames$3;-><init>(Lcom/gen5w/launcher/render/MapCard;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 175
    return-void
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .prologue
    .line 55
    sget-boolean v0, Lcom/gen5w/launcher/render/KmNames;->SIDE:Z

    if-eqz v0, :cond_c

    const-string v0, "km_side"

    :goto_6
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0

    :cond_c
    const-string v0, "km_center_ring"

    goto :goto_6
.end method

.method private static service()Ljava/lang/Object;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 310
    const-string v0, "android.os.ServiceManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v2, "getService"

    new-array v3, v7, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    aput-object v4, v3, v6

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v2, v7, [Ljava/lang/Object;

    const-string v3, "com.mobis.splitscreen.right.SplitScreenHome"

    aput-object v3, v2, v6

    .line 311
    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/IBinder;

    .line 312
    if-nez v0, :cond_25

    move-object v0, v1

    :goto_24
    return-object v0

    :cond_25
    const-string v2, "com.hkmc.split.manager.ISplitScreenInterfaces$Stub"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "asInterface"

    new-array v4, v7, [Ljava/lang/Class;

    const-class v5, Landroid/os/IBinder;

    aput-object v5, v4, v6

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v7, [Ljava/lang/Object;

    aput-object v0, v3, v6

    invoke-virtual {v2, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_24
.end method

.method private static shape(Lcom/gen5w/launcher/render/MapCard;Z)Ljava/lang/String;
    .registers 7

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 140
    const/16 v2, 0x14

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/16 v4, 0x64

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v0

    if-eqz p1, :cond_1c

    :goto_11
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v3, v1

    invoke-static {p0, v2, v3}, Lcom/gen5w/launcher/render/MapCard;->ask(Lcom/gen5w/launcher/render/MapCard;I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_1c
    move v0, v1

    goto :goto_11
.end method

.method static size(I)V
    .registers 3

    .prologue
    .line 107
    const/4 v0, 0x1

    if-ne p0, v0, :cond_b

    const/16 v0, 0x280

    :goto_5
    sget v1, Lcom/gen5w/launcher/render/KmNames;->HIGH:I

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/KmPaint;->real(II)V

    .line 108
    return-void

    .line 107
    :cond_b
    const/4 v0, 0x0

    goto :goto_5
.end method

.method private static take(Lcom/gen5w/launcher/render/MapCard;)Z
    .registers 7

    .prologue
    const/4 v0, 0x1

    .line 179
    new-instance v2, Landroid/net/LocalSocket;

    invoke-direct {v2}, Landroid/net/LocalSocket;-><init>()V

    .line 181
    :try_start_6
    new-instance v1, Landroid/net/LocalSocketAddress;

    const-string v3, "km.names"

    invoke-direct {v1, v3}, Landroid/net/LocalSocketAddress;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Landroid/net/LocalSocket;->connect(Landroid/net/LocalSocketAddress;)V

    .line 182
    new-instance v1, Ljava/util/concurrent/CountDownLatch;

    const/4 v3, 0x1

    invoke-direct {v1, v3}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 183
    new-instance v3, Ljava/util/concurrent/CountDownLatch;

    const/4 v4, 0x1

    invoke-direct {v3, v4}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 184
    const-class v4, Lcom/gen5w/launcher/render/KmNames;

    monitor-enter v4
    :try_end_1f
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_1f} :catch_41

    .line 185
    :try_start_1f
    sget-object v5, Lcom/gen5w/launcher/render/KmNames;->line:Landroid/net/LocalSocket;

    invoke-static {v5}, Lcom/gen5w/launcher/render/KmNames;->close(Landroid/net/LocalSocket;)V

    .line 186
    sput-object v2, Lcom/gen5w/launcher/render/KmNames;->line:Landroid/net/LocalSocket;

    .line 187
    sput-object p0, Lcom/gen5w/launcher/render/KmNames;->owner:Lcom/gen5w/launcher/render/MapCard;

    .line 188
    sput-object v3, Lcom/gen5w/launcher/render/KmNames;->over:Ljava/util/concurrent/CountDownLatch;

    .line 189
    monitor-exit v4
    :try_end_2b
    .catchall {:try_start_1f .. :try_end_2b} :catchall_3e

    .line 190
    :try_start_2b
    const-string v4, "no answer"

    sput-object v4, Lcom/gen5w/launcher/render/KmNames;->why:Ljava/lang/String;

    .line 191
    invoke-static {v2, p0, v1, v3}, Lcom/gen5w/launcher/render/KmNames;->listen(Landroid/net/LocalSocket;Lcom/gen5w/launcher/render/MapCard;Ljava/util/concurrent/CountDownLatch;Ljava/util/concurrent/CountDownLatch;)V

    .line 192
    const-wide/16 v4, 0x6

    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v1, v4, v5, v3}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_39
    .catch Ljava/lang/Throwable; {:try_start_2b .. :try_end_39} :catch_41

    .line 201
    :goto_39
    sget-object v1, Lcom/gen5w/launcher/render/KmNames;->why:Ljava/lang/String;

    if-nez v1, :cond_57

    :goto_3d
    return v0

    .line 189
    :catchall_3e
    move-exception v1

    :try_start_3f
    monitor-exit v4
    :try_end_40
    .catchall {:try_start_3f .. :try_end_40} :catchall_3e

    :try_start_40
    throw v1
    :try_end_41
    .catch Ljava/lang/Throwable; {:try_start_40 .. :try_end_41} :catch_41

    .line 193
    :catch_41
    move-exception v1

    .line 194
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/gen5w/launcher/render/KmNames;->why:Ljava/lang/String;

    .line 195
    const-class v1, Lcom/gen5w/launcher/render/KmNames;

    monitor-enter v1

    .line 196
    :try_start_4b
    sget-object v3, Lcom/gen5w/launcher/render/KmNames;->line:Landroid/net/LocalSocket;

    if-eq v3, v2, :cond_52

    .line 197
    invoke-static {v2}, Lcom/gen5w/launcher/render/KmNames;->close(Landroid/net/LocalSocket;)V

    .line 199
    :cond_52
    monitor-exit v1

    goto :goto_39

    :catchall_54
    move-exception v0

    monitor-exit v1
    :try_end_56
    .catchall {:try_start_4b .. :try_end_56} :catchall_54

    throw v0

    .line 201
    :cond_57
    const/4 v0, 0x0

    goto :goto_3d
.end method

.method static tap(Landroid/content/Context;)V
    .registers 6

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 73
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmNames;->on(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_36

    move v0, v1

    .line 74
    :goto_9
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmNames;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "map_names"

    if-eqz v0, :cond_38

    :goto_15
    invoke-interface {v3, v4, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "map_bad"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 75
    invoke-static {}, Lcom/gen5w/launcher/render/KmNames;->fresh()V

    .line 76
    if-nez v0, :cond_31

    .line 77
    new-instance v0, Lcom/gen5w/launcher/render/KmNames$1;

    const-string v1, "km-names"

    invoke-direct {v0, v1, p0}, Lcom/gen5w/launcher/render/KmNames$1;-><init>(Ljava/lang/String;Landroid/content/Context;)V

    .line 82
    invoke-virtual {v0}, Lcom/gen5w/launcher/render/KmNames$1;->start()V

    .line 84
    :cond_31
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/gen5w/launcher/render/MapCard;->anew(Landroid/view/View;)V

    .line 85
    return-void

    :cond_36
    move v0, v2

    .line 73
    goto :goto_9

    :cond_38
    move v1, v2

    .line 74
    goto :goto_15
.end method

.method private static tell(Lcom/gen5w/launcher/render/MapCard;I)Ljava/lang/String;
    .registers 7

    .prologue
    const/4 v4, 0x4

    const/4 v3, 0x0

    .line 251
    const/16 v0, 0x9

    new-array v0, v0, [Ljava/lang/Object;

    const/16 v1, 0x1389

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v3

    const/4 v1, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v4

    const/4 v1, 0x5

    const-string v2, ""

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, ""

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, ""

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, ""

    aput-object v2, v0, v1

    invoke-static {p0, v4, v0}, Lcom/gen5w/launcher/render/MapCard;->ask(Lcom/gen5w/launcher/render/MapCard;I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static way(Landroid/content/Context;)I
    .registers 5

    .prologue
    .line 90
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "km_split_on"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 91
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_14

    .line 92
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 94
    :cond_14
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmNames;->on(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2b

    sget v0, Lcom/gen5w/launcher/render/KmNames;->misses:I

    const/4 v1, 0x3

    if-ge v0, v1, :cond_2b

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sget-wide v2, Lcom/gen5w/launcher/render/KmNames;->rests:J

    cmp-long v0, v0, v2

    if-ltz v0, :cond_2b

    const/4 v0, 0x1

    :goto_2a
    return v0

    :cond_2b
    const/4 v0, 0x0

    goto :goto_2a
.end method

.method static words(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 69
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmNames;->on(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_e

    sget v0, Lcom/gen5w/launcher/render/KmNames;->misses:I

    const/4 v1, 0x3

    if-lt v0, v1, :cond_e

    const-string v0, "\uac74\ubb3c\u00b7\uc0c1\ud638 \uc774\ub984 (\uc9c0\ub3c4\uac00 \uc548 \ub098\uc634)"

    :goto_d
    return-object v0

    :cond_e
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmNames;->on(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1b

    sget-object v0, Lcom/gen5w/launcher/render/KmNames;->plain:Ljava/lang/String;

    if-eqz v0, :cond_1b

    const-string v0, "\uac74\ubb3c\u00b7\uc0c1\ud638 \uc774\ub984 (\ubc29\ud5a5\u00b7\uc120 \uad75\uae30\ub294 \uc21c\uc815)"

    goto :goto_d

    :cond_1b
    const-string v0, "\uc21c\uc815 \uc9c0\ub3c4\uc5d0 \uac74\ubb3c\u00b7\uc0c1\ud638 \uc774\ub984"

    goto :goto_d
.end method

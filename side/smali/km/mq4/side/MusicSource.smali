.class final Lkm/mq4/side/MusicSource;
.super Ljava/lang/Object;
.source "MusicSource.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkm/mq4/side/MusicSource$Hint;,
        Lkm/mq4/side/MusicSource$Check;
    }
.end annotation


# static fields
.field private static final AM:I = 0x4

.field private static final AUTO:I = 0x74

.field static final BLUE:I = 0x1

.field private static final BT:I = 0x36

.field private static final CARPLAY:I = 0x73

.field private static final FM:I = 0x2

.field private static final FM2:I = 0x3

.field private static final MAIN:Landroid/os/Handler;

.field static final PHONE:I = 0x0

.field static final RADIO:I = 0x2

.field private static final TAG:Ljava/lang/String; = "KmSource"

.field private static final USB:I = 0x31

.field private static app:Landroid/content/Context;

.field private static volatile band:I

.field private static hint:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Lkm/mq4/side/MusicSource$Hint;",
            ">;"
        }
    .end annotation
.end field

.field private static manager:Ljava/lang/Object;

.field private static volatile modes:[I

.field private static volatile now:I

.field private static openedAt:J

.field private static volatile turn:I

.field private static wanted:I

.field private static wantedAt:J

.field private static worker:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    .line 34
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lkm/mq4/side/MusicSource;->MAIN:Landroid/os/Handler;

    .line 40
    const/4 v0, 0x2

    sput v0, Lkm/mq4/side/MusicSource;->band:I

    .line 41
    const/4 v0, -0x1

    sput v0, Lkm/mq4/side/MusicSource;->wanted:I

    .line 43
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lkm/mq4/side/MusicSource;->hint:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()V
    .registers 0

    .prologue
    .line 29
    invoke-static {}, Lkm/mq4/side/MusicSource;->look()V

    return-void
.end method

.method static synthetic access$100()[I
    .registers 1

    .prologue
    .line 29
    sget-object v0, Lkm/mq4/side/MusicSource;->modes:[I

    return-object v0
.end method

.method static synthetic access$1002(I)I
    .registers 1

    .prologue
    .line 29
    sput p0, Lkm/mq4/side/MusicSource;->wanted:I

    return p0
.end method

.method static synthetic access$1100(I)Z
    .registers 2

    .prologue
    .line 29
    invoke-static {p0}, Lkm/mq4/side/MusicSource;->seen(I)Z

    move-result v0

    return v0
.end method

.method static synthetic access$1200(I)V
    .registers 1

    .prologue
    .line 29
    invoke-static {p0}, Lkm/mq4/side/MusicSource;->screen(I)V

    return-void
.end method

.method static synthetic access$1300()Landroid/os/Handler;
    .registers 1

    .prologue
    .line 29
    sget-object v0, Lkm/mq4/side/MusicSource;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$1400(Ljava/lang/Runnable;)V
    .registers 1

    .prologue
    .line 29
    invoke-static {p0}, Lkm/mq4/side/MusicSource;->work(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$200()I
    .registers 1

    .prologue
    .line 29
    sget v0, Lkm/mq4/side/MusicSource;->now:I

    return v0
.end method

.method static synthetic access$300(IZ)Z
    .registers 3

    .prologue
    .line 29
    invoke-static {p0, p1}, Lkm/mq4/side/MusicSource;->launch(IZ)Z

    move-result v0

    return v0
.end method

.method static synthetic access$400(IIZ)V
    .registers 3

    .prologue
    .line 29
    invoke-static {p0, p1, p2}, Lkm/mq4/side/MusicSource;->done(IIZ)V

    return-void
.end method

.method static synthetic access$500()Landroid/os/Handler;
    .registers 1

    .prologue
    .line 29
    sget-object v0, Lkm/mq4/side/MusicSource;->worker:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$600()I
    .registers 1

    .prologue
    .line 29
    sget v0, Lkm/mq4/side/MusicSource;->turn:I

    return v0
.end method

.method static synthetic access$700(Ljava/lang/String;)V
    .registers 1

    .prologue
    .line 29
    invoke-static {p0}, Lkm/mq4/side/MusicSource;->note(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$800()Landroid/content/Context;
    .registers 1

    .prologue
    .line 29
    sget-object v0, Lkm/mq4/side/MusicSource;->app:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$802(Landroid/content/Context;)Landroid/content/Context;
    .registers 1

    .prologue
    .line 29
    sput-object p0, Lkm/mq4/side/MusicSource;->app:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$900()Ljava/lang/ref/WeakReference;
    .registers 1

    .prologue
    .line 29
    sget-object v0, Lkm/mq4/side/MusicSource;->hint:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static synthetic access$902(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;
    .registers 1

    .prologue
    .line 29
    sput-object p0, Lkm/mq4/side/MusicSource;->hint:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method static begin(Landroid/content/Context;)V
    .registers 2

    .prologue
    .line 268
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lkm/mq4/side/MusicSource;->app:Landroid/content/Context;

    .line 269
    new-instance v0, Lkm/mq4/side/MusicSource$4;

    invoke-direct {v0}, Lkm/mq4/side/MusicSource$4;-><init>()V

    invoke-static {v0}, Lkm/mq4/side/MusicSource;->work(Ljava/lang/Runnable;)V

    .line 272
    return-void
.end method

.method private static done(IIZ)V
    .registers 5

    .prologue
    .line 197
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p2, :cond_2f

    const-string v0, "changed to "

    :goto_9
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mode "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lkm/mq4/side/MusicSource;->now:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkm/mq4/side/MusicSource;->note(Ljava/lang/String;)V

    .line 198
    sget-object v0, Lkm/mq4/side/MusicSource;->MAIN:Landroid/os/Handler;

    new-instance v1, Lkm/mq4/side/MusicSource$2;

    invoke-direct {v1, p0, p2, p1}, Lkm/mq4/side/MusicSource$2;-><init>(IZI)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 210
    return-void

    .line 197
    :cond_2f
    const-string v0, "NOT changed to "

    goto :goto_9
.end method

.method static has([II)Z
    .registers 6

    .prologue
    const/4 v0, 0x0

    .line 101
    if-eqz p0, :cond_c

    array-length v2, p0

    move v1, v0

    :goto_5
    if-ge v1, v2, :cond_c

    aget v3, p0, v1

    if-ne v3, p1, :cond_d

    const/4 v0, 0x1

    .line 102
    :cond_c
    return v0

    .line 101
    :cond_d
    add-int/lit8 v1, v1, 0x1

    goto :goto_5
.end method

.method private static here()I
    .registers 4

    .prologue
    .line 137
    sget v0, Lkm/mq4/side/MusicSource;->wanted:I

    if-ltz v0, :cond_14

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sget-wide v2, Lkm/mq4/side/MusicSource;->wantedAt:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1388

    cmp-long v0, v0, v2

    if-gez v0, :cond_14

    sget v0, Lkm/mq4/side/MusicSource;->wanted:I

    .line 140
    :cond_13
    :goto_13
    return v0

    .line 138
    :cond_14
    invoke-static {}, Lkm/mq4/side/MediaFeed;->source()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkm/mq4/side/MusicSource;->slotOf(Ljava/lang/String;)I

    move-result v0

    .line 139
    if-gez v0, :cond_24

    sget v0, Lkm/mq4/side/MusicSource;->now:I

    invoke-static {v0}, Lkm/mq4/side/MusicSource;->slotOf(I)I

    move-result v0

    .line 140
    :cond_24
    if-gez v0, :cond_13

    const/4 v0, 0x2

    goto :goto_13
.end method

.method private static launch(IZ)Z
    .registers 10

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 88
    :try_start_2
    invoke-static {}, Lkm/mq4/side/MusicSource;->manager()Ljava/lang/Object;

    move-result-object v2

    .line 89
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "launchMode"

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Class;

    const/4 v6, 0x0

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v5, v6

    const/4 v6, 0x1

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v7, v5, v6

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v5

    const/4 v5, 0x1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    aput-object v6, v4, v5

    invoke-virtual {v3, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 90
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "launchMode "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    if-eqz p1, :cond_50

    const-string v2, " front"

    :goto_44
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lkm/mq4/side/MusicSource;->note(Ljava/lang/String;)V

    .line 97
    :goto_4f
    return v0

    .line 90
    :cond_50
    const-string v2, " behind"
    :try_end_52
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_2 .. :try_end_52} :catch_53
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_52} :catch_7a

    goto :goto_44

    .line 92
    :catch_53
    move-exception v0

    .line 93
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "launchMode "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " refused: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkm/mq4/side/MusicSource;->note(Ljava/lang/String;)V

    :goto_78
    move v0, v1

    .line 97
    goto :goto_4f

    .line 94
    :catch_7a
    move-exception v0

    .line 95
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "launchMode "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkm/mq4/side/MusicSource;->note(Ljava/lang/String;)V

    goto :goto_78
.end method

.method private static look()V
    .registers 6

    .prologue
    const/4 v5, 0x2

    const/4 v4, 0x0

    .line 66
    :try_start_2
    invoke-static {}, Lkm/mq4/side/MusicSource;->manager()Ljava/lang/Object;

    move-result-object v0

    .line 67
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getCurrentMode"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sput v0, Lkm/mq4/side/MusicSource;->now:I
    :try_end_22
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_22} :catch_4b

    .line 71
    :goto_22
    sget v0, Lkm/mq4/side/MusicSource;->now:I

    invoke-static {v0}, Lkm/mq4/side/MusicSource;->slotOf(I)I

    move-result v0

    if-ne v0, v5, :cond_4f

    sget v0, Lkm/mq4/side/MusicSource;->now:I

    sput v0, Lkm/mq4/side/MusicSource;->band:I

    .line 78
    :cond_2e
    :goto_2e
    :try_start_2e
    invoke-static {}, Lkm/mq4/side/MusicSource;->manager()Ljava/lang/Object;

    move-result-object v0

    .line 79
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getAvailableMediaModes"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    sput-object v0, Lkm/mq4/side/MusicSource;->modes:[I
    :try_end_4a
    .catch Ljava/lang/Throwable; {:try_start_2e .. :try_end_4a} :catch_78

    .line 83
    :goto_4a
    return-void

    .line 68
    :catch_4b
    move-exception v0

    .line 69
    sput v4, Lkm/mq4/side/MusicSource;->now:I

    goto :goto_22

    .line 73
    :cond_4f
    :try_start_4f
    invoke-static {}, Lkm/mq4/side/MusicSource;->manager()Ljava/lang/Object;

    move-result-object v0

    .line 74
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getLastRadioMode"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 75
    invoke-static {v0}, Lkm/mq4/side/MusicSource;->slotOf(I)I

    move-result v1

    if-ne v1, v5, :cond_2e

    sput v0, Lkm/mq4/side/MusicSource;->band:I
    :try_end_75
    .catch Ljava/lang/Throwable; {:try_start_4f .. :try_end_75} :catch_76

    goto :goto_2e

    .line 76
    :catch_76
    move-exception v0

    goto :goto_2e

    .line 80
    :catch_78
    move-exception v0

    .line 81
    const/4 v0, 0x0

    sput-object v0, Lkm/mq4/side/MusicSource;->modes:[I

    goto :goto_4a
.end method

.method private static manager()Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 59
    sget-object v0, Lkm/mq4/side/MusicSource;->manager:Ljava/lang/Object;

    if-nez v0, :cond_22

    .line 60
    const-string v0, "com.hkmc.mode.ModeManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    new-array v1, v4, [Ljava/lang/Class;

    const-class v2, Landroid/content/Context;

    aput-object v2, v1, v3

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    new-array v1, v4, [Ljava/lang/Object;

    sget-object v2, Lkm/mq4/side/MusicSource;->app:Landroid/content/Context;

    aput-object v2, v1, v3

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Lkm/mq4/side/MusicSource;->manager:Ljava/lang/Object;

    .line 61
    :cond_22
    sget-object v0, Lkm/mq4/side/MusicSource;->manager:Ljava/lang/Object;

    return-object v0
.end method

.method static modeOf(I[II)I
    .registers 9

    .prologue
    const/16 v1, 0x36

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/16 v2, 0x73

    const/4 v0, 0x0

    .line 120
    if-ne p0, v5, :cond_c

    sget v0, Lkm/mq4/side/MusicSource;->band:I

    .line 124
    :cond_b
    :goto_b
    return v0

    .line 121
    :cond_c
    if-eqz p1, :cond_30

    array-length v3, p1

    if-lez v3, :cond_30

    invoke-static {p2}, Lkm/mq4/side/MusicSource;->slotOf(I)I

    move-result v3

    if-eq v3, v5, :cond_23

    invoke-static {p2}, Lkm/mq4/side/MusicSource;->slotOf(I)I

    move-result v3

    if-ltz v3, :cond_23

    invoke-static {p1, p2}, Lkm/mq4/side/MusicSource;->has([II)Z

    move-result v3

    if-eqz v3, :cond_30

    :cond_23
    move v3, v4

    .line 122
    :goto_24
    if-ne p0, v4, :cond_32

    if-eqz v3, :cond_2e

    invoke-static {p1, v1}, Lkm/mq4/side/MusicSource;->has([II)Z

    move-result v2

    if-eqz v2, :cond_b

    :cond_2e
    move v0, v1

    goto :goto_b

    :cond_30
    move v3, v0

    .line 121
    goto :goto_24

    .line 123
    :cond_32
    if-nez v3, :cond_36

    move v0, v2

    goto :goto_b

    .line 124
    :cond_36
    invoke-static {p1, v2}, Lkm/mq4/side/MusicSource;->has([II)Z

    move-result v1

    if-eqz v1, :cond_3e

    move v0, v2

    goto :goto_b

    :cond_3e
    const/16 v1, 0x74

    invoke-static {p1, v1}, Lkm/mq4/side/MusicSource;->has([II)Z

    move-result v1

    if-eqz v1, :cond_b

    const/16 v0, 0x74

    goto :goto_b
.end method

.method static next(II[II)I
    .registers 7

    .prologue
    .line 129
    const/4 v0, 0x1

    move v1, v0

    :goto_2
    const/4 v0, 0x2

    if-gt v1, v0, :cond_15

    .line 130
    mul-int v0, p1, v1

    add-int/2addr v0, p0

    rem-int/lit8 v0, v0, 0x3

    add-int/lit8 v0, v0, 0x3

    rem-int/lit8 v0, v0, 0x3

    .line 131
    invoke-static {v0, p2, p3}, Lkm/mq4/side/MusicSource;->modeOf(I[II)I

    move-result v2

    if-eqz v2, :cond_16

    move p0, v0

    .line 133
    :cond_15
    return p0

    .line 129
    :cond_16
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_2
.end method

.method static none()V
    .registers 1

    .prologue
    .line 282
    sget-object v0, Lkm/mq4/side/MusicSource;->hint:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkm/mq4/side/MusicSource$Hint;

    .line 283
    if-eqz v0, :cond_d

    invoke-virtual {v0}, Lkm/mq4/side/MusicSource$Hint;->hide()V

    .line 284
    :cond_d
    return-void
.end method

.method private static note(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 384
    const-string v0, "KmSource"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 385
    new-instance v0, Lkm/mq4/side/MusicSource$5;

    invoke-direct {v0, p0}, Lkm/mq4/side/MusicSource$5;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lkm/mq4/side/MusicSource;->work(Ljava/lang/Runnable;)V

    .line 395
    return-void
.end method

.method static open(Landroid/content/Context;)V
    .registers 7

    .prologue
    .line 216
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 217
    sget-wide v2, Lkm/mq4/side/MusicSource;->openedAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x4b0

    cmp-long v2, v2, v4

    if-gez v2, :cond_f

    .line 234
    :goto_e
    return-void

    .line 218
    :cond_f
    sput-wide v0, Lkm/mq4/side/MusicSource;->openedAt:J

    .line 219
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lkm/mq4/side/MusicSource;->app:Landroid/content/Context;

    .line 220
    invoke-static {}, Lkm/mq4/side/MediaFeed;->source()Ljava/lang/String;

    move-result-object v0

    .line 221
    new-instance v1, Lkm/mq4/side/MusicSource$3;

    invoke-direct {v1, v0}, Lkm/mq4/side/MusicSource$3;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lkm/mq4/side/MusicSource;->work(Ljava/lang/Runnable;)V

    goto :goto_e
.end method

.method private static pack(I)Ljava/lang/String;
    .registers 3

    .prologue
    .line 237
    const/16 v0, 0x73

    if-ne p0, v0, :cond_7

    const-string v0, "com.daudio.app.dipo"

    :goto_6
    return-object v0

    :cond_7
    const/16 v0, 0x36

    if-ne p0, v0, :cond_e

    const-string v0, "com.daudio.av.app.btaudio.ui"

    goto :goto_6

    .line 238
    :cond_e
    const/16 v0, 0x31

    if-ne p0, v0, :cond_15

    const-string v0, "com.daudio.av.app.usbmusic"

    goto :goto_6

    :cond_15
    invoke-static {p0}, Lkm/mq4/side/MusicSource;->slotOf(I)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1f

    const-string v0, "com.hkmc.av.app.radioge"

    goto :goto_6

    :cond_1f
    const/4 v0, 0x0

    goto :goto_6
.end method

.method static pull(I)V
    .registers 5

    .prologue
    .line 276
    sget-object v0, Lkm/mq4/side/MusicSource;->hint:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkm/mq4/side/MusicSource$Hint;

    .line 277
    invoke-static {}, Lkm/mq4/side/MusicSource;->here()I

    move-result v1

    .line 278
    if-eqz v0, :cond_15

    if-nez p0, :cond_16

    :goto_10
    const-wide/16 v2, 0x5dc

    invoke-virtual {v0, v1, v2, v3}, Lkm/mq4/side/MusicSource$Hint;->show(IJ)V

    .line 279
    :cond_15
    return-void

    .line 278
    :cond_16
    sget-object v2, Lkm/mq4/side/MusicSource;->modes:[I

    sget v3, Lkm/mq4/side/MusicSource;->now:I

    invoke-static {v1, p0, v2, v3}, Lkm/mq4/side/MusicSource;->next(II[II)I

    move-result v1

    goto :goto_10
.end method

.method private static screen(I)V
    .registers 7

    .prologue
    .line 253
    invoke-static {p0}, Lkm/mq4/side/MusicSource;->pack(I)Ljava/lang/String;

    move-result-object v2

    .line 254
    if-nez v2, :cond_7

    .line 264
    :cond_6
    :goto_6
    return-void

    .line 255
    :cond_7
    const/16 v0, 0x73

    if-ne p0, v0, :cond_8a

    const-string v0, ".ui.DipoActivity"

    .line 257
    :goto_d
    :try_start_d
    sget-object v1, Lkm/mq4/side/MusicSource;->app:Landroid/content/Context;

    new-instance v3, Landroid/content/Intent;

    const-string v4, "android.intent.action.MAIN"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    new-instance v4, Landroid/content/ComponentName;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v2, v5}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v3

    const/high16 v4, 0x10000000

    invoke-virtual {v3, v4}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 258
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "started "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lkm/mq4/side/MusicSource;->note(Ljava/lang/String;)V
    :try_end_53
    .catch Ljava/lang/Throwable; {:try_start_d .. :try_end_53} :catch_54

    goto :goto_6

    .line 259
    :catch_54
    move-exception v1

    .line 260
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "start "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ": "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkm/mq4/side/MusicSource;->note(Ljava/lang/String;)V

    .line 261
    sget-object v0, Lkm/mq4/side/MusicSource;->hint:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkm/mq4/side/MusicSource$Hint;

    .line 262
    if-eqz v0, :cond_6

    const-string v1, "\ud654\uba74\uc744 \uc5f4\uc9c0 \ubabb\ud588\uc5b4\uc694"

    invoke-virtual {v0, v1}, Lkm/mq4/side/MusicSource$Hint;->say(Ljava/lang/String;)V

    goto/16 :goto_6

    .line 255
    :cond_8a
    const/16 v0, 0x36

    if-ne p0, v0, :cond_92

    const-string v0, ".BtMusicMainActivity"

    goto/16 :goto_d

    :cond_92
    const/16 v0, 0x31

    if-ne p0, v0, :cond_9a

    const-string v0, ".ui.MusicActivity"

    goto/16 :goto_d

    :cond_9a
    const-string v0, ".RadioMainActivity"

    goto/16 :goto_d
.end method

.method private static seen(I)Z
    .registers 6

    .prologue
    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 243
    invoke-static {p0}, Lkm/mq4/side/MusicSource;->pack(I)Ljava/lang/String;

    move-result-object v3

    .line 245
    :try_start_6
    sget-object v0, Lkm/mq4/side/MusicSource;->app:Landroid/content/Context;

    const-string v4, "activity"

    invoke-virtual {v0, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 246
    if-eqz v3, :cond_2a

    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Landroid/app/ActivityManager;->getRunningTasks(I)Ljava/util/List;

    move-result-object v0

    const/4 v4, 0x0

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager$RunningTaskInfo;

    iget-object v0, v0, Landroid/app/ActivityManager$RunningTaskInfo;->topActivity:Landroid/content/ComponentName;

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_27
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_27} :catch_2e

    move-result v0

    if-eqz v0, :cond_2c

    :cond_2a
    move v0, v2

    .line 248
    :goto_2b
    return v0

    :cond_2c
    move v0, v1

    .line 246
    goto :goto_2b

    .line 247
    :catch_2e
    move-exception v0

    move v0, v2

    .line 248
    goto :goto_2b
.end method

.method static slotOf(I)I
    .registers 2

    .prologue
    .line 106
    sparse-switch p0, :sswitch_data_c

    .line 110
    const/4 v0, -0x1

    :goto_4
    return v0

    .line 107
    :sswitch_5
    const/4 v0, 0x0

    goto :goto_4

    .line 108
    :sswitch_7
    const/4 v0, 0x1

    goto :goto_4

    .line 109
    :sswitch_9
    const/4 v0, 0x2

    goto :goto_4

    .line 106
    nop

    :sswitch_data_c
    .sparse-switch
        0x2 -> :sswitch_9
        0x3 -> :sswitch_9
        0x4 -> :sswitch_9
        0x36 -> :sswitch_7
        0x73 -> :sswitch_5
        0x74 -> :sswitch_5
    .end sparse-switch
.end method

.method static slotOf(Ljava/lang/String;)I
    .registers 2

    .prologue
    .line 115
    const-string v0, "carplay"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10

    const-string v0, "aa"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0

    :cond_12
    const-string v0, "bt"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    const/4 v0, 0x1

    goto :goto_11

    :cond_1c
    const-string v0, "radio"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_26

    const/4 v0, 0x2

    goto :goto_11

    :cond_26
    const/4 v0, -0x1

    goto :goto_11
.end method

.method static swipe(I)V
    .registers 7

    .prologue
    .line 146
    sget-object v0, Lkm/mq4/side/MusicSource;->hint:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkm/mq4/side/MusicSource$Hint;

    .line 147
    invoke-static {}, Lkm/mq4/side/MusicSource;->here()I

    move-result v1

    sget-object v2, Lkm/mq4/side/MusicSource;->modes:[I

    sget v3, Lkm/mq4/side/MusicSource;->now:I

    invoke-static {v1, p0, v2, v3}, Lkm/mq4/side/MusicSource;->next(II[II)I

    move-result v2

    .line 148
    if-ne v2, v1, :cond_24

    .line 149
    if-eqz v0, :cond_20

    const/4 v2, 0x2

    if-ne v1, v2, :cond_21

    const-string v1, "\uc5f0\uacb0\ub41c \ud734\ub300\ud3f0\uc774 \uc5c6\uc5b4\uc694"

    :goto_1d
    invoke-virtual {v0, v1}, Lkm/mq4/side/MusicSource$Hint;->say(Ljava/lang/String;)V

    .line 167
    :cond_20
    :goto_20
    return-void

    .line 149
    :cond_21
    const-string v1, "\ubc14\uafc0 \uc18c\uc2a4\uac00 \uc5c6\uc5b4\uc694"

    goto :goto_1d

    .line 152
    :cond_24
    sput v2, Lkm/mq4/side/MusicSource;->wanted:I

    .line 153
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    sput-wide v4, Lkm/mq4/side/MusicSource;->wantedAt:J

    .line 154
    sget v1, Lkm/mq4/side/MusicSource;->turn:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lkm/mq4/side/MusicSource;->turn:I

    .line 155
    if-eqz v0, :cond_39

    const-wide/16 v4, 0x1450

    invoke-virtual {v0, v2, v4, v5}, Lkm/mq4/side/MusicSource$Hint;->show(IJ)V

    .line 156
    :cond_39
    new-instance v0, Lkm/mq4/side/MusicSource$1;

    invoke-direct {v0, v2, v1}, Lkm/mq4/side/MusicSource$1;-><init>(II)V

    invoke-static {v0}, Lkm/mq4/side/MusicSource;->work(Ljava/lang/Runnable;)V

    goto :goto_20
.end method

.method private static work(Ljava/lang/Runnable;)V
    .registers 3

    .prologue
    .line 50
    sget-object v0, Lkm/mq4/side/MusicSource;->worker:Landroid/os/Handler;

    if-nez v0, :cond_19

    .line 51
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "km-source"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 52
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 53
    new-instance v1, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v1, Lkm/mq4/side/MusicSource;->worker:Landroid/os/Handler;

    .line 55
    :cond_19
    sget-object v0, Lkm/mq4/side/MusicSource;->worker:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 56
    return-void
.end method

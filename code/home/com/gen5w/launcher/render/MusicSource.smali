.class final Lcom/gen5w/launcher/render/MusicSource;
.super Ljava/lang/Object;
.source "MusicSource.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/render/MusicSource$Hint;,
        Lcom/gen5w/launcher/render/MusicSource$Check;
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

.field private static final HINTS:Lcom/gen5w/launcher/render/Live;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/gen5w/launcher/render/Live",
            "<",
            "Lcom/gen5w/launcher/render/MusicSource$Hint;",
            ">;"
        }
    .end annotation
.end field

.field private static final MAIN:Landroid/os/Handler;

.field static final PHONE:I = 0x0

.field static final RADIO:I = 0x2

.field private static final TAG:Ljava/lang/String; = "KmSource"

.field private static final USB:I = 0x31

.field private static app:Landroid/content/Context;

.field private static volatile band:I

.field private static manager:Ljava/lang/Object;

.field private static volatile modes:[I

.field private static volatile now:I

.field private static openedAt:J

.field private static volatile turn:I

.field private static wanted:I

.field private static wantedAt:J

.field private static volatile watchedAt:J

.field private static worker:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    .line 36
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/gen5w/launcher/render/MusicSource;->MAIN:Landroid/os/Handler;

    .line 42
    const/4 v0, 0x2

    sput v0, Lcom/gen5w/launcher/render/MusicSource;->band:I

    .line 43
    const/4 v0, -0x1

    sput v0, Lcom/gen5w/launcher/render/MusicSource;->wanted:I

    .line 45
    new-instance v0, Lcom/gen5w/launcher/render/Live;

    invoke-direct {v0}, Lcom/gen5w/launcher/render/Live;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/render/MusicSource;->HINTS:Lcom/gen5w/launcher/render/Live;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()V
    .registers 0

    .prologue
    .line 31
    invoke-static {}, Lcom/gen5w/launcher/render/MusicSource;->look()V

    return-void
.end method

.method static synthetic access$100()[I
    .registers 1

    .prologue
    .line 31
    sget-object v0, Lcom/gen5w/launcher/render/MusicSource;->modes:[I

    return-object v0
.end method

.method static synthetic access$1002(I)I
    .registers 1

    .prologue
    .line 31
    sput p0, Lcom/gen5w/launcher/render/MusicSource;->wanted:I

    return p0
.end method

.method static synthetic access$1100(Ljava/lang/String;)V
    .registers 1

    .prologue
    .line 31
    invoke-static {p0}, Lcom/gen5w/launcher/render/MusicSource;->say(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1200(I)V
    .registers 1

    .prologue
    .line 31
    invoke-static {p0}, Lcom/gen5w/launcher/render/MusicSource;->screen(I)V

    return-void
.end method

.method static synthetic access$1300()Landroid/os/Handler;
    .registers 1

    .prologue
    .line 31
    sget-object v0, Lcom/gen5w/launcher/render/MusicSource;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$1400()Lcom/gen5w/launcher/render/Live;
    .registers 1

    .prologue
    .line 31
    sget-object v0, Lcom/gen5w/launcher/render/MusicSource;->HINTS:Lcom/gen5w/launcher/render/Live;

    return-object v0
.end method

.method static synthetic access$1500(Ljava/lang/Runnable;)V
    .registers 1

    .prologue
    .line 31
    invoke-static {p0}, Lcom/gen5w/launcher/render/MusicSource;->work(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$200()I
    .registers 1

    .prologue
    .line 31
    sget v0, Lcom/gen5w/launcher/render/MusicSource;->now:I

    return v0
.end method

.method static synthetic access$300(IZ)Z
    .registers 3

    .prologue
    .line 31
    invoke-static {p0, p1}, Lcom/gen5w/launcher/render/MusicSource;->launch(IZ)Z

    move-result v0

    return v0
.end method

.method static synthetic access$400(IIZ)V
    .registers 3

    .prologue
    .line 31
    invoke-static {p0, p1, p2}, Lcom/gen5w/launcher/render/MusicSource;->done(IIZ)V

    return-void
.end method

.method static synthetic access$500()Landroid/os/Handler;
    .registers 1

    .prologue
    .line 31
    sget-object v0, Lcom/gen5w/launcher/render/MusicSource;->worker:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$600()I
    .registers 1

    .prologue
    .line 31
    sget v0, Lcom/gen5w/launcher/render/MusicSource;->turn:I

    return v0
.end method

.method static synthetic access$700(Ljava/lang/String;)V
    .registers 1

    .prologue
    .line 31
    invoke-static {p0}, Lcom/gen5w/launcher/render/MusicSource;->note(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$800()Landroid/content/Context;
    .registers 1

    .prologue
    .line 31
    sget-object v0, Lcom/gen5w/launcher/render/MusicSource;->app:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$802(Landroid/content/Context;)Landroid/content/Context;
    .registers 1

    .prologue
    .line 31
    sput-object p0, Lcom/gen5w/launcher/render/MusicSource;->app:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$900(IJ)V
    .registers 4

    .prologue
    .line 31
    invoke-static {p0, p1, p2}, Lcom/gen5w/launcher/render/MusicSource;->show(IJ)V

    return-void
.end method

.method private static done(IIZ)V
    .registers 5

    .prologue
    .line 240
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

    sget v1, Lcom/gen5w/launcher/render/MusicSource;->now:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/MusicSource;->note(Ljava/lang/String;)V

    .line 241
    sget-object v0, Lcom/gen5w/launcher/render/MusicSource;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/gen5w/launcher/render/MusicSource$3;

    invoke-direct {v1, p0, p2, p1}, Lcom/gen5w/launcher/render/MusicSource$3;-><init>(IZI)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 252
    return-void

    .line 240
    :cond_2f
    const-string v0, "NOT changed to "

    goto :goto_9
.end method

.method static has([II)Z
    .registers 6

    .prologue
    const/4 v0, 0x0

    .line 139
    if-eqz p0, :cond_c

    array-length v2, p0

    move v1, v0

    :goto_5
    if-ge v1, v2, :cond_c

    aget v3, p0, v1

    if-ne v3, p1, :cond_d

    const/4 v0, 0x1

    .line 140
    :cond_c
    return v0

    .line 139
    :cond_d
    add-int/lit8 v1, v1, 0x1

    goto :goto_5
.end method

.method private static here()I
    .registers 4

    .prologue
    .line 175
    sget v0, Lcom/gen5w/launcher/render/MusicSource;->wanted:I

    if-ltz v0, :cond_14

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/gen5w/launcher/render/MusicSource;->wantedAt:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1388

    cmp-long v0, v0, v2

    if-gez v0, :cond_14

    sget v0, Lcom/gen5w/launcher/render/MusicSource;->wanted:I

    .line 178
    :cond_13
    :goto_13
    return v0

    .line 176
    :cond_14
    invoke-static {}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->currentSource()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/MusicSource;->slotOf(Ljava/lang/String;)I

    move-result v0

    .line 177
    if-gez v0, :cond_24

    sget v0, Lcom/gen5w/launcher/render/MusicSource;->now:I

    invoke-static {v0}, Lcom/gen5w/launcher/render/MusicSource;->slotOf(I)I

    move-result v0

    .line 178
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

    .line 126
    :try_start_2
    invoke-static {}, Lcom/gen5w/launcher/render/MusicSource;->manager()Ljava/lang/Object;

    move-result-object v2

    .line 127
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

    .line 128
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

    invoke-static {v2}, Lcom/gen5w/launcher/render/MusicSource;->note(Ljava/lang/String;)V

    .line 135
    :goto_4f
    return v0

    .line 128
    :cond_50
    const-string v2, " behind"
    :try_end_52
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_2 .. :try_end_52} :catch_53
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_52} :catch_7a

    goto :goto_44

    .line 130
    :catch_53
    move-exception v0

    .line 131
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

    invoke-static {v0}, Lcom/gen5w/launcher/render/MusicSource;->note(Ljava/lang/String;)V

    :goto_78
    move v0, v1

    .line 135
    goto :goto_4f

    .line 132
    :catch_7a
    move-exception v0

    .line 133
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

    invoke-static {v0}, Lcom/gen5w/launcher/render/MusicSource;->note(Ljava/lang/String;)V

    goto :goto_78
.end method

.method static linked()I
    .registers 4

    .prologue
    const/16 v3, 0x74

    const/16 v2, 0x73

    .line 79
    sget-object v0, Lcom/gen5w/launcher/render/MusicSource;->modes:[I

    .line 80
    invoke-static {v0, v2}, Lcom/gen5w/launcher/render/MusicSource;->has([II)Z

    move-result v1

    if-nez v1, :cond_1c

    sget v1, Lcom/gen5w/launcher/render/MusicSource;->now:I

    if-eq v1, v2, :cond_1c

    const-string v1, "carplay"

    invoke-static {}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->currentSource()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1e

    :cond_1c
    const/4 v0, 0x1

    .line 82
    :goto_1d
    return v0

    .line 81
    :cond_1e
    invoke-static {v0, v3}, Lcom/gen5w/launcher/render/MusicSource;->has([II)Z

    move-result v1

    if-nez v1, :cond_28

    sget v1, Lcom/gen5w/launcher/render/MusicSource;->now:I

    if-ne v1, v3, :cond_2a

    :cond_28
    const/4 v0, 0x2

    goto :goto_1d

    .line 82
    :cond_2a
    if-eqz v0, :cond_2f

    array-length v0, v0

    if-nez v0, :cond_31

    :cond_2f
    const/4 v0, -0x1

    goto :goto_1d

    :cond_31
    const/4 v0, 0x0

    goto :goto_1d
.end method

.method private static look()V
    .registers 6

    .prologue
    const/4 v5, 0x2

    const/4 v4, 0x0

    .line 104
    :try_start_2
    invoke-static {}, Lcom/gen5w/launcher/render/MusicSource;->manager()Ljava/lang/Object;

    move-result-object v0

    .line 105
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

    sput v0, Lcom/gen5w/launcher/render/MusicSource;->now:I
    :try_end_22
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_22} :catch_4b

    .line 109
    :goto_22
    sget v0, Lcom/gen5w/launcher/render/MusicSource;->now:I

    invoke-static {v0}, Lcom/gen5w/launcher/render/MusicSource;->slotOf(I)I

    move-result v0

    if-ne v0, v5, :cond_4f

    sget v0, Lcom/gen5w/launcher/render/MusicSource;->now:I

    sput v0, Lcom/gen5w/launcher/render/MusicSource;->band:I

    .line 116
    :cond_2e
    :goto_2e
    :try_start_2e
    invoke-static {}, Lcom/gen5w/launcher/render/MusicSource;->manager()Ljava/lang/Object;

    move-result-object v0

    .line 117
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

    sput-object v0, Lcom/gen5w/launcher/render/MusicSource;->modes:[I
    :try_end_4a
    .catch Ljava/lang/Throwable; {:try_start_2e .. :try_end_4a} :catch_78

    .line 121
    :goto_4a
    return-void

    .line 106
    :catch_4b
    move-exception v0

    .line 107
    sput v4, Lcom/gen5w/launcher/render/MusicSource;->now:I

    goto :goto_22

    .line 111
    :cond_4f
    :try_start_4f
    invoke-static {}, Lcom/gen5w/launcher/render/MusicSource;->manager()Ljava/lang/Object;

    move-result-object v0

    .line 112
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

    .line 113
    invoke-static {v0}, Lcom/gen5w/launcher/render/MusicSource;->slotOf(I)I

    move-result v1

    if-ne v1, v5, :cond_2e

    sput v0, Lcom/gen5w/launcher/render/MusicSource;->band:I
    :try_end_75
    .catch Ljava/lang/Throwable; {:try_start_4f .. :try_end_75} :catch_76

    goto :goto_2e

    .line 114
    :catch_76
    move-exception v0

    goto :goto_2e

    .line 118
    :catch_78
    move-exception v0

    .line 119
    const/4 v0, 0x0

    sput-object v0, Lcom/gen5w/launcher/render/MusicSource;->modes:[I

    goto :goto_4a
.end method

.method private static declared-synchronized manager()Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 97
    const-class v1, Lcom/gen5w/launcher/render/MusicSource;

    monitor-enter v1

    :try_start_3
    sget-object v0, Lcom/gen5w/launcher/render/MusicSource;->manager:Ljava/lang/Object;

    if-nez v0, :cond_27

    .line 98
    const-string v0, "com.hkmc.mode.ModeManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const/4 v3, 0x0

    const-class v4, Landroid/content/Context;

    aput-object v4, v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    sget-object v4, Lcom/gen5w/launcher/render/MusicSource;->app:Landroid/content/Context;

    aput-object v4, v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/render/MusicSource;->manager:Ljava/lang/Object;

    .line 99
    :cond_27
    sget-object v0, Lcom/gen5w/launcher/render/MusicSource;->manager:Ljava/lang/Object;
    :try_end_29
    .catchall {:try_start_3 .. :try_end_29} :catchall_2b

    monitor-exit v1

    return-object v0

    .line 97
    :catchall_2b
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method static modeOf(I[II)I
    .registers 9

    .prologue
    const/16 v1, 0x36

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/16 v2, 0x73

    const/4 v0, 0x0

    .line 158
    if-ne p0, v5, :cond_c

    sget v0, Lcom/gen5w/launcher/render/MusicSource;->band:I

    .line 162
    :cond_b
    :goto_b
    return v0

    .line 159
    :cond_c
    if-eqz p1, :cond_30

    array-length v3, p1

    if-lez v3, :cond_30

    invoke-static {p2}, Lcom/gen5w/launcher/render/MusicSource;->slotOf(I)I

    move-result v3

    if-eq v3, v5, :cond_23

    invoke-static {p2}, Lcom/gen5w/launcher/render/MusicSource;->slotOf(I)I

    move-result v3

    if-ltz v3, :cond_23

    invoke-static {p1, p2}, Lcom/gen5w/launcher/render/MusicSource;->has([II)Z

    move-result v3

    if-eqz v3, :cond_30

    :cond_23
    move v3, v4

    .line 160
    :goto_24
    if-ne p0, v4, :cond_32

    if-eqz v3, :cond_2e

    invoke-static {p1, v1}, Lcom/gen5w/launcher/render/MusicSource;->has([II)Z

    move-result v2

    if-eqz v2, :cond_b

    :cond_2e
    move v0, v1

    goto :goto_b

    :cond_30
    move v3, v0

    .line 159
    goto :goto_24

    .line 161
    :cond_32
    if-nez v3, :cond_36

    move v0, v2

    goto :goto_b

    .line 162
    :cond_36
    invoke-static {p1, v2}, Lcom/gen5w/launcher/render/MusicSource;->has([II)Z

    move-result v1

    if-eqz v1, :cond_3e

    move v0, v2

    goto :goto_b

    :cond_3e
    const/16 v1, 0x74

    invoke-static {p1, v1}, Lcom/gen5w/launcher/render/MusicSource;->has([II)Z

    move-result v1

    if-eqz v1, :cond_b

    const/16 v0, 0x74

    goto :goto_b
.end method

.method static next(II[II)I
    .registers 7

    .prologue
    .line 167
    const/4 v0, 0x1

    move v1, v0

    :goto_2
    const/4 v0, 0x2

    if-gt v1, v0, :cond_15

    .line 168
    mul-int v0, p1, v1

    add-int/2addr v0, p0

    rem-int/lit8 v0, v0, 0x3

    add-int/lit8 v0, v0, 0x3

    rem-int/lit8 v0, v0, 0x3

    .line 169
    invoke-static {v0, p2, p3}, Lcom/gen5w/launcher/render/MusicSource;->modeOf(I[II)I

    move-result v2

    if-eqz v2, :cond_16

    move p0, v0

    .line 171
    :cond_15
    return p0

    .line 167
    :cond_16
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_2
.end method

.method private static note(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 390
    const-string v0, "KmSource"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 391
    new-instance v0, Lcom/gen5w/launcher/render/MusicSource$5;

    invoke-direct {v0, p0}, Lcom/gen5w/launcher/render/MusicSource$5;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/gen5w/launcher/render/MusicSource;->work(Ljava/lang/Runnable;)V

    .line 401
    return-void
.end method

.method static open(Landroid/content/Context;)V
    .registers 7

    .prologue
    .line 258
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 259
    sget-wide v2, Lcom/gen5w/launcher/render/MusicSource;->openedAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x4b0

    cmp-long v2, v2, v4

    if-gez v2, :cond_f

    .line 276
    :goto_e
    return-void

    .line 260
    :cond_f
    sput-wide v0, Lcom/gen5w/launcher/render/MusicSource;->openedAt:J

    .line 261
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/render/MusicSource;->app:Landroid/content/Context;

    .line 262
    invoke-static {}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->currentSource()Ljava/lang/String;

    move-result-object v0

    .line 263
    new-instance v1, Lcom/gen5w/launcher/render/MusicSource$4;

    invoke-direct {v1, v0}, Lcom/gen5w/launcher/render/MusicSource$4;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lcom/gen5w/launcher/render/MusicSource;->work(Ljava/lang/Runnable;)V

    goto :goto_e
.end method

.method static rear(Landroid/content/Context;)Z
    .registers 7

    .prologue
    const/4 v0, 0x0

    .line 88
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    sput-object v1, Lcom/gen5w/launcher/render/MusicSource;->app:Landroid/content/Context;

    .line 89
    invoke-static {}, Lcom/gen5w/launcher/render/MusicSource;->manager()Ljava/lang/Object;

    move-result-object v1

    .line 90
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "isRearViewOn"

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    invoke-virtual {v3, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z
    :try_end_24
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_24} :catch_26

    move-result v0

    .line 92
    :goto_25
    return v0

    .line 91
    :catch_26
    move-exception v1

    goto :goto_25
.end method

.method private static say(Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 49
    sget-object v0, Lcom/gen5w/launcher/render/MusicSource;->HINTS:Lcom/gen5w/launcher/render/Live;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/Live;->all()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gen5w/launcher/render/MusicSource$Hint;

    invoke-virtual {v0, p0}, Lcom/gen5w/launcher/render/MusicSource$Hint;->say(Ljava/lang/String;)V

    goto :goto_a

    :cond_1a
    return-void
.end method

.method private static screen(I)V
    .registers 7

    .prologue
    const/16 v5, 0x73

    const/16 v4, 0x36

    const/16 v3, 0x31

    .line 279
    if-ne p0, v5, :cond_e

    const-string v0, "com.daudio.app.dipo"

    move-object v2, v0

    .line 281
    :goto_b
    if-nez v2, :cond_28

    .line 290
    :goto_d
    return-void

    .line 279
    :cond_e
    if-ne p0, v4, :cond_14

    const-string v0, "com.daudio.av.app.btaudio.ui"

    move-object v2, v0

    goto :goto_b

    .line 280
    :cond_14
    if-ne p0, v3, :cond_1a

    const-string v0, "com.daudio.av.app.usbmusic"

    move-object v2, v0

    goto :goto_b

    :cond_1a
    invoke-static {p0}, Lcom/gen5w/launcher/render/MusicSource;->slotOf(I)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_25

    const-string v0, "com.hkmc.av.app.radioge"

    move-object v2, v0

    goto :goto_b

    :cond_25
    const/4 v0, 0x0

    move-object v2, v0

    goto :goto_b

    .line 282
    :cond_28
    if-ne p0, v5, :cond_9f

    const-string v0, ".ui.DipoActivity"

    .line 284
    :goto_2c
    :try_start_2c
    sget-object v1, Lcom/gen5w/launcher/render/MusicSource;->app:Landroid/content/Context;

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

    .line 285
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

    invoke-static {v1}, Lcom/gen5w/launcher/render/MusicSource;->note(Ljava/lang/String;)V
    :try_end_72
    .catch Ljava/lang/Throwable; {:try_start_2c .. :try_end_72} :catch_73

    goto :goto_d

    .line 286
    :catch_73
    move-exception v1

    .line 287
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

    invoke-static {v0}, Lcom/gen5w/launcher/render/MusicSource;->note(Ljava/lang/String;)V

    .line 288
    const-string v0, "\ud654\uba74\uc744 \uc5f4\uc9c0 \ubabb\ud588\uc5b4\uc694"

    invoke-static {v0}, Lcom/gen5w/launcher/render/MusicSource;->say(Ljava/lang/String;)V

    goto/16 :goto_d

    .line 282
    :cond_9f
    if-ne p0, v4, :cond_a4

    const-string v0, ".BtMusicMainActivity"

    goto :goto_2c

    :cond_a4
    if-ne p0, v3, :cond_a9

    const-string v0, ".ui.MusicActivity"

    goto :goto_2c

    :cond_a9
    const-string v0, ".RadioMainActivity"

    goto :goto_2c
.end method

.method private static show(IJ)V
    .registers 6

    .prologue
    .line 47
    sget-object v0, Lcom/gen5w/launcher/render/MusicSource;->HINTS:Lcom/gen5w/launcher/render/Live;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/Live;->all()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gen5w/launcher/render/MusicSource$Hint;

    invoke-virtual {v0, p0, p1, p2}, Lcom/gen5w/launcher/render/MusicSource$Hint;->show(IJ)V

    goto :goto_a

    :cond_1a
    return-void
.end method

.method static slotOf(I)I
    .registers 2

    .prologue
    .line 144
    sparse-switch p0, :sswitch_data_c

    .line 148
    const/4 v0, -0x1

    :goto_4
    return v0

    .line 145
    :sswitch_5
    const/4 v0, 0x0

    goto :goto_4

    .line 146
    :sswitch_7
    const/4 v0, 0x1

    goto :goto_4

    .line 147
    :sswitch_9
    const/4 v0, 0x2

    goto :goto_4

    .line 144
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
    .line 153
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

.method private static swipe(I)V
    .registers 5

    .prologue
    .line 190
    invoke-static {}, Lcom/gen5w/launcher/render/MusicSource;->here()I

    move-result v0

    sget-object v1, Lcom/gen5w/launcher/render/MusicSource;->modes:[I

    sget v2, Lcom/gen5w/launcher/render/MusicSource;->now:I

    invoke-static {v0, p0, v1, v2}, Lcom/gen5w/launcher/render/MusicSource;->next(II[II)I

    move-result v1

    .line 191
    if-ne v1, v0, :cond_1a

    .line 192
    const/4 v1, 0x2

    if-ne v0, v1, :cond_17

    const-string v0, "\uc5f0\uacb0\ub41c \ud734\ub300\ud3f0\uc774 \uc5c6\uc5b4\uc694"

    :goto_13
    invoke-static {v0}, Lcom/gen5w/launcher/render/MusicSource;->say(Ljava/lang/String;)V

    .line 210
    :goto_16
    return-void

    .line 192
    :cond_17
    const-string v0, "\ubc14\uafc0 \uc18c\uc2a4\uac00 \uc5c6\uc5b4\uc694"

    goto :goto_13

    .line 195
    :cond_1a
    sput v1, Lcom/gen5w/launcher/render/MusicSource;->wanted:I

    .line 196
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sput-wide v2, Lcom/gen5w/launcher/render/MusicSource;->wantedAt:J

    .line 197
    sget v0, Lcom/gen5w/launcher/render/MusicSource;->turn:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/gen5w/launcher/render/MusicSource;->turn:I

    .line 198
    const-wide/16 v2, 0x1450

    invoke-static {v1, v2, v3}, Lcom/gen5w/launcher/render/MusicSource;->show(IJ)V

    .line 199
    new-instance v2, Lcom/gen5w/launcher/render/MusicSource$2;

    invoke-direct {v2, v1, v0}, Lcom/gen5w/launcher/render/MusicSource$2;-><init>(II)V

    invoke-static {v2}, Lcom/gen5w/launcher/render/MusicSource;->work(Ljava/lang/Runnable;)V

    goto :goto_16
.end method

.method static turn(Landroid/content/Context;)V
    .registers 2

    .prologue
    .line 185
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/render/MusicSource;->app:Landroid/content/Context;

    .line 186
    const/4 v0, 0x1

    invoke-static {v0}, Lcom/gen5w/launcher/render/MusicSource;->swipe(I)V

    .line 187
    return-void
.end method

.method static watch(Landroid/content/Context;Z)V
    .registers 8

    .prologue
    .line 66
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 67
    sget-wide v0, Lcom/gen5w/launcher/render/MusicSource;->watchedAt:J

    const-wide/16 v4, 0x0

    cmp-long v0, v0, v4

    if-eqz v0, :cond_1c

    sget-wide v0, Lcom/gen5w/launcher/render/MusicSource;->watchedAt:J

    sub-long v4, v2, v0

    if-eqz p1, :cond_19

    const-wide/16 v0, 0x1388

    :goto_14
    cmp-long v0, v4, v0

    if-gez v0, :cond_1c

    .line 73
    :goto_18
    return-void

    .line 67
    :cond_19
    const-wide/16 v0, 0x7530

    goto :goto_14

    .line 68
    :cond_1c
    sput-wide v2, Lcom/gen5w/launcher/render/MusicSource;->watchedAt:J

    .line 69
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/render/MusicSource;->app:Landroid/content/Context;

    .line 70
    new-instance v0, Lcom/gen5w/launcher/render/MusicSource$1;

    invoke-direct {v0}, Lcom/gen5w/launcher/render/MusicSource$1;-><init>()V

    invoke-static {v0}, Lcom/gen5w/launcher/render/MusicSource;->work(Ljava/lang/Runnable;)V

    goto :goto_18
.end method

.method private static declared-synchronized work(Ljava/lang/Runnable;)V
    .registers 4

    .prologue
    .line 56
    const-class v1, Lcom/gen5w/launcher/render/MusicSource;

    monitor-enter v1

    :try_start_3
    sget-object v0, Lcom/gen5w/launcher/render/MusicSource;->worker:Landroid/os/Handler;

    if-nez v0, :cond_1c

    .line 57
    new-instance v0, Landroid/os/HandlerThread;

    const-string v2, "km-source"

    invoke-direct {v0, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 58
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 59
    new-instance v2, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v2, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v2, Lcom/gen5w/launcher/render/MusicSource;->worker:Landroid/os/Handler;

    .line 61
    :cond_1c
    sget-object v0, Lcom/gen5w/launcher/render/MusicSource;->worker:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_21
    .catchall {:try_start_3 .. :try_end_21} :catchall_23

    .line 62
    monitor-exit v1

    return-void

    .line 56
    :catchall_23
    move-exception v0

    monitor-exit v1

    throw v0
.end method

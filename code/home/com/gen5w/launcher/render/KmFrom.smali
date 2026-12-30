.class public final Lcom/gen5w/launcher/render/KmFrom;
.super Ljava/lang/Object;
.source "KmFrom.java"


# static fields
.field private static final AGAIN:[J

.field private static final AUTO:I = 0x74

.field private static final BT:Ljava/lang/String; = "com.hkmc.audio.btaudio.widgetupdate"

.field private static final CARPLAY:I = 0x73

.field private static at:J

.field private static current:Ljava/lang/reflect/Method;

.field private static kept:Landroid/os/Bundle;

.field private static manager:Ljava/lang/Object;

.field private static mode:I

.field private static turn:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    .line 22
    const/4 v0, 0x3

    new-array v0, v0, [J

    fill-array-data v0, :array_10

    sput-object v0, Lcom/gen5w/launcher/render/KmFrom;->AGAIN:[J

    .line 25
    const/4 v0, -0x1

    sput v0, Lcom/gen5w/launcher/render/KmFrom;->mode:I

    .line 26
    const-wide/16 v0, -0x1

    sput-wide v0, Lcom/gen5w/launcher/render/KmFrom;->at:J

    return-void

    .line 22
    :array_10
    .array-data 8
        0x5dc
        0xfa0
        0x2710
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    return-void
.end method

.method static synthetic access$000()I
    .registers 1

    .prologue
    .line 17
    sget v0, Lcom/gen5w/launcher/render/KmFrom;->turn:I

    return v0
.end method

.method static synthetic access$100()Landroid/os/Bundle;
    .registers 1

    .prologue
    .line 17
    sget-object v0, Lcom/gen5w/launcher/render/KmFrom;->kept:Landroid/os/Bundle;

    return-object v0
.end method

.method static synthetic access$102(Landroid/os/Bundle;)Landroid/os/Bundle;
    .registers 1

    .prologue
    .line 17
    sput-object p0, Lcom/gen5w/launcher/render/KmFrom;->kept:Landroid/os/Bundle;

    return-object p0
.end method

.method static synthetic access$200()I
    .registers 1

    .prologue
    .line 17
    invoke-static {}, Lcom/gen5w/launcher/render/KmFrom;->mode()I

    move-result v0

    return v0
.end method

.method static synthetic access$300()[J
    .registers 1

    .prologue
    .line 17
    sget-object v0, Lcom/gen5w/launcher/render/KmFrom;->AGAIN:[J

    return-object v0
.end method

.method static synthetic access$400(II)V
    .registers 2

    .prologue
    .line 17
    invoke-static {p0, p1}, Lcom/gen5w/launcher/render/KmFrom;->look(II)V

    return-void
.end method

.method private static look(II)V
    .registers 8

    .prologue
    .line 64
    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v2, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v3, Lcom/gen5w/launcher/render/KmFrom$1;

    invoke-direct {v3, p1, p0}, Lcom/gen5w/launcher/render/KmFrom$1;-><init>(II)V

    sget-object v0, Lcom/gen5w/launcher/render/KmFrom;->AGAIN:[J

    aget-wide v4, v0, p0

    .line 91
    if-nez p0, :cond_1c

    const-wide/16 v0, 0x0

    :goto_16
    sub-long v0, v4, v0

    .line 64
    invoke-virtual {v2, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 92
    return-void

    .line 91
    :cond_1c
    sget-object v0, Lcom/gen5w/launcher/render/KmFrom;->AGAIN:[J

    add-int/lit8 v1, p0, -0x1

    aget-wide v0, v0, v1

    goto :goto_16
.end method

.method public static mine(Landroid/content/Intent;)Z
    .registers 6

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 35
    if-eqz p0, :cond_10

    const-string v0, "com.hkmc.audio.btaudio.widgetupdate"

    invoke-virtual {p0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12

    :cond_10
    move v0, v1

    .line 55
    :goto_11
    return v0

    .line 38
    :cond_12
    invoke-virtual {p0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v3

    .line 39
    if-nez v3, :cond_1a

    move v0, v1

    .line 40
    goto :goto_11

    .line 42
    :cond_1a
    sget-object v0, Lcom/gen5w/launcher/render/KmFrom;->kept:Landroid/os/Bundle;

    if-nez v0, :cond_3f

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 43
    :goto_23
    invoke-virtual {v0, v3}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    .line 44
    invoke-static {}, Lcom/gen5w/launcher/render/KmFrom;->mode()I

    move-result v3

    .line 45
    const/16 v4, 0x73

    if-eq v3, v4, :cond_32

    const/16 v4, 0x74

    if-ne v3, v4, :cond_47

    .line 46
    :cond_32
    sput-object v0, Lcom/gen5w/launcher/render/KmFrom;->kept:Landroid/os/Bundle;

    .line 47
    sget v0, Lcom/gen5w/launcher/render/KmFrom;->turn:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/gen5w/launcher/render/KmFrom;->turn:I

    invoke-static {v2, v0}, Lcom/gen5w/launcher/render/KmFrom;->look(II)V

    move v0, v2

    .line 48
    goto :goto_11

    .line 42
    :cond_3f
    new-instance v0, Landroid/os/Bundle;

    sget-object v4, Lcom/gen5w/launcher/render/KmFrom;->kept:Landroid/os/Bundle;

    invoke-direct {v0, v4}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    goto :goto_23

    .line 50
    :cond_47
    sget-object v2, Lcom/gen5w/launcher/render/KmFrom;->kept:Landroid/os/Bundle;

    if-eqz v2, :cond_57

    .line 51
    const/4 v2, 0x0

    sput-object v2, Lcom/gen5w/launcher/render/KmFrom;->kept:Landroid/os/Bundle;

    .line 52
    sget v2, Lcom/gen5w/launcher/render/KmFrom;->turn:I

    add-int/lit8 v2, v2, 0x1

    sput v2, Lcom/gen5w/launcher/render/KmFrom;->turn:I

    .line 53
    invoke-virtual {p0, v0}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    :cond_57
    move v0, v1

    .line 55
    goto :goto_11
.end method

.method private static mode()I
    .registers 7

    .prologue
    const/4 v6, 0x0

    .line 96
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 97
    sget-wide v2, Lcom/gen5w/launcher/render/KmFrom;->at:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-ltz v2, :cond_1a

    sget-wide v2, Lcom/gen5w/launcher/render/KmFrom;->at:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x12c

    cmp-long v2, v2, v4

    if-gez v2, :cond_1a

    .line 98
    sget v0, Lcom/gen5w/launcher/render/KmFrom;->mode:I

    .line 112
    :goto_19
    return v0

    .line 100
    :cond_1a
    sput-wide v0, Lcom/gen5w/launcher/render/KmFrom;->at:J

    .line 101
    const/4 v0, -0x1

    sput v0, Lcom/gen5w/launcher/render/KmFrom;->mode:I

    .line 103
    :try_start_1f
    sget-object v0, Lcom/gen5w/launcher/render/KmFrom;->manager:Ljava/lang/Object;

    if-nez v0, :cond_6b

    .line 104
    const-string v0, "android.app.ActivityThread"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "currentApplication"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    .line 105
    const-string v1, "com.hkmc.mode.ModeManager"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const/4 v3, 0x0

    const-class v4, Landroid/content/Context;

    aput-object v4, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/render/KmFrom;->manager:Ljava/lang/Object;

    .line 106
    sget-object v0, Lcom/gen5w/launcher/render/KmFrom;->manager:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getCurrentMode"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/render/KmFrom;->current:Ljava/lang/reflect/Method;

    .line 108
    :cond_6b
    sget-object v0, Lcom/gen5w/launcher/render/KmFrom;->current:Ljava/lang/reflect/Method;

    sget-object v1, Lcom/gen5w/launcher/render/KmFrom;->manager:Ljava/lang/Object;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sput v0, Lcom/gen5w/launcher/render/KmFrom;->mode:I
    :try_end_7e
    .catch Ljava/lang/Throwable; {:try_start_1f .. :try_end_7e} :catch_81

    .line 112
    :goto_7e
    sget v0, Lcom/gen5w/launcher/render/KmFrom;->mode:I

    goto :goto_19

    .line 109
    :catch_81
    move-exception v0

    .line 110
    sput-object v6, Lcom/gen5w/launcher/render/KmFrom;->manager:Ljava/lang/Object;

    goto :goto_7e
.end method

.method public static sure(Ljava/lang/String;)Z
    .registers 5

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 60
    const-string v2, "carplay"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_15

    invoke-static {}, Lcom/gen5w/launcher/render/KmFrom;->mode()I

    move-result v2

    const/16 v3, 0x73

    if-ne v2, v3, :cond_13

    :cond_12
    :goto_12
    return v0

    :cond_13
    move v0, v1

    goto :goto_12

    :cond_15
    const-string v2, "aa"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    invoke-static {}, Lcom/gen5w/launcher/render/KmFrom;->mode()I

    move-result v2

    const/16 v3, 0x74

    if-eq v2, v3, :cond_12

    :cond_25
    move v0, v1

    goto :goto_12
.end method

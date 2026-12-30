.class public final Lcom/gen5w/launcher/render/KmMode;
.super Ljava/lang/Object;
.source "KmMode.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/render/KmMode$Kept;
    }
.end annotation


# static fields
.field private static final KEY:Ljava/lang/String; = "colour_mode"

.field private static final MAIN:Landroid/os/Handler;

.field private static final TAG:Ljava/lang/String; = "KmMode"

.field static busy:Z

.field private static ear:Landroid/view/View;

.field private static host:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    .line 29
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/gen5w/launcher/render/KmMode;->MAIN:Landroid/os/Handler;

    .line 30
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/gen5w/launcher/render/KmMode;->host:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    return-void
.end method

.method static synthetic access$000()Ljava/lang/ref/WeakReference;
    .registers 1

    .prologue
    .line 26
    sget-object v0, Lcom/gen5w/launcher/render/KmMode;->host:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static synthetic access$100()Landroid/os/Handler;
    .registers 1

    .prologue
    .line 26
    sget-object v0, Lcom/gen5w/launcher/render/KmMode;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$200(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 26
    invoke-static {p0, p1}, Lcom/gen5w/launcher/render/KmMode;->group(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    return-object v0
.end method

.method public static anew(Landroid/app/Activity;)V
    .registers 11

    .prologue
    .line 113
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 115
    :try_start_4
    const-string v0, "lastLayoutW"

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/KmMode;->field(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v1

    .line 116
    const-string v0, "lastLayoutH"

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/KmMode;->field(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v4

    .line 117
    const-string v0, "packLayer"

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/KmMode;->field(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 118
    if-lez v1, :cond_2a

    if-lez v4, :cond_2a

    if-nez v0, :cond_49

    .line 120
    :cond_2a
    const-string v0, "loadPackFromPrefs"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Class;

    invoke-static {p0, v0, v1}, Lcom/gen5w/launcher/render/KmMode;->method(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 121
    const-string v0, "applyBackgroundSpec"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Class;

    invoke-static {p0, v0, v1}, Lcom/gen5w/launcher/render/KmMode;->method(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 153
    :goto_48
    return-void

    .line 124
    :cond_49
    invoke-static {v0}, Lcom/gen5w/launcher/render/KmMode$Kept;->of(Landroid/view/ViewGroup;)Lcom/gen5w/launcher/render/KmMode$Kept;

    move-result-object v5

    .line 125
    const/4 v6, 0x1

    sput-boolean v6, Lcom/gen5w/launcher/render/KmMode;->busy:Z
    :try_end_50
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_50} :catch_e0

    .line 128
    :try_start_50
    const-string v6, "assets"

    invoke-static {p0, v6}, Lcom/gen5w/launcher/render/KmMode;->field(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    .line 129
    invoke-virtual {v6, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    .line 130
    const-string v8, "loadPackFromPrefs"

    const/4 v9, 0x0

    new-array v9, v9, [Ljava/lang/Class;

    invoke-static {p0, v8, v9}, Lcom/gen5w/launcher/render/KmMode;->method(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v8

    const/4 v9, 0x0

    new-array v9, v9, [Ljava/lang/Object;

    invoke-virtual {v8, p0, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 131
    if-eqz v7, :cond_71

    .line 132
    invoke-virtual {v6, p0, v7}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 133
    invoke-static {v7}, Lcom/gen5w/launcher/render/KmMode;->small(Ljava/lang/Object;)V

    .line 135
    :cond_71
    const-string v6, "applyBackgroundSpec"

    const/4 v7, 0x0

    new-array v7, v7, [Ljava/lang/Class;

    invoke-static {p0, v6, v7}, Lcom/gen5w/launcher/render/KmMode;->method(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    const/4 v7, 0x0

    new-array v7, v7, [Ljava/lang/Object;

    invoke-virtual {v6, p0, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 136
    const-string v6, "rebuildPackView"

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/Class;

    const/4 v8, 0x0

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v9, v7, v8

    const/4 v8, 0x1

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v9, v7, v8

    invoke-static {p0, v6, v7}, Lcom/gen5w/launcher/render/KmMode;->method(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/Object;

    const/4 v8, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v7, v8

    const/4 v1, 0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v7, v1

    invoke-virtual {v6, p0, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_a7
    .catchall {:try_start_50 .. :try_end_a7} :catchall_133

    .line 138
    if-eqz v5, :cond_ac

    .line 139
    :try_start_a9
    invoke-virtual {v5, v0}, Lcom/gen5w/launcher/render/KmMode$Kept;->back(Landroid/view/ViewGroup;)V

    .line 141
    :cond_ac
    const/4 v0, 0x0

    sput-boolean v0, Lcom/gen5w/launcher/render/KmMode;->busy:Z

    .line 142
    invoke-static {}, Lcom/gen5w/launcher/render/MapCard;->pageTurned()V

    .line 144
    const-string v1, "KmMode"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "colour in "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    sub-long v2, v6, v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " ms"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-nez v5, :cond_140

    const-string v0, ""

    :goto_d3
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_de
    .catch Ljava/lang/Throwable; {:try_start_a9 .. :try_end_de} :catch_e0

    goto/16 :goto_48

    .line 145
    :catch_e0
    move-exception v0

    .line 146
    const-string v1, "KmMode"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "anew: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 148
    :try_start_107
    const-string v0, "requestWindowModeRecreate"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Class;

    invoke-static {p0, v0, v1}, Lcom/gen5w/launcher/render/KmMode;->method(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_116
    .catch Ljava/lang/Throwable; {:try_start_107 .. :try_end_116} :catch_118

    goto/16 :goto_48

    .line 149
    :catch_118
    move-exception v0

    .line 150
    const-string v1, "KmMode"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "recreate: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_48

    .line 138
    :catchall_133
    move-exception v1

    if-eqz v5, :cond_139

    .line 139
    :try_start_136
    invoke-virtual {v5, v0}, Lcom/gen5w/launcher/render/KmMode$Kept;->back(Landroid/view/ViewGroup;)V

    .line 141
    :cond_139
    const/4 v0, 0x0

    sput-boolean v0, Lcom/gen5w/launcher/render/KmMode;->busy:Z

    .line 142
    invoke-static {}, Lcom/gen5w/launcher/render/MapCard;->pageTurned()V

    .line 143
    throw v1

    .line 144
    :cond_140
    const-string v0, ", the map goes on"
    :try_end_142
    .catch Ljava/lang/Throwable; {:try_start_136 .. :try_end_142} :catch_e0

    goto :goto_d3
.end method

.method public static apply(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 10

    .prologue
    const/4 v1, 0x2

    .line 92
    sget v0, Lcom/gen5w/launcher/render/KmGuide;->drive:I

    .line 93
    if-ne v0, v1, :cond_14

    const-string p1, "ECO"

    :cond_7
    :goto_7
    invoke-static {p0, p1}, Lcom/gen5w/launcher/render/KmMode;->index(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    .line 94
    if-ltz v0, :cond_13

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_20

    .line 109
    :cond_13
    :goto_13
    return-void

    .line 93
    :cond_14
    const/4 v1, 0x3

    if-ne v0, v1, :cond_1a

    const-string p1, "SPORT"

    goto :goto_7

    :cond_1a
    const/4 v1, 0x5

    if-ne v0, v1, :cond_7

    const-string p1, "SMART"

    goto :goto_7

    .line 98
    :cond_20
    :try_start_20
    const-string v1, "currentPack"

    invoke-static {p0, v1}, Lcom/gen5w/launcher/render/KmMode;->field(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 99
    if-eqz v1, :cond_13

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "paletteIndex"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v2

    if-eq v2, v0, :cond_13

    .line 102
    const-string v2, "com.gen5w.launcher.model.ThemePalettes"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "select"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    const-class v6, Ljava/lang/String;

    aput-object v6, v4, v5

    const/4 v5, 0x1

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v4, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    .line 103
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const-string v7, "id"

    invoke-virtual {v6, v7}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    aput-object v1, v4, v5

    const/4 v1, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v4, v1

    invoke-virtual {v2, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_74
    .catch Ljava/lang/Throwable; {:try_start_20 .. :try_end_74} :catch_78

    .line 108
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmMode;->anew(Landroid/app/Activity;)V

    goto :goto_13

    .line 104
    :catch_78
    move-exception v0

    .line 105
    const-string v1, "KmMode"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "colour: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_13
.end method

.method public static away()V
    .registers 2

    .prologue
    .line 85
    sget-object v0, Lcom/gen5w/launcher/render/KmMode;->ear:Landroid/view/View;

    if-eqz v0, :cond_a

    .line 86
    sget-object v0, Lcom/gen5w/launcher/render/KmMode;->ear:Landroid/view/View;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/KmGuide;->want(Landroid/view/View;Z)V

    .line 88
    :cond_a
    return-void
.end method

.method private static field(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 168
    const-string v0, "com.gen5w.launcher.MainActivity"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 169
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 170
    return-object v0
.end method

.method private static varargs group(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .registers 4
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
    .line 180
    const-class v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, p0, p1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 181
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 182
    return-object v0
.end method

.method public static host(Landroid/app/Activity;)V
    .registers 3

    .prologue
    .line 61
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/gen5w/launcher/render/KmMode;->host:Ljava/lang/ref/WeakReference;

    .line 62
    sget-object v0, Lcom/gen5w/launcher/render/KmMode;->ear:Landroid/view/View;

    if-nez v0, :cond_24

    .line 63
    new-instance v0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/gen5w/launcher/render/KmMode;->ear:Landroid/view/View;

    .line 64
    new-instance v0, Lcom/gen5w/launcher/render/KmAgain;

    invoke-direct {v0, p0}, Lcom/gen5w/launcher/render/KmAgain;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/gen5w/launcher/render/KmGuide;->onPlay:Lcom/gen5w/launcher/render/KmGuide$Music;

    .line 65
    new-instance v0, Lcom/gen5w/launcher/render/KmMode$1;

    invoke-direct {v0}, Lcom/gen5w/launcher/render/KmMode$1;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/render/KmGuide;->onDrive:Ljava/lang/Runnable;

    .line 80
    :cond_24
    sget-object v0, Lcom/gen5w/launcher/render/KmMode;->ear:Landroid/view/View;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/KmGuide;->want(Landroid/view/View;Z)V

    .line 81
    return-void
.end method

.method public static index(Landroid/content/Context;Ljava/lang/String;)I
    .registers 4

    .prologue
    const/4 v0, -0x1

    .line 53
    if-eqz p1, :cond_9

    invoke-static {p0}, Lcom/gen5w/launcher/render/KmMode;->on(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_a

    .line 56
    :cond_9
    :goto_9
    return v0

    :cond_a
    const-string v1, "ECO"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    const/4 v0, 0x1

    goto :goto_9

    :cond_14
    const-string v1, "SMART"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1e

    const/4 v0, 0x2

    goto :goto_9

    :cond_1e
    const-string v1, "SPORT"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    const/4 v0, 0x3

    goto :goto_9
.end method

.method private static varargs method(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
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
    .line 174
    const-string v0, "com.gen5w.launcher.MainActivity"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 175
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 176
    return-object v0
.end method

.method static on(Landroid/content/Context;)Z
    .registers 4

    .prologue
    const/4 v0, 0x0

    .line 40
    const-string v1, "km_center_ring"

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "colour_mode"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-eqz v1, :cond_10

    const/4 v0, 0x1

    :cond_10
    return v0
.end method

.method static set(Landroid/content/Context;Z)V
    .registers 5

    .prologue
    const/4 v0, 0x0

    .line 44
    const-string v1, "km_center_ring"

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "colour_mode"

    if-eqz p1, :cond_10

    const/4 v0, 0x1

    :cond_10
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 45
    sget-object v0, Lcom/gen5w/launcher/render/KmMode;->host:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 46
    if-eqz p1, :cond_27

    if-eqz v0, :cond_27

    .line 47
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/KmMode;->apply(Landroid/app/Activity;Ljava/lang/String;)V

    .line 49
    :cond_27
    return-void
.end method

.method private static small(Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 157
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "bitmapCache"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 158
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 159
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1c
    :goto_1c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_41

    .line 160
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 161
    instance-of v0, v1, Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1c

    move-object v0, v1

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    check-cast v1, Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    mul-int/2addr v0, v1

    const v1, 0x7a120

    if-le v0, v1, :cond_1c

    .line 162
    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    goto :goto_1c

    .line 165
    :cond_41
    return-void
.end method

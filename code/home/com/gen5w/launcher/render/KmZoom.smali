.class final Lcom/gen5w/launcher/render/KmZoom;
.super Ljava/lang/Object;
.source "KmZoom.java"


# static fields
.field static final KEY:Ljava/lang/String; = "map_zoom"

.field private static final MAPS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/ref/WeakReference",
            "<",
            "Lcom/gen5w/launcher/render/FlatMap;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final SCALES:[[F

.field private static volatile app:Landroid/content/Context;

.field private static volatile step:I


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .prologue
    const/4 v3, 0x3

    .line 15
    new-array v0, v3, [[F

    const/4 v1, 0x0

    new-array v2, v3, [F

    fill-array-data v2, :array_28

    aput-object v2, v0, v1

    const/4 v1, 0x1

    new-array v2, v3, [F

    fill-array-data v2, :array_32

    aput-object v2, v0, v1

    const/4 v1, 0x2

    new-array v2, v3, [F

    fill-array-data v2, :array_3c

    aput-object v2, v0, v1

    sput-object v0, Lcom/gen5w/launcher/render/KmZoom;->SCALES:[[F

    .line 16
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/render/KmZoom;->MAPS:Ljava/util/List;

    .line 17
    const/4 v0, -0x1

    sput v0, Lcom/gen5w/launcher/render/KmZoom;->step:I

    return-void

    .line 15
    :array_28
    .array-data 4
        0x3f733333    # 0.95f
        0x3f000000    # 0.5f
        0x3e800000    # 0.25f
    .end array-data

    :array_32
    .array-data 4
        0x3fa00000    # 1.25f
        0x3f28f5c3    # 0.66f
        0x3ea8f5c3    # 0.33f
    .end array-data

    :array_3c
    .array-data 4
        0x3fcccccd    # 1.6f
        0x3f59999a    # 0.85f
        0x3ed70a3d    # 0.42f
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    return-void
.end method

.method static synthetic access$000()Landroid/content/Context;
    .registers 1

    .prologue
    .line 12
    sget-object v0, Lcom/gen5w/launcher/render/KmZoom;->app:Landroid/content/Context;

    return-object v0
.end method

.method static add(Lcom/gen5w/launcher/render/FlatMap;)V
    .registers 4

    .prologue
    .line 50
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/FlatMap;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 51
    sget-object v0, Lcom/gen5w/launcher/render/KmZoom;->app:Landroid/content/Context;

    if-nez v0, :cond_4f

    sget v0, Lcom/gen5w/launcher/render/KmZoom;->step:I

    if-ltz v0, :cond_4f

    const/4 v0, 0x1

    .line 52
    :goto_d
    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_51

    move-object v1, v2

    :goto_14
    sput-object v1, Lcom/gen5w/launcher/render/KmZoom;->app:Landroid/content/Context;

    .line 53
    invoke-static {v2}, Lcom/gen5w/launcher/render/KmZoom;->step(Landroid/content/Context;)I

    move-result v1

    .line 54
    if-eqz v0, :cond_2d

    .line 55
    invoke-static {v2}, Lcom/gen5w/launcher/render/KmZoom;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "map_zoom"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 57
    :cond_2d
    sget-object v0, Lcom/gen5w/launcher/render/KmZoom;->MAPS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v1, v0

    :goto_36
    if-ltz v1, :cond_56

    .line 58
    sget-object v0, Lcom/gen5w/launcher/render/KmZoom;->MAPS:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_4b

    .line 59
    sget-object v0, Lcom/gen5w/launcher/render/KmZoom;->MAPS:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 57
    :cond_4b
    add-int/lit8 v0, v1, -0x1

    move v1, v0

    goto :goto_36

    .line 51
    :cond_4f
    const/4 v0, 0x0

    goto :goto_d

    .line 52
    :cond_51
    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    goto :goto_14

    .line 62
    :cond_56
    sget-object v0, Lcom/gen5w/launcher/render/KmZoom;->MAPS:Ljava/util/List;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 63
    return-void
.end method

.method static fits(Lcom/gen5w/launcher/render/FlatMap$Sheet;)Z
    .registers 5

    .prologue
    .line 67
    iget-wide v0, p0, Lcom/gen5w/launcher/render/FlatMap$Sheet;->scale:D

    iget-wide v2, p0, Lcom/gen5w/launcher/render/FlatMap$Sheet;->y:D

    invoke-static {v2, v3}, Lcom/gen5w/launcher/render/MapPack;->metre(D)D

    move-result-wide v2

    div-double/2addr v0, v2

    .line 68
    invoke-static {}, Lcom/gen5w/launcher/render/KmZoom;->scales()[F

    move-result-object v2

    iget v3, p0, Lcom/gen5w/launcher/render/FlatMap$Sheet;->level:I

    aget v2, v2, v3

    float-to-double v2, v2

    div-double/2addr v0, v2

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    const-wide v2, 0x3f847ae147ae147bL    # 0.01

    cmpg-double v0, v0, v2

    if-gez v0, :cond_25

    const/4 v0, 0x1

    :goto_24
    return v0

    :cond_25
    const/4 v0, 0x0

    goto :goto_24
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .prologue
    .line 32
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "sidewidget"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    const-string v0, "km_side"

    :goto_e
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0

    :cond_14
    const-string v0, "km_center_ring"

    goto :goto_e
.end method

.method static scales()[F
    .registers 2

    .prologue
    .line 24
    sget-object v1, Lcom/gen5w/launcher/render/KmZoom;->SCALES:[[F

    sget v0, Lcom/gen5w/launcher/render/KmZoom;->step:I

    if-gez v0, :cond_a

    const/4 v0, 0x1

    :goto_7
    aget-object v0, v1, v0

    return-object v0

    :cond_a
    sget v0, Lcom/gen5w/launcher/render/KmZoom;->step:I

    goto :goto_7
.end method

.method static set(Landroid/content/Context;I)V
    .registers 4

    .prologue
    .line 73
    if-ltz p1, :cond_b

    const/4 v0, 0x2

    if-gt p1, v0, :cond_b

    invoke-static {p0}, Lcom/gen5w/launcher/render/KmZoom;->step(Landroid/content/Context;)I

    move-result v0

    if-ne p1, v0, :cond_c

    .line 84
    :cond_b
    return-void

    .line 76
    :cond_c
    sput p1, Lcom/gen5w/launcher/render/KmZoom;->step:I

    .line 77
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmZoom;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "map_zoom"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 78
    sget-object v0, Lcom/gen5w/launcher/render/KmZoom;->MAPS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_25
    :goto_25
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    .line 79
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gen5w/launcher/render/FlatMap;

    .line 80
    if-eqz v0, :cond_25

    .line 81
    invoke-static {v0}, Lcom/gen5w/launcher/render/FlatMap;->access$400(Lcom/gen5w/launcher/render/FlatMap;)V

    goto :goto_25
.end method

.method static step(Landroid/content/Context;)I
    .registers 5

    .prologue
    const/4 v1, 0x1

    .line 36
    sget v0, Lcom/gen5w/launcher/render/KmZoom;->step:I

    if-gez v0, :cond_18

    .line 39
    :try_start_5
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmZoom;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "map_zoom"

    const/4 v3, 0x1

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    :try_end_f
    .catch Ljava/lang/ClassCastException; {:try_start_5 .. :try_end_f} :catch_1b

    move-result v0

    .line 43
    :goto_10
    if-ltz v0, :cond_15

    const/4 v2, 0x2

    if-le v0, v2, :cond_16

    :cond_15
    move v0, v1

    :cond_16
    sput v0, Lcom/gen5w/launcher/render/KmZoom;->step:I

    .line 45
    :cond_18
    sget v0, Lcom/gen5w/launcher/render/KmZoom;->step:I

    return v0

    .line 40
    :catch_1b
    move-exception v0

    move v0, v1

    goto :goto_10
.end method

.method static told(I)V
    .registers 4

    .prologue
    .line 88
    if-ltz p0, :cond_f

    .line 89
    div-int/lit8 v0, p0, 0xa

    rem-int/lit8 v0, v0, 0x2

    if-nez v0, :cond_1b

    const/4 v0, 0x1

    :goto_9
    invoke-static {v0}, Lcom/gen5w/launcher/render/KmStock;->told(Z)V

    .line 90
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmPaint;->told(I)V

    .line 92
    :cond_f
    rem-int/lit8 v0, p0, 0xa

    .line 93
    if-ltz v0, :cond_1a

    const/4 v1, 0x2

    if-gt v0, v1, :cond_1a

    sget v1, Lcom/gen5w/launcher/render/KmZoom;->step:I

    if-ne v0, v1, :cond_1d

    .line 106
    :cond_1a
    :goto_1a
    return-void

    .line 89
    :cond_1b
    const/4 v0, 0x0

    goto :goto_9

    .line 96
    :cond_1d
    sget-object v1, Lcom/gen5w/launcher/render/KmZoom;->app:Landroid/content/Context;

    if-nez v1, :cond_24

    .line 97
    sput v0, Lcom/gen5w/launcher/render/KmZoom;->step:I

    goto :goto_1a

    .line 100
    :cond_24
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lcom/gen5w/launcher/render/KmZoom$1;

    invoke-direct {v2, v0}, Lcom/gen5w/launcher/render/KmZoom$1;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_1a
.end method

.method static wider()F
    .registers 2

    .prologue
    .line 28
    sget v0, Lcom/gen5w/launcher/render/KmZoom;->step:I

    if-nez v0, :cond_7

    const/high16 v0, 0x3f800000    # 1.0f

    :goto_6
    return v0

    :cond_7
    sget v0, Lcom/gen5w/launcher/render/KmZoom;->step:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_10

    const v0, 0x3fa66666    # 1.3f

    goto :goto_6

    :cond_10
    const v0, 0x3f933333    # 1.15f

    goto :goto_6
.end method

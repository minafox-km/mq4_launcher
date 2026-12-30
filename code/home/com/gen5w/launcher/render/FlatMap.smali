.class final Lcom/gen5w/launcher/render/FlatMap;
.super Landroid/view/View;
.source "FlatMap.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/render/FlatMap$Sheet;,
        Lcom/gen5w/launcher/render/FlatMap$Name;
    }
.end annotation


# static fields
.field private static final GIS:Ljava/lang/String; = "com.hkmc.telematics.gis.extra."

.field private static final GPS:Ljava/lang/String; = "com.hkmc.telematics.gis.action.NAVI_GPS_CHANGED"

.field private static final LEAST:[F

.field private static final LOW:F = 0.64f

.field private static final LOWEST:[I

.field private static final METRES:[F

.field private static final ROOM:F = 110.0f

.field private static final SCALE:[F

.field private static final TAG:Ljava/lang/String; = "KmFlat"

.field static worker:Landroid/os/Handler;


# instance fields
.field private final again:Ljava/lang/Runnable;

.field private final arrow:Landroid/graphics/Path;

.field private asking:Z

.field private failed:I

.field fixAt:J

.field fixed:Z

.field fromH:F

.field fromX:D

.field fromY:D

.field private final gps:Landroid/content/BroadcastReceiver;

.field level:I

.field private final m:Landroid/graphics/Matrix;

.field private movedAt:J

.field private final open:Ljava/lang/Runnable;

.field private final p:Landroid/graphics/Paint;

.field volatile pack:Lcom/gen5w/launcher/render/MapPack;

.field private volatile running:Z

.field private final screen:Landroid/os/Handler;

.field sheet:Lcom/gen5w/launcher/render/FlatMap$Sheet;

.field private volatile small:Ljava/lang/String;

.field private spare:Landroid/graphics/Bitmap;

.field speed:F

.field private final taken:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation
.end field

.field toH:F

.field toX:D

.field toY:D

.field private volatile words:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .prologue
    const/16 v2, 0x8

    const/4 v1, 0x3

    .line 39
    new-array v0, v1, [F

    fill-array-data v0, :array_20

    sput-object v0, Lcom/gen5w/launcher/render/FlatMap;->SCALE:[F

    .line 40
    new-array v0, v1, [I

    fill-array-data v0, :array_2a

    sput-object v0, Lcom/gen5w/launcher/render/FlatMap;->LOWEST:[I

    .line 42
    new-array v0, v2, [F

    fill-array-data v0, :array_34

    sput-object v0, Lcom/gen5w/launcher/render/FlatMap;->METRES:[F

    new-array v0, v2, [F

    fill-array-data v0, :array_48

    sput-object v0, Lcom/gen5w/launcher/render/FlatMap;->LEAST:[F

    return-void

    .line 39
    :array_20
    .array-data 4
        0x3f733333    # 0.95f
        0x3f000000    # 0.5f
        0x3e800000    # 0.25f
    .end array-data

    .line 40
    :array_2a
    .array-data 4
        0x7
        0x5
        0x3
    .end array-data

    .line 42
    :array_34
    .array-data 4
        0x41a00000    # 20.0f
        0x41900000    # 18.0f
        0x41700000    # 15.0f
        0x41500000    # 13.0f
        0x41300000    # 11.0f
        0x40f00000    # 7.5f
        0x40a00000    # 5.0f
        0x40600000    # 3.5f
    .end array-data

    :array_48
    .array-data 4
        0x40a00000    # 5.0f
        0x40a00000    # 5.0f
        0x40800000    # 4.0f
        0x40800000    # 4.0f
        0x40600000    # 3.5f
        0x40400000    # 3.0f
        0x40000000    # 2.0f
        0x3fb33333    # 1.4f
    .end array-data
.end method

.method constructor <init>(Landroid/content/Context;)V
    .registers 8

    .prologue
    const/high16 v5, 0x41980000    # 19.0f

    const/4 v4, 0x0

    .line 86
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 45
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/FlatMap;->screen:Landroid/os/Handler;

    .line 69
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/FlatMap;->p:Landroid/graphics/Paint;

    .line 70
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/FlatMap;->m:Landroid/graphics/Matrix;

    .line 71
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/FlatMap;->arrow:Landroid/graphics/Path;

    .line 72
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/FlatMap;->taken:Ljava/util/List;

    .line 77
    const-string v0, "\uc9c0\ub3c4\ub97c \ubd88\ub7ec\uc624\ub294 \uc911"

    iput-object v0, p0, Lcom/gen5w/launcher/render/FlatMap;->words:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/gen5w/launcher/render/FlatMap;->small:Ljava/lang/String;

    .line 107
    new-instance v0, Lcom/gen5w/launcher/render/FlatMap$1;

    invoke-direct {v0, p0}, Lcom/gen5w/launcher/render/FlatMap$1;-><init>(Lcom/gen5w/launcher/render/FlatMap;)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/FlatMap;->gps:Landroid/content/BroadcastReceiver;

    .line 197
    new-instance v0, Lcom/gen5w/launcher/render/FlatMap$3;

    invoke-direct {v0, p0}, Lcom/gen5w/launcher/render/FlatMap$3;-><init>(Lcom/gen5w/launcher/render/FlatMap;)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/FlatMap;->open:Ljava/lang/Runnable;

    .line 285
    new-instance v0, Lcom/gen5w/launcher/render/FlatMap$5;

    invoke-direct {v0, p0}, Lcom/gen5w/launcher/render/FlatMap$5;-><init>(Lcom/gen5w/launcher/render/FlatMap;)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/FlatMap;->again:Ljava/lang/Runnable;

    .line 87
    sget-object v0, Lcom/gen5w/launcher/render/FlatMap;->worker:Landroid/os/Handler;

    if-nez v0, :cond_65

    .line 88
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "km-flatmap"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    .line 89
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 90
    new-instance v1, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v1, Lcom/gen5w/launcher/render/FlatMap;->worker:Landroid/os/Handler;

    .line 92
    :cond_65
    invoke-direct {p0}, Lcom/gen5w/launcher/render/FlatMap;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 93
    const-string v1, "map_lon"

    const-wide v2, 0x405fbe978d4fdf3bL    # 126.978

    invoke-static {v2, v3}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v2

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/gen5w/launcher/render/MapPack;->x(D)D

    move-result-wide v2

    iput-wide v2, p0, Lcom/gen5w/launcher/render/FlatMap;->fromX:D

    iput-wide v2, p0, Lcom/gen5w/launcher/render/FlatMap;->toX:D

    .line 94
    const-string v1, "map_lat"

    const-wide v2, 0x4042c883126e978dL    # 37.5665

    invoke-static {v2, v3}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v2

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/gen5w/launcher/render/MapPack;->y(D)D

    move-result-wide v2

    iput-wide v2, p0, Lcom/gen5w/launcher/render/FlatMap;->fromY:D

    iput-wide v2, p0, Lcom/gen5w/launcher/render/FlatMap;->toY:D

    .line 95
    const-string v1, "map_dir"

    invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/render/FlatMap;->fromH:F

    iput v0, p0, Lcom/gen5w/launcher/render/FlatMap;->toH:F

    .line 96
    iget-object v0, p0, Lcom/gen5w/launcher/render/FlatMap;->arrow:Landroid/graphics/Path;

    const/high16 v1, -0x3e480000    # -23.0f

    invoke-virtual {v0, v4, v1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 97
    iget-object v0, p0, Lcom/gen5w/launcher/render/FlatMap;->arrow:Landroid/graphics/Path;

    const/high16 v1, 0x41880000    # 17.0f

    invoke-virtual {v0, v1, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 98
    iget-object v0, p0, Lcom/gen5w/launcher/render/FlatMap;->arrow:Landroid/graphics/Path;

    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {v0, v4, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 99
    iget-object v0, p0, Lcom/gen5w/launcher/render/FlatMap;->arrow:Landroid/graphics/Path;

    const/high16 v1, -0x3e780000    # -17.0f

    invoke-virtual {v0, v1, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 100
    iget-object v0, p0, Lcom/gen5w/launcher/render/FlatMap;->arrow:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 101
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmZoom;->add(Lcom/gen5w/launcher/render/FlatMap;)V

    return-void
.end method

.method static synthetic access$000(Lcom/gen5w/launcher/render/FlatMap;)Z
    .registers 2

    .prologue
    .line 37
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/FlatMap;->running:Z

    return v0
.end method

.method static synthetic access$100(Lcom/gen5w/launcher/render/FlatMap;)Lcom/gen5w/launcher/render/MapPack;
    .registers 2

    .prologue
    .line 37
    iget-object v0, p0, Lcom/gen5w/launcher/render/FlatMap;->pack:Lcom/gen5w/launcher/render/MapPack;

    return-object v0
.end method

.method static synthetic access$1002(Lcom/gen5w/launcher/render/FlatMap;I)I
    .registers 2

    .prologue
    .line 37
    iput p1, p0, Lcom/gen5w/launcher/render/FlatMap;->failed:I

    return p1
.end method

.method static synthetic access$1004(Lcom/gen5w/launcher/render/FlatMap;)I
    .registers 2

    .prologue
    .line 37
    iget v0, p0, Lcom/gen5w/launcher/render/FlatMap;->failed:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/gen5w/launcher/render/FlatMap;->failed:I

    return v0
.end method

.method static synthetic access$102(Lcom/gen5w/launcher/render/FlatMap;Lcom/gen5w/launcher/render/MapPack;)Lcom/gen5w/launcher/render/MapPack;
    .registers 2

    .prologue
    .line 37
    iput-object p1, p0, Lcom/gen5w/launcher/render/FlatMap;->pack:Lcom/gen5w/launcher/render/MapPack;

    return-object p1
.end method

.method static synthetic access$1100(Lcom/gen5w/launcher/render/FlatMap;)Ljava/lang/Runnable;
    .registers 2

    .prologue
    .line 37
    iget-object v0, p0, Lcom/gen5w/launcher/render/FlatMap;->again:Ljava/lang/Runnable;

    return-object v0
.end method

.method static synthetic access$1200(Lcom/gen5w/launcher/render/FlatMap;)Lcom/gen5w/launcher/render/FlatMap$Sheet;
    .registers 2

    .prologue
    .line 37
    iget-object v0, p0, Lcom/gen5w/launcher/render/FlatMap;->sheet:Lcom/gen5w/launcher/render/FlatMap$Sheet;

    return-object v0
.end method

.method static synthetic access$1202(Lcom/gen5w/launcher/render/FlatMap;Lcom/gen5w/launcher/render/FlatMap$Sheet;)Lcom/gen5w/launcher/render/FlatMap$Sheet;
    .registers 2

    .prologue
    .line 37
    iput-object p1, p0, Lcom/gen5w/launcher/render/FlatMap;->sheet:Lcom/gen5w/launcher/render/FlatMap$Sheet;

    return-object p1
.end method

.method static synthetic access$1302(Lcom/gen5w/launcher/render/FlatMap;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .registers 2

    .prologue
    .line 37
    iput-object p1, p0, Lcom/gen5w/launcher/render/FlatMap;->spare:Landroid/graphics/Bitmap;

    return-object p1
.end method

.method static synthetic access$1500(Lcom/gen5w/launcher/render/MapPack$Place;)I
    .registers 2

    .prologue
    .line 37
    invoke-static {p0}, Lcom/gen5w/launcher/render/FlatMap;->rank(Lcom/gen5w/launcher/render/MapPack$Place;)I

    move-result v0

    return v0
.end method

.method static synthetic access$200()[Ljava/lang/String;
    .registers 1

    .prologue
    .line 37
    invoke-static {}, Lcom/gen5w/launcher/render/FlatMap;->copying()[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$300(Lcom/gen5w/launcher/render/FlatMap;[Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 37
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/render/FlatMap;->say([Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Lcom/gen5w/launcher/render/FlatMap;)V
    .registers 1

    .prologue
    .line 37
    invoke-direct {p0}, Lcom/gen5w/launcher/render/FlatMap;->want()V

    return-void
.end method

.method static synthetic access$500(Lcom/gen5w/launcher/render/FlatMap;)Ljava/lang/Runnable;
    .registers 2

    .prologue
    .line 37
    iget-object v0, p0, Lcom/gen5w/launcher/render/FlatMap;->open:Ljava/lang/Runnable;

    return-object v0
.end method

.method static synthetic access$600(Lcom/gen5w/launcher/render/FlatMap;)Landroid/os/Handler;
    .registers 2

    .prologue
    .line 37
    iget-object v0, p0, Lcom/gen5w/launcher/render/FlatMap;->screen:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$700()Landroid/os/Handler;
    .registers 1

    .prologue
    .line 37
    sget-object v0, Lcom/gen5w/launcher/render/FlatMap;->worker:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$800(II)I
    .registers 3

    .prologue
    .line 37
    invoke-static {p0, p1}, Lcom/gen5w/launcher/render/FlatMap;->side(II)I

    move-result v0

    return v0
.end method

.method static synthetic access$902(Lcom/gen5w/launcher/render/FlatMap;Z)Z
    .registers 2

    .prologue
    .line 37
    iput-boolean p1, p0, Lcom/gen5w/launcher/render/FlatMap;->asking:Z

    return p1
.end method

.method private static colours(Z)[I
    .registers 2

    .prologue
    const/16 v0, 0xb

    .line 296
    if-eqz p0, :cond_a

    new-array v0, v0, [I

    fill-array-data v0, :array_10

    :goto_9
    return-object v0

    .line 297
    :cond_a
    new-array v0, v0, [I

    fill-array-data v0, :array_2a

    goto :goto_9

    .line 296
    :array_10
    .array-data 4
        -0xe0f14
        -0x22172a
        -0x361b34
        -0x5a2f16
        -0x1f2126
        -0x2f3238
        -0x4b4741
        -0x3a342d
        -0x1c5a
        -0x1
        -0x50508
    .end array-data

    .line 297
    :array_2a
    .array-data 4
        -0xe9e4de
        -0xe7dbe1
        -0xe3ccd5
        -0xe3c3ac
        -0xd9d1c7
        -0xcec4b8
        -0xb9af9e
        -0xf1ede9
        -0x8394bb
        -0xb4a99a
        -0xccc3b7
    .end array-data
.end method

.method private static copying()[Ljava/lang/String;
    .registers 10

    .prologue
    const/4 v4, 0x2

    const/4 v9, 0x1

    const/4 v8, 0x0

    .line 231
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/local/tmp/km-map/mq4map2d.tmp"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 232
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v2

    .line 233
    const-wide/16 v0, 0x0

    cmp-long v0, v2, v0

    if-lez v0, :cond_43

    new-array v0, v4, [Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "2D \uc9c0\ub3c4\ub97c \uc800\uc7a5\ud558\ub294 \uc911 "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-wide/16 v4, 0x63

    const-wide/16 v6, 0x64

    mul-long/2addr v2, v6

    const-wide/32 v6, 0xa408300

    div-long/2addr v2, v6

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "%"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v8

    const-string v1, "\ub05d\ub0a0 \ub54c\uae4c\uc9c0 USB\ub97c \ube7c\uc9c0 \ub9c8\uc138\uc694"

    aput-object v1, v0, v9

    :goto_42
    return-object v0

    .line 234
    :cond_43
    new-array v0, v4, [Ljava/lang/String;

    const-string v1, "2D \uc9c0\ub3c4 \ud30c\uc77c\uc774 \uc5c6\uc5b4\uc694"

    aput-object v1, v0, v8

    const-string v1, "MQ4Home \ud3f4\ub354\uac00 \ub4e0 USB\ub97c \uaf42\uc544 \uc8fc\uc138\uc694"

    aput-object v1, v0, v9

    goto :goto_42
.end method

.method static degrees(Ljava/lang/Object;DD)D
    .registers 16

    .prologue
    .line 124
    :try_start_0
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v2

    .line 125
    const/4 v0, 0x5

    new-array v1, v0, [D

    fill-array-data v1, :array_2e

    array-length v4, v1

    const/4 v0, 0x0

    :goto_14
    if-ge v0, v4, :cond_2b

    aget-wide v6, v1, v0
    :try_end_18
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_18} :catch_2a

    div-double v8, v2, v6

    cmpl-double v5, v8, p1

    if-ltz v5, :cond_27

    div-double v8, v2, v6

    cmpg-double v5, v8, p3

    if-gtz v5, :cond_27

    div-double v0, v2, v6

    .line 129
    :goto_26
    return-wide v0

    .line 125
    :cond_27
    add-int/lit8 v0, v0, 0x1

    goto :goto_14

    .line 126
    :catch_2a
    move-exception v0

    .line 129
    :cond_2b
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    goto :goto_26

    .line 125
    :array_2e
    .array-data 8
        0x3ff0000000000000L    # 1.0
        0x4115f90000000000L    # 360000.0
        0x412e848000000000L    # 1000000.0
        0x416312d000000000L    # 1.0E7
        0x40f86a0000000000L    # 100000.0
    .end array-data
.end method

.method static draw(Lcom/gen5w/launcher/render/MapPack;DDIZILandroid/graphics/Bitmap;Z)Lcom/gen5w/launcher/render/FlatMap$Sheet;
    .registers 33
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 301
    new-instance v8, Lcom/gen5w/launcher/render/FlatMap$Sheet;

    const/4 v4, 0x0

    invoke-direct {v8, v4}, Lcom/gen5w/launcher/render/FlatMap$Sheet;-><init>(Lcom/gen5w/launcher/render/FlatMap$1;)V

    .line 302
    invoke-static/range {p3 .. p4}, Lcom/gen5w/launcher/render/MapPack;->metre(D)D

    move-result-wide v4

    .line 303
    move-wide/from16 v0, p1

    iput-wide v0, v8, Lcom/gen5w/launcher/render/FlatMap$Sheet;->x:D

    .line 304
    move-wide/from16 v0, p3

    iput-wide v0, v8, Lcom/gen5w/launcher/render/FlatMap$Sheet;->y:D

    .line 305
    move/from16 v0, p5

    iput v0, v8, Lcom/gen5w/launcher/render/FlatMap$Sheet;->level:I

    .line 306
    move/from16 v0, p6

    iput-boolean v0, v8, Lcom/gen5w/launcher/render/FlatMap$Sheet;->day:Z

    .line 307
    move/from16 v0, p9

    iput-boolean v0, v8, Lcom/gen5w/launcher/render/FlatMap$Sheet;->plain:Z

    .line 308
    invoke-static {}, Lcom/gen5w/launcher/render/KmZoom;->scales()[F

    move-result-object v6

    aget v6, v6, p5

    float-to-double v6, v6

    mul-double/2addr v4, v6

    iput-wide v4, v8, Lcom/gen5w/launcher/render/FlatMap$Sheet;->scale:D

    .line 309
    if-eqz p8, :cond_86

    invoke-virtual/range {p8 .. p8}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    move/from16 v0, p7

    if-ne v4, v0, :cond_86

    :goto_30
    move-object/from16 v0, p8

    iput-object v0, v8, Lcom/gen5w/launcher/render/FlatMap$Sheet;->b:Landroid/graphics/Bitmap;

    .line 310
    new-instance v9, Landroid/graphics/Canvas;

    iget-object v4, v8, Lcom/gen5w/launcher/render/FlatMap$Sheet;->b:Landroid/graphics/Bitmap;

    invoke-direct {v9, v4}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 311
    invoke-static/range {p6 .. p6}, Lcom/gen5w/launcher/render/FlatMap;->colours(Z)[I

    move-result-object v10

    .line 312
    const/4 v4, 0x0

    aget v4, v10, v4

    invoke-virtual {v9, v4}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 313
    move/from16 v0, p7

    int-to-double v4, v0

    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    div-double/2addr v4, v6

    iget-wide v6, v8, Lcom/gen5w/launcher/render/FlatMap$Sheet;->scale:D

    div-double v12, v4, v6

    .line 314
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 315
    sub-double v4, p3, v12

    double-to-int v4, v4

    shr-int/lit8 v4, v4, 0x10

    move v6, v4

    :goto_5a
    add-double v4, p3, v12

    double-to-int v4, v4

    shr-int/lit8 v4, v4, 0x10

    if-gt v6, v4, :cond_97

    .line 316
    sub-double v4, p1, v12

    double-to-int v4, v4

    shr-int/lit8 v4, v4, 0x10

    move v5, v4

    :goto_67
    add-double v14, p1, v12

    double-to-int v4, v14

    shr-int/lit8 v4, v4, 0x10

    if-gt v5, v4, :cond_93

    .line 317
    sget-object v4, Lcom/gen5w/launcher/render/FlatMap;->LOWEST:[I

    aget v7, v4, p5

    if-nez p5, :cond_91

    if-nez p9, :cond_91

    const/4 v4, 0x1

    :goto_77
    move-object/from16 v0, p0

    invoke-virtual {v0, v5, v6, v7, v4}, Lcom/gen5w/launcher/render/MapPack;->tile(IIIZ)Lcom/gen5w/launcher/render/MapPack$Tile;

    move-result-object v4

    .line 318
    if-eqz v4, :cond_82

    invoke-interface {v11, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 316
    :cond_82
    add-int/lit8 v4, v5, 0x1

    move v5, v4

    goto :goto_67

    .line 309
    :cond_86
    sget-object v4, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    move/from16 v0, p7

    move/from16 v1, p7

    invoke-static {v0, v1, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p8

    goto :goto_30

    .line 317
    :cond_91
    const/4 v4, 0x0

    goto :goto_77

    .line 315
    :cond_93
    add-int/lit8 v4, v6, 0x1

    move v6, v4

    goto :goto_5a

    .line 320
    :cond_97
    new-instance v14, Landroid/graphics/Paint;

    const/4 v4, 0x1

    invoke-direct {v14, v4}, Landroid/graphics/Paint;-><init>(I)V

    .line 321
    new-instance v6, Landroid/graphics/Path;

    invoke-direct {v6}, Landroid/graphics/Path;-><init>()V

    .line 322
    sget-object v4, Landroid/graphics/Path$FillType;->EVEN_ODD:Landroid/graphics/Path$FillType;

    invoke-virtual {v6, v4}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    .line 323
    const/4 v4, 0x3

    new-array v7, v4, [I

    fill-array-data v7, :array_29e

    array-length v15, v7

    const/4 v4, 0x0

    move v5, v4

    :goto_b0
    if-ge v5, v15, :cond_124

    aget v16, v7, v5

    .line 324
    const/4 v4, 0x3

    move/from16 v0, v16

    if-ne v0, v4, :cond_113

    const/4 v4, 0x1

    :goto_ba
    aget v4, v10, v4

    invoke-virtual {v14, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 325
    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v17

    :cond_c3
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_120

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/gen5w/launcher/render/MapPack$Tile;

    iget-object v4, v4, Lcom/gen5w/launcher/render/MapPack$Tile;->areas:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v18

    :cond_d5
    :goto_d5
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_c3

    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/gen5w/launcher/render/MapPack$Shape;

    iget v0, v4, Lcom/gen5w/launcher/render/MapPack$Shape;->kind:I

    move/from16 v19, v0

    move/from16 v0, v19

    move/from16 v1, v16

    if-ne v0, v1, :cond_d5

    .line 326
    invoke-virtual {v6}, Landroid/graphics/Path;->reset()V

    .line 327
    sget-object v19, Landroid/graphics/Path$FillType;->EVEN_ODD:Landroid/graphics/Path$FillType;

    move-object/from16 v0, v19

    invoke-virtual {v6, v0}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    .line 328
    iget-object v0, v4, Lcom/gen5w/launcher/render/MapPack$Shape;->rings:[[I

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    array-length v0, v0

    move/from16 v20, v0

    const/4 v4, 0x0

    :goto_ff
    move/from16 v0, v20

    if-ge v4, v0, :cond_11c

    aget-object v21, v19, v4

    const/16 v22, 0x1

    move-object/from16 v0, v21

    move/from16 v1, p7

    move/from16 v2, v22

    invoke-static {v6, v0, v8, v1, v2}, Lcom/gen5w/launcher/render/FlatMap;->trace(Landroid/graphics/Path;[ILcom/gen5w/launcher/render/FlatMap$Sheet;IZ)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_ff

    .line 324
    :cond_113
    const/4 v4, 0x2

    move/from16 v0, v16

    if-ne v0, v4, :cond_11a

    const/4 v4, 0x2

    goto :goto_ba

    :cond_11a
    const/4 v4, 0x3

    goto :goto_ba

    .line 329
    :cond_11c
    invoke-virtual {v9, v6, v14}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_d5

    .line 323
    :cond_120
    add-int/lit8 v4, v5, 0x1

    move v5, v4

    goto :goto_b0

    .line 332
    :cond_124
    sget-object v4, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v14, v4}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 333
    sget-object v4, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v14, v4}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 334
    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_132
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_18c

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/gen5w/launcher/render/MapPack$Tile;

    iget-object v4, v4, Lcom/gen5w/launcher/render/MapPack$Tile;->houses:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_144
    :goto_144
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_132

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/gen5w/launcher/render/MapPack$Shape;

    .line 335
    iget-object v15, v4, Lcom/gen5w/launcher/render/MapPack$Shape;->rings:[[I

    const/16 v16, 0x0

    aget-object v15, v15, v16

    invoke-static {v15, v8, v12, v13}, Lcom/gen5w/launcher/render/FlatMap;->far([ILcom/gen5w/launcher/render/FlatMap$Sheet;D)Z

    move-result v15

    if-nez v15, :cond_144

    .line 336
    invoke-virtual {v6}, Landroid/graphics/Path;->reset()V

    .line 337
    iget-object v4, v4, Lcom/gen5w/launcher/render/MapPack$Shape;->rings:[[I

    const/4 v15, 0x0

    aget-object v4, v4, v15

    const/4 v15, 0x1

    move/from16 v0, p7

    invoke-static {v6, v4, v8, v0, v15}, Lcom/gen5w/launcher/render/FlatMap;->trace(Landroid/graphics/Path;[ILcom/gen5w/launcher/render/FlatMap$Sheet;IZ)V

    .line 338
    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v14, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 339
    const/4 v4, 0x4

    aget v4, v10, v4

    invoke-virtual {v14, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 340
    invoke-virtual {v9, v6, v14}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 341
    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v14, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 342
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v14, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 343
    const/4 v4, 0x5

    aget v4, v10, v4

    invoke-virtual {v14, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 344
    invoke-virtual {v9, v6, v14}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_144

    .line 346
    :cond_18c
    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v14, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 347
    const/16 v4, 0xa

    new-array v15, v4, [Landroid/graphics/Path;

    .line 348
    const/4 v4, 0x0

    :goto_196
    const/16 v5, 0xa

    if-ge v4, v5, :cond_1a4

    new-instance v5, Landroid/graphics/Path;

    invoke-direct {v5}, Landroid/graphics/Path;-><init>()V

    aput-object v5, v15, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_196

    .line 349
    :cond_1a4
    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_1a8
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1f2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/gen5w/launcher/render/MapPack$Tile;

    iget-object v4, v4, Lcom/gen5w/launcher/render/MapPack$Tile;->roads:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_1ba
    :goto_1ba
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1a8

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/gen5w/launcher/render/MapPack$Shape;

    iget v7, v4, Lcom/gen5w/launcher/render/MapPack$Shape;->kind:I

    if-ltz v7, :cond_1ba

    iget v7, v4, Lcom/gen5w/launcher/render/MapPack$Shape;->kind:I

    const/16 v16, 0xa

    move/from16 v0, v16

    if-ge v7, v0, :cond_1ba

    iget-object v7, v4, Lcom/gen5w/launcher/render/MapPack$Shape;->rings:[[I

    const/16 v16, 0x0

    aget-object v7, v7, v16

    invoke-static {v7, v8, v12, v13}, Lcom/gen5w/launcher/render/FlatMap;->far([ILcom/gen5w/launcher/render/FlatMap$Sheet;D)Z

    move-result v7

    if-nez v7, :cond_1ba

    iget v7, v4, Lcom/gen5w/launcher/render/MapPack$Shape;->kind:I

    aget-object v7, v15, v7

    iget-object v4, v4, Lcom/gen5w/launcher/render/MapPack$Shape;->rings:[[I

    const/16 v16, 0x0

    aget-object v4, v4, v16

    const/16 v16, 0x0

    move/from16 v0, p7

    move/from16 v1, v16

    invoke-static {v7, v4, v8, v0, v1}, Lcom/gen5w/launcher/render/FlatMap;->trace(Landroid/graphics/Path;[ILcom/gen5w/launcher/render/FlatMap$Sheet;IZ)V

    goto :goto_1ba

    .line 350
    :cond_1f2
    const/4 v4, 0x3

    aget v4, v10, v4

    invoke-virtual {v14, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 351
    const/high16 v4, 0x3fc00000    # 1.5f

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-static {}, Lcom/gen5w/launcher/render/KmZoom;->scales()[F

    move-result-object v6

    aget v6, v6, p5

    mul-float/2addr v5, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-virtual {v14, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 352
    const/16 v4, 0x9

    aget-object v4, v15, v4

    invoke-virtual {v9, v4, v14}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 353
    const/4 v4, 0x6

    aget v4, v10, v4

    invoke-virtual {v14, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 354
    const v4, 0x3fcccccd    # 1.6f

    const/high16 v5, 0x40400000    # 3.0f

    invoke-static {}, Lcom/gen5w/launcher/render/KmZoom;->scales()[F

    move-result-object v6

    aget v6, v6, p5

    mul-float/2addr v5, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-virtual {v14, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 355
    new-instance v4, Landroid/graphics/DashPathEffect;

    const/4 v5, 0x2

    new-array v5, v5, [F

    fill-array-data v5, :array_2a8

    const/4 v6, 0x0

    invoke-direct {v4, v5, v6}, Landroid/graphics/DashPathEffect;-><init>([FF)V

    invoke-virtual {v14, v4}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 356
    const/16 v4, 0x8

    aget-object v4, v15, v4

    invoke-virtual {v9, v4, v14}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 357
    const/4 v4, 0x0

    invoke-virtual {v14, v4}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 358
    const/4 v4, 0x0

    move v7, v4

    :goto_242
    const/4 v4, 0x2

    if-ge v7, v4, :cond_296

    const/4 v4, 0x7

    move v6, v4

    :goto_247
    if-ltz v6, :cond_292

    .line 359
    sget-object v4, Lcom/gen5w/launcher/render/FlatMap;->LEAST:[F

    aget v4, v4, v6

    sget-object v5, Lcom/gen5w/launcher/render/FlatMap;->METRES:[F

    aget v5, v5, v6

    invoke-static {}, Lcom/gen5w/launcher/render/KmZoom;->scales()[F

    move-result-object v16

    aget v16, v16, p5

    mul-float v5, v5, v16

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 360
    if-nez v7, :cond_264

    const/4 v4, 0x7

    if-ne v6, v4, :cond_264

    .line 358
    :goto_260
    add-int/lit8 v4, v6, -0x1

    move v6, v4

    goto :goto_247

    .line 361
    :cond_264
    if-nez v7, :cond_27b

    const/4 v4, 0x7

    aget v4, v10, v4

    :goto_269
    invoke-virtual {v14, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 362
    if-nez v7, :cond_290

    const v4, 0x4019999a    # 2.4f

    add-float/2addr v4, v5

    :goto_272
    invoke-virtual {v14, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 363
    aget-object v4, v15, v6

    invoke-virtual {v9, v4, v14}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_260

    .line 361
    :cond_27b
    const/4 v4, 0x1

    if-gt v6, v4, :cond_283

    const/16 v4, 0x8

    aget v4, v10, v4

    goto :goto_269

    :cond_283
    const/4 v4, 0x5

    if-gt v6, v4, :cond_28b

    const/16 v4, 0x9

    aget v4, v10, v4

    goto :goto_269

    :cond_28b
    const/16 v4, 0xa

    aget v4, v10, v4

    goto :goto_269

    :cond_290
    move v4, v5

    .line 362
    goto :goto_272

    .line 358
    :cond_292
    add-int/lit8 v4, v7, 0x1

    move v7, v4

    goto :goto_242

    .line 365
    :cond_296
    if-nez p9, :cond_29d

    move/from16 v0, p6

    invoke-static {v8, v11, v12, v13, v0}, Lcom/gen5w/launcher/render/FlatMap;->names(Lcom/gen5w/launcher/render/FlatMap$Sheet;Ljava/util/List;DZ)V

    .line 366
    :cond_29d
    return-object v8

    .line 323
    :array_29e
    .array-data 4
        0x3
        0x2
        0x1
    .end array-data

    .line 355
    :array_2a8
    .array-data 4
        0x41100000    # 9.0f
        0x40c00000    # 6.0f
    .end array-data
.end method

.method private static far([ILcom/gen5w/launcher/render/FlatMap$Sheet;D)Z
    .registers 16

    .prologue
    .line 371
    const-wide/high16 v0, 0x4038000000000000L    # 24.0

    iget-wide v2, p1, Lcom/gen5w/launcher/render/FlatMap$Sheet;->scale:D

    div-double/2addr v0, v2

    add-double v8, p2, v0

    .line 372
    const v5, 0x7fffffff

    const/high16 v2, -0x80000000

    .line 373
    const/4 v0, 0x0

    move v1, v2

    move v3, v2

    move v4, v5

    move v6, v5

    :goto_11
    add-int/lit8 v2, v0, 0x1

    array-length v5, p0

    if-ge v2, v5, :cond_3b

    .line 374
    aget v2, p0, v0

    if-ge v2, v6, :cond_61

    aget v5, p0, v0

    .line 375
    :goto_1c
    aget v2, p0, v0

    if-le v2, v3, :cond_5f

    aget v2, p0, v0

    .line 376
    :goto_22
    add-int/lit8 v3, v0, 0x1

    aget v3, p0, v3

    if-ge v3, v4, :cond_2c

    add-int/lit8 v3, v0, 0x1

    aget v4, p0, v3

    .line 377
    :cond_2c
    add-int/lit8 v3, v0, 0x1

    aget v3, p0, v3

    if-le v3, v1, :cond_36

    add-int/lit8 v1, v0, 0x1

    aget v1, p0, v1

    .line 373
    :cond_36
    add-int/lit8 v0, v0, 0x2

    move v3, v2

    move v6, v5

    goto :goto_11

    .line 379
    :cond_3b
    int-to-double v2, v3

    iget-wide v10, p1, Lcom/gen5w/launcher/render/FlatMap$Sheet;->x:D

    sub-double/2addr v10, v8

    cmpg-double v0, v2, v10

    if-ltz v0, :cond_5b

    int-to-double v2, v6

    iget-wide v6, p1, Lcom/gen5w/launcher/render/FlatMap$Sheet;->x:D

    add-double/2addr v6, v8

    cmpl-double v0, v2, v6

    if-gtz v0, :cond_5b

    int-to-double v0, v1

    iget-wide v2, p1, Lcom/gen5w/launcher/render/FlatMap$Sheet;->y:D

    sub-double/2addr v2, v8

    cmpg-double v0, v0, v2

    if-ltz v0, :cond_5b

    int-to-double v0, v4

    iget-wide v2, p1, Lcom/gen5w/launcher/render/FlatMap$Sheet;->y:D

    add-double/2addr v2, v8

    cmpl-double v0, v0, v2

    if-lez v0, :cond_5d

    :cond_5b
    const/4 v0, 0x1

    :goto_5c
    return v0

    :cond_5d
    const/4 v0, 0x0

    goto :goto_5c

    :cond_5f
    move v2, v3

    goto :goto_22

    :cond_61
    move v5, v6

    goto :goto_1c
.end method

.method private free(FFLandroid/graphics/Bitmap;)Z
    .registers 11

    .prologue
    const/high16 v6, 0x40c00000    # 6.0f

    const/high16 v5, 0x40400000    # 3.0f

    .line 528
    invoke-virtual {p3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    add-float v1, p1, v0

    invoke-virtual {p3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    add-float v2, p2, v0

    .line 529
    iget-object v0, p0, Lcom/gen5w/launcher/render/FlatMap;->taken:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_18
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_42

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/RectF;

    iget v4, v0, Landroid/graphics/RectF;->right:F

    add-float/2addr v4, v6

    cmpg-float v4, p1, v4

    if-gez v4, :cond_18

    iget v4, v0, Landroid/graphics/RectF;->left:F

    sub-float/2addr v4, v6

    cmpl-float v4, v1, v4

    if-lez v4, :cond_18

    iget v4, v0, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v4, v5

    cmpg-float v4, p2, v4

    if-gez v4, :cond_18

    iget v0, v0, Landroid/graphics/RectF;->top:F

    sub-float/2addr v0, v5

    cmpl-float v0, v2, v0

    if-lez v0, :cond_18

    const/4 v0, 0x0

    .line 533
    :goto_41
    return v0

    .line 530
    :cond_42
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    .line 531
    invoke-virtual {v0, p1, p2, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 532
    iget-object v1, p0, Lcom/gen5w/launcher/render/FlatMap;->taken:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 533
    const/4 v0, 0x1

    goto :goto_41
.end method

.method private static lat(D)D
    .registers 10

    .prologue
    .line 194
    const-wide v0, 0x400921fb54442d18L    # Math.PI

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    mul-double/2addr v4, p0

    const-wide/high16 v6, 0x41e0000000000000L    # 2.147483648E9

    div-double/2addr v4, v6

    sub-double/2addr v2, v4

    mul-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->sinh(D)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->atan(D)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v0

    return-wide v0
.end method

.method private static names(Lcom/gen5w/launcher/render/FlatMap$Sheet;Ljava/util/List;DZ)V
    .registers 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gen5w/launcher/render/FlatMap$Sheet;",
            "Ljava/util/List",
            "<",
            "Lcom/gen5w/launcher/render/MapPack$Tile;",
            ">;DZ)V"
        }
    .end annotation

    .prologue
    .line 397
    new-instance v11, Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-direct {v11, v2}, Landroid/graphics/Paint;-><init>(I)V

    .line 398
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 399
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_f
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_10d

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gen5w/launcher/render/MapPack$Tile;

    iget-object v2, v2, Lcom/gen5w/launcher/render/MapPack$Tile;->roads:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_21
    :goto_21
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_f

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gen5w/launcher/render/MapPack$Shape;

    .line 400
    iget-object v3, v2, Lcom/gen5w/launcher/render/MapPack$Shape;->name:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-eqz v3, :cond_21

    iget v4, v2, Lcom/gen5w/launcher/render/MapPack$Shape;->kind:I

    move-object/from16 v0, p0

    iget v3, v0, Lcom/gen5w/launcher/render/FlatMap$Sheet;->level:I

    if-nez v3, :cond_6d

    const/4 v3, 0x5

    :goto_3e
    if-gt v4, v3, :cond_21

    iget v3, v2, Lcom/gen5w/launcher/render/MapPack$Shape;->flags:I

    and-int/lit8 v3, v3, 0x8

    if-nez v3, :cond_21

    .line 401
    iget-object v3, v2, Lcom/gen5w/launcher/render/MapPack$Shape;->rings:[[I

    const/4 v4, 0x0

    aget-object v9, v3, v4

    .line 402
    const-wide/16 v4, 0x0

    .line 403
    const/4 v3, 0x2

    :goto_4e
    add-int/lit8 v10, v3, 0x1

    array-length v12, v9

    if-ge v10, v12, :cond_78

    aget v10, v9, v3

    add-int/lit8 v12, v3, -0x2

    aget v12, v9, v12

    sub-int/2addr v10, v12

    int-to-double v12, v10

    add-int/lit8 v10, v3, 0x1

    aget v10, v9, v10

    add-int/lit8 v14, v3, -0x1

    aget v14, v9, v14

    sub-int/2addr v10, v14

    int-to-double v14, v10

    invoke-static {v12, v13, v14, v15}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v12

    add-double/2addr v4, v12

    add-int/lit8 v3, v3, 0x2

    goto :goto_4e

    .line 400
    :cond_6d
    move-object/from16 v0, p0

    iget v3, v0, Lcom/gen5w/launcher/render/FlatMap$Sheet;->level:I

    const/4 v5, 0x1

    if-ne v3, v5, :cond_76

    const/4 v3, 0x4

    goto :goto_3e

    :cond_76
    const/4 v3, 0x2

    goto :goto_3e

    .line 404
    :cond_78
    array-length v3, v9

    div-int/lit8 v3, v3, 0x4

    mul-int/lit8 v10, v3, 0x2

    .line 405
    move-object/from16 v0, p0

    iget-wide v12, v0, Lcom/gen5w/launcher/render/FlatMap$Sheet;->scale:D

    mul-double/2addr v12, v4

    const-wide/high16 v14, 0x404e000000000000L    # 60.0

    cmpg-double v3, v12, v14

    if-ltz v3, :cond_21

    aget v3, v9, v10

    int-to-double v12, v3

    move-object/from16 v0, p0

    iget-wide v14, v0, Lcom/gen5w/launcher/render/FlatMap$Sheet;->x:D

    sub-double/2addr v12, v14

    invoke-static {v12, v13}, Ljava/lang/Math;->abs(D)D

    move-result-wide v12

    cmpl-double v3, v12, p2

    if-gtz v3, :cond_21

    add-int/lit8 v3, v10, 0x1

    aget v3, v9, v3

    int-to-double v12, v3

    move-object/from16 v0, p0

    iget-wide v14, v0, Lcom/gen5w/launcher/render/FlatMap$Sheet;->y:D

    sub-double/2addr v12, v14

    invoke-static {v12, v13}, Ljava/lang/Math;->abs(D)D

    move-result-wide v12

    cmpl-double v3, v12, p2

    if-gtz v3, :cond_21

    .line 406
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v12, v2, Lcom/gen5w/launcher/render/MapPack$Shape;->name:Ljava/lang/String;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget v12, v9, v10

    int-to-long v12, v12

    const/16 v14, 0xf

    shr-long/2addr v12, v14

    invoke-virtual {v3, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v12, ","

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    add-int/lit8 v12, v10, 0x1

    aget v12, v9, v12

    int-to-long v12, v12

    const/16 v14, 0xf

    shr-long/2addr v12, v14

    invoke-virtual {v3, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 407
    invoke-interface {v6, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [D

    .line 408
    if-eqz v3, :cond_e4

    const/4 v13, 0x2

    aget-wide v14, v3, v13

    cmpg-double v3, v14, v4

    if-gez v3, :cond_21

    :cond_e4
    const/4 v3, 0x5

    new-array v3, v3, [D

    const/4 v13, 0x0

    aget v14, v9, v10

    int-to-double v14, v14

    aput-wide v14, v3, v13

    const/4 v13, 0x1

    add-int/lit8 v10, v10, 0x1

    aget v9, v9, v10

    int-to-double v14, v9

    aput-wide v14, v3, v13

    const/4 v9, 0x2

    aput-wide v4, v3, v9

    const/4 v4, 0x3

    iget v5, v2, Lcom/gen5w/launcher/render/MapPack$Shape;->kind:I

    int-to-double v14, v5

    aput-wide v14, v3, v4

    const/4 v4, 0x4

    iget-object v2, v2, Lcom/gen5w/launcher/render/MapPack$Shape;->name:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    int-to-double v14, v2

    aput-wide v14, v3, v4

    invoke-interface {v6, v12, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_21

    .line 410
    :cond_10d
    invoke-interface {v6}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_115
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_167

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 411
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    move-object v9, v3

    check-cast v9, [D

    .line 412
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/gen5w/launcher/render/FlatMap$Sheet;->names:Ljava/util/List;

    new-instance v3, Lcom/gen5w/launcher/render/FlatMap$Name;

    const/4 v4, 0x0

    aget-wide v4, v9, v4

    const/4 v6, 0x1

    aget-wide v6, v9, v6

    const/4 v8, 0x3

    aget-wide v14, v9, v8

    double-to-int v8, v14

    mul-int/lit8 v8, v8, 0x2

    rsub-int/lit8 v8, v8, 0x14

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const/4 v13, 0x0

    const/4 v14, 0x4

    aget-wide v14, v9, v14

    double-to-int v14, v14

    invoke-virtual {v2, v13, v14}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v13

    const/4 v2, 0x3

    aget-wide v14, v9, v2

    const-wide/high16 v16, 0x4000000000000000L    # 2.0

    cmpg-double v2, v14, v16

    if-gtz v2, :cond_164

    const/high16 v2, 0x41880000    # 17.0f

    :goto_156
    const/4 v9, 0x0

    move/from16 v0, p4

    invoke-static {v11, v13, v2, v9, v0}, Lcom/gen5w/launcher/render/FlatMap;->text(Landroid/graphics/Paint;Ljava/lang/String;FZZ)Landroid/graphics/Bitmap;

    move-result-object v9

    invoke-direct/range {v3 .. v9}, Lcom/gen5w/launcher/render/FlatMap$Name;-><init>(DDILandroid/graphics/Bitmap;)V

    invoke-interface {v12, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_115

    :cond_164
    const/high16 v2, 0x41700000    # 15.0f

    goto :goto_156

    .line 414
    :cond_167
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 415
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_170
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1db

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gen5w/launcher/render/MapPack$Tile;

    iget-object v2, v2, Lcom/gen5w/launcher/render/MapPack$Tile;->places:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_182
    :goto_182
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_170

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gen5w/launcher/render/MapPack$Place;

    .line 416
    invoke-static {v2}, Lcom/gen5w/launcher/render/FlatMap;->rank(Lcom/gen5w/launcher/render/MapPack$Place;)I

    move-result v6

    move-object/from16 v0, p0

    iget v3, v0, Lcom/gen5w/launcher/render/FlatMap$Sheet;->level:I

    if-nez v3, :cond_1d8

    const/4 v3, 0x5

    :goto_199
    if-lt v6, v3, :cond_182

    move-object/from16 v0, p0

    iget v3, v0, Lcom/gen5w/launcher/render/FlatMap$Sheet;->level:I

    if-eqz v3, :cond_1ac

    iget v3, v2, Lcom/gen5w/launcher/render/MapPack$Place;->kind:I

    const/4 v6, 0x5

    if-eq v3, v6, :cond_1ac

    iget v3, v2, Lcom/gen5w/launcher/render/MapPack$Place;->kind:I

    const/16 v6, 0xa

    if-ne v3, v6, :cond_182

    :cond_1ac
    iget-object v3, v2, Lcom/gen5w/launcher/render/MapPack$Place;->name:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_182

    iget v3, v2, Lcom/gen5w/launcher/render/MapPack$Place;->x:I

    int-to-double v6, v3

    move-object/from16 v0, p0

    iget-wide v8, v0, Lcom/gen5w/launcher/render/FlatMap$Sheet;->x:D

    sub-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->abs(D)D

    move-result-wide v6

    cmpg-double v3, v6, p2

    if-gez v3, :cond_182

    iget v3, v2, Lcom/gen5w/launcher/render/MapPack$Place;->y:I

    int-to-double v6, v3

    move-object/from16 v0, p0

    iget-wide v8, v0, Lcom/gen5w/launcher/render/FlatMap$Sheet;->y:D

    sub-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->abs(D)D

    move-result-wide v6

    cmpg-double v3, v6, p2

    if-gez v3, :cond_182

    invoke-interface {v12, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_182

    :cond_1d8
    const/16 v3, 0x8

    goto :goto_199

    .line 417
    :cond_1db
    new-instance v2, Lcom/gen5w/launcher/render/FlatMap$6;

    invoke-direct {v2}, Lcom/gen5w/launcher/render/FlatMap$6;-><init>()V

    invoke-static {v12, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 420
    const/4 v2, 0x0

    move v10, v2

    :goto_1e5
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v2

    if-ge v10, v2, :cond_227

    const/16 v2, 0x3c

    if-ge v10, v2, :cond_227

    .line 421
    invoke-interface {v12, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gen5w/launcher/render/MapPack$Place;

    .line 422
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/gen5w/launcher/render/FlatMap$Sheet;->names:Ljava/util/List;

    new-instance v3, Lcom/gen5w/launcher/render/FlatMap$Name;

    iget v4, v2, Lcom/gen5w/launcher/render/MapPack$Place;->x:I

    int-to-double v4, v4

    iget v6, v2, Lcom/gen5w/launcher/render/MapPack$Place;->y:I

    int-to-double v6, v6

    invoke-static {v2}, Lcom/gen5w/launcher/render/FlatMap;->rank(Lcom/gen5w/launcher/render/MapPack$Place;)I

    move-result v8

    mul-int/lit8 v8, v8, 0x2

    iget-object v9, v2, Lcom/gen5w/launcher/render/MapPack$Place;->name:Ljava/lang/String;

    invoke-static {v2}, Lcom/gen5w/launcher/render/FlatMap;->rank(Lcom/gen5w/launcher/render/MapPack$Place;)I

    move-result v2

    const/16 v14, 0x8

    if-lt v2, v14, :cond_224

    const/high16 v2, 0x41900000    # 18.0f

    :goto_213
    const/4 v14, 0x1

    move/from16 v0, p4

    invoke-static {v11, v9, v2, v14, v0}, Lcom/gen5w/launcher/render/FlatMap;->text(Landroid/graphics/Paint;Ljava/lang/String;FZZ)Landroid/graphics/Bitmap;

    move-result-object v9

    invoke-direct/range {v3 .. v9}, Lcom/gen5w/launcher/render/FlatMap$Name;-><init>(DDILandroid/graphics/Bitmap;)V

    invoke-interface {v13, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 420
    add-int/lit8 v2, v10, 0x1

    move v10, v2

    goto :goto_1e5

    .line 422
    :cond_224
    const/high16 v2, 0x41800000    # 16.0f

    goto :goto_213

    .line 424
    :cond_227
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/FlatMap$Sheet;->names:Ljava/util/List;

    new-instance v3, Lcom/gen5w/launcher/render/FlatMap$7;

    invoke-direct {v3}, Lcom/gen5w/launcher/render/FlatMap$7;-><init>()V

    invoke-static {v2, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 427
    :goto_233
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/FlatMap$Sheet;->names:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/16 v3, 0x6e

    if-le v2, v3, :cond_251

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/FlatMap$Sheet;->names:Ljava/util/List;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/gen5w/launcher/render/FlatMap$Sheet;->names:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-interface {v2, v3}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_233

    .line 428
    :cond_251
    return-void
.end method

.method private outline()Landroid/graphics/Paint;
    .registers 3

    .prologue
    .line 520
    iget-object v0, p0, Lcom/gen5w/launcher/render/FlatMap;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 521
    iget-object v0, p0, Lcom/gen5w/launcher/render/FlatMap;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 522
    iget-object v0, p0, Lcom/gen5w/launcher/render/FlatMap;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x40e00000    # 7.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 523
    iget-object v0, p0, Lcom/gen5w/launcher/render/FlatMap;->p:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 524
    iget-object v0, p0, Lcom/gen5w/launcher/render/FlatMap;->p:Landroid/graphics/Paint;

    return-object v0
.end method

.method private part(J)F
    .registers 10

    .prologue
    const/high16 v0, 0x3f800000    # 1.0f

    .line 160
    iget-wide v2, p0, Lcom/gen5w/launcher/render/FlatMap;->fixAt:J

    const-wide/16 v4, 0x0

    cmp-long v1, v2, v4

    if-nez v1, :cond_b

    :goto_a
    return v0

    :cond_b
    const/4 v1, 0x0

    iget-wide v2, p0, Lcom/gen5w/launcher/render/FlatMap;->fixAt:J

    sub-long v2, p1, v2

    long-to-float v2, v2

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float/2addr v2, v3

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    goto :goto_a
.end method

.method private prefs()Landroid/content/SharedPreferences;
    .registers 4

    .prologue
    .line 103
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/FlatMap;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "km_center_ring"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private static rank(Lcom/gen5w/launcher/render/MapPack$Place;)I
    .registers 3

    .prologue
    .line 432
    iget v0, p0, Lcom/gen5w/launcher/render/MapPack$Place;->kind:I

    const/16 v1, 0xa

    if-ne v0, v1, :cond_9

    const/16 v0, 0x8

    :goto_8
    return v0

    :cond_9
    iget v0, p0, Lcom/gen5w/launcher/render/MapPack$Place;->kind:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1a

    iget-object v0, p0, Lcom/gen5w/launcher/render/MapPack$Place;->name:Ljava/lang/String;

    const-string v1, "\ubcd1\uc6d0"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1a

    const/4 v0, 0x3

    goto :goto_8

    :cond_1a
    iget v0, p0, Lcom/gen5w/launcher/render/MapPack$Place;->weight:I

    goto :goto_8
.end method

.method private say(Landroid/graphics/Canvas;FFZLjava/lang/String;Ljava/lang/String;)V
    .registers 11

    .prologue
    const/high16 v3, 0x40000000    # 2.0f

    .line 537
    iget-object v0, p0, Lcom/gen5w/launcher/render/FlatMap;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 538
    iget-object v0, p0, Lcom/gen5w/launcher/render/FlatMap;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 539
    iget-object v0, p0, Lcom/gen5w/launcher/render/FlatMap;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 540
    iget-object v0, p0, Lcom/gen5w/launcher/render/FlatMap;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x41b00000    # 22.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 541
    iget-object v1, p0, Lcom/gen5w/launcher/render/FlatMap;->p:Landroid/graphics/Paint;

    if-eqz p4, :cond_66

    const v0, -0xe1dad3

    :goto_25
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 542
    div-float v1, p2, v3

    div-float v2, p3, v3

    invoke-virtual {p6}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_6a

    const/high16 v0, -0x3f400000    # -6.0f

    :goto_34
    add-float/2addr v0, v2

    iget-object v2, p0, Lcom/gen5w/launcher/render/FlatMap;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p5, v1, v0, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 543
    iget-object v0, p0, Lcom/gen5w/launcher/render/FlatMap;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 544
    iget-object v0, p0, Lcom/gen5w/launcher/render/FlatMap;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x41900000    # 18.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 545
    iget-object v1, p0, Lcom/gen5w/launcher/render/FlatMap;->p:Landroid/graphics/Paint;

    if-eqz p4, :cond_6d

    const v0, -0xb5a99e

    :goto_4f
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 546
    div-float v0, p2, v3

    div-float v1, p3, v3

    const/high16 v2, 0x41d00000    # 26.0f

    add-float/2addr v1, v2

    iget-object v2, p0, Lcom/gen5w/launcher/render/FlatMap;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p6, v0, v1, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 547
    iget-object v0, p0, Lcom/gen5w/launcher/render/FlatMap;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 548
    return-void

    .line 541
    :cond_66
    const v0, -0x70504

    goto :goto_25

    .line 542
    :cond_6a
    const/high16 v0, 0x41000000    # 8.0f

    goto :goto_34

    .line 545
    :cond_6d
    const v0, -0x362e27

    goto :goto_4f
.end method

.method private say([Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 226
    const/4 v0, 0x0

    aget-object v0, p1, v0

    iput-object v0, p0, Lcom/gen5w/launcher/render/FlatMap;->words:Ljava/lang/String;

    .line 227
    const/4 v0, 0x1

    aget-object v0, p1, v0

    iput-object v0, p0, Lcom/gen5w/launcher/render/FlatMap;->small:Ljava/lang/String;

    .line 228
    return-void
.end method

.method private static side(II)I
    .registers 6

    .prologue
    .line 290
    int-to-float v0, p1

    const v1, 0x3f23d70a    # 0.64f

    mul-float/2addr v0, v1

    .line 291
    int-to-float v1, p0

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    float-to-double v2, v1

    float-to-double v0, v0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v0

    double-to-float v0, v0

    const/high16 v1, 0x42dc0000    # 110.0f

    add-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    return v0
.end method

.method private static text(Landroid/graphics/Paint;Ljava/lang/String;FZZ)Landroid/graphics/Bitmap;
    .registers 10

    .prologue
    const v4, 0x3f8ccccd    # 1.1f

    const/high16 v3, 0x40800000    # 4.0f

    .line 436
    if-eqz p3, :cond_5c

    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    :goto_9
    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 437
    invoke-virtual {p0, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 438
    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    add-int/lit8 v0, v0, 0x8

    const/high16 v1, 0x3fc00000    # 1.5f

    mul-float/2addr v1, p2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 439
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_4444:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 440
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 441
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 442
    invoke-virtual {p0, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 443
    sget-object v0, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 444
    if-eqz p4, :cond_5f

    const v0, -0xd000001

    :goto_3f
    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 445
    mul-float v0, p2, v4

    invoke-virtual {v2, p1, v3, v0, p0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 446
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 447
    if-eqz p3, :cond_67

    if-eqz p4, :cond_63

    const v0, -0xd3c5b4

    :goto_53
    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 448
    mul-float v0, p2, v4

    invoke-virtual {v2, p1, v3, v0, p0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 449
    return-object v1

    .line 436
    :cond_5c
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    goto :goto_9

    .line 444
    :cond_5f
    const v0, -0x19ebe6e0

    goto :goto_3f

    .line 447
    :cond_63
    const v0, -0x150f08

    goto :goto_53

    :cond_67
    if-eqz p4, :cond_6d

    const v0, -0xa39788

    goto :goto_53

    :cond_6d
    const v0, -0x463c30

    goto :goto_53
.end method

.method private static trace(Landroid/graphics/Path;[ILcom/gen5w/launcher/render/FlatMap$Sheet;IZ)V
    .registers 14

    .prologue
    const/high16 v8, 0x40000000    # 2.0f

    const/4 v2, 0x0

    .line 383
    .line 384
    const/4 v0, 0x0

    move v1, v2

    move v3, v2

    :goto_6
    add-int/lit8 v2, v0, 0x1

    array-length v4, p1

    if-ge v2, v4, :cond_50

    .line 385
    aget v2, p1, v0

    int-to-double v4, v2

    iget-wide v6, p2, Lcom/gen5w/launcher/render/FlatMap$Sheet;->x:D

    sub-double/2addr v4, v6

    iget-wide v6, p2, Lcom/gen5w/launcher/render/FlatMap$Sheet;->scale:D

    mul-double/2addr v4, v6

    double-to-float v2, v4

    int-to-float v4, p3

    div-float/2addr v4, v8

    add-float/2addr v2, v4

    add-int/lit8 v4, v0, 0x1

    aget v4, p1, v4

    int-to-double v4, v4

    iget-wide v6, p2, Lcom/gen5w/launcher/render/FlatMap$Sheet;->y:D

    sub-double/2addr v4, v6

    iget-wide v6, p2, Lcom/gen5w/launcher/render/FlatMap$Sheet;->scale:D

    mul-double/2addr v4, v6

    double-to-float v4, v4

    int-to-float v5, p3

    div-float/2addr v5, v8

    add-float/2addr v4, v5

    .line 386
    if-nez v0, :cond_31

    invoke-virtual {p0, v2, v4}, Landroid/graphics/Path;->moveTo(FF)V

    :goto_2c
    move v1, v4

    .line 384
    :goto_2d
    add-int/lit8 v0, v0, 0x2

    move v3, v2

    goto :goto_6

    .line 387
    :cond_31
    sub-float v5, v2, v3

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    sub-float v6, v4, v1

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    add-float/2addr v5, v6

    const v6, 0x3f4ccccd    # 0.8f

    cmpg-float v5, v5, v6

    if-gez v5, :cond_4c

    add-int/lit8 v5, v0, 0x3

    array-length v6, p1

    if-ge v5, v6, :cond_4c

    move v2, v3

    goto :goto_2d

    .line 388
    :cond_4c
    invoke-virtual {p0, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_2c

    .line 392
    :cond_50
    if-eqz p4, :cond_59

    array-length v0, p1

    const/4 v1, 0x5

    if-le v0, v1, :cond_59

    invoke-virtual {p0}, Landroid/graphics/Path;->close()V

    .line 393
    :cond_59
    return-void
.end method

.method static turn(FF)F
    .registers 5

    .prologue
    const/high16 v2, 0x43b40000    # 360.0f

    .line 132
    sub-float v0, p1, p0

    rem-float/2addr v0, v2

    const/high16 v1, 0x44070000    # 540.0f

    add-float/2addr v0, v1

    rem-float/2addr v0, v2

    const/high16 v1, 0x43340000    # 180.0f

    sub-float/2addr v0, v1

    return v0
.end method

.method private want()V
    .registers 14

    .prologue
    const/4 v11, 0x1

    .line 240
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/FlatMap;->running:Z

    if-eqz v0, :cond_13

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/FlatMap;->asking:Z

    if-nez v0, :cond_13

    iget-object v0, p0, Lcom/gen5w/launcher/render/FlatMap;->pack:Lcom/gen5w/launcher/render/MapPack;

    if-eqz v0, :cond_13

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/FlatMap;->getWidth()I

    move-result v0

    if-gtz v0, :cond_14

    .line 283
    :cond_13
    :goto_13
    return-void

    .line 241
    :cond_14
    iget-object v0, p0, Lcom/gen5w/launcher/render/FlatMap;->sheet:Lcom/gen5w/launcher/render/FlatMap$Sheet;

    .line 242
    invoke-static {}, Lcom/gen5w/launcher/render/DayTheme;->isDay()Z

    move-result v7

    .line 243
    iget v6, p0, Lcom/gen5w/launcher/render/FlatMap;->level:I

    .line 244
    if-eqz v0, :cond_44

    iget-boolean v1, v0, Lcom/gen5w/launcher/render/FlatMap$Sheet;->plain:Z

    if-nez v1, :cond_44

    iget-boolean v1, v0, Lcom/gen5w/launcher/render/FlatMap$Sheet;->day:Z

    if-ne v1, v7, :cond_44

    iget v1, v0, Lcom/gen5w/launcher/render/FlatMap$Sheet;->level:I

    if-ne v1, v6, :cond_44

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmZoom;->fits(Lcom/gen5w/launcher/render/FlatMap$Sheet;)Z

    move-result v1

    if-eqz v1, :cond_44

    iget-wide v2, p0, Lcom/gen5w/launcher/render/FlatMap;->toX:D

    iget-wide v4, v0, Lcom/gen5w/launcher/render/FlatMap$Sheet;->x:D

    sub-double/2addr v2, v4

    iget-wide v4, p0, Lcom/gen5w/launcher/render/FlatMap;->toY:D

    iget-wide v8, v0, Lcom/gen5w/launcher/render/FlatMap$Sheet;->y:D

    sub-double/2addr v4, v8

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v2

    iget-wide v4, v0, Lcom/gen5w/launcher/render/FlatMap$Sheet;->scale:D

    mul-double/2addr v2, v4

    const-wide v4, 0x40510cccc0000000L    # 68.19999694824219

    cmpg-double v1, v2, v4

    if-ltz v1, :cond_13

    .line 245
    :cond_44
    iput-boolean v11, p0, Lcom/gen5w/launcher/render/FlatMap;->asking:Z

    .line 246
    iget-wide v2, p0, Lcom/gen5w/launcher/render/FlatMap;->toX:D

    iget-wide v4, p0, Lcom/gen5w/launcher/render/FlatMap;->toY:D

    .line 247
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/FlatMap;->getWidth()I

    move-result v8

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/FlatMap;->getHeight()I

    move-result v9

    .line 248
    iget-object v10, p0, Lcom/gen5w/launcher/render/FlatMap;->spare:Landroid/graphics/Bitmap;

    .line 249
    if-nez v0, :cond_65

    .line 250
    :goto_56
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/gen5w/launcher/render/FlatMap;->spare:Landroid/graphics/Bitmap;

    .line 251
    sget-object v12, Lcom/gen5w/launcher/render/FlatMap;->worker:Landroid/os/Handler;

    new-instance v0, Lcom/gen5w/launcher/render/FlatMap$4;

    move-object v1, p0

    invoke-direct/range {v0 .. v11}, Lcom/gen5w/launcher/render/FlatMap$4;-><init>(Lcom/gen5w/launcher/render/FlatMap;DDIZIILandroid/graphics/Bitmap;Z)V

    invoke-virtual {v12, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_13

    .line 249
    :cond_65
    const/4 v11, 0x0

    goto :goto_56
.end method


# virtual methods
.method fix(DDF)V
    .registers 29

    .prologue
    .line 135
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v12

    .line 136
    invoke-static/range {p3 .. p4}, Lcom/gen5w/launcher/render/MapPack;->x(D)D

    move-result-wide v6

    invoke-static/range {p1 .. p2}, Lcom/gen5w/launcher/render/MapPack;->y(D)D

    move-result-wide v8

    .line 137
    move-object/from16 v0, p0

    invoke-direct {v0, v12, v13}, Lcom/gen5w/launcher/render/FlatMap;->part(J)F

    move-result v3

    .line 138
    move-object/from16 v0, p0

    iget-wide v4, v0, Lcom/gen5w/launcher/render/FlatMap;->fromX:D

    move-object/from16 v0, p0

    iget-wide v10, v0, Lcom/gen5w/launcher/render/FlatMap;->toX:D

    move-object/from16 v0, p0

    iget-wide v14, v0, Lcom/gen5w/launcher/render/FlatMap;->fromX:D

    sub-double/2addr v10, v14

    float-to-double v14, v3

    mul-double/2addr v10, v14

    add-double/2addr v4, v10

    move-object/from16 v0, p0

    iget-wide v10, v0, Lcom/gen5w/launcher/render/FlatMap;->fromY:D

    move-object/from16 v0, p0

    iget-wide v14, v0, Lcom/gen5w/launcher/render/FlatMap;->toY:D

    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/gen5w/launcher/render/FlatMap;->fromY:D

    move-wide/from16 v16, v0

    sub-double v14, v14, v16

    float-to-double v0, v3

    move-wide/from16 v16, v0

    mul-double v14, v14, v16

    add-double/2addr v10, v14

    invoke-static {v8, v9}, Lcom/gen5w/launcher/render/MapPack;->metre(D)D

    move-result-wide v14

    .line 139
    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/gen5w/launcher/render/FlatMap;->toX:D

    move-wide/from16 v16, v0

    sub-double v16, v6, v16

    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/gen5w/launcher/render/FlatMap;->toY:D

    move-wide/from16 v18, v0

    sub-double v18, v8, v18

    invoke-static/range {v16 .. v19}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v16

    mul-double v14, v14, v16

    .line 140
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/gen5w/launcher/render/FlatMap;->fixed:Z

    if-eqz v2, :cond_61

    const-wide v16, 0x4072c00000000000L    # 300.0

    cmpl-double v2, v14, v16

    if-lez v2, :cond_138

    :cond_61
    const/4 v2, 0x1

    .line 141
    :goto_62
    move-object/from16 v0, p0

    iget v0, v0, Lcom/gen5w/launcher/render/FlatMap;->fromH:F

    move/from16 v16, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/gen5w/launcher/render/FlatMap;->fromH:F

    move/from16 v17, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/gen5w/launcher/render/FlatMap;->toH:F

    move/from16 v18, v0

    invoke-static/range {v17 .. v18}, Lcom/gen5w/launcher/render/FlatMap;->turn(FF)F

    move-result v17

    mul-float v3, v3, v17

    add-float v3, v3, v16

    .line 142
    if-nez v2, :cond_ca

    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/gen5w/launcher/render/FlatMap;->fixAt:J

    move-wide/from16 v16, v0

    const-wide/16 v18, 0x0

    cmp-long v16, v16, v18

    if-eqz v16, :cond_ca

    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/gen5w/launcher/render/FlatMap;->fixAt:J

    move-wide/from16 v16, v0

    cmp-long v16, v12, v16

    if-lez v16, :cond_ca

    move-object/from16 v0, p0

    iget v0, v0, Lcom/gen5w/launcher/render/FlatMap;->speed:F

    move/from16 v16, v0

    const-wide v18, 0x40ac200000000000L    # 3600.0

    mul-double v18, v18, v14

    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/gen5w/launcher/render/FlatMap;->fixAt:J

    move-wide/from16 v20, v0

    sub-long v20, v12, v20

    move-wide/from16 v0, v20

    long-to-double v0, v0

    move-wide/from16 v20, v0

    div-double v18, v18, v20

    move-wide/from16 v0, v18

    double-to-float v0, v0

    move/from16 v17, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/gen5w/launcher/render/FlatMap;->speed:F

    move/from16 v18, v0

    sub-float v17, v17, v18

    const v18, 0x3ecccccd    # 0.4f

    mul-float v17, v17, v18

    add-float v16, v16, v17

    move/from16 v0, v16

    move-object/from16 v1, p0

    iput v0, v1, Lcom/gen5w/launcher/render/FlatMap;->speed:F

    .line 143
    :cond_ca
    if-eqz v2, :cond_cd

    move-wide v4, v6

    :cond_cd
    move-object/from16 v0, p0

    iput-wide v4, v0, Lcom/gen5w/launcher/render/FlatMap;->fromX:D

    .line 144
    if-eqz v2, :cond_13b

    move-wide v4, v8

    :goto_d4
    move-object/from16 v0, p0

    iput-wide v4, v0, Lcom/gen5w/launcher/render/FlatMap;->fromY:D

    .line 145
    move-object/from16 v0, p0

    iput-wide v6, v0, Lcom/gen5w/launcher/render/FlatMap;->toX:D

    .line 146
    move-object/from16 v0, p0

    iput-wide v8, v0, Lcom/gen5w/launcher/render/FlatMap;->toY:D

    .line 147
    move-object/from16 v0, p0

    iput v3, v0, Lcom/gen5w/launcher/render/FlatMap;->fromH:F

    .line 148
    cmpl-float v3, p5, p5

    if-nez v3, :cond_f9

    if-nez v2, :cond_f3

    const-wide v4, 0x3fe999999999999aL    # 0.8

    cmpl-double v3, v14, v4

    if-lez v3, :cond_f9

    :cond_f3
    move/from16 v0, p5

    move-object/from16 v1, p0

    iput v0, v1, Lcom/gen5w/launcher/render/FlatMap;->toH:F

    .line 149
    :cond_f9
    if-eqz v2, :cond_103

    move-object/from16 v0, p0

    iget v3, v0, Lcom/gen5w/launcher/render/FlatMap;->toH:F

    move-object/from16 v0, p0

    iput v3, v0, Lcom/gen5w/launcher/render/FlatMap;->fromH:F

    .line 150
    :cond_103
    if-nez v2, :cond_10e

    const-wide v2, 0x3fd3333333333333L    # 0.3

    cmpl-double v2, v14, v2

    if-lez v2, :cond_112

    :cond_10e
    move-object/from16 v0, p0

    iput-wide v12, v0, Lcom/gen5w/launcher/render/FlatMap;->movedAt:J

    .line 151
    :cond_112
    move-object/from16 v0, p0

    iput-wide v12, v0, Lcom/gen5w/launcher/render/FlatMap;->fixAt:J

    .line 152
    const/4 v2, 0x1

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lcom/gen5w/launcher/render/FlatMap;->fixed:Z

    .line 153
    move-object/from16 v0, p0

    iget v3, v0, Lcom/gen5w/launcher/render/FlatMap;->level:I

    .line 154
    move-object/from16 v0, p0

    iget v4, v0, Lcom/gen5w/launcher/render/FlatMap;->speed:F

    const/4 v2, 0x2

    if-ne v3, v2, :cond_13d

    const/high16 v2, 0x429c0000    # 78.0f

    :goto_128
    cmpl-float v2, v4, v2

    if-lez v2, :cond_140

    const/4 v2, 0x2

    .line 155
    :goto_12d
    move-object/from16 v0, p0

    iput v2, v0, Lcom/gen5w/launcher/render/FlatMap;->level:I

    .line 156
    invoke-direct/range {p0 .. p0}, Lcom/gen5w/launcher/render/FlatMap;->want()V

    .line 157
    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/render/FlatMap;->invalidate()V

    .line 158
    return-void

    .line 140
    :cond_138
    const/4 v2, 0x0

    goto/16 :goto_62

    :cond_13b
    move-wide v4, v10

    .line 144
    goto :goto_d4

    .line 154
    :cond_13d
    const/high16 v2, 0x42b00000    # 88.0f

    goto :goto_128

    :cond_140
    move-object/from16 v0, p0

    iget v4, v0, Lcom/gen5w/launcher/render/FlatMap;->speed:F

    const/4 v2, 0x1

    if-lt v3, v2, :cond_14f

    const/high16 v2, 0x42200000    # 40.0f

    :goto_149
    cmpl-float v2, v4, v2

    if-lez v2, :cond_152

    const/4 v2, 0x1

    goto :goto_12d

    :cond_14f
    const/high16 v2, 0x42480000    # 50.0f

    goto :goto_149

    :cond_152
    const/4 v2, 0x0

    goto :goto_12d
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 30

    .prologue
    .line 461
    invoke-static {}, Lcom/gen5w/launcher/render/DayTheme;->isDay()Z

    move-result v8

    .line 462
    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/render/FlatMap;->getWidth()I

    move-result v4

    int-to-float v6, v4

    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/render/FlatMap;->getHeight()I

    move-result v4

    int-to-float v7, v4

    const/high16 v4, 0x40000000    # 2.0f

    div-float v11, v6, v4

    const v4, 0x3f23d70a    # 0.64f

    mul-float v12, v7, v4

    .line 463
    invoke-static {v8}, Lcom/gen5w/launcher/render/FlatMap;->colours(Z)[I

    move-result-object v4

    const/4 v5, 0x0

    aget v4, v4, v5

    move-object/from16 v0, p1

    invoke-virtual {v0, v4}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 464
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/gen5w/launcher/render/FlatMap;->sheet:Lcom/gen5w/launcher/render/FlatMap$Sheet;

    .line 465
    if-nez v13, :cond_39

    .line 466
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/gen5w/launcher/render/FlatMap;->words:Ljava/lang/String;

    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/gen5w/launcher/render/FlatMap;->small:Ljava/lang/String;

    move-object/from16 v4, p0

    move-object/from16 v5, p1

    invoke-direct/range {v4 .. v10}, Lcom/gen5w/launcher/render/FlatMap;->say(Landroid/graphics/Canvas;FFZLjava/lang/String;Ljava/lang/String;)V

    .line 517
    :cond_38
    :goto_38
    return-void

    .line 469
    :cond_39
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v14

    .line 470
    move-object/from16 v0, p0

    invoke-direct {v0, v14, v15}, Lcom/gen5w/launcher/render/FlatMap;->part(J)F

    move-result v16

    move-object/from16 v0, p0

    iget v4, v0, Lcom/gen5w/launcher/render/FlatMap;->fromH:F

    move-object/from16 v0, p0

    iget v5, v0, Lcom/gen5w/launcher/render/FlatMap;->fromH:F

    move-object/from16 v0, p0

    iget v9, v0, Lcom/gen5w/launcher/render/FlatMap;->toH:F

    invoke-static {v5, v9}, Lcom/gen5w/launcher/render/FlatMap;->turn(FF)F

    move-result v5

    mul-float v5, v5, v16

    add-float/2addr v4, v5

    .line 471
    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/gen5w/launcher/render/FlatMap;->fromX:D

    move-wide/from16 v18, v0

    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/gen5w/launcher/render/FlatMap;->toX:D

    move-wide/from16 v20, v0

    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/gen5w/launcher/render/FlatMap;->fromX:D

    move-wide/from16 v22, v0

    sub-double v20, v20, v22

    move/from16 v0, v16

    float-to-double v0, v0

    move-wide/from16 v22, v0

    mul-double v20, v20, v22

    add-double v18, v18, v20

    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/gen5w/launcher/render/FlatMap;->fromY:D

    move-wide/from16 v20, v0

    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/gen5w/launcher/render/FlatMap;->toY:D

    move-wide/from16 v22, v0

    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/gen5w/launcher/render/FlatMap;->fromY:D

    move-wide/from16 v24, v0

    sub-double v22, v22, v24

    move/from16 v0, v16

    float-to-double v0, v0

    move-wide/from16 v24, v0

    mul-double v22, v22, v24

    add-double v20, v20, v22

    .line 472
    iget-wide v0, v13, Lcom/gen5w/launcher/render/FlatMap$Sheet;->x:D

    move-wide/from16 v22, v0

    sub-double v22, v18, v22

    iget-wide v0, v13, Lcom/gen5w/launcher/render/FlatMap$Sheet;->scale:D

    move-wide/from16 v24, v0

    mul-double v22, v22, v24

    move-wide/from16 v0, v22

    double-to-float v5, v0

    iget-wide v0, v13, Lcom/gen5w/launcher/render/FlatMap$Sheet;->y:D

    move-wide/from16 v22, v0

    sub-double v22, v20, v22

    iget-wide v0, v13, Lcom/gen5w/launcher/render/FlatMap$Sheet;->scale:D

    move-wide/from16 v24, v0

    mul-double v22, v22, v24

    move-wide/from16 v0, v22

    double-to-float v9, v0

    iget-object v10, v13, Lcom/gen5w/launcher/render/FlatMap$Sheet;->b:Landroid/graphics/Bitmap;

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    int-to-float v10, v10

    const/high16 v17, 0x40000000    # 2.0f

    div-float v10, v10, v17

    .line 473
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/gen5w/launcher/render/FlatMap;->m:Landroid/graphics/Matrix;

    move-object/from16 v17, v0

    invoke-virtual/range {v17 .. v17}, Landroid/graphics/Matrix;->reset()V

    .line 474
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/gen5w/launcher/render/FlatMap;->m:Landroid/graphics/Matrix;

    move-object/from16 v17, v0

    sub-float v22, v11, v10

    sub-float v5, v22, v5

    sub-float v10, v12, v10

    sub-float v9, v10, v9

    move-object/from16 v0, v17

    invoke-virtual {v0, v5, v9}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 475
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/gen5w/launcher/render/FlatMap;->m:Landroid/graphics/Matrix;

    neg-float v9, v4

    invoke-virtual {v5, v9, v11, v12}, Landroid/graphics/Matrix;->postRotate(FFF)Z

    .line 476
    iget-object v5, v13, Lcom/gen5w/launcher/render/FlatMap$Sheet;->b:Landroid/graphics/Bitmap;

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/gen5w/launcher/render/FlatMap;->m:Landroid/graphics/Matrix;

    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/gen5w/launcher/render/FlatMap;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v5, v9, v10}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 477
    neg-float v4, v4

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v4

    .line 478
    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v22

    move-wide/from16 v0, v22

    double-to-float v0, v0

    move/from16 v17, v0

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v0, v4

    move/from16 v22, v0

    .line 479
    move-object/from16 v0, p0

    move-object/from16 v4, p1

    invoke-static {v4, v0}, Lcom/gen5w/launcher/render/KmRoute;->draw(Landroid/graphics/Canvas;Lcom/gen5w/launcher/render/FlatMap;)V

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/gen5w/launcher/render/FlatMap;->taken:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->clear()V

    invoke-static {v4, v0}, Lcom/gen5w/launcher/render/KmGuide;->room(Ljava/util/List;Landroid/view/View;)V

    .line 480
    new-instance v4, Landroid/graphics/RectF;

    invoke-direct {v4}, Landroid/graphics/RectF;-><init>()V

    .line 481
    const/high16 v5, 0x41f00000    # 30.0f

    sub-float v5, v11, v5

    const/high16 v9, 0x42000000    # 32.0f

    sub-float v9, v12, v9

    const/high16 v10, 0x41f00000    # 30.0f

    add-float/2addr v10, v11

    const/high16 v23, 0x41f00000    # 30.0f

    add-float v23, v23, v12

    move/from16 v0, v23

    invoke-virtual {v4, v5, v9, v10, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 482
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/gen5w/launcher/render/FlatMap;->taken:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 483
    const/4 v4, 0x0

    .line 484
    const/4 v5, 0x0

    move v10, v5

    :goto_12c
    const/4 v5, 0x2

    if-ge v10, v5, :cond_202

    iget-object v5, v13, Lcom/gen5w/launcher/render/FlatMap$Sheet;->names:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v23

    move v5, v4

    :cond_136
    :goto_136
    invoke-interface/range {v23 .. v23}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1fc

    invoke-interface/range {v23 .. v23}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/gen5w/launcher/render/FlatMap$Name;

    .line 485
    iget-boolean v0, v4, Lcom/gen5w/launcher/render/FlatMap$Name;->shown:Z

    move/from16 v24, v0

    if-nez v10, :cond_1f7

    const/4 v9, 0x1

    :goto_149
    move/from16 v0, v24

    if-ne v0, v9, :cond_136

    .line 486
    iget-wide v0, v4, Lcom/gen5w/launcher/render/FlatMap$Name;->x:D

    move-wide/from16 v24, v0

    sub-double v24, v24, v18

    iget-wide v0, v13, Lcom/gen5w/launcher/render/FlatMap$Sheet;->scale:D

    move-wide/from16 v26, v0

    mul-double v24, v24, v26

    move-wide/from16 v0, v24

    double-to-float v9, v0

    iget-wide v0, v4, Lcom/gen5w/launcher/render/FlatMap$Name;->y:D

    move-wide/from16 v24, v0

    sub-double v24, v24, v20

    iget-wide v0, v13, Lcom/gen5w/launcher/render/FlatMap$Sheet;->scale:D

    move-wide/from16 v26, v0

    mul-double v24, v24, v26

    move-wide/from16 v0, v24

    double-to-float v0, v0

    move/from16 v24, v0

    .line 487
    mul-float v25, v9, v17

    add-float v25, v25, v11

    mul-float v26, v24, v22

    sub-float v25, v25, v26

    iget-object v0, v4, Lcom/gen5w/launcher/render/FlatMap$Name;->b:Landroid/graphics/Bitmap;

    move-object/from16 v26, v0

    invoke-virtual/range {v26 .. v26}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v26

    move/from16 v0, v26

    int-to-float v0, v0

    move/from16 v26, v0

    const/high16 v27, 0x40000000    # 2.0f

    div-float v26, v26, v27

    sub-float v25, v25, v26

    mul-float v9, v9, v22

    add-float/2addr v9, v12

    mul-float v24, v24, v17

    add-float v9, v9, v24

    iget-object v0, v4, Lcom/gen5w/launcher/render/FlatMap$Name;->b:Landroid/graphics/Bitmap;

    move-object/from16 v24, v0

    invoke-virtual/range {v24 .. v24}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v24

    move/from16 v0, v24

    int-to-float v0, v0

    move/from16 v24, v0

    const/high16 v26, 0x40000000    # 2.0f

    div-float v24, v24, v26

    sub-float v24, v9, v24

    .line 488
    const/16 v9, 0x16

    if-ge v5, v9, :cond_1fa

    const/high16 v9, 0x40800000    # 4.0f

    cmpl-float v9, v25, v9

    if-lez v9, :cond_1fa

    const/high16 v9, 0x40800000    # 4.0f

    cmpl-float v9, v24, v9

    if-lez v9, :cond_1fa

    iget-object v9, v4, Lcom/gen5w/launcher/render/FlatMap$Name;->b:Landroid/graphics/Bitmap;

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    int-to-float v9, v9

    add-float v9, v9, v25

    const/high16 v26, 0x40800000    # 4.0f

    sub-float v26, v6, v26

    cmpg-float v9, v9, v26

    if-gez v9, :cond_1fa

    iget-object v9, v4, Lcom/gen5w/launcher/render/FlatMap$Name;->b:Landroid/graphics/Bitmap;

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    int-to-float v9, v9

    add-float v9, v9, v24

    const/high16 v26, 0x41d00000    # 26.0f

    sub-float v26, v7, v26

    cmpg-float v9, v9, v26

    if-gez v9, :cond_1fa

    iget-object v9, v4, Lcom/gen5w/launcher/render/FlatMap$Name;->b:Landroid/graphics/Bitmap;

    move-object/from16 v0, p0

    move/from16 v1, v25

    move/from16 v2, v24

    invoke-direct {v0, v1, v2, v9}, Lcom/gen5w/launcher/render/FlatMap;->free(FFLandroid/graphics/Bitmap;)Z

    move-result v9

    if-eqz v9, :cond_1fa

    const/4 v9, 0x1

    .line 489
    :goto_1e3
    iput-boolean v9, v4, Lcom/gen5w/launcher/render/FlatMap$Name;->shown:Z

    .line 490
    if-eqz v9, :cond_136

    .line 491
    add-int/lit8 v5, v5, 0x1

    .line 492
    iget-object v4, v4, Lcom/gen5w/launcher/render/FlatMap$Name;->b:Landroid/graphics/Bitmap;

    const/4 v9, 0x0

    move-object/from16 v0, p1

    move/from16 v1, v25

    move/from16 v2, v24

    invoke-virtual {v0, v4, v1, v2, v9}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    goto/16 :goto_136

    .line 485
    :cond_1f7
    const/4 v9, 0x0

    goto/16 :goto_149

    .line 488
    :cond_1fa
    const/4 v9, 0x0

    goto :goto_1e3

    .line 484
    :cond_1fc
    add-int/lit8 v9, v10, 0x1

    move v10, v9

    move v4, v5

    goto/16 :goto_12c

    .line 494
    :cond_202
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/gen5w/launcher/render/FlatMap;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 495
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/gen5w/launcher/render/FlatMap;->p:Landroid/graphics/Paint;

    if-eqz v8, :cond_2f3

    const v4, 0x331d6fe0

    :goto_214
    invoke-virtual {v5, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 496
    const/high16 v4, 0x42080000    # 34.0f

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/gen5w/launcher/render/FlatMap;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v11, v12, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 497
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 498
    move-object/from16 v0, p1

    invoke-virtual {v0, v11, v12}, Landroid/graphics/Canvas;->translate(FF)V

    .line 499
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/gen5w/launcher/render/FlatMap;->arrow:Landroid/graphics/Path;

    invoke-direct/range {p0 .. p0}, Lcom/gen5w/launcher/render/FlatMap;->outline()Landroid/graphics/Paint;

    move-result-object v5

    move-object/from16 v0, p1

    invoke-virtual {v0, v4, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 500
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/gen5w/launcher/render/FlatMap;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 501
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/gen5w/launcher/render/FlatMap;->p:Landroid/graphics/Paint;

    if-eqz v8, :cond_2f8

    const v4, -0xe29020

    :goto_249
    invoke-virtual {v5, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 502
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/gen5w/launcher/render/FlatMap;->arrow:Landroid/graphics/Path;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/gen5w/launcher/render/FlatMap;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v4, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 503
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 504
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/gen5w/launcher/render/FlatMap;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 505
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/gen5w/launcher/render/FlatMap;->p:Landroid/graphics/Paint;

    const/high16 v5, 0x41400000    # 12.0f

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 506
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/gen5w/launcher/render/FlatMap;->p:Landroid/graphics/Paint;

    if-eqz v8, :cond_2fd

    const v4, -0x66cfc5ba

    :goto_277
    invoke-virtual {v5, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 507
    const-string v4, "\u00a9 OpenStreetMap contributors"

    const/high16 v5, 0x41400000    # 12.0f

    const/high16 v9, 0x41200000    # 10.0f

    sub-float/2addr v7, v9

    invoke-static {v7}, Lcom/gen5w/launcher/render/KmGuide;->low(F)F

    move-result v7

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/gen5w/launcher/render/FlatMap;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v4, v5, v7, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 508
    move-object/from16 v0, p0

    iget-boolean v4, v0, Lcom/gen5w/launcher/render/FlatMap;->fixed:Z

    if-nez v4, :cond_2d2

    .line 509
    new-instance v5, Landroid/graphics/RectF;

    invoke-direct {v5}, Landroid/graphics/RectF;-><init>()V

    .line 510
    const/high16 v4, 0x42f40000    # 122.0f

    sub-float v4, v11, v4

    const/high16 v7, 0x42180000    # 38.0f

    const/high16 v9, 0x42f40000    # 122.0f

    add-float/2addr v9, v11

    const/high16 v10, 0x42a40000    # 82.0f

    invoke-virtual {v5, v4, v7, v9, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 511
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/gen5w/launcher/render/FlatMap;->p:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 512
    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/gen5w/launcher/render/FlatMap;->p:Landroid/graphics/Paint;

    if-eqz v8, :cond_302

    const v4, -0xd000001

    :goto_2b5
    invoke-virtual {v7, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 513
    const/high16 v4, 0x41b00000    # 22.0f

    const/high16 v7, 0x41b00000    # 22.0f

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/gen5w/launcher/render/FlatMap;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v5, v4, v7, v9}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 514
    const/high16 v7, 0x42f00000    # 120.0f

    const-string v9, "\ucc28 \uc704\uce58\ub97c \uae30\ub2e4\ub9ac\ub294 \uc911"

    const-string v10, ""

    move-object/from16 v4, p0

    move-object/from16 v5, p1

    invoke-direct/range {v4 .. v10}, Lcom/gen5w/launcher/render/FlatMap;->say(Landroid/graphics/Canvas;FFZLjava/lang/String;Ljava/lang/String;)V

    .line 516
    :cond_2d2
    move-object/from16 v0, p0

    move-object/from16 v4, p1

    invoke-static {v4, v0}, Lcom/gen5w/launcher/render/KmGuide;->draw(Landroid/graphics/Canvas;Landroid/view/View;)V

    move-object/from16 v0, p0

    iget-boolean v4, v0, Lcom/gen5w/launcher/render/FlatMap;->running:Z

    if-eqz v4, :cond_38

    const/high16 v4, 0x3f800000    # 1.0f

    cmpg-float v4, v16, v4

    if-ltz v4, :cond_2ea

    move-object/from16 v0, p0

    iget-wide v4, v0, Lcom/gen5w/launcher/render/FlatMap;->movedAt:J

    sub-long v4, v14, v4

    const-wide/16 v6, 0x5dc

    cmp-long v4, v4, v6

    if-gez v4, :cond_38

    :cond_2ea
    const-wide/16 v4, 0x32

    move-object/from16 v0, p0

    invoke-virtual {v0, v4, v5}, Lcom/gen5w/launcher/render/FlatMap;->postInvalidateDelayed(J)V

    goto/16 :goto_38

    .line 495
    :cond_2f3
    const v4, 0x3d5ba8ff

    goto/16 :goto_214

    .line 501
    :cond_2f8
    const v4, -0xa45701

    goto/16 :goto_249

    .line 506
    :cond_2fd
    const v4, -0x7f362e27

    goto/16 :goto_277

    .line 512
    :cond_302
    const v4, -0xdebe6e0

    goto :goto_2b5
.end method

.method protected onSizeChanged(IIII)V
    .registers 6

    .prologue
    .line 455
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 456
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/gen5w/launcher/render/FlatMap;->sheet:Lcom/gen5w/launcher/render/FlatMap$Sheet;

    .line 457
    invoke-direct {p0}, Lcom/gen5w/launcher/render/FlatMap;->want()V

    .line 458
    return-void
.end method

.method run(Z)V
    .registers 9

    .prologue
    invoke-static {p0, p1}, Lcom/gen5w/launcher/render/KmGuide;->want(Landroid/view/View;Z)V

    const/4 v6, 0x0

    .line 165
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/FlatMap;->running:Z

    if-ne p1, v0, :cond_6

    .line 192
    :goto_5
    return-void

    .line 166
    :cond_6
    iput-boolean p1, p0, Lcom/gen5w/launcher/render/FlatMap;->running:Z

    .line 167
    if-eqz p1, :cond_3d

    .line 169
    :try_start_a
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/FlatMap;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/render/FlatMap;->gps:Landroid/content/BroadcastReceiver;

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "com.hkmc.telematics.gis.action.NAVI_GPS_CHANGED"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_1a
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_1a} :catch_23

    .line 173
    :goto_1a
    iget-object v0, p0, Lcom/gen5w/launcher/render/FlatMap;->open:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 174
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/FlatMap;->invalidate()V

    goto :goto_5

    .line 170
    :catch_23
    move-exception v0

    .line 171
    const-string v1, "KmFlat"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "receiver: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1a

    .line 176
    :cond_3d
    iget-object v0, p0, Lcom/gen5w/launcher/render/FlatMap;->screen:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gen5w/launcher/render/FlatMap;->open:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 177
    iget-object v0, p0, Lcom/gen5w/launcher/render/FlatMap;->screen:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gen5w/launcher/render/FlatMap;->again:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 178
    const/4 v0, 0x0

    iput v0, p0, Lcom/gen5w/launcher/render/FlatMap;->failed:I

    .line 179
    :try_start_4e
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/FlatMap;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/render/FlatMap;->gps:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_57
    .catch Ljava/lang/Throwable; {:try_start_4e .. :try_end_57} :catch_a9

    .line 180
    :goto_57
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/FlatMap;->fixed:Z

    if-eqz v0, :cond_99

    invoke-direct {p0}, Lcom/gen5w/launcher/render/FlatMap;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "map_lat"

    iget-wide v2, p0, Lcom/gen5w/launcher/render/FlatMap;->toY:D

    invoke-static {v2, v3}, Lcom/gen5w/launcher/render/FlatMap;->lat(D)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v2

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "map_lon"

    iget-wide v2, p0, Lcom/gen5w/launcher/render/FlatMap;->toX:D

    const-wide/high16 v4, 0x41e0000000000000L    # 2.147483648E9

    div-double/2addr v2, v4

    const-wide v4, 0x4076800000000000L    # 360.0

    mul-double/2addr v2, v4

    const-wide v4, 0x4066800000000000L    # 180.0

    sub-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v2

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "map_dir"

    iget v2, p0, Lcom/gen5w/launcher/render/FlatMap;->toH:F

    .line 181
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 182
    :cond_99
    iput-object v6, p0, Lcom/gen5w/launcher/render/FlatMap;->sheet:Lcom/gen5w/launcher/render/FlatMap$Sheet;

    .line 183
    iput-object v6, p0, Lcom/gen5w/launcher/render/FlatMap;->spare:Landroid/graphics/Bitmap;

    .line 184
    sget-object v0, Lcom/gen5w/launcher/render/FlatMap;->worker:Landroid/os/Handler;

    new-instance v1, Lcom/gen5w/launcher/render/FlatMap$2;

    invoke-direct {v1, p0}, Lcom/gen5w/launcher/render/FlatMap$2;-><init>(Lcom/gen5w/launcher/render/FlatMap;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto/16 :goto_5

    .line 179
    :catch_a9
    move-exception v0

    goto :goto_57
.end method

.class final Lcom/gen5w/launcher/render/ObdPage;
.super Landroid/widget/FrameLayout;
.source "ObdPage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/render/ObdPage$Card;
    }
.end annotation


# static fields
.field private static final AGAIN_PORT:I = 0xbad6

.field private static final AMBER:I = -0x46dc4

.field private static final BAND:F = 66.0f

.field private static final BH:F = 66.0f

.field private static final BY:F = 452.0f

.field private static final CELL:F = 259.5f

.field private static final CH:F = 555.0f

.field private static final CHECK_PORT:I = 0xbacf

.field private static final CLEAR_PORT:I = 0xbad1

.field private static final COLS:I = 0x7

.field private static final CROW:F = 95.0f

.field private static final CW:F = 590.0f

.field private static final DOORS:[Ljava/lang/String;

.field private static final FINAL:D = 3.51

.field static final FRONT:I = 0x0

.field private static final GEARS:Ljava/lang/String; = "PRND"

.field private static final GREEN:I = -0xb52180

.field private static final GX:F = 26.0f

.field private static final GY:F = 72.0f

.field static final HOME:I = 0x1

.field private static final ITEMS:[[Ljava/lang/String;

.field private static final LEFT:[F

.field static final OBD:I = 0x2

.field static final PARTS:[Ljava/lang/String;

.field static final PKG:Ljava/lang/String; = "com.palisade.aawidget"

.field private static final PORT:I = 0xbacc

.field private static final PW:F = 1840.0f

.field private static final REAR:D = 2.53

.field private static final RED:I = -0xa5b2

.field private static final ROW:F = 79.0f

.field private static final ROWS:I = 0x5

.field private static final SKY:I = -0xc74208

.field private static final STEP:[D

.field private static final TABW:F = 176.0f

.field private static final TABX:F = 258.0f

.field private static final TAG:Ljava/lang/String; = "KmObd"

.field private static final TOP:F = 76.0f

.field private static final USUAL:[Ljava/lang/String;

.field private static final W:F = 1920.0f

.field private static asked:I

.field private static car:Landroid/graphics/Bitmap;

.field static checkFile:Ljava/io/File;

.field private static volatile clearing:Z

.field private static volatile doneAt:J

.field private static driveSince:J

.field private static volatile found:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile group:I

.field private static volatile groups:[Ljava/lang/String;

.field private static last:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Lcom/gen5w/launcher/render/ObdPage;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile live:I

.field private static volatile liveAt:J

.field private static openAt:J

.field private static volatile part:I

.field private static volatile phase:I

.field private static popup:Z

.field private static volatile shown:I

.field private static started:Z

.field private static volatile sure:Z

.field private static watched:Ljava/lang/String;

.field private static volatile window:Z

.field private static volatile words:Ljava/lang/String;


# instance fields
.field private at:F

.field private final cards:[Lcom/gen5w/launcher/render/ObdPage$Card;

.field private final checker:Lcom/gen5w/launcher/render/ObdPage$Card;

.field private choosing:I

.field private column:Lcom/gen5w/launcher/render/Columns$Column;

.field private volatile data:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private downX:F

.field private downY:F

.field private dragging:Z

.field private volatile feeler:Ljava/lang/Thread;

.field private front:Lcom/gen5w/launcher/render/FrontPage;

.field private glide:Landroid/animation/ValueAnimator;

.field private final going:Ljava/lang/Runnable;

.field private final held:Ljava/lang/Runnable;

.field private final home:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private leaf:I

.field private obd:Z

.field private page:I

.field private final picker:Lcom/gen5w/launcher/render/ObdPage$Card;

.field private placed:Z

.field private volatile reached:Z

.field private volatile reader:Ljava/lang/Thread;

.field private side:I

.field private since:J

.field private sliding:Z

.field private final slots:[Ljava/lang/String;

.field private speed:Landroid/view/VelocityTracker;

.field private final top:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private tracking:Z

.field private under:Landroid/view/View;

.field private viewing:Z


# direct methods
.method static constructor <clinit>()V
    .registers 10

    .prologue
    const/4 v9, 0x4

    const/4 v8, 0x2

    const/4 v7, 0x1

    const/4 v6, 0x3

    const/4 v5, 0x0

    .line 61
    new-array v0, v6, [F

    fill-array-data v0, :array_12b4

    sput-object v0, Lcom/gen5w/launcher/render/ObdPage;->LEFT:[F

    .line 64
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/gen5w/launcher/render/ObdPage;->last:Ljava/lang/ref/WeakReference;

    .line 98
    const/16 v0, 0x10

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "rpm"

    aput-object v1, v0, v5

    const-string v1, "boost"

    aput-object v1, v0, v7

    const-string v1, "coolant"

    aput-object v1, v0, v8

    const-string v1, "iat"

    aput-object v1, v0, v6

    const-string v1, "load"

    aput-object v1, v0, v9

    const/4 v1, 0x5

    const-string v2, "thr"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "cat"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "timing"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "fuel"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "volt"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "atf"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "gear"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "hevSoc"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string v2, "batKw"

    aput-object v2, v0, v1

    const/16 v1, 0xe

    const-string v2, "batT"

    aput-object v2, v0, v1

    const/16 v1, 0xf

    const-string v2, "range"

    aput-object v2, v0, v1

    sput-object v0, Lcom/gen5w/launcher/render/ObdPage;->USUAL:[Ljava/lang/String;

    .line 102
    const/16 v0, 0x6b

    new-array v0, v0, [[Ljava/lang/String;

    const/16 v1, 0x8

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "rpm"

    aput-object v2, v1, v5

    const-string v2, "\uc5d4\uc9c4 \ud68c\uc804\uc218"

    aput-object v2, v1, v7

    const-string v2, "rpm"

    aput-object v2, v1, v8

    const-string v2, "0"

    aput-object v2, v1, v6

    const-string v2, "e"

    aput-object v2, v1, v9

    const/4 v2, 0x5

    const-string v3, "0"

    aput-object v3, v1, v2

    const/4 v2, 0x6

    const-string v3, "8000"

    aput-object v3, v1, v2

    const/4 v2, 0x7

    const-string v3, "0"

    aput-object v3, v1, v2

    aput-object v1, v0, v5

    const/16 v1, 0x8

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "boost"

    aput-object v2, v1, v5

    const-string v2, "\ubd80\uc2a4\ud2b8"

    aput-object v2, v1, v7

    const-string v2, "bar"

    aput-object v2, v1, v8

    const-string v2, "2"

    aput-object v2, v1, v6

    const-string v2, "e"

    aput-object v2, v1, v9

    const/4 v2, 0x5

    const-string v3, "-1"

    aput-object v3, v1, v2

    const/4 v2, 0x6

    const-string v3, "1.5"

    aput-object v3, v1, v2

    const/4 v2, 0x7

    const-string v3, "0"

    aput-object v3, v1, v2

    aput-object v1, v0, v7

    const/16 v1, 0x8

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "coolant"

    aput-object v2, v1, v5

    const-string v2, "\ub0c9\uac01\uc218 \uc628\ub3c4"

    aput-object v2, v1, v7

    const-string v2, "\u00b0C"

    aput-object v2, v1, v8

    const-string v2, "0"

    aput-object v2, v1, v6

    const-string v2, "e"

    aput-object v2, v1, v9

    const/4 v2, 0x5

    const-string v3, "0"

    aput-object v3, v1, v2

    const/4 v2, 0x6

    const-string v3, "130"

    aput-object v3, v1, v2

    const/4 v2, 0x7

    const-string v3, "0"

    aput-object v3, v1, v2

    aput-object v1, v0, v8

    const/16 v1, 0x8

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "oilT"

    aput-object v2, v1, v5

    const-string v2, "\uc5d4\uc9c4\uc624\uc77c \uc628\ub3c4"

    aput-object v2, v1, v7

    const-string v2, "\u00b0C"

    aput-object v2, v1, v8

    const-string v2, "0"

    aput-object v2, v1, v6

    const-string v2, "e"

    aput-object v2, v1, v9

    const/4 v2, 0x5

    const-string v3, "0"

    aput-object v3, v1, v2

    const/4 v2, 0x6

    const-string v3, "140"

    aput-object v3, v1, v2

    const/4 v2, 0x7

    const-string v3, "0"

    aput-object v3, v1, v2

    aput-object v1, v0, v6

    const/16 v1, 0x8

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "iat"

    aput-object v2, v1, v5

    const-string v2, "\ud761\uae30 \uc628\ub3c4"

    aput-object v2, v1, v7

    const-string v2, "\u00b0C"

    aput-object v2, v1, v8

    const-string v2, "0"

    aput-object v2, v1, v6

    const-string v2, "e"

    aput-object v2, v1, v9

    const/4 v2, 0x5

    const-string v3, "0"

    aput-object v3, v1, v2

    const/4 v2, 0x6

    const-string v3, "80"

    aput-object v3, v1, v2

    const/4 v2, 0x7

    const-string v3, "0"

    aput-object v3, v1, v2

    aput-object v1, v0, v9

    const/4 v1, 0x5

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "load"

    aput-object v3, v2, v5

    const-string v3, "\uc5d4\uc9c4 \ubd80\ud558"

    aput-object v3, v2, v7

    const-string v3, "%"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "e"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "100"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "0"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "thr"

    aput-object v3, v2, v5

    const-string v3, "\uc2a4\ub85c\ud2c0"

    aput-object v3, v2, v7

    const-string v3, "%"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "e"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "100"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "0"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "cat"

    aput-object v3, v2, v5

    const-string v3, "\ucd09\ub9e4 \uc628\ub3c4"

    aput-object v3, v2, v7

    const-string v3, "\u00b0C"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "e"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "1000"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "0"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "timing"

    aput-object v3, v2, v5

    const-string v3, "\uc810\ud654 \uc2dc\uae30"

    aput-object v3, v2, v7

    const-string v3, "\u00b0"

    aput-object v3, v2, v8

    const-string v3, "1"

    aput-object v3, v2, v6

    const-string v3, "e"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "-20"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "60"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "0"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "engNm"

    aput-object v3, v2, v5

    const-string v3, "\uc5d4\uc9c4 \ud1a0\ud06c"

    aput-object v3, v2, v7

    const-string v3, "Nm"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "e"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "350"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "0"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "engPs"

    aput-object v3, v2, v5

    const-string v3, "\uc5d4\uc9c4 \ucd9c\ub825"

    aput-object v3, v2, v7

    const-string v3, "\ub9c8\ub825"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "e"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "200"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "0"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "torque"

    aput-object v3, v2, v5

    const-string v3, "\uc5d4\uc9c4 \ud1a0\ud06c \ube44\uc728"

    aput-object v3, v2, v7

    const-string v3, "%"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "e"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "-25"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "125"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "0"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "map"

    aput-object v3, v2, v5

    const-string v3, "\ud761\uae30 \uc555\ub825"

    aput-object v3, v2, v7

    const-string v3, "kPa"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "e"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "250"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "0"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "boostUp"

    aput-object v3, v2, v5

    const-string v3, "\ud130\ubcf4 \uc555\ub825"

    aput-object v3, v2, v7

    const-string v3, "bar"

    aput-object v3, v2, v8

    const-string v3, "2"

    aput-object v3, v2, v6

    const-string v3, "e"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "-0.5"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "1.8"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "0"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0xe

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "boostTo"

    aput-object v3, v2, v5

    const-string v3, "\ud130\ubcf4 \ubaa9\ud45c \uc555\ub825"

    aput-object v3, v2, v7

    const-string v3, "bar"

    aput-object v3, v2, v8

    const-string v3, "2"

    aput-object v3, v2, v6

    const-string v3, "e"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "-1"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "1.8"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "0"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0xf

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "maf"

    aput-object v3, v2, v5

    const-string v3, "\uacf5\uae30 \uc720\ub7c9"

    aput-object v3, v2, v7

    const-string v3, "g/s"

    aput-object v3, v2, v8

    const-string v3, "1"

    aput-object v3, v2, v6

    const-string v3, "e"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "200"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "0"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x10

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "rail"

    aput-object v3, v2, v5

    const-string v3, "\uc5f0\ub8cc \ubd84\uc0ac \uc555\ub825"

    aput-object v3, v2, v7

    const-string v3, "MPa"

    aput-object v3, v2, v8

    const-string v3, "1"

    aput-object v3, v2, v6

    const-string v3, "e"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "40"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "0"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x11

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "railLow"

    aput-object v3, v2, v5

    const-string v3, "\uc800\uc555 \uc5f0\ub8cc \uc555\ub825"

    aput-object v3, v2, v7

    const-string v3, "kPa"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "e"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "800"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "0"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x12

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "stft"

    aput-object v3, v2, v5

    const-string v3, "\uc5f0\ub8cc \ubcf4\uc815(\ub2e8\uae30)"

    aput-object v3, v2, v7

    const-string v3, "%"

    aput-object v3, v2, v8

    const-string v3, "1"

    aput-object v3, v2, v6

    const-string v3, "e"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "-25"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "25"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "0"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x13

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "ltft"

    aput-object v3, v2, v5

    const-string v3, "\uc5f0\ub8cc \ubcf4\uc815(\uc7a5\uae30)"

    aput-object v3, v2, v7

    const-string v3, "%"

    aput-object v3, v2, v8

    const-string v3, "1"

    aput-object v3, v2, v6

    const-string v3, "e"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "-25"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "25"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "0"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x14

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "trimS"

    aput-object v3, v2, v5

    const-string v3, "\ud6c4\ub2e8 \ubcf4\uc815(\ub2e8\uae30)"

    aput-object v3, v2, v7

    const-string v3, "%"

    aput-object v3, v2, v8

    const-string v3, "1"

    aput-object v3, v2, v6

    const-string v3, "e"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "-25"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "25"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "0"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x15

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "trimL"

    aput-object v3, v2, v5

    const-string v3, "\ud6c4\ub2e8 \ubcf4\uc815(\uc7a5\uae30)"

    aput-object v3, v2, v7

    const-string v3, "%"

    aput-object v3, v2, v8

    const-string v3, "1"

    aput-object v3, v2, v6

    const-string v3, "e"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "-25"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "25"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "0"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x16

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "lam"

    aput-object v3, v2, v5

    const-string v3, "\uc2e4\uc81c \uacf5\uc5f0\ube44"

    aput-object v3, v2, v7

    const-string v3, "\u03bb"

    aput-object v3, v2, v8

    const-string v3, "2"

    aput-object v3, v2, v6

    const-string v3, "e"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0.5"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "1.5"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "0"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x17

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "lamT"

    aput-object v3, v2, v5

    const-string v3, "\ubaa9\ud45c \uacf5\uc5f0\ube44"

    aput-object v3, v2, v7

    const-string v3, "\u03bb"

    aput-object v3, v2, v8

    const-string v3, "2"

    aput-object v3, v2, v6

    const-string v3, "e"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0.5"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "1.5"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "0"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x18

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "o2v"

    aput-object v3, v2, v5

    const-string v3, "\ud6c4\ub2e8 \uc0b0\uc18c\uc13c\uc11c"

    aput-object v3, v2, v7

    const-string v3, "V"

    aput-object v3, v2, v8

    const-string v3, "2"

    aput-object v3, v2, v6

    const-string v3, "e"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "1.3"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "0"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x19

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "fuelRate"

    aput-object v3, v2, v5

    const-string v3, "\uc5f0\ub8cc \uc18c\ube44\ub7c9"

    aput-object v3, v2, v7

    const-string v3, "L/h"

    aput-object v3, v2, v8

    const-string v3, "1"

    aput-object v3, v2, v6

    const-string v3, "e"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "30"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "0"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "absLoad"

    aput-object v3, v2, v5

    const-string v3, "\uc808\ub300 \ubd80\ud558"

    aput-object v3, v2, v7

    const-string v3, "%"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "e"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "200"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "0"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x1b

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "thrCmd"

    aput-object v3, v2, v5

    const-string v3, "\uc2a4\ub85c\ud2c0 \uc9c0\uc2dc\uac12"

    aput-object v3, v2, v7

    const-string v3, "%"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "e"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "100"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "0"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x1c

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "pedD"

    aput-object v3, v2, v5

    const-string v3, "\uac00\uc18d \ud398\ub2ec \uc13c\uc11c"

    aput-object v3, v2, v7

    const-string v3, "%"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "e"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "100"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "0"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x1d

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "knock"

    aput-object v3, v2, v5

    const-string v3, "\ub178\ud0b9 \ubcf4\uc815"

    aput-object v3, v2, v7

    const-string v3, "\u00b0"

    aput-object v3, v2, v8

    const-string v3, "1"

    aput-object v3, v2, v6

    const-string v3, "e"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "10"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "0"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x1e

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "misE"

    aput-object v3, v2, v5

    const-string v3, "\uc2e4\ud654 \ud69f\uc218"

    aput-object v3, v2, v7

    const-string v3, "\ud68c"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "e"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "0"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x1f

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "coolant2"

    aput-object v3, v2, v5

    const-string v3, "\ub0c9\uac01\uc218 \uc628\ub3c4 2"

    aput-object v3, v2, v7

    const-string v3, "\u00b0C"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "e"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "130"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "0"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x20

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "egr"

    aput-object v3, v2, v5

    const-string v3, "EGR \ubc38\ube0c"

    aput-object v3, v2, v7

    const-string v3, "%"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "e"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "100"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "0"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x21

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "egrT"

    aput-object v3, v2, v5

    const-string v3, "EGR \uc628\ub3c4"

    aput-object v3, v2, v7

    const-string v3, "\u00b0C"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "e"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "400"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "0"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x22

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "exh"

    aput-object v3, v2, v5

    const-string v3, "\ubc30\uae30 \uc720\ub7c9"

    aput-object v3, v2, v7

    const-string v3, "kg/h"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "e"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "700"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "0"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x23

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "fric"

    aput-object v3, v2, v5

    const-string v3, "\uc5d4\uc9c4 \ub9c8\ucc30 \ud1a0\ud06c"

    aput-object v3, v2, v7

    const-string v3, "%"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "e"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "50"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "0"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x24

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "purge"

    aput-object v3, v2, v5

    const-string v3, "\uc99d\ubc1c\uac00\uc2a4 \ubc38\ube0c"

    aput-object v3, v2, v7

    const-string v3, "%"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "e"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "100"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "0"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x25

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "evap"

    aput-object v3, v2, v5

    const-string v3, "\uc99d\ubc1c\uac00\uc2a4 \uc555\ub825"

    aput-object v3, v2, v7

    const-string v3, "Pa"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "e"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "-2000"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "2000"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "0"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x26

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "baro"

    aput-object v3, v2, v5

    const-string v3, "\ub300\uae30\uc555"

    aput-object v3, v2, v7

    const-string v3, "kPa"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "e"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "60"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "110"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "0"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x27

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "fuelSys"

    aput-object v3, v2, v5

    const-string v3, "\uc5f0\ub8cc \uc81c\uc5b4 \uc0c1\ud0dc"

    aput-object v3, v2, v7

    const-string v3, ""

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "e"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "0"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x28

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "runE"

    aput-object v3, v2, v5

    const-string v3, "\uc5d4\uc9c4 \uac00\ub3d9 \uc2dc\uac04"

    aput-object v3, v2, v7

    const-string v3, "\ubd84"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "e"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "0"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x29

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "engH"

    aput-object v3, v2, v5

    const-string v3, "\uc5d4\uc9c4 \ub204\uc801 \uac00\ub3d9"

    aput-object v3, v2, v7

    const-string v3, "\uc2dc\uac04"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "e"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "0"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x2a

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "hevSoc"

    aput-object v3, v2, v5

    const-string v3, "\ud558\uc774\ube0c\ub9ac\ub4dc \ubc30\ud130\ub9ac"

    aput-object v3, v2, v7

    const-string v3, "%"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "t"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "100"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "1"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x2b

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "batKw"

    aput-object v3, v2, v5

    const-string v3, "\ud558\uc774\ube0c\ub9ac\ub4dc \ubc30\ud130\ub9ac \ucd9c\ub825"

    aput-object v3, v2, v7

    const-string v3, "kW"

    aput-object v3, v2, v8

    const-string v3, "1"

    aput-object v3, v2, v6

    const-string v3, "t"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "-50"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "50"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "1"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x2c

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "batT"

    aput-object v3, v2, v5

    const-string v3, "\ud558\uc774\ube0c\ub9ac\ub4dc \ubc30\ud130\ub9ac \uc628\ub3c4"

    aput-object v3, v2, v7

    const-string v3, "\u00b0C"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "t"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "-20"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "70"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "1"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x2d

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "batTmin"

    aput-object v3, v2, v5

    const-string v3, "\ud558\uc774\ube0c\ub9ac\ub4dc \ubc30\ud130\ub9ac \ucd5c\uc800 \uc628\ub3c4"

    aput-object v3, v2, v7

    const-string v3, "\u00b0C"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "t"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "-20"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "70"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "1"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x2e

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "batV"

    aput-object v3, v2, v5

    const-string v3, "\ud558\uc774\ube0c\ub9ac\ub4dc \ubc30\ud130\ub9ac \uc804\uc555"

    aput-object v3, v2, v7

    const-string v3, "V"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "t"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "200"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "320"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "1"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x2f

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "batA"

    aput-object v3, v2, v5

    const-string v3, "\ud558\uc774\ube0c\ub9ac\ub4dc \ubc30\ud130\ub9ac \uc804\ub958"

    aput-object v3, v2, v7

    const-string v3, "A"

    aput-object v3, v2, v8

    const-string v3, "1"

    aput-object v3, v2, v6

    const-string v3, "t"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "-150"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "150"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "1"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x30

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "cellMax"

    aput-object v3, v2, v5

    const-string v3, "\ud558\uc774\ube0c\ub9ac\ub4dc \uc140 \ucd5c\uace0 \uc804\uc555"

    aput-object v3, v2, v7

    const-string v3, "V"

    aput-object v3, v2, v8

    const-string v3, "2"

    aput-object v3, v2, v6

    const-string v3, "t"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "2.5"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "4.3"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "1"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x31

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "cellMin"

    aput-object v3, v2, v5

    const-string v3, "\ud558\uc774\ube0c\ub9ac\ub4dc \uc140 \ucd5c\uc800 \uc804\uc555"

    aput-object v3, v2, v7

    const-string v3, "V"

    aput-object v3, v2, v8

    const-string v3, "2"

    aput-object v3, v2, v6

    const-string v3, "t"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "2.5"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "4.3"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "1"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x32

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "cellDiff"

    aput-object v3, v2, v5

    const-string v3, "\ud558\uc774\ube0c\ub9ac\ub4dc \uc140 \uc804\uc555 \ucc28\uc774"

    aput-object v3, v2, v7

    const-string v3, "V"

    aput-object v3, v2, v8

    const-string v3, "2"

    aput-object v3, v2, v6

    const-string v3, "t"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "0.3"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "1"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x33

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "chgMax"

    aput-object v3, v2, v5

    const-string v3, "\ud558\uc774\ube0c\ub9ac\ub4dc \ucda9\uc804 \uac00\ub2a5 \ucd9c\ub825"

    aput-object v3, v2, v7

    const-string v3, "kW"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "t"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "70"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "1"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x34

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "disMax"

    aput-object v3, v2, v5

    const-string v3, "\ud558\uc774\ube0c\ub9ac\ub4dc \ubc29\uc804 \uac00\ub2a5 \ucd9c\ub825"

    aput-object v3, v2, v7

    const-string v3, "kW"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "t"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "70"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "1"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x35

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "motKw"

    aput-object v3, v2, v5

    const-string v3, "\ubaa8\ud130 \ucd9c\ub825"

    aput-object v3, v2, v7

    const-string v3, "kW"

    aput-object v3, v2, v8

    const-string v3, "1"

    aput-object v3, v2, v6

    const-string v3, "t"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "-50"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "50"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "1"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x36

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "motNm"

    aput-object v3, v2, v5

    const-string v3, "\ubaa8\ud130 \ud1a0\ud06c"

    aput-object v3, v2, v7

    const-string v3, "Nm"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "t"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "-264"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "264"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "1"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x37

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "motRpm"

    aput-object v3, v2, v5

    const-string v3, "\ubaa8\ud130 \ud68c\uc804\uc218"

    aput-object v3, v2, v7

    const-string v3, "rpm"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "t"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "8000"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "1"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x38

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "motT"

    aput-object v3, v2, v5

    const-string v3, "\ubaa8\ud130 \uc628\ub3c4"

    aput-object v3, v2, v7

    const-string v3, "\u00b0C"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "t"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "160"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "1"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x39

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "hsgRpm"

    aput-object v3, v2, v5

    const-string v3, "\uc2dc\ub3d9 \ubaa8\ud130 \ud68c\uc804\uc218"

    aput-object v3, v2, v7

    const-string v3, "rpm"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "t"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "18000"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "1"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x3a

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "hsgT"

    aput-object v3, v2, v5

    const-string v3, "\uc2dc\ub3d9 \ubaa8\ud130 \uc628\ub3c4"

    aput-object v3, v2, v7

    const-string v3, "\u00b0C"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "t"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "160"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "1"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x3b

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "gcuT"

    aput-object v3, v2, v5

    const-string v3, "\uc804\ub825 \ubcc0\ud658\uae30 \uc628\ub3c4"

    aput-object v3, v2, v7

    const-string v3, "\u00b0C"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "t"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "110"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "1"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x3c

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "invV"

    aput-object v3, v2, v5

    const-string v3, "\uc778\ubc84\ud130 \uc804\uc555"

    aput-object v3, v2, v7

    const-string v3, "V"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "t"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "200"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "320"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "1"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x3d

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "clutch"

    aput-object v3, v2, v5

    const-string v3, "\uc5d4\uc9c4 \ud074\ub7ec\uce58 \uc555\ub825"

    aput-object v3, v2, v7

    const-string v3, "bar"

    aput-object v3, v2, v8

    const-string v3, "1"

    aput-object v3, v2, v6

    const-string v3, "t"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "15"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "1"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x3e

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "pumpRpm"

    aput-object v3, v2, v5

    const-string v3, "\uc804\uae30 \uc6cc\ud130\ud38c\ud504"

    aput-object v3, v2, v7

    const-string v3, "rpm"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "t"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "4000"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "1"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x3f

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "oilPump"

    aput-object v3, v2, v5

    const-string v3, "\uc804\uae30 \uc624\uc77c\ud38c\ud504"

    aput-object v3, v2, v7

    const-string v3, "rpm"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "t"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "4000"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "1"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x40

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "compRpm"

    aput-object v3, v2, v5

    const-string v3, "\uc5d0\uc5b4\ucee8 \uc555\ucd95\uae30"

    aput-object v3, v2, v7

    const-string v3, "rpm"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "t"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "5000"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "1"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x41

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "praT"

    aput-object v3, v2, v5

    const-string v3, "\ud558\uc774\ube0c\ub9ac\ub4dc \ubc30\ud130\ub9ac \ub9b4\ub808\uc774 \uc628\ub3c4"

    aput-object v3, v2, v7

    const-string v3, "\u00b0C"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "t"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "90"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "1"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x42

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "insul"

    aput-object v3, v2, v5

    const-string v3, "\ud558\uc774\ube0c\ub9ac\ub4dc \ubc30\ud130\ub9ac \uc808\uc5f0 \uc800\ud56d"

    aput-object v3, v2, v7

    const-string v3, "k\u03a9"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "t"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "1"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x43

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "chgKwh"

    aput-object v3, v2, v5

    const-string v3, "\ud558\uc774\ube0c\ub9ac\ub4dc \ubc30\ud130\ub9ac \ub204\uc801 \ucda9\uc804"

    aput-object v3, v2, v7

    const-string v3, "kWh"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "t"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "1"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x44

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "disKwh"

    aput-object v3, v2, v5

    const-string v3, "\ud558\uc774\ube0c\ub9ac\ub4dc \ubc30\ud130\ub9ac \ub204\uc801 \uc0ac\uc6a9"

    aput-object v3, v2, v7

    const-string v3, "kWh"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "t"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "1"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x45

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "batH"

    aput-object v3, v2, v5

    const-string v3, "\ud558\uc774\ube0c\ub9ac\ub4dc \ubc30\ud130\ub9ac \uc0ac\uc6a9 \uc2dc\uac04"

    aput-object v3, v2, v7

    const-string v3, "\uc2dc\uac04"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "t"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "1"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x46

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "speed"

    aput-object v3, v2, v5

    const-string v3, "\uc18d\ub3c4"

    aput-object v3, v2, v7

    const-string v3, "km/h"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, ""

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "220"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "2"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x47

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "accel"

    aput-object v3, v2, v5

    const-string v3, "\uac00\uc18d \ud398\ub2ec"

    aput-object v3, v2, v7

    const-string v3, "%"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, ""

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "100"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "2"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x48

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "eco"

    aput-object v3, v2, v5

    const-string v3, "\uc21c\uac04 \uc5f0\ube44"

    aput-object v3, v2, v7

    const-string v3, "km/L"

    aput-object v3, v2, v8

    const-string v3, "1"

    aput-object v3, v2, v6

    const-string v3, ""

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "30"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "2"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x49

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "range"

    aput-object v3, v2, v5

    const-string v3, "\uc8fc\ud589\uac00\ub2a5\uac70\ub9ac"

    aput-object v3, v2, v7

    const-string v3, "km"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, ""

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "900"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "2"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x4a

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "trip"

    aput-object v3, v2, v5

    const-string v3, "\uc774\ubc88 \uc8fc\ud589 \uac70\ub9ac"

    aput-object v3, v2, v7

    const-string v3, "km"

    aput-object v3, v2, v8

    const-string v3, "1"

    aput-object v3, v2, v6

    const-string v3, ""

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "2"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x4b

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "time"

    aput-object v3, v2, v5

    const-string v3, "\uc774\ubc88 \uc6b4\ud589 \uc2dc\uac04"

    aput-object v3, v2, v7

    const-string v3, "\ubd84"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, ""

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "2"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x4c

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "odo"

    aput-object v3, v2, v5

    const-string v3, "\ub204\uc801 \uc8fc\ud589\uac70\ub9ac"

    aput-object v3, v2, v7

    const-string v3, "km"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, ""

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "2"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x4d

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "fuel"

    aput-object v3, v2, v5

    const-string v3, "\uc5f0\ub8cc \uc794\ub7c9"

    aput-object v3, v2, v7

    const-string v3, "%"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "t"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "100"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "2"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x4e

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "fuelL"

    aput-object v3, v2, v5

    const-string v3, "\uc5f0\ub8cc\ub7c9"

    aput-object v3, v2, v7

    const-string v3, "L"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "t"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "67"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "2"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x4f

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "volt"

    aput-object v3, v2, v5

    const-string v3, "12V \ubc30\ud130\ub9ac \uc804\uc555"

    aput-object v3, v2, v7

    const-string v3, "V"

    aput-object v3, v2, v8

    const-string v3, "1"

    aput-object v3, v2, v6

    const-string v3, "t"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "10"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "16"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "2"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x50

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "gear"

    aput-object v3, v2, v5

    const-string v3, "\ubcc0\uc18d \ub2e8\uc218"

    aput-object v3, v2, v7

    const-string v3, "\ub2e8"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "t"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "2"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x51

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "gearTo"

    aput-object v3, v2, v5

    const-string v3, "\ubaa9\ud45c \ub2e8\uc218"

    aput-object v3, v2, v7

    const-string v3, "\ub2e8"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "t"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "2"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x52

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "atf"

    aput-object v3, v2, v5

    const-string v3, "\ubbf8\uc158\uc624\uc77c \uc628\ub3c4"

    aput-object v3, v2, v7

    const-string v3, "\u00b0C"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "t"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "140"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "2"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x53

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "inRpm"

    aput-object v3, v2, v5

    const-string v3, "\ubcc0\uc18d\uae30 \uc785\ub825 \ud68c\uc804\uc218"

    aput-object v3, v2, v7

    const-string v3, "rpm"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "t"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "8000"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "2"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x54

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "outRpm"

    aput-object v3, v2, v5

    const-string v3, "\ubcc0\uc18d\uae30 \ucd9c\ub825 \ud68c\uc804\uc218"

    aput-object v3, v2, v7

    const-string v3, "rpm"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "t"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "8000"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "2"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x55

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "awdNm"

    aput-object v3, v2, v5

    const-string v3, "\ub4b7\ubc14\ud034 \uad6c\ub3d9 \ud798"

    aput-object v3, v2, v7

    const-string v3, "Nm"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, "t"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "600"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "2"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x56

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "tpFl"

    aput-object v3, v2, v5

    const-string v3, "\uacf5\uae30\uc555 \uc55e \uc67c\ucabd"

    aput-object v3, v2, v7

    const-string v3, "psi"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, ""

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "20"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "50"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "3"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x57

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "tpFr"

    aput-object v3, v2, v5

    const-string v3, "\uacf5\uae30\uc555 \uc55e \uc624\ub978\ucabd"

    aput-object v3, v2, v7

    const-string v3, "psi"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, ""

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "20"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "50"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "3"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x58

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "tpRl"

    aput-object v3, v2, v5

    const-string v3, "\uacf5\uae30\uc555 \ub4a4 \uc67c\ucabd"

    aput-object v3, v2, v7

    const-string v3, "psi"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, ""

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "20"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "50"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "3"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x59

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "tpRr"

    aput-object v3, v2, v5

    const-string v3, "\uacf5\uae30\uc555 \ub4a4 \uc624\ub978\ucabd"

    aput-object v3, v2, v7

    const-string v3, "psi"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, ""

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "20"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "50"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "3"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x5a

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "ttFl"

    aput-object v3, v2, v5

    const-string v3, "\ud0c0\uc774\uc5b4 \uc628\ub3c4 \uc55e \uc67c\ucabd"

    aput-object v3, v2, v7

    const-string v3, "\u00b0C"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, ""

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "-20"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "90"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "3"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x5b

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "ttFr"

    aput-object v3, v2, v5

    const-string v3, "\ud0c0\uc774\uc5b4 \uc628\ub3c4 \uc55e \uc624\ub978\ucabd"

    aput-object v3, v2, v7

    const-string v3, "\u00b0C"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, ""

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "-20"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "90"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "3"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x5c

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "ttRl"

    aput-object v3, v2, v5

    const-string v3, "\ud0c0\uc774\uc5b4 \uc628\ub3c4 \ub4a4 \uc67c\ucabd"

    aput-object v3, v2, v7

    const-string v3, "\u00b0C"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, ""

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "-20"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "90"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "3"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x5d

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "ttRr"

    aput-object v3, v2, v5

    const-string v3, "\ud0c0\uc774\uc5b4 \uc628\ub3c4 \ub4a4 \uc624\ub978\ucabd"

    aput-object v3, v2, v7

    const-string v3, "\u00b0C"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, ""

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "-20"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "90"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "3"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x5e

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "amb"

    aput-object v3, v2, v5

    const-string v3, "\uc678\uae30\uc628"

    aput-object v3, v2, v7

    const-string v3, "\u00b0C"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, ""

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "-30"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "50"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "3"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x5f

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "ventT"

    aput-object v3, v2, v5

    const-string v3, "\uc1a1\ud48d\uad6c \uc628\ub3c4(\uc704)"

    aput-object v3, v2, v7

    const-string v3, "\u00b0C"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, ""

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "60"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "3"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x60

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "footT"

    aput-object v3, v2, v5

    const-string v3, "\uc1a1\ud48d\uad6c \uc628\ub3c4(\ubc1c\ubc11)"

    aput-object v3, v2, v7

    const-string v3, "\u00b0C"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, ""

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "0"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "60"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "3"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x61

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "door"

    aput-object v3, v2, v5

    const-string v3, "\ubb38"

    aput-object v3, v2, v7

    const-string v3, ""

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, ""

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "3"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x62

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "trunk"

    aput-object v3, v2, v5

    const-string v3, "\ud2b8\ub801\ud06c"

    aput-object v3, v2, v7

    const-string v3, ""

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, ""

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "3"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x63

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "epb"

    aput-object v3, v2, v5

    const-string v3, "\uc8fc\ucc28 \ube0c\ub808\uc774\ud06c"

    aput-object v3, v2, v7

    const-string v3, ""

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, ""

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "3"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x64

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "beltD"

    aput-object v3, v2, v5

    const-string v3, "\uc6b4\uc804\uc11d \uc548\uc804\ubca8\ud2b8"

    aput-object v3, v2, v7

    const-string v3, ""

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, ""

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "3"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x65

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "beltP"

    aput-object v3, v2, v5

    const-string v3, "\uc870\uc218\uc11d \uc548\uc804\ubca8\ud2b8"

    aput-object v3, v2, v7

    const-string v3, ""

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, ""

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "3"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x66

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "dtc"

    aput-object v3, v2, v5

    const-string v3, "\uace0\uc7a5\ucf54\ub4dc"

    aput-object v3, v2, v7

    const-string v3, ""

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, ""

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "3"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x67

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "clr"

    aput-object v3, v2, v5

    const-string v3, "\ucf54\ub4dc \uc9c0\uc6b4 \ub4a4 \uac70\ub9ac"

    aput-object v3, v2, v7

    const-string v3, "km"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, ""

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "3"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x68

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "warm"

    aput-object v3, v2, v5

    const-string v3, "\uc9c0\uc6b4 \ub4a4 \uc608\uc5f4 \ud69f\uc218"

    aput-object v3, v2, v7

    const-string v3, "\ud68c"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, ""

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "3"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x69

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "milKm"

    aput-object v3, v2, v5

    const-string v3, "\uacbd\uace0\ub4f1 \ucf20 \ub4a4 \uac70\ub9ac"

    aput-object v3, v2, v7

    const-string v3, "km"

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, ""

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "3"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    const/16 v1, 0x6a

    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "none"

    aput-object v3, v2, v5

    const-string v3, "\ube44\uc6cc \ub450\uae30"

    aput-object v3, v2, v7

    const-string v3, ""

    aput-object v3, v2, v8

    const-string v3, "0"

    aput-object v3, v2, v6

    const-string v3, ""

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, ""

    aput-object v4, v2, v3

    const/4 v3, 0x7

    const-string v4, "9"

    aput-object v4, v2, v3

    aput-object v2, v0, v1

    sput-object v0, Lcom/gen5w/launcher/render/ObdPage;->ITEMS:[[Ljava/lang/String;

    .line 212
    new-array v0, v9, [Ljava/lang/String;

    const-string v1, "\uc5d4\uc9c4"

    aput-object v1, v0, v5

    const-string v1, "\ud558\uc774\ube0c\ub9ac\ub4dc"

    aput-object v1, v0, v7

    const-string v1, "\uc8fc\ud589\u00b7\ubcc0\uc18d"

    aput-object v1, v0, v8

    const-string v1, "\ucc28\uccb4\u00b7\ud0c0\uc774\uc5b4"

    aput-object v1, v0, v6

    sput-object v0, Lcom/gen5w/launcher/render/ObdPage;->PARTS:[Ljava/lang/String;

    .line 287
    const-string v0, "?"

    sput-object v0, Lcom/gen5w/launcher/render/ObdPage;->watched:Ljava/lang/String;

    .line 333
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/local/tmp/palisade-aawidget/km-check.txt"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/gen5w/launcher/render/ObdPage;->checkFile:Ljava/io/File;

    .line 338
    const-string v0, ""

    sput-object v0, Lcom/gen5w/launcher/render/ObdPage;->words:Ljava/lang/String;

    .line 339
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/render/ObdPage;->found:Ljava/util/List;

    .line 340
    new-array v0, v5, [Ljava/lang/String;

    sput-object v0, Lcom/gen5w/launcher/render/ObdPage;->groups:[Ljava/lang/String;

    .line 343
    const/4 v0, -0x1

    sput v0, Lcom/gen5w/launcher/render/ObdPage;->asked:I

    .line 614
    sput v5, Lcom/gen5w/launcher/render/ObdPage;->shown:I

    .line 1067
    new-array v0, v9, [Ljava/lang/String;

    const-string v1, "\uc55e \uc67c\ucabd"

    aput-object v1, v0, v5

    const-string v1, "\uc55e \uc624\ub978\ucabd"

    aput-object v1, v0, v7

    const-string v1, "\ub4a4 \uc67c\ucabd"

    aput-object v1, v0, v8

    const-string v1, "\ub4a4 \uc624\ub978\ucabd"

    aput-object v1, v0, v6

    sput-object v0, Lcom/gen5w/launcher/render/ObdPage;->DOORS:[Ljava/lang/String;

    .line 1143
    const/4 v0, 0x6

    new-array v0, v0, [D

    fill-array-data v0, :array_12be

    sput-object v0, Lcom/gen5w/launcher/render/ObdPage;->STEP:[D

    .line 1220
    const/4 v0, -0x1

    sput v0, Lcom/gen5w/launcher/render/ObdPage;->live:I

    return-void

    .line 61
    :array_12b4
    .array-data 4
        0x42200000    # 40.0f
        0x44264000    # 665.0f
        0x44a14000    # 1290.0f
    .end array-data

    .line 1143
    :array_12be
    .array-data 8
        0x40128f5c28f5c28fL    # 4.64
        0x4006a3d70a3d70a4L    # 2.83
        0x3ffd70a3d70a3d71L    # 1.84
        0x3ff63d70a3d70a3dL    # 1.39
        0x3ff0000000000000L    # 1.0
        0x3fe8a3d70a3d70a4L    # 0.77
    .end array-data
.end method

.method constructor <init>(Landroid/content/Context;)V
    .registers 7

    .prologue
    const/4 v4, 0x3

    const/4 v1, 0x1

    const/4 v3, 0x4

    .line 80
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 66
    new-array v0, v4, [Lcom/gen5w/launcher/render/ObdPage$Card;

    iput-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->cards:[Lcom/gen5w/launcher/render/ObdPage$Card;

    .line 68
    const/16 v0, 0x10

    new-array v0, v0, [Ljava/lang/String;

    iput-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->slots:[Ljava/lang/String;

    .line 69
    const/4 v0, -0x1

    iput v0, p0, Lcom/gen5w/launcher/render/ObdPage;->choosing:I

    .line 70
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->home:Ljava/util/List;

    .line 76
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->data:Ljava/util/Map;

    .line 77
    iput-boolean v1, p0, Lcom/gen5w/launcher/render/ObdPage;->reached:Z

    .line 382
    new-instance v0, Lcom/gen5w/launcher/render/ObdPage$2;

    invoke-direct {v0, p0}, Lcom/gen5w/launcher/render/ObdPage$2;-><init>(Lcom/gen5w/launcher/render/ObdPage;)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->going:Ljava/lang/Runnable;

    .line 533
    new-instance v0, Lcom/gen5w/launcher/render/ObdPage$3;

    invoke-direct {v0, p0}, Lcom/gen5w/launcher/render/ObdPage$3;-><init>(Lcom/gen5w/launcher/render/ObdPage;)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->held:Ljava/lang/Runnable;

    .line 615
    iput v1, p0, Lcom/gen5w/launcher/render/ObdPage;->page:I

    iput v1, p0, Lcom/gen5w/launcher/render/ObdPage;->side:I

    .line 616
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->top:Ljava/util/List;

    .line 81
    const/4 v0, 0x0

    :goto_3d
    if-ge v0, v4, :cond_59

    .line 82
    iget-object v1, p0, Lcom/gen5w/launcher/render/ObdPage;->cards:[Lcom/gen5w/launcher/render/ObdPage$Card;

    new-instance v2, Lcom/gen5w/launcher/render/ObdPage$Card;

    invoke-direct {v2, p0, p1, v0}, Lcom/gen5w/launcher/render/ObdPage$Card;-><init>(Lcom/gen5w/launcher/render/ObdPage;Landroid/content/Context;I)V

    aput-object v2, v1, v0

    .line 83
    iget-object v1, p0, Lcom/gen5w/launcher/render/ObdPage;->cards:[Lcom/gen5w/launcher/render/ObdPage$Card;

    aget-object v1, v1, v0

    invoke-virtual {p0, v1}, Lcom/gen5w/launcher/render/ObdPage;->addView(Landroid/view/View;)V

    .line 84
    iget-object v1, p0, Lcom/gen5w/launcher/render/ObdPage;->cards:[Lcom/gen5w/launcher/render/ObdPage$Card;

    aget-object v1, v1, v0

    invoke-virtual {v1, v3}, Lcom/gen5w/launcher/render/ObdPage$Card;->setVisibility(I)V

    .line 81
    add-int/lit8 v0, v0, 0x1

    goto :goto_3d

    .line 86
    :cond_59
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/gen5w/launcher/render/ObdPage;->last:Ljava/lang/ref/WeakReference;

    .line 87
    new-instance v0, Lcom/gen5w/launcher/render/ObdPage$Card;

    invoke-direct {v0, p0, p1, v4}, Lcom/gen5w/launcher/render/ObdPage$Card;-><init>(Lcom/gen5w/launcher/render/ObdPage;Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->picker:Lcom/gen5w/launcher/render/ObdPage$Card;

    .line 88
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->picker:Lcom/gen5w/launcher/render/ObdPage$Card;

    invoke-virtual {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->addView(Landroid/view/View;)V

    .line 89
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->picker:Lcom/gen5w/launcher/render/ObdPage$Card;

    invoke-virtual {v0, v3}, Lcom/gen5w/launcher/render/ObdPage$Card;->setVisibility(I)V

    .line 90
    new-instance v0, Lcom/gen5w/launcher/render/ObdPage$Card;

    invoke-direct {v0, p0, p1, v3}, Lcom/gen5w/launcher/render/ObdPage$Card;-><init>(Lcom/gen5w/launcher/render/ObdPage;Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->checker:Lcom/gen5w/launcher/render/ObdPage$Card;

    .line 91
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->checker:Lcom/gen5w/launcher/render/ObdPage$Card;

    invoke-virtual {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->addView(Landroid/view/View;)V

    .line 92
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->checker:Lcom/gen5w/launcher/render/ObdPage$Card;

    invoke-virtual {v0, v3}, Lcom/gen5w/launcher/render/ObdPage$Card;->setVisibility(I)V

    .line 93
    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "obd_slots"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->load(Ljava/lang/String;)V

    .line 94
    return-void
.end method

.method static synthetic access$000(Z)[Ljava/lang/String;
    .registers 2

    .prologue
    .line 56
    invoke-static {p0}, Lcom/gen5w/launcher/render/ObdPage;->follow(Z)[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$100()Ljava/lang/String;
    .registers 1

    .prologue
    .line 56
    sget-object v0, Lcom/gen5w/launcher/render/ObdPage;->words:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1000(Lcom/gen5w/launcher/render/ObdPage;)Z
    .registers 2

    .prologue
    .line 56
    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage;->checking()Z

    move-result v0

    return v0
.end method

.method static synthetic access$102(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .prologue
    .line 56
    sput-object p0, Lcom/gen5w/launcher/render/ObdPage;->words:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/gen5w/launcher/render/ObdPage;)Z
    .registers 2

    .prologue
    .line 56
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage;->obd:Z

    return v0
.end method

.method static synthetic access$1200(Lcom/gen5w/launcher/render/ObdPage;)Lcom/gen5w/launcher/render/ObdPage$Card;
    .registers 2

    .prologue
    .line 56
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->checker:Lcom/gen5w/launcher/render/ObdPage$Card;

    return-object v0
.end method

.method static synthetic access$1300(Lcom/gen5w/launcher/render/ObdPage;)Z
    .registers 2

    .prologue
    .line 56
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage;->tracking:Z

    return v0
.end method

.method static synthetic access$1302(Lcom/gen5w/launcher/render/ObdPage;Z)Z
    .registers 2

    .prologue
    .line 56
    iput-boolean p1, p0, Lcom/gen5w/launcher/render/ObdPage;->tracking:Z

    return p1
.end method

.method static synthetic access$1400(Lcom/gen5w/launcher/render/ObdPage;)Z
    .registers 2

    .prologue
    .line 56
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage;->dragging:Z

    return v0
.end method

.method static synthetic access$1500(Lcom/gen5w/launcher/render/ObdPage;)Z
    .registers 2

    .prologue
    .line 56
    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage;->over()Z

    move-result v0

    return v0
.end method

.method static synthetic access$1600(Lcom/gen5w/launcher/render/ObdPage;)F
    .registers 2

    .prologue
    .line 56
    iget v0, p0, Lcom/gen5w/launcher/render/ObdPage;->downX:F

    return v0
.end method

.method static synthetic access$1700(Lcom/gen5w/launcher/render/ObdPage;)F
    .registers 2

    .prologue
    .line 56
    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage;->s()F

    move-result v0

    return v0
.end method

.method static synthetic access$1800(Lcom/gen5w/launcher/render/ObdPage;)F
    .registers 2

    .prologue
    .line 56
    iget v0, p0, Lcom/gen5w/launcher/render/ObdPage;->downY:F

    return v0
.end method

.method static synthetic access$1900(Lcom/gen5w/launcher/render/ObdPage;I)V
    .registers 2

    .prologue
    .line 56
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/render/ObdPage;->list(I)V

    return-void
.end method

.method static synthetic access$200()I
    .registers 1

    .prologue
    .line 56
    sget v0, Lcom/gen5w/launcher/render/ObdPage;->phase:I

    return v0
.end method

.method static synthetic access$2000(Lcom/gen5w/launcher/render/ObdPage;)I
    .registers 2

    .prologue
    .line 56
    iget v0, p0, Lcom/gen5w/launcher/render/ObdPage;->page:I

    return v0
.end method

.method static synthetic access$202(I)I
    .registers 1

    .prologue
    .line 56
    sput p0, Lcom/gen5w/launcher/render/ObdPage;->phase:I

    return p0
.end method

.method static synthetic access$2100(Lcom/gen5w/launcher/render/ObdPage;)Z
    .registers 2

    .prologue
    .line 56
    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage;->gather()Z

    move-result v0

    return v0
.end method

.method static synthetic access$2200(Lcom/gen5w/launcher/render/ObdPage;I)V
    .registers 2

    .prologue
    .line 56
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/render/ObdPage;->finish(I)V

    return-void
.end method

.method static synthetic access$2300(Lcom/gen5w/launcher/render/ObdPage;F)V
    .registers 2

    .prologue
    .line 56
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/render/ObdPage;->place(F)V

    return-void
.end method

.method static synthetic access$2402(Lcom/gen5w/launcher/render/ObdPage;Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;
    .registers 2

    .prologue
    .line 56
    iput-object p1, p0, Lcom/gen5w/launcher/render/ObdPage;->glide:Landroid/animation/ValueAnimator;

    return-object p1
.end method

.method static synthetic access$2500(Lcom/gen5w/launcher/render/ObdPage;)I
    .registers 2

    .prologue
    .line 56
    iget v0, p0, Lcom/gen5w/launcher/render/ObdPage;->side:I

    return v0
.end method

.method static synthetic access$2600(Lcom/gen5w/launcher/render/ObdPage;)Ljava/lang/Thread;
    .registers 2

    .prologue
    .line 56
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->reader:Ljava/lang/Thread;

    return-object v0
.end method

.method static synthetic access$2700(Lcom/gen5w/launcher/render/ObdPage;)Z
    .registers 2

    .prologue
    .line 56
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage;->reached:Z

    return v0
.end method

.method static synthetic access$2702(Lcom/gen5w/launcher/render/ObdPage;Z)Z
    .registers 2

    .prologue
    .line 56
    iput-boolean p1, p0, Lcom/gen5w/launcher/render/ObdPage;->reached:Z

    return p1
.end method

.method static synthetic access$2800(Lcom/gen5w/launcher/render/ObdPage;)Ljava/util/Map;
    .registers 2

    .prologue
    .line 56
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->data:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$2802(Lcom/gen5w/launcher/render/ObdPage;Ljava/util/Map;)Ljava/util/Map;
    .registers 2

    .prologue
    .line 56
    iput-object p1, p0, Lcom/gen5w/launcher/render/ObdPage;->data:Ljava/util/Map;

    return-object p1
.end method

.method static synthetic access$2900(Lcom/gen5w/launcher/render/ObdPage;)[Lcom/gen5w/launcher/render/ObdPage$Card;
    .registers 2

    .prologue
    .line 56
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->cards:[Lcom/gen5w/launcher/render/ObdPage$Card;

    return-object v0
.end method

.method static synthetic access$3000(Lcom/gen5w/launcher/render/ObdPage;)Lcom/gen5w/launcher/render/ObdPage$Card;
    .registers 2

    .prologue
    .line 56
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->picker:Lcom/gen5w/launcher/render/ObdPage$Card;

    return-object v0
.end method

.method static synthetic access$302(J)J
    .registers 2

    .prologue
    .line 56
    sput-wide p0, Lcom/gen5w/launcher/render/ObdPage;->doneAt:J

    return-wide p0
.end method

.method static synthetic access$3100(II)Ljava/lang/String;
    .registers 3

    .prologue
    .line 56
    invoke-static {p0, p1}, Lcom/gen5w/launcher/render/ObdPage;->talk(II)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$3200(Lcom/gen5w/launcher/render/ObdPage;)Ljava/lang/Thread;
    .registers 2

    .prologue
    .line 56
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->feeler:Ljava/lang/Thread;

    return-object v0
.end method

.method static synthetic access$3300()I
    .registers 1

    .prologue
    .line 56
    sget v0, Lcom/gen5w/launcher/render/ObdPage;->live:I

    return v0
.end method

.method static synthetic access$3302(I)I
    .registers 1

    .prologue
    .line 56
    sput p0, Lcom/gen5w/launcher/render/ObdPage;->live:I

    return p0
.end method

.method static synthetic access$3400()J
    .registers 2

    .prologue
    .line 56
    sget-wide v0, Lcom/gen5w/launcher/render/ObdPage;->liveAt:J

    return-wide v0
.end method

.method static synthetic access$3402(J)J
    .registers 2

    .prologue
    .line 56
    sput-wide p0, Lcom/gen5w/launcher/render/ObdPage;->liveAt:J

    return-wide p0
.end method

.method static synthetic access$3500()Z
    .registers 1

    .prologue
    .line 56
    sget-boolean v0, Lcom/gen5w/launcher/render/ObdPage;->popup:Z

    return v0
.end method

.method static synthetic access$3600(Lcom/gen5w/launcher/render/ObdPage;)[Ljava/lang/String;
    .registers 2

    .prologue
    .line 56
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->slots:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$3700(Lcom/gen5w/launcher/render/ObdPage;)I
    .registers 2

    .prologue
    .line 56
    iget v0, p0, Lcom/gen5w/launcher/render/ObdPage;->leaf:I

    return v0
.end method

.method static synthetic access$3800()Z
    .registers 1

    .prologue
    .line 56
    sget-boolean v0, Lcom/gen5w/launcher/render/ObdPage;->sure:Z

    return v0
.end method

.method static synthetic access$3900()Ljava/util/List;
    .registers 1

    .prologue
    .line 56
    invoke-static {}, Lcom/gen5w/launcher/render/ObdPage;->seen()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$400()I
    .registers 1

    .prologue
    .line 56
    sget v0, Lcom/gen5w/launcher/render/ObdPage;->asked:I

    return v0
.end method

.method static synthetic access$4000()Z
    .registers 1

    .prologue
    .line 56
    sget-boolean v0, Lcom/gen5w/launcher/render/ObdPage;->clearing:Z

    return v0
.end method

.method static synthetic access$402(I)I
    .registers 1

    .prologue
    .line 56
    sput p0, Lcom/gen5w/launcher/render/ObdPage;->asked:I

    return p0
.end method

.method static synthetic access$4100()I
    .registers 1

    .prologue
    .line 56
    sget v0, Lcom/gen5w/launcher/render/ObdPage;->part:I

    return v0
.end method

.method static synthetic access$4200()[Ljava/lang/String;
    .registers 1

    .prologue
    .line 56
    sget-object v0, Lcom/gen5w/launcher/render/ObdPage;->groups:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$4300()Ljava/util/List;
    .registers 1

    .prologue
    .line 56
    sget-object v0, Lcom/gen5w/launcher/render/ObdPage;->found:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$4400()I
    .registers 1

    .prologue
    .line 56
    sget v0, Lcom/gen5w/launcher/render/ObdPage;->group:I

    return v0
.end method

.method static synthetic access$4500()Z
    .registers 1

    .prologue
    .line 56
    invoke-static {}, Lcom/gen5w/launcher/render/ObdPage;->mayClear()Z

    move-result v0

    return v0
.end method

.method static synthetic access$4600()Z
    .registers 1

    .prologue
    .line 56
    invoke-static {}, Lcom/gen5w/launcher/render/ObdPage;->faults()Z

    move-result v0

    return v0
.end method

.method static synthetic access$4700()Landroid/graphics/Bitmap;
    .registers 1

    .prologue
    .line 56
    sget-object v0, Lcom/gen5w/launcher/render/ObdPage;->car:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method static synthetic access$4702(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .registers 1

    .prologue
    .line 56
    sput-object p0, Lcom/gen5w/launcher/render/ObdPage;->car:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic access$500()Z
    .registers 1

    .prologue
    .line 56
    sget-boolean v0, Lcom/gen5w/launcher/render/ObdPage;->window:Z

    return v0
.end method

.method static synthetic access$502(Z)Z
    .registers 1

    .prologue
    .line 56
    sput-boolean p0, Lcom/gen5w/launcher/render/ObdPage;->window:Z

    return p0
.end method

.method static synthetic access$600()Ljava/lang/ref/WeakReference;
    .registers 1

    .prologue
    .line 56
    sget-object v0, Lcom/gen5w/launcher/render/ObdPage;->last:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static synthetic access$700(Lcom/gen5w/launcher/render/ObdPage;)I
    .registers 2

    .prologue
    .line 56
    iget v0, p0, Lcom/gen5w/launcher/render/ObdPage;->choosing:I

    return v0
.end method

.method static synthetic access$800(Lcom/gen5w/launcher/render/ObdPage;)Z
    .registers 2

    .prologue
    .line 56
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage;->viewing:Z

    return v0
.end method

.method static synthetic access$900(Lcom/gen5w/launcher/render/ObdPage;)V
    .registers 1

    .prologue
    .line 56
    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage;->layer()V

    return-void
.end method

.method static again(Landroid/content/Context;)V
    .registers 3

    .prologue
    .line 961
    const-string v0, "OBD \uc5b4\ub311\ud130\ub97c 5\ubd84 \ub3d9\uc548 \ub2e4\uc2dc \ucc3e\uc544\ubcfc\uac8c\uc694"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 962
    new-instance v0, Lcom/gen5w/launcher/render/ObdPage$9;

    const-string v1, "km-obd-again"

    invoke-direct {v0, v1}, Lcom/gen5w/launcher/render/ObdPage$9;-><init>(Ljava/lang/String;)V

    .line 965
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 966
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 967
    return-void
.end method

.method private aim(I)V
    .registers 5

    .prologue
    const/4 v2, 0x0

    .line 654
    iget v0, p0, Lcom/gen5w/launcher/render/ObdPage;->side:I

    if-ne p1, v0, :cond_6

    .line 660
    :cond_5
    return-void

    .line 655
    :cond_6
    iget v0, p0, Lcom/gen5w/launcher/render/ObdPage;->side:I

    .line 656
    iput p1, p0, Lcom/gen5w/launcher/render/ObdPage;->side:I

    .line 657
    iget v1, p0, Lcom/gen5w/launcher/render/ObdPage;->page:I

    if-eq v0, v1, :cond_11

    invoke-direct {p0, v0, v2}, Lcom/gen5w/launcher/render/ObdPage;->show(IZ)V

    .line 658
    :cond_11
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/gen5w/launcher/render/ObdPage;->show(IZ)V

    .line 659
    iget v0, p0, Lcom/gen5w/launcher/render/ObdPage;->page:I

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->top:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1f
.end method

.method static alarm(Ljava/lang/String;D)I
    .registers 8

    .prologue
    const v0, -0x46dc4

    .line 1100
    const-string v1, "rpm"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    const-wide v2, 0x40b9640000000000L    # 6500.0

    cmpl-double v1, p1, v2

    if-gez v1, :cond_5a

    :cond_14
    const-string v1, "coolant"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    const-wide/high16 v2, 0x405c000000000000L    # 112.0

    cmpl-double v1, p1, v2

    if-gez v1, :cond_5a

    :cond_22
    const-string v1, "atf"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_30

    const-wide/high16 v2, 0x405e000000000000L    # 120.0

    cmpl-double v1, p1, v2

    if-gez v1, :cond_5a

    :cond_30
    const-string v1, "oilT"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_41

    const-wide v2, 0x4060e00000000000L    # 135.0

    cmpl-double v1, p1, v2

    if-gez v1, :cond_5a

    :cond_41
    const-string v1, "motT"

    .line 1101
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_51

    const-string v1, "hsgT"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5e

    :cond_51
    const-wide v2, 0x4062c00000000000L    # 150.0

    cmpl-double v1, p1, v2

    if-ltz v1, :cond_5e

    :cond_5a
    const v0, -0xa5b2

    .line 1103
    :cond_5d
    :goto_5d
    return v0

    .line 1102
    :cond_5e
    const-string v1, "tp"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_73

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x4

    if-ne v1, v2, :cond_73

    invoke-static {p1, p2}, Lcom/gen5w/launcher/render/ObdPage;->low(D)Z

    move-result v1

    if-nez v1, :cond_5d

    :cond_73
    const-string v1, "dtc"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8b

    const-string v1, "door"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8b

    const-string v1, "trunk"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_91

    :cond_8b
    const-wide/16 v2, 0x0

    cmpl-double v1, p1, v2

    if-gtz v1, :cond_5d

    .line 1103
    :cond_91
    const-string v1, "fuel"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9f

    const-wide/high16 v2, 0x4028000000000000L    # 12.0

    cmpg-double v1, p1, v2

    if-ltz v1, :cond_5d

    :cond_9f
    const-string v1, "volt"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b0

    const-wide v2, 0x402799999999999aL    # 11.8

    cmpg-double v1, p1, v2

    if-ltz v1, :cond_5d

    :cond_b0
    const/4 v0, 0x0

    goto :goto_5d
.end method

.method static alarms(Ljava/util/Map;Z)Ljava/util/List;
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;Z)",
            "Ljava/util/List",
            "<[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 1165
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1166
    invoke-static {p0}, Lcom/gen5w/launcher/render/ObdPage;->tyres(Ljava/util/Map;)[D

    move-result-object v4

    .line 1167
    invoke-static {p0, p1}, Lcom/gen5w/launcher/render/ObdPage;->troubled(Ljava/util/Map;Z)Z

    move-result v0

    if-eqz v0, :cond_54

    invoke-static {p0, p1, v4}, Lcom/gen5w/launcher/render/ObdPage;->state(Ljava/util/Map;Z[D)[Ljava/lang/String;

    move-result-object v0

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1179
    :cond_16
    :goto_16
    const/4 v0, 0x4

    new-array v5, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v1, "\uc55e \uc67c\ucabd"

    aput-object v1, v5, v0

    const/4 v0, 0x1

    const-string v1, "\uc55e \uc624\ub978\ucabd"

    aput-object v1, v5, v0

    const/4 v0, 0x2

    const-string v1, "\ub4a4 \uc67c\ucabd"

    aput-object v1, v5, v0

    const/4 v0, 0x3

    const-string v1, "\ub4a4 \uc624\ub978\ucabd"

    aput-object v1, v5, v0

    .line 1180
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 1181
    const/4 v0, 0x0

    .line 1182
    const/4 v1, 0x0

    move v2, v1

    :goto_35
    const/4 v1, 0x4

    if-ge v2, v1, :cond_140

    aget-wide v8, v4, v2

    invoke-static {v8, v9}, Lcom/gen5w/launcher/render/ObdPage;->low(D)Z

    move-result v1

    if-eqz v1, :cond_50

    add-int/lit8 v1, v0, 0x1

    if-lez v0, :cond_13c

    const-string v0, ", "

    :goto_46
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget-object v7, v5, v2

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v0, v1

    :cond_50
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_35

    .line 1169
    :cond_54
    const-string v0, "coolant"

    const-string v1, "\ub0c9\uac01\uc218 \uc628\ub3c4\uac00"

    invoke-static {v3, p0, v0, v1}, Lcom/gen5w/launcher/render/ObdPage;->hot(Ljava/util/List;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 1170
    const-string v0, "oilT"

    const-string v1, "\uc5d4\uc9c4\uc624\uc77c \uc628\ub3c4\uac00"

    invoke-static {v3, p0, v0, v1}, Lcom/gen5w/launcher/render/ObdPage;->hot(Ljava/util/List;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 1171
    const-string v0, "atf"

    const-string v1, "\ubbf8\uc158\uc624\uc77c \uc628\ub3c4\uac00"

    invoke-static {v3, p0, v0, v1}, Lcom/gen5w/launcher/render/ObdPage;->hot(Ljava/util/List;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 1172
    const-string v0, "motT"

    const-string v1, "\ubaa8\ud130 \uc628\ub3c4\uac00"

    invoke-static {v3, p0, v0, v1}, Lcom/gen5w/launcher/render/ObdPage;->hot(Ljava/util/List;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 1173
    const-string v0, "hsgT"

    const-string v1, "\uc2dc\ub3d9 \ubaa8\ud130 \uc628\ub3c4\uac00"

    invoke-static {v3, p0, v0, v1}, Lcom/gen5w/launcher/render/ObdPage;->hot(Ljava/util/List;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 1174
    const-string v0, "dtc"

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->value(Ljava/util/Map;Ljava/lang/String;)D

    move-result-wide v0

    const-string v2, "volt"

    invoke-static {p0, v2}, Lcom/gen5w/launcher/render/ObdPage;->value(Ljava/util/Map;Ljava/lang/String;)D

    move-result-wide v6

    const-string v2, "fuel"

    invoke-static {p0, v2}, Lcom/gen5w/launcher/render/ObdPage;->value(Ljava/util/Map;Ljava/lang/String;)D

    move-result-wide v8

    .line 1175
    const-wide/16 v10, 0x0

    cmpl-double v2, v0, v10

    if-gtz v2, :cond_a1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v5, 0x0

    const-string v10, "k.mil"

    aput-object v10, v2, v5

    invoke-static {p0, v2}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v10

    const-wide/16 v12, 0x0

    cmpl-double v2, v10, v12

    if-lez v2, :cond_cf

    :cond_a1
    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/String;

    const/4 v5, 0x0

    const-string v10, "2"

    aput-object v10, v2, v5

    const/4 v5, 0x1

    const-wide/16 v10, 0x0

    cmpl-double v10, v0, v10

    if-lez v10, :cond_139

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "\uace0\uc7a5\ucf54\ub4dc\uac00 "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    double-to-int v0, v0

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uac1c \uc788\uc5b4\uc694"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_ca
    aput-object v0, v2, v5

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1176
    :cond_cf
    const-string v0, "volt"

    invoke-static {v0, v6, v7}, Lcom/gen5w/launcher/render/ObdPage;->alarm(Ljava/lang/String;D)I

    move-result v0

    if-eqz v0, :cond_103

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "2"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "12V \ubc30\ud130\ub9ac \uc804\uc555\uc774 \ub0ae\uc544\uc694 ("

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v5, 0x1

    invoke-static {v6, v7, v5}, Lcom/gen5w/launcher/render/ObdPage;->text(DI)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " V)"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1177
    :cond_103
    const-string v0, "fuel"

    invoke-static {v0, v8, v9}, Lcom/gen5w/launcher/render/ObdPage;->alarm(Ljava/lang/String;D)I

    move-result v0

    if-eqz v0, :cond_16

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "2"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\uc5f0\ub8cc\uac00 \uc5bc\ub9c8 \ub0a8\uc9c0 \uc54a\uc558\uc5b4\uc694 ("

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v5, 0x0

    invoke-static {v8, v9, v5}, Lcom/gen5w/launcher/render/ObdPage;->text(DI)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " %)"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_16

    .line 1175
    :cond_139
    const-string v0, "\uc5d4\uc9c4 \uacbd\uace0\ub4f1\uc774 \ucf1c\uc838 \uc788\uc5b4\uc694"

    goto :goto_ca

    .line 1182
    :cond_13c
    const-string v0, ""

    goto/16 :goto_46

    .line 1183
    :cond_140
    if-lez v0, :cond_17f

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v4, "2"

    aput-object v4, v1, v2

    const/4 v2, 0x1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v5, 0x2

    if-le v0, v5, :cond_180

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\ud0c0\uc774\uc5b4 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "\uac1c"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_16c
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " \uacf5\uae30\uc555\uc774 \ub0ae\uc544\uc694"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v2

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1184
    :cond_17f
    return-object v3

    .line 1183
    :cond_180
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_16c
.end method

.method private static all(Ljava/io/InputStream;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 461
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 462
    const/16 v1, 0x1000

    new-array v1, v1, [B

    .line 463
    :goto_9
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v2

    const v3, 0x8000

    if-ge v2, v3, :cond_1d

    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_1d

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_9

    .line 464
    :cond_1d
    const-string v1, "UTF-8"

    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static atHome()Z
    .registers 2

    .prologue
    const/4 v0, 0x1

    .line 621
    sget v1, Lcom/gen5w/launcher/render/ObdPage;->shown:I

    if-ne v1, v0, :cond_6

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x0

    goto :goto_5
.end method

.method private begin()Z
    .registers 2

    .prologue
    .line 642
    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage;->gather()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 v0, 0x0

    .line 644
    :goto_7
    return v0

    .line 643
    :cond_8
    iget v0, p0, Lcom/gen5w/launcher/render/ObdPage;->page:I

    iput v0, p0, Lcom/gen5w/launcher/render/ObdPage;->side:I

    .line 644
    const/4 v0, 0x1

    goto :goto_7
.end method

.method static blocks(D)I
    .registers 6

    .prologue
    .line 1161
    cmpl-double v0, p0, p0

    if-nez v0, :cond_d

    const-wide v0, 0x3f747ae147ae147bL    # 0.005

    cmpg-double v0, p0, v0

    if-gez v0, :cond_f

    :cond_d
    const/4 v0, 0x0

    :goto_e
    return v0

    :cond_f
    const/4 v0, 0x1

    const/16 v1, 0xa

    const-wide/high16 v2, 0x4034000000000000L    # 20.0

    mul-double/2addr v2, p0

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-int v2, v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_e
.end method

.method private static check()V
    .registers 1

    .prologue
    .line 345
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->check(Z)V

    return-void
.end method

.method private static declared-synchronized check(Z)V
    .registers 4

    .prologue
    const/4 v2, 0x1

    .line 353
    const-class v1, Lcom/gen5w/launcher/render/ObdPage;

    monitor-enter v1

    const/4 v0, -0x1

    :try_start_5
    sput v0, Lcom/gen5w/launcher/render/ObdPage;->asked:I

    .line 354
    const/4 v0, 0x0

    sput-boolean v0, Lcom/gen5w/launcher/render/ObdPage;->sure:Z

    .line 355
    sget v0, Lcom/gen5w/launcher/render/ObdPage;->phase:I
    :try_end_c
    .catchall {:try_start_5 .. :try_end_c} :catchall_2d

    if-ne v0, v2, :cond_10

    .line 379
    :goto_e
    monitor-exit v1

    return-void

    .line 356
    :cond_10
    :try_start_10
    sput-boolean p0, Lcom/gen5w/launcher/render/ObdPage;->clearing:Z

    .line 357
    const/4 v0, 0x1

    sput v0, Lcom/gen5w/launcher/render/ObdPage;->phase:I

    .line 358
    const/4 v0, 0x1

    sput v0, Lcom/gen5w/launcher/render/ObdPage;->part:I

    .line 359
    if-eqz p0, :cond_30

    const-string v0, "\uace0\uc7a5\ucf54\ub4dc \uc9c0\uc6b0\uae30\ub97c \uc2dc\uc791\ud558\ub294 \uc911"

    :goto_1c
    sput-object v0, Lcom/gen5w/launcher/render/ObdPage;->words:Ljava/lang/String;

    .line 360
    new-instance v0, Lcom/gen5w/launcher/render/ObdPage$1;

    const-string v2, "km-obd-check"

    invoke-direct {v0, v2, p0}, Lcom/gen5w/launcher/render/ObdPage$1;-><init>(Ljava/lang/String;Z)V

    .line 377
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 378
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_2c
    .catchall {:try_start_10 .. :try_end_2c} :catchall_2d

    goto :goto_e

    .line 353
    :catchall_2d
    move-exception v0

    monitor-exit v1

    throw v0

    .line 359
    :cond_30
    :try_start_30
    const-string v0, "\uc810\uac80\uc744 \uc2dc\uc791\ud558\ub294 \uc911"
    :try_end_32
    .catchall {:try_start_30 .. :try_end_32} :catchall_2d

    goto :goto_1c
.end method

.method private checking()Z
    .registers 2

    .prologue
    .line 303
    sget-boolean v0, Lcom/gen5w/launcher/render/ObdPage;->window:Z

    if-eqz v0, :cond_e

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage;->obd:Z

    if-nez v0, :cond_c

    sget-boolean v0, Lcom/gen5w/launcher/render/ObdPage;->popup:Z

    if-eqz v0, :cond_e

    :cond_c
    const/4 v0, 0x1

    :goto_d
    return v0

    :cond_e
    const/4 v0, 0x0

    goto :goto_d
.end method

.method private choose(Ljava/lang/String;)V
    .registers 6

    .prologue
    .line 248
    const-string v0, "none"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_24

    const/4 v0, 0x0

    :goto_9
    const/16 v1, 0x10

    if-ge v0, v1, :cond_24

    iget-object v1, p0, Lcom/gen5w/launcher/render/ObdPage;->slots:[Ljava/lang/String;

    aget-object v1, v1, v0

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_21

    iget-object v1, p0, Lcom/gen5w/launcher/render/ObdPage;->slots:[Ljava/lang/String;

    iget-object v2, p0, Lcom/gen5w/launcher/render/ObdPage;->slots:[Ljava/lang/String;

    iget v3, p0, Lcom/gen5w/launcher/render/ObdPage;->choosing:I

    aget-object v2, v2, v3

    aput-object v2, v1, v0

    :cond_21
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    .line 249
    :cond_24
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->slots:[Ljava/lang/String;

    iget v1, p0, Lcom/gen5w/launcher/render/ObdPage;->choosing:I

    aput-object p1, v0, v1

    .line 250
    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage;->save()V

    .line 251
    return-void
.end method

.method private closeCheck()V
    .registers 2

    .prologue
    .line 405
    const/4 v0, 0x0

    sput-boolean v0, Lcom/gen5w/launcher/render/ObdPage;->sure:Z

    sput-boolean v0, Lcom/gen5w/launcher/render/ObdPage;->popup:Z

    sput-boolean v0, Lcom/gen5w/launcher/render/ObdPage;->window:Z

    .line 406
    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage;->layer()V

    .line 407
    return-void
.end method

.method static drive(Landroid/content/Context;Z)V
    .registers 5

    .prologue
    const/4 v0, 0x0

    .line 1134
    const-string v1, "km_center_ring"

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "obd_wheels"

    if-eqz p1, :cond_10

    const/4 v0, 0x1

    :cond_10
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1135
    sget-object v0, Lcom/gen5w/launcher/render/ObdPage;->last:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gen5w/launcher/render/ObdPage;

    .line 1136
    if-eqz v0, :cond_24

    invoke-direct {v0}, Lcom/gen5w/launcher/render/ObdPage;->layer()V

    .line 1137
    :cond_24
    return-void
.end method

.method static drive(Landroid/content/Context;)Z
    .registers 5

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 1131
    const-string v2, "km_center_ring"

    invoke-virtual {p0, v2, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "obd_wheels"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    if-ne v2, v0, :cond_11

    :goto_10
    return v0

    :cond_11
    move v0, v1

    goto :goto_10
.end method

.method private static faults()Z
    .registers 6

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 476
    sget-object v0, Lcom/gen5w/launcher/render/ObdPage;->found:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_8
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_34

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    const-string v4, "1"

    aget-object v5, v0, v2

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8

    aget-object v4, v0, v1

    const-string v5, "\uace0\uc7a5\ucf54\ub4dc"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_32

    aget-object v0, v0, v1

    const-string v4, "\uc5d4\uc9c4 \uacbd\uace0\ub4f1"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    :cond_32
    move v0, v1

    .line 477
    :goto_33
    return v0

    :cond_34
    move v0, v2

    goto :goto_33
.end method

.method private declared-synchronized feel(Z)V
    .registers 4

    .prologue
    .line 1226
    monitor-enter p0

    if-nez p1, :cond_c

    .line 1227
    const/4 v0, 0x0

    :try_start_4
    iput-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->feeler:Ljava/lang/Thread;

    .line 1228
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/gen5w/launcher/render/ObdPage;->liveAt:J
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_25

    .line 1259
    :cond_a
    :goto_a
    monitor-exit p0

    return-void

    .line 1231
    :cond_c
    :try_start_c
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->feeler:Ljava/lang/Thread;

    if-nez v0, :cond_a

    .line 1232
    new-instance v0, Lcom/gen5w/launcher/render/ObdPage$10;

    const-string v1, "km-gear"

    invoke-direct {v0, p0, v1}, Lcom/gen5w/launcher/render/ObdPage$10;-><init>(Lcom/gen5w/launcher/render/ObdPage;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->feeler:Ljava/lang/Thread;

    .line 1257
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->feeler:Ljava/lang/Thread;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 1258
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->feeler:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_24
    .catchall {:try_start_c .. :try_end_24} :catchall_25

    goto :goto_a

    .line 1226
    :catchall_25
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method static fetch()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 954
    const v0, 0xbacc

    const/16 v1, 0x320

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/ObdPage;->talk(II)Ljava/lang/String;

    move-result-object v0

    .line 955
    if-nez v0, :cond_d

    const/4 v0, 0x0

    :goto_c
    return-object v0

    :cond_d
    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->parse(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    goto :goto_c
.end method

.method private finish(I)V
    .registers 10

    .prologue
    const/4 v4, 0x4

    const/4 v5, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 712
    sput p1, Lcom/gen5w/launcher/render/ObdPage;->shown:I

    iput p1, p0, Lcom/gen5w/launcher/render/ObdPage;->side:I

    iput p1, p0, Lcom/gen5w/launcher/render/ObdPage;->page:I

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmGuide;->page(Ljava/lang/String;)V

    .line 713
    const/4 v0, 0x2

    if-ne p1, v0, :cond_43

    move v0, v1

    :goto_e
    iput-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage;->obd:Z

    .line 714
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage;->obd:Z

    if-eqz v0, :cond_45

    sput-boolean v2, Lcom/gen5w/launcher/render/ObdPage;->popup:Z

    .line 715
    :goto_16
    sput-boolean v1, Lcom/gen5w/launcher/render/ObdPage;->started:Z

    .line 716
    const-wide/16 v6, 0x0

    sput-wide v6, Lcom/gen5w/launcher/render/ObdPage;->openAt:J

    .line 717
    iput v5, p0, Lcom/gen5w/launcher/render/ObdPage;->at:F

    .line 718
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->home:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_24
    :goto_24
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4a

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 719
    invoke-virtual {v0, v5}, Landroid/view/View;->setTranslationX(F)V

    .line 720
    if-ne p1, v1, :cond_48

    move v3, v2

    :goto_36
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 721
    instance-of v3, v0, Lcom/gen5w/launcher/render/Columns$Column;

    if-eqz v3, :cond_24

    check-cast v0, Lcom/gen5w/launcher/render/Columns$Column;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/Columns$Column;->settled()V

    goto :goto_24

    :cond_43
    move v0, v2

    .line 713
    goto :goto_e

    .line 714
    :cond_45
    iput-boolean v2, p0, Lcom/gen5w/launcher/render/ObdPage;->viewing:Z

    goto :goto_16

    :cond_48
    move v3, v4

    .line 720
    goto :goto_36

    .line 723
    :cond_4a
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->top:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_50
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_68

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 724
    invoke-virtual {v0, v5}, Landroid/view/View;->setTranslationX(F)V

    .line 725
    if-nez p1, :cond_66

    move v3, v4

    :goto_62
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_50

    :cond_66
    move v3, v2

    goto :goto_62

    .line 727
    :cond_68
    iget-object v3, p0, Lcom/gen5w/launcher/render/ObdPage;->cards:[Lcom/gen5w/launcher/render/ObdPage$Card;

    array-length v4, v3

    move v0, v2

    :goto_6c
    if-ge v0, v4, :cond_76

    aget-object v6, v3, v0

    .line 728
    invoke-virtual {v6, v5}, Lcom/gen5w/launcher/render/ObdPage$Card;->setTranslationX(F)V

    .line 727
    add-int/lit8 v0, v0, 0x1

    goto :goto_6c

    .line 730
    :cond_76
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->front:Lcom/gen5w/launcher/render/FrontPage;

    if-eqz v0, :cond_8a

    .line 731
    iget-object v3, p0, Lcom/gen5w/launcher/render/ObdPage;->front:Lcom/gen5w/launcher/render/FrontPage;

    if-nez p1, :cond_b4

    move v0, v5

    :goto_7f
    invoke-virtual {v3, v0}, Lcom/gen5w/launcher/render/FrontPage;->setTranslationX(F)V

    .line 732
    iget-object v3, p0, Lcom/gen5w/launcher/render/ObdPage;->front:Lcom/gen5w/launcher/render/FrontPage;

    if-nez p1, :cond_bb

    move v0, v1

    :goto_87
    invoke-virtual {v3, v0}, Lcom/gen5w/launcher/render/FrontPage;->seen(Z)V

    .line 734
    :cond_8a
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage;->obd:Z

    if-eqz v0, :cond_a6

    sget-boolean v0, Lcom/gen5w/launcher/render/ObdPage;->window:Z

    if-eqz v0, :cond_a6

    sget v0, Lcom/gen5w/launcher/render/ObdPage;->phase:I

    if-le v0, v1, :cond_a6

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    sget-wide v6, Lcom/gen5w/launcher/render/ObdPage;->doneAt:J

    sub-long/2addr v4, v6

    const-wide/32 v6, 0x1b7740

    cmp-long v0, v4, v6

    if-lez v0, :cond_a6

    sput-boolean v2, Lcom/gen5w/launcher/render/ObdPage;->window:Z

    .line 735
    :cond_a6
    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage;->layer()V

    .line 736
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage;->obd:Z

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->read(Z)V

    .line 737
    if-ne p1, v1, :cond_b3

    invoke-static {}, Lcom/gen5w/launcher/render/MapCard;->pageTurned()V

    .line 738
    :cond_b3
    return-void

    .line 731
    :cond_b4
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/ObdPage;->getWidth()I

    move-result v0

    neg-int v0, v0

    int-to-float v0, v0

    goto :goto_7f

    :cond_bb
    move v0, v2

    .line 732
    goto :goto_87
.end method

.method private static follow(Z)[Ljava/lang/String;
    .registers 16

    .prologue
    .line 416
    if-eqz p0, :cond_1b

    const v0, 0xbad1

    :goto_5
    const/16 v1, 0x7530

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/ObdPage;->talk(II)Ljava/lang/String;

    move-result-object v1

    .line 417
    if-nez v1, :cond_1f

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "3"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "OBD \uc571\uc5d0 \uc5f0\uacb0\ud558\uc9c0 \ubabb\ud588\uc5b4\uc694. MQ4 OBD Widget\uc774 \uc124\uce58\ub418\uc5b4 \uc788\ub294\uc9c0 \ud655\uc778\ud574 \uc8fc\uc138\uc694."

    aput-object v2, v0, v1

    .line 457
    :goto_1a
    return-object v0

    .line 416
    :cond_1b
    const v0, 0xbacf

    goto :goto_5

    .line 418
    :cond_1f
    if-eqz p0, :cond_37

    const-string v0, "\uc774\ubbf8 \uc9c4\ud589"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_37

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "3"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "\ub2e4\ub978 \uc810\uac80\uc774 \uc9c4\ud589 \uc911\uc774\ub77c \uc9c0\uc6b0\uc9c0 \uc54a\uc558\uc5b4\uc694. \uc7a0\uc2dc \ub4a4 \ub2e4\uc2dc \ud574 \uc8fc\uc138\uc694."

    aput-object v2, v0, v1

    goto :goto_1a

    .line 419
    :cond_37
    const-string v0, "\uc2dc\uc791\ud588\uc2b5\ub2c8\ub2e4"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5f

    const-string v0, "\uc774\ubbf8 \uc9c4\ud589"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5f

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "3"

    aput-object v3, v0, v2

    const/4 v2, 0x1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const/16 v3, 0xa

    const/16 v4, 0x20

    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v2

    goto :goto_1a

    .line 420
    :cond_5f
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    move-wide v0, v2

    .line 421
    :goto_64
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v2

    const-wide/32 v6, 0x75300

    cmp-long v4, v4, v6

    if-gez v4, :cond_1c7

    .line 422
    const/4 v4, 0x0

    .line 424
    :try_start_71
    new-instance v5, Ljava/io/FileInputStream;

    sget-object v6, Lcom/gen5w/launcher/render/ObdPage;->checkFile:Ljava/io/File;

    invoke-direct {v5, v6}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_78
    .catch Ljava/lang/Throwable; {:try_start_71 .. :try_end_78} :catch_ba

    .line 425
    :try_start_78
    invoke-static {v5}, Lcom/gen5w/launcher/render/ObdPage;->all(Ljava/io/InputStream;)Ljava/lang/String;
    :try_end_7b
    .catchall {:try_start_78 .. :try_end_7b} :catchall_b5

    move-result-object v4

    :try_start_7c
    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V
    :try_end_7f
    .catch Ljava/lang/Throwable; {:try_start_7c .. :try_end_7f} :catch_ba

    move-object v6, v4

    .line 429
    :goto_80
    if-eqz v6, :cond_bd

    const-string v4, "state="

    invoke-virtual {v6, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_bd

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 431
    :cond_8e
    if-eqz v6, :cond_1c0

    .line 432
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 433
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 434
    const/4 v5, 0x0

    .line 435
    const-string v4, ""

    .line 436
    const-string v9, "\n"

    invoke-virtual {v6, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    array-length v10, v9

    const/4 v6, 0x0

    :goto_a5
    if-ge v6, v10, :cond_16a

    aget-object v11, v9, v6

    .line 437
    const-string v12, "state=done"

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_d7

    const/4 v5, 0x1

    .line 436
    :cond_b2
    :goto_b2
    add-int/lit8 v6, v6, 0x1

    goto :goto_a5

    .line 425
    :catchall_b5
    move-exception v6

    :try_start_b6
    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V

    throw v6
    :try_end_ba
    .catch Ljava/lang/Throwable; {:try_start_b6 .. :try_end_ba} :catch_ba

    .line 426
    :catch_ba
    move-exception v5

    move-object v6, v4

    goto :goto_80

    .line 430
    :cond_bd
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v0

    const-wide/16 v8, 0x1f40

    cmp-long v4, v4, v8

    if-lez v4, :cond_8e

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "3"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "\uc774 \ucc3d\uc744 \uc4f0\ub824\uba74 MQ4 OBD Widget\uc744 1.6.4 \uc774\uc0c1\uc73c\ub85c \uc62c\ub824 \uc8fc\uc138\uc694."

    aput-object v2, v0, v1

    goto/16 :goto_1a

    .line 438
    :cond_d7
    const-string v12, "pct="

    invoke-virtual {v11, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_f7

    :try_start_df
    sget v12, Lcom/gen5w/launcher/render/ObdPage;->part:I

    const/4 v13, 0x4

    invoke-virtual {v11, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11

    invoke-static {v12, v11}, Ljava/lang/Math;->max(II)I

    move-result v11

    sput v11, Lcom/gen5w/launcher/render/ObdPage;->part:I
    :try_end_f4
    .catch Ljava/lang/NumberFormatException; {:try_start_df .. :try_end_f4} :catch_f5

    goto :goto_b2

    :catch_f5
    move-exception v11

    goto :goto_b2

    .line 439
    :cond_f7
    const-string v12, "step="

    invoke-virtual {v11, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_107

    const/4 v12, 0x5

    invoke-virtual {v11, v12}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v11

    sput-object v11, Lcom/gen5w/launcher/render/ObdPage;->words:Ljava/lang/String;

    goto :goto_b2

    .line 440
    :cond_107
    const-string v12, "head="

    invoke-virtual {v11, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_115

    const/4 v4, 0x5

    invoke-virtual {v11, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_b2

    .line 441
    :cond_115
    const-string v12, "group\t"

    invoke-virtual {v11, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_126

    const/4 v12, 0x6

    invoke-virtual {v11, v12}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v8, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b2

    .line 442
    :cond_126
    const-string v12, "item\t"

    invoke-virtual {v11, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_b2

    .line 443
    const-string v12, "\t"

    invoke-virtual {v11, v12}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v11

    .line 444
    array-length v12, v11

    const/4 v13, 0x5

    if-ne v12, v13, :cond_b2

    const/4 v12, 0x5

    new-array v12, v12, [Ljava/lang/String;

    const/4 v13, 0x0

    const/4 v14, 0x1

    aget-object v14, v11, v14

    aput-object v14, v12, v13

    const/4 v13, 0x1

    const/4 v14, 0x2

    aget-object v14, v11, v14

    aput-object v14, v12, v13

    const/4 v13, 0x2

    const/4 v14, 0x3

    aget-object v14, v11, v14

    aput-object v14, v12, v13

    const/4 v13, 0x3

    const/4 v14, 0x4

    aget-object v11, v11, v14

    aput-object v11, v12, v13

    const/4 v11, 0x4

    const/4 v13, 0x0

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v14

    add-int/lit8 v14, v14, -0x1

    invoke-static {v13, v14}, Ljava/lang/Math;->max(II)I

    move-result v13

    invoke-static {v13}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v13

    aput-object v13, v12, v11

    invoke-interface {v7, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_b2

    .line 447
    :cond_16a
    if-eqz v5, :cond_1c0

    .line 448
    sput-object v7, Lcom/gen5w/launcher/render/ObdPage;->found:Ljava/util/List;

    .line 449
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    invoke-interface {v8, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    sput-object v0, Lcom/gen5w/launcher/render/ObdPage;->groups:[Ljava/lang/String;

    .line 450
    const/4 v0, 0x0

    sput v0, Lcom/gen5w/launcher/render/ObdPage;->group:I

    .line 451
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v1, v0

    :goto_183
    if-ltz v1, :cond_1a9

    const-string v2, "1"

    invoke-interface {v7, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    const/4 v3, 0x0

    aget-object v0, v0, v3

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a5

    invoke-interface {v7, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    const/4 v2, 0x4

    aget-object v0, v0, v2

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/gen5w/launcher/render/ObdPage;->group:I

    :cond_1a5
    add-int/lit8 v0, v1, -0x1

    move v1, v0

    goto :goto_183

    .line 452
    :cond_1a9
    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1bd

    const-string v0, "3"

    :goto_1b5
    aput-object v0, v1, v2

    const/4 v0, 0x1

    aput-object v4, v1, v0

    move-object v0, v1

    goto/16 :goto_1a

    :cond_1bd
    const-string v0, "2"

    goto :goto_1b5

    .line 455
    :cond_1c0
    const-wide/16 v4, 0x258

    invoke-static {v4, v5}, Landroid/os/SystemClock;->sleep(J)V

    goto/16 :goto_64

    .line 457
    :cond_1c7
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "3"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "\uc810\uac80\uc774 \ub108\ubb34 \uc624\ub798 \uac78\ub824\uc694. \uc7a0\uc2dc \ub4a4 \ub2e4\uc2dc \ud574 \uc8fc\uc138\uc694."

    aput-object v2, v0, v1

    goto/16 :goto_1a
.end method

.method static fromMenu()V
    .registers 5

    .prologue
    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 392
    sget-object v0, Lcom/gen5w/launcher/render/ObdPage;->last:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gen5w/launcher/render/ObdPage;

    .line 393
    if-eqz v0, :cond_26

    iget-object v1, v0, Lcom/gen5w/launcher/render/ObdPage;->glide:Landroid/animation/ValueAnimator;

    if-nez v1, :cond_26

    iget-boolean v1, v0, Lcom/gen5w/launcher/render/ObdPage;->dragging:Z

    if-nez v1, :cond_26

    iget-boolean v1, v0, Lcom/gen5w/launcher/render/ObdPage;->sliding:Z

    if-nez v1, :cond_26

    invoke-direct {v0}, Lcom/gen5w/launcher/render/ObdPage;->checking()Z

    move-result v1

    if-eqz v1, :cond_27

    iget v1, v0, Lcom/gen5w/launcher/render/ObdPage;->choosing:I

    if-gez v1, :cond_27

    iget-boolean v1, v0, Lcom/gen5w/launcher/render/ObdPage;->viewing:Z

    if-nez v1, :cond_27

    .line 402
    :cond_26
    :goto_26
    return-void

    .line 394
    :cond_27
    const/4 v1, -0x1

    iput v1, v0, Lcom/gen5w/launcher/render/ObdPage;->choosing:I

    .line 395
    iput-boolean v3, v0, Lcom/gen5w/launcher/render/ObdPage;->viewing:Z

    .line 396
    sput-boolean v3, Lcom/gen5w/launcher/render/ObdPage;->sure:Z

    .line 397
    sget-boolean v1, Lcom/gen5w/launcher/render/ObdPage;->window:Z

    if-eqz v1, :cond_48

    sget v1, Lcom/gen5w/launcher/render/ObdPage;->phase:I

    if-le v1, v2, :cond_48

    move v1, v2

    .line 398
    :goto_37
    sput-boolean v2, Lcom/gen5w/launcher/render/ObdPage;->window:Z

    .line 399
    iget-boolean v4, v0, Lcom/gen5w/launcher/render/ObdPage;->obd:Z

    if-nez v4, :cond_4a

    :goto_3d
    sput-boolean v2, Lcom/gen5w/launcher/render/ObdPage;->popup:Z

    .line 400
    if-nez v1, :cond_44

    invoke-static {}, Lcom/gen5w/launcher/render/ObdPage;->check()V

    .line 401
    :cond_44
    invoke-direct {v0}, Lcom/gen5w/launcher/render/ObdPage;->layer()V

    goto :goto_26

    :cond_48
    move v1, v3

    .line 397
    goto :goto_37

    :cond_4a
    move v2, v3

    .line 399
    goto :goto_3d
.end method

.method private gather()Z
    .registers 8

    .prologue
    const/4 v3, 0x1

    const/4 v1, 0x0

    .line 625
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/ObdPage;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_10

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/ObdPage;->getWidth()I

    move-result v0

    if-gtz v0, :cond_11

    .line 638
    :cond_10
    :goto_10
    return v1

    .line 626
    :cond_11
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/ObdPage;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 627
    iget v2, p0, Lcom/gen5w/launcher/render/ObdPage;->page:I

    if-eq v2, v3, :cond_23

    iget-object v2, p0, Lcom/gen5w/launcher/render/ObdPage;->home:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_8c

    .line 628
    :cond_23
    iget-object v2, p0, Lcom/gen5w/launcher/render/ObdPage;->home:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 629
    iget-object v2, p0, Lcom/gen5w/launcher/render/ObdPage;->top:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    move v2, v1

    .line 630
    :goto_2e
    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v1

    if-ge v2, v1, :cond_8c

    .line 631
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 632
    instance-of v4, v1, Lcom/gen5w/launcher/render/FrontPage;

    if-eqz v4, :cond_44

    check-cast v1, Lcom/gen5w/launcher/render/FrontPage;

    iput-object v1, p0, Lcom/gen5w/launcher/render/ObdPage;->front:Lcom/gen5w/launcher/render/FrontPage;

    .line 630
    :cond_40
    :goto_40
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_2e

    .line 633
    :cond_44
    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-nez v4, :cond_40

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v4

    if-lez v4, :cond_40

    .line 634
    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x42200000    # 40.0f

    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage;->s()F

    move-result v6

    mul-float/2addr v5, v6

    cmpl-float v4, v4, v5

    if-ltz v4, :cond_76

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x43960000    # 300.0f

    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage;->s()F

    move-result v6

    mul-float/2addr v5, v6

    cmpl-float v4, v4, v5

    if-lez v4, :cond_76

    iget-object v4, p0, Lcom/gen5w/launcher/render/ObdPage;->home:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_40

    .line 635
    :cond_76
    invoke-virtual {v1}, Landroid/view/View;->getBottom()I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x42900000    # 72.0f

    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage;->s()F

    move-result v6

    mul-float/2addr v5, v6

    cmpg-float v4, v4, v5

    if-gtz v4, :cond_40

    iget-object v4, p0, Lcom/gen5w/launcher/render/ObdPage;->top:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_40

    :cond_8c
    move v1, v3

    .line 638
    goto :goto_10
.end method

.method static gear(Ljava/util/Map;J)I
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;J)I"
        }
    .end annotation

    .prologue
    const-wide/16 v10, 0x0

    const/4 v3, 0x3

    const/4 v1, -0x1

    const/4 v5, 0x0

    const/4 v4, 0x1

    .line 1205
    sget-wide v6, Lcom/gen5w/launcher/render/ObdPage;->liveAt:J

    cmp-long v0, v6, v10

    if-eqz v0, :cond_29

    sget-wide v6, Lcom/gen5w/launcher/render/ObdPage;->liveAt:J

    sub-long v6, p1, v6

    const-wide/16 v8, 0xbb8

    cmp-long v0, v6, v8

    if-gez v0, :cond_29

    sget v0, Lcom/gen5w/launcher/render/ObdPage;->live:I

    .line 1206
    :goto_18
    const-string v2, "1"

    const-string v6, "parked"

    invoke-interface {p0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2d

    if-lez v0, :cond_2b

    .line 1217
    :cond_28
    :goto_28
    return v0

    :cond_29
    move v0, v1

    .line 1205
    goto :goto_18

    :cond_2b
    move v0, v1

    .line 1206
    goto :goto_28

    .line 1207
    :cond_2d
    if-gez v0, :cond_28

    .line 1208
    const-string v0, "obdLever"

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 1209
    if-eqz v0, :cond_3f

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-eq v2, v4, :cond_62

    :cond_3f
    move v2, v1

    .line 1210
    :goto_40
    const-string v0, "pgsP"

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->yes(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5c

    const-string v0, "park"

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->yes(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_74

    :cond_5c
    move v0, v5

    .line 1211
    :goto_5d
    if-ltz v0, :cond_96

    .line 1212
    sput-wide v10, Lcom/gen5w/launcher/render/ObdPage;->driveSince:J

    goto :goto_28

    .line 1209
    :cond_62
    const-string v2, "M"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6c

    move v2, v3

    goto :goto_40

    :cond_6c
    const-string v2, "PRND"

    invoke-virtual {v2, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    move v2, v0

    goto :goto_40

    .line 1210
    :cond_74
    const-string v0, "pgsR"

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->yes(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_84

    move v0, v4

    goto :goto_5d

    :cond_84
    const-string v0, "pgsN"

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->yes(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_94

    const/4 v0, 0x2

    goto :goto_5d

    :cond_94
    move v0, v1

    goto :goto_5d

    .line 1215
    :cond_96
    new-array v0, v4, [Ljava/lang/String;

    const-string v1, "pgsP"

    aput-object v1, v0, v5

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    new-array v6, v4, [Ljava/lang/String;

    const-string v7, "pgsP"

    aput-object v7, v6, v5

    invoke-static {p0, v6}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v6

    cmpl-double v0, v0, v6

    if-eqz v0, :cond_d7

    new-array v0, v4, [Ljava/lang/String;

    const-string v1, "park"

    aput-object v1, v0, v5

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    new-array v4, v4, [Ljava/lang/String;

    const-string v6, "park"

    aput-object v6, v4, v5

    invoke-static {p0, v4}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v4

    cmpl-double v0, v0, v4

    if-eqz v0, :cond_d7

    const-string v0, "false"

    const-string v1, "pgsP"

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d7

    move v0, v2

    goto/16 :goto_28

    .line 1216
    :cond_d7
    sget-wide v0, Lcom/gen5w/launcher/render/ObdPage;->driveSince:J

    cmp-long v0, v0, v10

    if-nez v0, :cond_df

    sput-wide p1, Lcom/gen5w/launcher/render/ObdPage;->driveSince:J

    .line 1217
    :cond_df
    if-ltz v2, :cond_f0

    if-eq v2, v3, :cond_f0

    sget-wide v0, Lcom/gen5w/launcher/render/ObdPage;->driveSince:J

    sub-long v0, p1, v0

    const-wide/16 v4, 0x3a98

    cmp-long v0, v0, v4

    if-lez v0, :cond_f0

    :goto_ed
    move v0, v2

    goto/16 :goto_28

    :cond_f0
    move v2, v3

    goto :goto_ed
.end method

.method private hand(Landroid/view/MotionEvent;)V
    .registers 15

    .prologue
    .line 857
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/ObdPage;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-nez v0, :cond_9

    .line 874
    :cond_8
    :goto_8
    return-void

    .line 858
    :cond_9
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/ObdPage;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Landroid/view/ViewGroup;

    .line 859
    iget v0, p0, Lcom/gen5w/launcher/render/ObdPage;->downX:F

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/ObdPage;->getLeft()I

    move-result v1

    int-to-float v1, v1

    add-float v10, v0, v1

    iget v0, p0, Lcom/gen5w/launcher/render/ObdPage;->downY:F

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/ObdPage;->getTop()I

    move-result v1

    int-to-float v1, v1

    add-float v11, v0, v1

    .line 860
    invoke-virtual {v8}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v9, v0

    :goto_29
    if-ltz v9, :cond_8

    .line 861
    invoke-virtual {v8, v9}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v12

    .line 862
    invoke-virtual {v12}, Landroid/view/View;->getLeft()I

    move-result v0

    int-to-float v0, v0

    sub-float v0, v10, v0

    invoke-virtual {v12}, Landroid/view/View;->getTranslationX()F

    move-result v1

    sub-float v5, v0, v1

    invoke-virtual {v12}, Landroid/view/View;->getTop()I

    move-result v0

    int-to-float v0, v0

    sub-float v0, v11, v0

    invoke-virtual {v12}, Landroid/view/View;->getTranslationY()F

    move-result v1

    sub-float v6, v0, v1

    .line 863
    if-eq v12, p0, :cond_6d

    invoke-virtual {v12}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_6d

    const/4 v0, 0x0

    cmpg-float v0, v5, v0

    if-ltz v0, :cond_6d

    const/4 v0, 0x0

    cmpg-float v0, v6, v0

    if-ltz v0, :cond_6d

    invoke-virtual {v12}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, v5, v0

    if-gez v0, :cond_6d

    invoke-virtual {v12}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, v6, v0

    if-ltz v0, :cond_71

    .line 860
    :cond_6d
    add-int/lit8 v0, v9, -0x1

    move v9, v0

    goto :goto_29

    .line 864
    :cond_71
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 865
    const/4 v4, 0x0

    const/4 v7, 0x0

    move-wide v2, v0

    invoke-static/range {v0 .. v7}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v2

    .line 866
    invoke-virtual {v12, v2}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v3

    .line 867
    invoke-virtual {v2}, Landroid/view/MotionEvent;->recycle()V

    .line 868
    if-eqz v3, :cond_6d

    .line 869
    const-wide/16 v2, 0x28

    add-long/2addr v2, v0

    const/4 v4, 0x1

    const/4 v7, 0x0

    invoke-static/range {v0 .. v7}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v0

    .line 870
    invoke-virtual {v12, v0}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 871
    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    goto/16 :goto_8
.end method

.method static homeKey()V
    .registers 2

    .prologue
    .line 411
    sget-object v0, Lcom/gen5w/launcher/render/ObdPage;->last:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gen5w/launcher/render/ObdPage;

    .line 412
    if-eqz v0, :cond_15

    sget-boolean v1, Lcom/gen5w/launcher/render/ObdPage;->popup:Z

    if-eqz v1, :cond_15

    sget-boolean v1, Lcom/gen5w/launcher/render/ObdPage;->window:Z

    if-eqz v1, :cond_15

    invoke-direct {v0}, Lcom/gen5w/launcher/render/ObdPage;->closeCheck()V

    .line 413
    :cond_15
    return-void
.end method

.method static homeNext()V
    .registers 1

    .prologue
    .line 911
    const/4 v0, 0x1

    sput v0, Lcom/gen5w/launcher/render/ObdPage;->shown:I

    return-void
.end method

.method private static hot(Ljava/util/List;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<[",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .prologue
    const/4 v6, 0x0

    .line 1188
    invoke-static {p1, p2}, Lcom/gen5w/launcher/render/ObdPage;->value(Ljava/util/Map;Ljava/lang/String;)D

    move-result-wide v0

    .line 1189
    invoke-static {p2, v0, v1}, Lcom/gen5w/launcher/render/ObdPage;->alarm(Ljava/lang/String;D)I

    move-result v2

    if-eqz v2, :cond_39

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "2"

    aput-object v3, v2, v6

    const/4 v3, 0x1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \ub192\uc544\uc694 ("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v0, v1, v6}, Lcom/gen5w/launcher/render/ObdPage;->text(DI)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u00b0C)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v2, v3

    invoke-interface {p0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1190
    :cond_39
    return-void
.end method

.method private static in(DDD)D
    .registers 8

    .prologue
    .line 1008
    cmpl-double v0, p0, p2

    if-ltz v0, :cond_9

    cmpg-double v0, p0, p4

    if-gtz v0, :cond_9

    :goto_8
    return-wide p0

    :cond_9
    const-wide/high16 p0, 0x7ff8000000000000L    # Double.NaN

    goto :goto_8
.end method

.method static isDigit(Ljava/lang/String;)Z
    .registers 2

    .prologue
    .line 1096
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_18

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Ljava/lang/Character;->isDigit(C)Z

    move-result v0

    if-eqz v0, :cond_18

    const/4 v0, 0x1

    :goto_17
    return v0

    :cond_18
    const/4 v0, 0x0

    goto :goto_17
.end method

.method static item(Ljava/lang/String;)[Ljava/lang/String;
    .registers 7

    .prologue
    const/4 v2, 0x0

    .line 227
    sget-object v3, Lcom/gen5w/launcher/render/ObdPage;->ITEMS:[[Ljava/lang/String;

    array-length v4, v3

    move v1, v2

    :goto_5
    if-ge v1, v4, :cond_16

    aget-object v0, v3, v1

    aget-object v5, v0, v2

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_12

    .line 228
    :goto_11
    return-object v0

    .line 227
    :cond_12
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_5

    .line 228
    :cond_16
    const/4 v0, 0x0

    goto :goto_11
.end method

.method private layer()V
    .registers 9

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x4

    const/4 v1, 0x0

    .line 306
    iget-object v5, p0, Lcom/gen5w/launcher/render/ObdPage;->cards:[Lcom/gen5w/launcher/render/ObdPage$Card;

    array-length v6, v5

    move v4, v1

    :goto_7
    if-ge v4, v6, :cond_22

    aget-object v7, v5, v4

    .line 307
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage;->obd:Z

    if-eqz v0, :cond_20

    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage;->over()Z

    move-result v0

    if-nez v0, :cond_20

    move v0, v1

    :goto_16
    invoke-virtual {v7, v0}, Lcom/gen5w/launcher/render/ObdPage$Card;->setVisibility(I)V

    .line 308
    invoke-virtual {v7}, Lcom/gen5w/launcher/render/ObdPage$Card;->invalidate()V

    .line 306
    add-int/lit8 v0, v4, 0x1

    move v4, v0

    goto :goto_7

    :cond_20
    move v0, v2

    .line 307
    goto :goto_16

    .line 310
    :cond_22
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage;->obd:Z

    if-eqz v0, :cond_8d

    iget v0, p0, Lcom/gen5w/launcher/render/ObdPage;->choosing:I

    if-gez v0, :cond_2e

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage;->viewing:Z

    if-eqz v0, :cond_8d

    :cond_2e
    move v0, v3

    .line 311
    :goto_2f
    iget-object v5, p0, Lcom/gen5w/launcher/render/ObdPage;->picker:Lcom/gen5w/launcher/render/ObdPage$Card;

    if-eqz v0, :cond_8f

    move v4, v1

    :goto_34
    invoke-virtual {v5, v4}, Lcom/gen5w/launcher/render/ObdPage$Card;->setVisibility(I)V

    .line 312
    iget-object v4, p0, Lcom/gen5w/launcher/render/ObdPage;->picker:Lcom/gen5w/launcher/render/ObdPage$Card;

    invoke-virtual {v4}, Lcom/gen5w/launcher/render/ObdPage$Card;->invalidate()V

    .line 313
    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->watch(Z)V

    .line 314
    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage;->checking()Z

    move-result v0

    if-eqz v0, :cond_91

    iget v0, p0, Lcom/gen5w/launcher/render/ObdPage;->choosing:I

    if-gez v0, :cond_91

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage;->viewing:Z

    if-nez v0, :cond_91

    move v4, v3

    .line 315
    :goto_4e
    iget-object v5, p0, Lcom/gen5w/launcher/render/ObdPage;->checker:Lcom/gen5w/launcher/render/ObdPage$Card;

    if-eqz v4, :cond_93

    move v0, v1

    :goto_53
    invoke-virtual {v5, v0}, Lcom/gen5w/launcher/render/ObdPage$Card;->setVisibility(I)V

    .line 316
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->checker:Lcom/gen5w/launcher/render/ObdPage$Card;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/ObdPage$Card;->invalidate()V

    .line 317
    iget v0, p0, Lcom/gen5w/launcher/render/ObdPage;->page:I

    if-ne v0, v3, :cond_97

    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->glide:Landroid/animation/ValueAnimator;

    if-nez v0, :cond_97

    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->home:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_69
    :goto_69
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_97

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 318
    if-eqz v4, :cond_95

    move v3, v2

    .line 319
    :goto_78
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v6

    if-eq v6, v3, :cond_69

    .line 320
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 321
    if-nez v4, :cond_69

    instance-of v3, v0, Lcom/gen5w/launcher/render/Columns$Column;

    if-eqz v3, :cond_69

    check-cast v0, Lcom/gen5w/launcher/render/Columns$Column;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/Columns$Column;->settled()V

    goto :goto_69

    :cond_8d
    move v0, v1

    .line 310
    goto :goto_2f

    :cond_8f
    move v4, v2

    .line 311
    goto :goto_34

    :cond_91
    move v4, v1

    .line 314
    goto :goto_4e

    :cond_93
    move v0, v2

    .line 315
    goto :goto_53

    :cond_95
    move v3, v1

    .line 318
    goto :goto_78

    .line 323
    :cond_97
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->going:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 324
    if-eqz v4, :cond_a9

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage;->obd:Z

    if-nez v0, :cond_a9

    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->going:Ljava/lang/Runnable;

    const-wide/16 v2, 0x190

    invoke-virtual {p0, v0, v2, v3}, Lcom/gen5w/launcher/render/ObdPage;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 325
    :cond_a9
    return-void
.end method

.method private list(I)V
    .registers 3

    .prologue
    .line 281
    iput p1, p0, Lcom/gen5w/launcher/render/ObdPage;->choosing:I

    .line 282
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage;->viewing:Z

    .line 283
    if-ltz p1, :cond_11

    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->slots:[Ljava/lang/String;

    aget-object v0, v0, p1

    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->partOf(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/render/ObdPage;->leaf:I

    .line 284
    :cond_11
    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage;->layer()V

    .line 285
    return-void
.end method

.method private load(Ljava/lang/String;)V
    .registers 7

    .prologue
    const/16 v4, 0x10

    .line 236
    const-string v0, ","

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 237
    const/4 v0, 0x0

    move v1, v0

    :goto_a
    if-ge v1, v4, :cond_26

    iget-object v3, p0, Lcom/gen5w/launcher/render/ObdPage;->slots:[Ljava/lang/String;

    array-length v0, v2

    if-ne v0, v4, :cond_21

    aget-object v0, v2, v1

    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->item(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_21

    aget-object v0, v2, v1

    :goto_1b
    aput-object v0, v3, v1

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_a

    :cond_21
    sget-object v0, Lcom/gen5w/launcher/render/ObdPage;->USUAL:[Ljava/lang/String;

    aget-object v0, v0, v1

    goto :goto_1b

    .line 238
    :cond_26
    return-void
.end method

.method static low(D)Z
    .registers 4

    .prologue
    .line 1124
    cmpl-double v0, p0, p0

    if-nez v0, :cond_c

    const-wide/high16 v0, 0x403e000000000000L    # 30.0

    cmpg-double v0, p0, v0

    if-gez v0, :cond_c

    const/4 v0, 0x1

    :goto_b
    return v0

    :cond_c
    const/4 v0, 0x0

    goto :goto_b
.end method

.method private static mayClear()Z
    .registers 3

    .prologue
    const/4 v0, 0x1

    .line 480
    sget v1, Lcom/gen5w/launcher/render/ObdPage;->phase:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_10

    sget-object v1, Lcom/gen5w/launcher/render/ObdPage;->groups:[Ljava/lang/String;

    array-length v1, v1

    if-le v1, v0, :cond_10

    sget v1, Lcom/gen5w/launcher/render/ObdPage;->group:I

    if-nez v1, :cond_10

    :goto_f
    return v0

    :cond_10
    const/4 v0, 0x0

    goto :goto_f
.end method

.method private move(IF)V
    .registers 7

    .prologue
    .line 674
    const/4 v0, 0x1

    if-ne p1, v0, :cond_19

    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->home:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_33

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0, p2}, Landroid/view/View;->setTranslationX(F)V

    goto :goto_9

    .line 675
    :cond_19
    const/4 v0, 0x2

    if-ne p1, v0, :cond_2a

    iget-object v1, p0, Lcom/gen5w/launcher/render/ObdPage;->cards:[Lcom/gen5w/launcher/render/ObdPage$Card;

    array-length v2, v1

    const/4 v0, 0x0

    :goto_20
    if-ge v0, v2, :cond_33

    aget-object v3, v1, v0

    invoke-virtual {v3, p2}, Lcom/gen5w/launcher/render/ObdPage$Card;->setTranslationX(F)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_20

    .line 676
    :cond_2a
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->front:Lcom/gen5w/launcher/render/FrontPage;

    if-eqz v0, :cond_33

    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->front:Lcom/gen5w/launcher/render/FrontPage;

    invoke-virtual {v0, p2}, Lcom/gen5w/launcher/render/FrontPage;->setTranslationX(F)V

    .line 677
    :cond_33
    return-void
.end method

.method private next(II)I
    .registers 5

    .prologue
    const/4 v0, 0x1

    .line 649
    iget-object v1, p0, Lcom/gen5w/launcher/render/ObdPage;->front:Lcom/gen5w/launcher/render/FrontPage;

    if-nez v1, :cond_9

    if-ne p1, v0, :cond_8

    const/4 v0, 0x2

    :cond_8
    :goto_8
    return v0

    :cond_9
    add-int v0, p1, p2

    add-int/lit8 v0, v0, 0x3

    rem-int/lit8 v0, v0, 0x3

    goto :goto_8
.end method

.method static varargs num(Ljava/util/Map;[Ljava/lang/String;)D
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;[",
            "Ljava/lang/String;",
            ")D"
        }
    .end annotation

    .prologue
    .line 993
    array-length v2, p1

    const/4 v0, 0x0

    move v1, v0

    :goto_3
    if-ge v1, v2, :cond_19

    aget-object v0, p1, v1

    .line 995
    :try_start_7
    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 996
    if-eqz v0, :cond_15

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D
    :try_end_12
    .catch Ljava/lang/NumberFormatException; {:try_start_7 .. :try_end_12} :catch_14

    move-result-wide v0

    .line 1001
    :goto_13
    return-wide v0

    .line 997
    :catch_14
    move-exception v0

    .line 993
    :cond_15
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_3

    .line 1001
    :cond_19
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    goto :goto_13
.end method

.method private over()Z
    .registers 2

    .prologue
    .line 300
    iget v0, p0, Lcom/gen5w/launcher/render/ObdPage;->choosing:I

    if-gez v0, :cond_e

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage;->viewing:Z

    if-nez v0, :cond_e

    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage;->checking()Z

    move-result v0

    if-eqz v0, :cond_10

    :cond_e
    const/4 v0, 0x1

    :goto_f
    return v0

    :cond_10
    const/4 v0, 0x0

    goto :goto_f
.end method

.method static parse(Ljava/lang/String;)Ljava/util/Map;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 984
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 985
    const-string v0, ";"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v4, v3

    move v0, v1

    :goto_e
    if-ge v0, v4, :cond_32

    aget-object v5, v3, v0

    .line 986
    const/16 v6, 0x3d

    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    .line 987
    if-lez v6, :cond_2f

    invoke-virtual {v5, v1, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v7, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 985
    :cond_2f
    add-int/lit8 v0, v0, 0x1

    goto :goto_e

    .line 989
    :cond_32
    return-object v2
.end method

.method static part(I)Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List",
            "<[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 215
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 216
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    .line 217
    sget-object v3, Lcom/gen5w/launcher/render/ObdPage;->ITEMS:[[Ljava/lang/String;

    array-length v4, v3

    const/4 v0, 0x0

    :goto_d
    if-ge v0, v4, :cond_20

    aget-object v5, v3, v0

    const/4 v6, 0x7

    aget-object v6, v5, v6

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1d

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1d
    add-int/lit8 v0, v0, 0x1

    goto :goto_d

    .line 218
    :cond_20
    return-object v1
.end method

.method static partOf(Ljava/lang/String;)I
    .registers 5

    .prologue
    const/4 v3, 0x7

    .line 222
    invoke-static {p0}, Lcom/gen5w/launcher/render/ObdPage;->item(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 223
    if-eqz v0, :cond_11

    aget-object v1, v0, v3

    const-string v2, "9"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    :cond_11
    const/4 v0, 0x0

    :goto_12
    return v0

    :cond_13
    aget-object v0, v0, v3

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    goto :goto_12
.end method

.method private pass(IFF)V
    .registers 13

    .prologue
    .line 831
    iget-object v8, p0, Lcom/gen5w/launcher/render/ObdPage;->under:Landroid/view/View;

    .line 832
    if-nez v8, :cond_5

    .line 839
    :cond_4
    :goto_4
    return-void

    .line 833
    :cond_5
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 834
    if-nez p1, :cond_d

    iput-wide v2, p0, Lcom/gen5w/launcher/render/ObdPage;->since:J

    .line 835
    :cond_d
    iget-wide v0, p0, Lcom/gen5w/launcher/render/ObdPage;->since:J

    iget-object v4, p0, Lcom/gen5w/launcher/render/ObdPage;->column:Lcom/gen5w/launcher/render/Columns$Column;

    invoke-virtual {v4}, Lcom/gen5w/launcher/render/Columns$Column;->getLeft()I

    move-result v4

    int-to-float v4, v4

    sub-float v4, p2, v4

    invoke-virtual {v8}, Landroid/view/View;->getLeft()I

    move-result v5

    int-to-float v5, v5

    sub-float v5, v4, v5

    iget-object v4, p0, Lcom/gen5w/launcher/render/ObdPage;->column:Lcom/gen5w/launcher/render/Columns$Column;

    invoke-virtual {v4}, Lcom/gen5w/launcher/render/Columns$Column;->getTop()I

    move-result v4

    int-to-float v4, v4

    sub-float v4, p3, v4

    invoke-virtual {v8}, Landroid/view/View;->getTop()I

    move-result v6

    int-to-float v6, v6

    sub-float v6, v4, v6

    const/4 v7, 0x0

    move v4, p1

    invoke-static/range {v0 .. v7}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v0

    .line 836
    invoke-virtual {v8, v0}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v1

    .line 837
    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    .line 838
    if-nez v1, :cond_40

    if-eqz p1, :cond_46

    :cond_40
    const/4 v0, 0x1

    if-eq p1, v0, :cond_46

    const/4 v0, 0x3

    if-ne p1, v0, :cond_4

    :cond_46
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->under:Landroid/view/View;

    goto :goto_4
.end method

.method private pick(FF)V
    .registers 11

    .prologue
    const/high16 v7, 0x41d00000    # 26.0f

    const/4 v3, 0x0

    const/4 v6, 0x0

    const/4 v5, -0x1

    .line 554
    sget-object v0, Lcom/gen5w/launcher/render/ObdPage;->LEFT:[F

    aget v0, v0, v6

    sub-float v0, p1, v0

    .line 555
    const/high16 v1, 0x42980000    # 76.0f

    sub-float v1, p2, v1

    .line 556
    cmpg-float v2, v0, v3

    if-ltz v2, :cond_24

    cmpg-float v2, v1, v3

    if-ltz v2, :cond_24

    const/high16 v2, 0x44e60000    # 1840.0f

    cmpl-float v2, v0, v2

    if-gtz v2, :cond_24

    const v2, 0x440ac000    # 555.0f

    cmpl-float v2, v1, v2

    if-lez v2, :cond_25

    .line 578
    :cond_24
    :goto_24
    return-void

    .line 557
    :cond_25
    const/high16 v2, 0x42800000    # 64.0f

    cmpg-float v2, v1, v2

    if-gez v2, :cond_73

    .line 558
    sget-object v1, Lcom/gen5w/launcher/render/ObdPage;->PARTS:[Ljava/lang/String;

    array-length v1, v1

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/ObdPage;->tabAt(FI)I

    move-result v1

    .line 559
    const v2, 0x44d0c000    # 1670.0f

    cmpl-float v2, v0, v2

    if-lez v2, :cond_3d

    invoke-direct {p0, v5}, Lcom/gen5w/launcher/render/ObdPage;->list(I)V

    goto :goto_24

    .line 560
    :cond_3d
    if-ltz v1, :cond_45

    .line 561
    iput v1, p0, Lcom/gen5w/launcher/render/ObdPage;->leaf:I

    .line 562
    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage;->layer()V

    goto :goto_24

    .line 563
    :cond_45
    iget v1, p0, Lcom/gen5w/launcher/render/ObdPage;->choosing:I

    if-ltz v1, :cond_60

    const v1, 0x44b44000    # 1442.0f

    cmpl-float v1, v0, v1

    if-lez v1, :cond_60

    .line 564
    sget-object v0, Lcom/gen5w/launcher/render/ObdPage;->USUAL:[Ljava/lang/String;

    iget-object v1, p0, Lcom/gen5w/launcher/render/ObdPage;->slots:[Ljava/lang/String;

    const/16 v2, 0x10

    invoke-static {v0, v6, v1, v6, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 565
    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage;->save()V

    .line 566
    invoke-direct {p0, v5}, Lcom/gen5w/launcher/render/ObdPage;->list(I)V

    goto :goto_24

    .line 567
    :cond_60
    iget v1, p0, Lcom/gen5w/launcher/render/ObdPage;->choosing:I

    if-ltz v1, :cond_24

    const/high16 v1, 0x44a30000    # 1304.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_24

    .line 568
    const-string v0, "none"

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->choose(Ljava/lang/String;)V

    .line 569
    invoke-direct {p0, v5}, Lcom/gen5w/launcher/render/ObdPage;->list(I)V

    goto :goto_24

    .line 573
    :cond_73
    iget v2, p0, Lcom/gen5w/launcher/render/ObdPage;->leaf:I

    invoke-static {v2}, Lcom/gen5w/launcher/render/ObdPage;->part(I)Ljava/util/List;

    move-result-object v2

    .line 574
    sub-float v3, v0, v7

    const v4, 0x4380c000    # 257.5f

    div-float/2addr v3, v4

    float-to-int v3, v3

    const/high16 v4, 0x42900000    # 72.0f

    sub-float/2addr v1, v4

    const/high16 v4, 0x429e0000    # 79.0f

    div-float/2addr v1, v4

    float-to-int v1, v1

    mul-int/lit8 v1, v1, 0x7

    add-int/2addr v1, v3

    .line 575
    iget v4, p0, Lcom/gen5w/launcher/render/ObdPage;->choosing:I

    if-ltz v4, :cond_24

    cmpg-float v0, v0, v7

    if-ltz v0, :cond_24

    const/4 v0, 0x7

    if-ge v3, v0, :cond_24

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_24

    .line 576
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    aget-object v0, v0, v6

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->choose(Ljava/lang/String;)V

    .line 577
    invoke-direct {p0, v5}, Lcom/gen5w/launcher/render/ObdPage;->list(I)V

    goto/16 :goto_24
.end method

.method private place(F)V
    .registers 6

    .prologue
    const/4 v1, 0x0

    .line 681
    iput p1, p0, Lcom/gen5w/launcher/render/ObdPage;->at:F

    .line 682
    cmpg-float v0, p1, v1

    if-gez v0, :cond_38

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/ObdPage;->getWidth()I

    move-result v0

    int-to-float v0, v0

    add-float/2addr v0, p1

    .line 683
    :goto_d
    iget v2, p0, Lcom/gen5w/launcher/render/ObdPage;->page:I

    invoke-direct {p0, v2, p1}, Lcom/gen5w/launcher/render/ObdPage;->move(IF)V

    .line 684
    iget v2, p0, Lcom/gen5w/launcher/render/ObdPage;->side:I

    iget v3, p0, Lcom/gen5w/launcher/render/ObdPage;->page:I

    if-eq v2, v3, :cond_1d

    iget v2, p0, Lcom/gen5w/launcher/render/ObdPage;->side:I

    invoke-direct {p0, v2, v0}, Lcom/gen5w/launcher/render/ObdPage;->move(IF)V

    .line 685
    :cond_1d
    iget v2, p0, Lcom/gen5w/launcher/render/ObdPage;->page:I

    if-nez v2, :cond_40

    move p1, v0

    .line 686
    :cond_22
    :goto_22
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->top:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_28
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_46

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setTranslationX(F)V

    goto :goto_28

    .line 682
    :cond_38
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/ObdPage;->getWidth()I

    move-result v0

    int-to-float v0, v0

    sub-float v0, p1, v0

    goto :goto_d

    .line 685
    :cond_40
    iget v0, p0, Lcom/gen5w/launcher/render/ObdPage;->side:I

    if-eqz v0, :cond_22

    move p1, v1

    goto :goto_22

    .line 687
    :cond_46
    return-void
.end method

.method static places(Landroid/content/Context;)[Ljava/lang/String;
    .registers 4

    .prologue
    .line 256
    sget-object v0, Lcom/gen5w/launcher/render/ObdPage;->last:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gen5w/launcher/render/ObdPage;

    .line 257
    if-eqz v0, :cond_13

    iget-object v0, v0, Lcom/gen5w/launcher/render/ObdPage;->slots:[Ljava/lang/String;

    invoke-virtual {v0}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 259
    :cond_12
    :goto_12
    return-object v0

    .line 258
    :cond_13
    const-string v0, "km_center_ring"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "obd_slots"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 259
    array-length v1, v0

    const/16 v2, 0x10

    if-eq v1, v2, :cond_12

    sget-object v0, Lcom/gen5w/launcher/render/ObdPage;->USUAL:[Ljava/lang/String;

    invoke-virtual {v0}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    goto :goto_12
.end method

.method private prefs()Landroid/content/SharedPreferences;
    .registers 4

    .prologue
    .line 232
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/ObdPage;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "km_center_ring"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private pull(F)V
    .registers 5

    .prologue
    const/4 v2, 0x0

    .line 691
    cmpl-float v0, p1, v2

    if-eqz v0, :cond_13

    iget v1, p0, Lcom/gen5w/launcher/render/ObdPage;->page:I

    cmpg-float v0, p1, v2

    if-gez v0, :cond_17

    const/4 v0, 0x1

    :goto_c
    invoke-direct {p0, v1, v0}, Lcom/gen5w/launcher/render/ObdPage;->next(II)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->aim(I)V

    .line 692
    :cond_13
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/render/ObdPage;->place(F)V

    .line 693
    return-void

    .line 691
    :cond_17
    const/4 v0, -0x1

    goto :goto_c
.end method

.method static put(ILjava/lang/String;)V
    .registers 7

    .prologue
    const/4 v1, 0x0

    .line 263
    sget-object v0, Lcom/gen5w/launcher/render/ObdPage;->last:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gen5w/launcher/render/ObdPage;

    .line 264
    if-nez v0, :cond_c

    .line 275
    :cond_b
    return-void

    .line 265
    :cond_c
    if-nez p1, :cond_28

    .line 266
    sget-object v2, Lcom/gen5w/launcher/render/ObdPage;->USUAL:[Ljava/lang/String;

    iget-object v3, v0, Lcom/gen5w/launcher/render/ObdPage;->slots:[Ljava/lang/String;

    const/16 v4, 0x10

    invoke-static {v2, v1, v3, v1, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 267
    invoke-direct {v0}, Lcom/gen5w/launcher/render/ObdPage;->save()V

    .line 274
    :goto_1a
    iget-object v2, v0, Lcom/gen5w/launcher/render/ObdPage;->cards:[Lcom/gen5w/launcher/render/ObdPage$Card;

    array-length v3, v2

    move v0, v1

    :goto_1e
    if-ge v0, v3, :cond_b

    aget-object v1, v2, v0

    invoke-virtual {v1}, Lcom/gen5w/launcher/render/ObdPage$Card;->invalidate()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1e

    .line 269
    :cond_28
    iget v2, v0, Lcom/gen5w/launcher/render/ObdPage;->choosing:I

    .line 270
    iput p0, v0, Lcom/gen5w/launcher/render/ObdPage;->choosing:I

    .line 271
    invoke-direct {v0, p1}, Lcom/gen5w/launcher/render/ObdPage;->choose(Ljava/lang/String;)V

    .line 272
    iput v2, v0, Lcom/gen5w/launcher/render/ObdPage;->choosing:I

    goto :goto_1a
.end method

.method private declared-synchronized read(Z)V
    .registers 4

    .prologue
    invoke-static {p0, p1}, Lcom/gen5w/launcher/render/KmGuide;->want(Landroid/view/View;Z)V

    .line 929
    monitor-enter p0

    :try_start_1
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/render/ObdPage;->feel(Z)V

    .line 930
    if-nez p1, :cond_b

    .line 931
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->reader:Ljava/lang/Thread;
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_24

    .line 951
    :cond_9
    :goto_9
    monitor-exit p0

    return-void

    .line 934
    :cond_b
    :try_start_b
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->reader:Ljava/lang/Thread;

    if-nez v0, :cond_9

    .line 935
    new-instance v0, Lcom/gen5w/launcher/render/ObdPage$8;

    const-string v1, "km-obd"

    invoke-direct {v0, p0, v1}, Lcom/gen5w/launcher/render/ObdPage$8;-><init>(Lcom/gen5w/launcher/render/ObdPage;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->reader:Ljava/lang/Thread;

    .line 949
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->reader:Ljava/lang/Thread;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 950
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->reader:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_23
    .catchall {:try_start_b .. :try_end_23} :catchall_24

    goto :goto_9

    .line 929
    :catchall_24
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method static rear(Ljava/util/Map;)D
    .registers 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)D"
        }
    .end annotation

    .prologue
    .line 1151
    const-string v2, "awdNm"

    move-object/from16 v0, p0

    invoke-static {v0, v2}, Lcom/gen5w/launcher/render/ObdPage;->value(Ljava/util/Map;Ljava/lang/String;)D

    move-result-wide v6

    const-string v2, "engNm"

    move-object/from16 v0, p0

    invoke-static {v0, v2}, Lcom/gen5w/launcher/render/ObdPage;->value(Ljava/util/Map;Ljava/lang/String;)D

    move-result-wide v4

    const-string v2, "motNm"

    move-object/from16 v0, p0

    invoke-static {v0, v2}, Lcom/gen5w/launcher/render/ObdPage;->value(Ljava/util/Map;Ljava/lang/String;)D

    move-result-wide v2

    const-string v8, "rpm"

    move-object/from16 v0, p0

    invoke-static {v0, v8}, Lcom/gen5w/launcher/render/ObdPage;->value(Ljava/util/Map;Ljava/lang/String;)D

    move-result-wide v8

    const-string v10, "inRpm"

    move-object/from16 v0, p0

    invoke-static {v0, v10}, Lcom/gen5w/launcher/render/ObdPage;->value(Ljava/util/Map;Ljava/lang/String;)D

    move-result-wide v10

    const-string v12, "outRpm"

    move-object/from16 v0, p0

    invoke-static {v0, v12}, Lcom/gen5w/launcher/render/ObdPage;->value(Ljava/util/Map;Ljava/lang/String;)D

    move-result-wide v12

    const-string v14, "gear"

    move-object/from16 v0, p0

    invoke-static {v0, v14}, Lcom/gen5w/launcher/render/ObdPage;->value(Ljava/util/Map;Ljava/lang/String;)D

    move-result-wide v14

    .line 1152
    cmpl-double v16, v6, v6

    if-nez v16, :cond_4a

    invoke-static/range {p0 .. p0}, Lcom/gen5w/launcher/render/ObdPage;->twoWheels(Ljava/util/Map;)Z

    move-result v16

    if-nez v16, :cond_4a

    cmpl-double v16, v4, v4

    if-eqz v16, :cond_4d

    cmpl-double v16, v2, v2

    if-eqz v16, :cond_4d

    :cond_4a
    const-wide/high16 v2, 0x7ff8000000000000L    # Double.NaN

    .line 1157
    :goto_4c
    return-wide v2

    .line 1153
    :cond_4d
    cmpl-double v16, v2, v2

    if-nez v16, :cond_87

    .line 1154
    :goto_51
    cmpl-double v16, v4, v4

    if-nez v16, :cond_bd

    const-wide v16, 0x407f400000000000L    # 500.0

    cmpl-double v16, v8, v16

    if-lez v16, :cond_bd

    cmpl-double v16, v10, v10

    if-nez v16, :cond_6a

    const-wide/high16 v16, 0x3fe8000000000000L    # 0.75

    mul-double v16, v16, v10

    cmpl-double v8, v8, v16

    if-ltz v8, :cond_bd

    :cond_6a
    add-double/2addr v2, v4

    move-wide v4, v2

    .line 1155
    :goto_6c
    const-wide/16 v2, 0x0

    cmpl-double v2, v10, v2

    if-lez v2, :cond_8a

    const-wide/high16 v2, 0x404e000000000000L    # 60.0

    cmpl-double v2, v12, v2

    if-lez v2, :cond_8a

    div-double v2, v10, v12

    .line 1156
    :goto_7a
    cmpl-double v8, v2, v2

    if-nez v8, :cond_84

    const-wide/high16 v8, 0x402e000000000000L    # 15.0

    cmpg-double v8, v4, v8

    if-gez v8, :cond_a1

    :cond_84
    const-wide/high16 v2, 0x7ff8000000000000L    # Double.NaN

    goto :goto_4c

    .line 1153
    :cond_87
    const-wide/16 v2, 0x0

    goto :goto_51

    .line 1155
    :cond_8a
    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    cmpl-double v2, v14, v2

    if-ltz v2, :cond_9e

    const-wide/high16 v2, 0x4018000000000000L    # 6.0

    cmpg-double v2, v14, v2

    if-gtz v2, :cond_9e

    sget-object v2, Lcom/gen5w/launcher/render/ObdPage;->STEP:[D

    double-to-int v3, v14

    add-int/lit8 v3, v3, -0x1

    aget-wide v2, v2, v3

    goto :goto_7a

    :cond_9e
    const-wide/high16 v2, 0x7ff8000000000000L    # Double.NaN

    goto :goto_7a

    .line 1157
    :cond_a1
    const-wide/16 v8, 0x0

    const-wide/high16 v10, 0x3fe0000000000000L    # 0.5

    const-wide v12, 0x40043d70a3d70a3dL    # 2.53

    mul-double/2addr v6, v12

    mul-double/2addr v2, v4

    const-wide v4, 0x400c147ae147ae14L    # 3.51

    mul-double/2addr v2, v4

    div-double v2, v6, v2

    invoke-static {v10, v11, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v2

    invoke-static {v8, v9, v2, v3}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2

    goto :goto_4c

    :cond_bd
    move-wide v4, v2

    goto :goto_6c
.end method

.method private s()F
    .registers 3

    .prologue
    .line 580
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/ObdPage;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x44f00000    # 1920.0f

    div-float/2addr v0, v1

    return v0
.end method

.method private save()V
    .registers 5

    .prologue
    .line 241
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 242
    const/4 v0, 0x0

    move v1, v0

    :goto_7
    const/16 v0, 0x10

    if-ge v1, v0, :cond_21

    if-lez v1, :cond_1e

    const-string v0, ","

    :goto_f
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/gen5w/launcher/render/ObdPage;->slots:[Ljava/lang/String;

    aget-object v3, v3, v1

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_7

    :cond_1e
    const-string v0, ""

    goto :goto_f

    .line 243
    :cond_21
    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "obd_slots"

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 244
    return-void
.end method

.method private static seen()Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 469
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 470
    sget-object v0, Lcom/gen5w/launcher/render/ObdPage;->found:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_b
    :goto_b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_32

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    const/16 v4, 0x23

    if-ge v3, v4, :cond_b

    const/4 v3, 0x4

    aget-object v3, v0, v3

    sget v4, Lcom/gen5w/launcher/render/ObdPage;->group:I

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b

    .line 471
    :cond_32
    return-object v1
.end method

.method private settle(ZF)V
    .registers 7

    .prologue
    const/4 v0, 0x0

    .line 696
    if-nez p1, :cond_37

    .line 697
    :goto_3
    const/4 v1, 0x2

    new-array v1, v1, [F

    const/4 v2, 0x0

    iget v3, p0, Lcom/gen5w/launcher/render/ObdPage;->at:F

    aput v3, v1, v2

    const/4 v2, 0x1

    aput v0, v1, v2

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->glide:Landroid/animation/ValueAnimator;

    .line 698
    iget-object v2, p0, Lcom/gen5w/launcher/render/ObdPage;->glide:Landroid/animation/ValueAnimator;

    if-eqz p1, :cond_48

    const-wide/16 v0, 0x104

    :goto_1a
    invoke-virtual {v2, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 699
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->glide:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/gen5w/launcher/render/ObdPage$5;

    invoke-direct {v1, p0}, Lcom/gen5w/launcher/render/ObdPage$5;-><init>(Lcom/gen5w/launcher/render/ObdPage;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 702
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->glide:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/gen5w/launcher/render/ObdPage$6;

    invoke-direct {v1, p0, p1}, Lcom/gen5w/launcher/render/ObdPage$6;-><init>(Lcom/gen5w/launcher/render/ObdPage;Z)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 708
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->glide:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 709
    return-void

    .line 696
    :cond_37
    cmpg-float v0, p2, v0

    if-gez v0, :cond_42

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/ObdPage;->getWidth()I

    move-result v0

    neg-int v0, v0

    int-to-float v0, v0

    goto :goto_3

    :cond_42
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/ObdPage;->getWidth()I

    move-result v0

    int-to-float v0, v0

    goto :goto_3

    .line 698
    :cond_48
    const-wide/16 v0, 0xb4

    goto :goto_1a
.end method

.method private show(IZ)V
    .registers 10

    .prologue
    const/4 v3, 0x4

    const/4 v2, 0x0

    .line 663
    const/4 v0, 0x1

    if-ne p1, v0, :cond_20

    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->home:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_b
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_40

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-eqz p2, :cond_1e

    move v1, v2

    :goto_1a
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_b

    :cond_1e
    move v1, v3

    goto :goto_1a

    .line 664
    :cond_20
    const/4 v0, 0x2

    if-ne p1, v0, :cond_41

    .line 665
    iget-object v4, p0, Lcom/gen5w/launcher/render/ObdPage;->cards:[Lcom/gen5w/launcher/render/ObdPage$Card;

    array-length v5, v4

    move v1, v2

    :goto_27
    if-ge v1, v5, :cond_3d

    aget-object v6, v4, v1

    if-eqz p2, :cond_3b

    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage;->over()Z

    move-result v0

    if-nez v0, :cond_3b

    move v0, v2

    :goto_34
    invoke-virtual {v6, v0}, Lcom/gen5w/launcher/render/ObdPage$Card;->setVisibility(I)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_27

    :cond_3b
    move v0, v3

    goto :goto_34

    .line 666
    :cond_3d
    invoke-direct {p0, p2}, Lcom/gen5w/launcher/render/ObdPage;->read(Z)V

    .line 671
    :cond_40
    :goto_40
    return-void

    .line 667
    :cond_41
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->front:Lcom/gen5w/launcher/render/FrontPage;

    if-eqz v0, :cond_40

    .line 668
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->front:Lcom/gen5w/launcher/render/FrontPage;

    invoke-virtual {v0, p2}, Lcom/gen5w/launcher/render/FrontPage;->seen(Z)V

    .line 669
    if-nez p2, :cond_40

    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->front:Lcom/gen5w/launcher/render/FrontPage;

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/ObdPage;->getWidth()I

    move-result v1

    neg-int v1, v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/render/FrontPage;->setTranslationX(F)V

    goto :goto_40
.end method

.method static slotAt(FF)I
    .registers 9

    .prologue
    const/4 v1, -0x1

    const v3, 0x44138000    # 590.0f

    const/high16 v6, 0x435c0000    # 220.0f

    const/4 v5, 0x2

    const/4 v0, 0x0

    .line 526
    sget-object v2, Lcom/gen5w/launcher/render/ObdPage;->LEFT:[F

    aget v2, v2, v0

    cmpl-float v2, p0, v2

    if-ltz v2, :cond_2f

    sget-object v2, Lcom/gen5w/launcher/render/ObdPage;->LEFT:[F

    aget v2, v2, v0

    add-float/2addr v2, v3

    cmpg-float v2, p0, v2

    if-gez v2, :cond_2f

    move v2, v0

    .line 527
    :goto_1a
    const/high16 v3, 0x42980000    # 76.0f

    sub-float v3, p1, v3

    .line 528
    if-ltz v2, :cond_2d

    const/high16 v4, 0x42600000    # 56.0f

    cmpg-float v4, v3, v4

    if-ltz v4, :cond_2d

    const v4, 0x440ac000    # 555.0f

    cmpl-float v4, v3, v4

    if-ltz v4, :cond_45

    :cond_2d
    move v0, v1

    .line 530
    :goto_2e
    return v0

    .line 526
    :cond_2f
    sget-object v2, Lcom/gen5w/launcher/render/ObdPage;->LEFT:[F

    aget v2, v2, v5

    cmpl-float v2, p0, v2

    if-ltz v2, :cond_43

    sget-object v2, Lcom/gen5w/launcher/render/ObdPage;->LEFT:[F

    aget v2, v2, v5

    add-float/2addr v2, v3

    cmpg-float v2, p0, v2

    if-gez v2, :cond_43

    const/16 v2, 0x8

    goto :goto_1a

    :cond_43
    move v2, v1

    goto :goto_1a

    .line 529
    :cond_45
    cmpg-float v1, v3, v6

    if-gez v1, :cond_53

    const/high16 v1, 0x43090000    # 137.0f

    cmpg-float v1, v3, v1

    if-gez v1, :cond_51

    :goto_4f
    add-int/2addr v0, v2

    goto :goto_2e

    :cond_51
    const/4 v0, 0x1

    goto :goto_4f

    .line 530
    :cond_53
    add-int/lit8 v1, v2, 0x2

    sub-float/2addr v3, v6

    const/high16 v4, 0x42d40000    # 106.0f

    div-float/2addr v3, v4

    float-to-int v3, v3

    invoke-static {v5, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    mul-int/lit8 v3, v3, 0x2

    add-int/2addr v1, v3

    sget-object v3, Lcom/gen5w/launcher/render/ObdPage;->LEFT:[F

    div-int/lit8 v2, v2, 0x4

    aget v2, v3, v2

    sub-float v2, p0, v2

    const v3, 0x43938000    # 295.0f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_76

    :goto_74
    add-int/2addr v0, v1

    goto :goto_2e

    :cond_76
    const/4 v0, 0x1

    goto :goto_74
.end method

.method private source(FF)Z
    .registers 8

    .prologue
    .line 843
    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage;->s()F

    move-result v0

    iget-object v1, p0, Lcom/gen5w/launcher/render/ObdPage;->column:Lcom/gen5w/launcher/render/Columns$Column;

    invoke-virtual {v1}, Lcom/gen5w/launcher/render/Columns$Column;->getLeft()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/gen5w/launcher/render/ObdPage;->column:Lcom/gen5w/launcher/render/Columns$Column;

    invoke-virtual {v2}, Lcom/gen5w/launcher/render/Columns$Column;->getTop()I

    move-result v2

    iget-object v3, p0, Lcom/gen5w/launcher/render/ObdPage;->column:Lcom/gen5w/launcher/render/Columns$Column;

    invoke-virtual {v3}, Lcom/gen5w/launcher/render/Columns$Column;->card()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result v3

    add-int/2addr v2, v3

    int-to-float v2, v2

    .line 844
    iget v3, p0, Lcom/gen5w/launcher/render/ObdPage;->downX:F

    sub-float/2addr v3, v1

    const/high16 v4, 0x43430000    # 195.0f

    mul-float/2addr v4, v0

    cmpg-float v3, v3, v4

    if-gez v3, :cond_45

    sub-float v1, p1, v1

    const/high16 v3, 0x43570000    # 215.0f

    mul-float/2addr v3, v0

    cmpg-float v1, v1, v3

    if-gez v1, :cond_45

    iget v1, p0, Lcom/gen5w/launcher/render/ObdPage;->downY:F

    sub-float/2addr v1, v2

    const/high16 v3, 0x43f20000    # 484.0f

    mul-float/2addr v3, v0

    cmpl-float v1, v1, v3

    if-lez v1, :cond_45

    sub-float v1, p2, v2

    const/high16 v2, 0x43eb0000    # 470.0f

    mul-float/2addr v0, v2

    cmpl-float v0, v1, v0

    if-lez v0, :cond_45

    const/4 v0, 0x1

    :goto_44
    return v0

    :cond_45
    const/4 v0, 0x0

    goto :goto_44
.end method

.method static state(Ljava/util/Map;Z[D)[Ljava/lang/String;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;Z[D)[",
            "Ljava/lang/String;"
        }
    .end annotation

    .prologue
    const/4 v10, 0x4

    const/4 v9, 0x1

    const/4 v8, 0x2

    const/4 v3, 0x0

    .line 1269
    if-nez p1, :cond_11

    new-array v0, v8, [Ljava/lang/String;

    const-string v1, "2"

    aput-object v1, v0, v3

    const-string v1, "OBD \uc571\uc774 \uc5c6\uac70\ub098 \uc544\uc9c1 \ucf1c\uc9c0\uc9c0 \uc54a\uc558\uc5b4\uc694"

    aput-object v1, v0, v9

    .line 1287
    :goto_10
    return-object v0

    .line 1270
    :cond_11
    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_22

    new-array v0, v8, [Ljava/lang/String;

    const-string v1, "1"

    aput-object v1, v0, v3

    const-string v1, "\uac12\uc744 \ubd88\ub7ec\uc624\ub294 \uc911"

    aput-object v1, v0, v9

    goto :goto_10

    .line 1271
    :cond_22
    const-string v0, "1"

    const-string v1, "parked"

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3b

    new-array v0, v8, [Ljava/lang/String;

    const-string v1, "1"

    aput-object v1, v0, v3

    const-string v1, "\uc2dc\ub3d9\uc744 \ucf1c\uba74 \uac12\uc774 \ub098\uc640\uc694"

    aput-object v1, v0, v9

    goto :goto_10

    .line 1272
    :cond_3b
    const-string v0, "obd"

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 1273
    const-string v1, "on"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d2

    .line 1274
    new-array v4, v10, [Ljava/lang/String;

    const-string v0, "\uc55e \uc67c\ucabd"

    aput-object v0, v4, v3

    const-string v0, "\uc55e \uc624\ub978\ucabd"

    aput-object v0, v4, v9

    const-string v0, "\ub4a4 \uc67c\ucabd"

    aput-object v0, v4, v8

    const/4 v0, 0x3

    const-string v1, "\ub4a4 \uc624\ub978\ucabd"

    aput-object v1, v4, v0

    .line 1275
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move v2, v3

    move v0, v3

    .line 1277
    :goto_65
    if-ge v2, v10, :cond_86

    aget-wide v6, p2, v2

    invoke-static {v6, v7}, Lcom/gen5w/launcher/render/ObdPage;->low(D)Z

    move-result v1

    if-eqz v1, :cond_7f

    add-int/lit8 v1, v0, 0x1

    if-lez v0, :cond_83

    const-string v0, ", "

    :goto_75
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget-object v6, v4, v2

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v0, v1

    :cond_7f
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_65

    :cond_83
    const-string v0, ""

    goto :goto_75

    .line 1278
    :cond_86
    if-lez v0, :cond_c6

    new-array v1, v8, [Ljava/lang/String;

    const-string v2, "2"

    aput-object v2, v1, v3

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    if-le v0, v8, :cond_c1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\ud0c0\uc774\uc5b4 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\uac1c"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_ae
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \uacf5\uae30\uc555\uc774 \ub0ae\uc544\uc694"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v9

    move-object v0, v1

    goto/16 :goto_10

    :cond_c1
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_ae

    :cond_c6
    new-array v0, v8, [Ljava/lang/String;

    const-string v1, "0"

    aput-object v1, v0, v3

    const-string v1, "OBD \uc5f0\uacb0\ub428"

    aput-object v1, v0, v9

    goto/16 :goto_10

    .line 1280
    :cond_d2
    const-string v1, "nocar"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e6

    new-array v0, v8, [Ljava/lang/String;

    const-string v1, "1"

    aput-object v1, v0, v3

    const-string v1, "\uc5b4\ub311\ud130\ub294 \uc5f0\uacb0\ub410\uc9c0\ub9cc \ucc28\uac00 \uc751\ub2f5\ud558\uc9c0 \uc54a\uc544\uc694"

    aput-object v1, v0, v9

    goto/16 :goto_10

    .line 1281
    :cond_e6
    const-string v1, "connecting"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f6

    const-string v1, "starting"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_102

    :cond_f6
    new-array v0, v8, [Ljava/lang/String;

    const-string v1, "1"

    aput-object v1, v0, v3

    const-string v1, "OBD \uc5b4\ub311\ud130\uc5d0 \uc5f0\uacb0\ud558\ub294 \uc911"

    aput-object v1, v0, v9

    goto/16 :goto_10

    .line 1282
    :cond_102
    const-string v1, "sleep"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_116

    new-array v0, v8, [Ljava/lang/String;

    const-string v1, "1"

    aput-object v1, v0, v3

    const-string v1, "OBD \uc5b4\ub311\ud130 \uc808\uc804 \uc911"

    aput-object v1, v0, v9

    goto/16 :goto_10

    .line 1283
    :cond_116
    const-string v1, "paused"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_12a

    new-array v0, v8, [Ljava/lang/String;

    const-string v1, "1"

    aput-object v1, v0, v3

    const-string v1, "\ucc28\ub7c9 \uc810\uac80 \uc911"

    aput-object v1, v0, v9

    goto/16 :goto_10

    .line 1284
    :cond_12a
    const-string v1, "idle"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13e

    new-array v0, v8, [Ljava/lang/String;

    const-string v1, "1"

    aput-object v1, v0, v3

    const-string v1, "OBD \uc5b4\ub311\ud130\ub97c \ucc3e\uc9c0 \uc54a\ub294 \uc911 \u00b7 \ub20c\ub7ec\uc11c \ub2e4\uc2dc \uc5f0\uacb0"

    aput-object v1, v0, v9

    goto/16 :goto_10

    .line 1285
    :cond_13e
    const-string v1, "off"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_14e

    const-string v1, "disabled"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15a

    :cond_14e
    new-array v0, v8, [Ljava/lang/String;

    const-string v1, "2"

    aput-object v1, v0, v3

    const-string v1, "OBD \uc5f0\uacb0\uc774 \uaebc\uc838 \uc788\uc5b4\uc694 \u00b7 \ub20c\ub7ec\uc11c \ucf1c\uae30"

    aput-object v1, v0, v9

    goto/16 :goto_10

    .line 1286
    :cond_15a
    const-string v1, "fail"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_16a

    const-string v1, "stale"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_176

    :cond_16a
    new-array v0, v8, [Ljava/lang/String;

    const-string v1, "2"

    aput-object v1, v0, v3

    const-string v1, "\uc5b4\ub311\ud130\uc5d0 \uc5f0\uacb0\ud558\uc9c0 \ubabb\ud588\uc5b4\uc694 \u00b7 \ub20c\ub7ec\uc11c \uc124\uc815"

    aput-object v1, v0, v9

    goto/16 :goto_10

    .line 1287
    :cond_176
    new-array v0, v8, [Ljava/lang/String;

    const-string v1, "2"

    aput-object v1, v0, v3

    const-string v1, "OBD \uc5b4\ub311\ud130\uac00 \uc5c6\uc5b4\uc694 \u00b7 \ub20c\ub7ec\uc11c \ub4f1\ub85d"

    aput-object v1, v0, v9

    goto/16 :goto_10
.end method

.method private stop()V
    .registers 3

    .prologue
    const/4 v1, 0x0

    .line 848
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->held:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 849
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage;->sliding:Z

    iput-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage;->dragging:Z

    iput-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage;->tracking:Z

    .line 850
    iput-object v1, p0, Lcom/gen5w/launcher/render/ObdPage;->under:Landroid/view/View;

    .line 851
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->speed:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->speed:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    .line 852
    :cond_18
    iput-object v1, p0, Lcom/gen5w/launcher/render/ObdPage;->speed:Landroid/view/VelocityTracker;

    .line 853
    return-void
.end method

.method private static tabAt(FI)I
    .registers 5

    .prologue
    const/high16 v2, 0x43810000    # 258.0f

    .line 549
    sub-float v0, p0, v2

    const/high16 v1, 0x43300000    # 176.0f

    div-float/2addr v0, v1

    float-to-int v0, v0

    .line 550
    cmpl-float v1, p0, v2

    if-ltz v1, :cond_f

    if-ge v0, p1, :cond_f

    :goto_e
    return v0

    :cond_f
    const/4 v0, -0x1

    goto :goto_e
.end method

.method private static talk(II)Ljava/lang/String;
    .registers 5

    .prologue
    .line 970
    new-instance v1, Ljava/net/Socket;

    invoke-direct {v1}, Ljava/net/Socket;-><init>()V

    .line 972
    :try_start_5
    new-instance v0, Ljava/net/InetSocketAddress;

    const-string v2, "127.0.0.1"

    invoke-direct {v0, v2, p0}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    const/16 v2, 0x190

    invoke-virtual {v1, v0, v2}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    .line 973
    invoke-virtual {v1, p1}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 974
    invoke-virtual {v1}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->all(Ljava/io/InputStream;)Ljava/lang/String;
    :try_end_1b
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_1b} :catch_20
    .catchall {:try_start_5 .. :try_end_1b} :catchall_28

    move-result-object v0

    .line 978
    :try_start_1c
    invoke-virtual {v1}, Ljava/net/Socket;->close()V
    :try_end_1f
    .catch Ljava/lang/Throwable; {:try_start_1c .. :try_end_1f} :catch_2d

    .line 976
    :goto_1f
    return-object v0

    .line 975
    :catch_20
    move-exception v0

    .line 976
    const/4 v0, 0x0

    .line 978
    :try_start_22
    invoke-virtual {v1}, Ljava/net/Socket;->close()V
    :try_end_25
    .catch Ljava/lang/Throwable; {:try_start_22 .. :try_end_25} :catch_26

    goto :goto_1f

    :catch_26
    move-exception v1

    goto :goto_1f

    :catchall_28
    move-exception v0

    :try_start_29
    invoke-virtual {v1}, Ljava/net/Socket;->close()V
    :try_end_2c
    .catch Ljava/lang/Throwable; {:try_start_29 .. :try_end_2c} :catch_2f

    .line 979
    :goto_2c
    throw v0

    .line 978
    :catch_2d
    move-exception v1

    goto :goto_1f

    :catch_2f
    move-exception v1

    goto :goto_2c
.end method

.method private tap(FF)V
    .registers 8

    .prologue
    const/4 v2, 0x1

    .line 878
    const/high16 v0, 0x42980000    # 76.0f

    cmpg-float v0, p2, v0

    if-ltz v0, :cond_22

    const v0, 0x441dc000    # 631.0f

    cmpl-float v0, p2, v0

    if-gez v0, :cond_22

    sget-object v0, Lcom/gen5w/launcher/render/ObdPage;->LEFT:[F

    aget v0, v0, v2

    cmpg-float v0, p1, v0

    if-ltz v0, :cond_22

    sget-object v0, Lcom/gen5w/launcher/render/ObdPage;->LEFT:[F

    aget v0, v0, v2

    const v1, 0x44138000    # 590.0f

    add-float/2addr v0, v1

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_23

    .line 894
    :cond_22
    :goto_22
    return-void

    .line 879
    :cond_23
    const v0, 0x440a8000    # 554.0f

    cmpg-float v0, p2, v0

    if-ltz v0, :cond_34

    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->data:Ljava/util/Map;

    iget-boolean v1, p0, Lcom/gen5w/launcher/render/ObdPage;->reached:Z

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/ObdPage;->troubled(Ljava/util/Map;Z)Z

    move-result v0

    if-nez v0, :cond_3a

    .line 880
    :cond_34
    iput-boolean v2, p0, Lcom/gen5w/launcher/render/ObdPage;->viewing:Z

    .line 881
    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage;->layer()V

    goto :goto_22

    .line 884
    :cond_3a
    # KM: 꺼 둔 연결은 여기서도 켤 수 있다
    const-string v0, "disabled"

    iget-object v1, p0, Lcom/gen5w/launcher/render/ObdPage;->data:Ljava/util/Map;

    const-string v2, "obd"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :km_linked

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/ObdPage;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/KmObd;->set(Landroid/content/Context;Z)V

    goto/16 :goto_22

    :km_linked
    const-string v0, "idle"

    iget-object v1, p0, Lcom/gen5w/launcher/render/ObdPage;->data:Ljava/util/Map;

    const-string v2, "obd"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_52

    .line 885
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/ObdPage;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->again(Landroid/content/Context;)V

    goto :goto_22

    .line 889
    :cond_52
    :try_start_52
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/ObdPage;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.MAIN"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    new-instance v2, Landroid/content/ComponentName;

    const-string v3, "com.palisade.aawidget"

    const-string v4, "com.palisade.aawidget.SettingsActivity"

    invoke-direct {v2, v3, v4}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v1

    const/high16 v2, 0x10000000

    .line 890
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v1

    .line 889
    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_73
    .catch Ljava/lang/Throwable; {:try_start_52 .. :try_end_73} :catch_74

    goto :goto_22

    .line 891
    :catch_74
    move-exception v0

    .line 892
    const-string v1, "KmObd"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "settings: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_22
.end method

.method static text(DI)Ljava/lang/String;
    .registers 9

    .prologue
    .line 1005
    cmpl-double v0, p0, p0

    if-eqz v0, :cond_7

    const-string v0, "--"

    :goto_6
    return-object v0

    :cond_7
    if-nez p2, :cond_12

    invoke-static {p0, p1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    :cond_12
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "%."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "f"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v0, v1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_6
.end method

.method static toFront()V
    .registers 2

    .prologue
    .line 915
    sget-object v0, Lcom/gen5w/launcher/render/ObdPage;->last:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gen5w/launcher/render/ObdPage;

    .line 916
    if-eqz v0, :cond_1a

    iget-object v1, v0, Lcom/gen5w/launcher/render/ObdPage;->front:Lcom/gen5w/launcher/render/FrontPage;

    if-eqz v1, :cond_1a

    iget-object v1, v0, Lcom/gen5w/launcher/render/ObdPage;->glide:Landroid/animation/ValueAnimator;

    if-nez v1, :cond_1a

    iget-boolean v1, v0, Lcom/gen5w/launcher/render/ObdPage;->dragging:Z

    if-nez v1, :cond_1a

    iget-boolean v1, v0, Lcom/gen5w/launcher/render/ObdPage;->sliding:Z

    if-eqz v1, :cond_1b

    .line 919
    :cond_1a
    :goto_1a
    return-void

    .line 917
    :cond_1b
    invoke-direct {v0}, Lcom/gen5w/launcher/render/ObdPage;->checking()Z

    move-result v1

    if-eqz v1, :cond_24

    invoke-direct {v0}, Lcom/gen5w/launcher/render/ObdPage;->closeCheck()V

    .line 918
    :cond_24
    iget v1, v0, Lcom/gen5w/launcher/render/ObdPage;->page:I

    if-eqz v1, :cond_2e

    invoke-direct {v0}, Lcom/gen5w/launcher/render/ObdPage;->gather()Z

    move-result v1

    if-eqz v1, :cond_1a

    :cond_2e
    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gen5w/launcher/render/ObdPage;->finish(I)V

    goto :goto_1a
.end method

.method private touchCheck(FF)V
    .registers 11

    .prologue
    const/4 v0, -0x1

    const/high16 v7, 0x44030000    # 524.0f

    const/high16 v5, 0x43df0000    # 446.0f

    const/high16 v6, 0x41d00000    # 26.0f

    const/4 v4, 0x1

    .line 485
    sget-object v1, Lcom/gen5w/launcher/render/ObdPage;->LEFT:[F

    const/4 v2, 0x0

    aget v1, v1, v2

    sub-float v2, p1, v1

    .line 486
    const/high16 v1, 0x42980000    # 76.0f

    sub-float v1, p2, v1

    .line 487
    const/4 v3, 0x0

    cmpg-float v3, v2, v3

    if-ltz v3, :cond_2a

    const/4 v3, 0x0

    cmpg-float v3, v1, v3

    if-ltz v3, :cond_2a

    const/high16 v3, 0x44e60000    # 1840.0f

    cmpl-float v3, v2, v3

    if-gtz v3, :cond_2a

    const v3, 0x440ac000    # 555.0f

    cmpl-float v3, v1, v3

    if-lez v3, :cond_2b

    .line 522
    :cond_2a
    :goto_2a
    return-void

    .line 488
    :cond_2b
    sget-boolean v3, Lcom/gen5w/launcher/render/ObdPage;->sure:Z

    if-eqz v3, :cond_78

    .line 489
    cmpl-float v0, v1, v5

    if-ltz v0, :cond_4c

    cmpg-float v0, v1, v7

    if-gez v0, :cond_4c

    const v0, 0x44688000    # 930.0f

    cmpl-float v0, v2, v0

    if-lez v0, :cond_4c

    const v0, 0x449c4000    # 1250.0f

    cmpg-float v0, v2, v0

    if-gez v0, :cond_4c

    .line 490
    invoke-static {v4}, Lcom/gen5w/launcher/render/ObdPage;->check(Z)V

    .line 491
    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage;->layer()V

    goto :goto_2a

    .line 492
    :cond_4c
    cmpl-float v0, v1, v5

    if-ltz v0, :cond_62

    cmpg-float v0, v1, v7

    if-gez v0, :cond_62

    const v0, 0x44138000    # 590.0f

    cmpl-float v0, v2, v0

    if-lez v0, :cond_62

    const v0, 0x44638000    # 910.0f

    cmpg-float v0, v2, v0

    if-ltz v0, :cond_6f

    :cond_62
    const/high16 v0, 0x42800000    # 64.0f

    cmpg-float v0, v1, v0

    if-gez v0, :cond_2a

    const v0, 0x44d0c000    # 1670.0f

    cmpl-float v0, v2, v0

    if-lez v0, :cond_2a

    .line 493
    :cond_6f
    const/4 v0, 0x0

    sput-boolean v0, Lcom/gen5w/launcher/render/ObdPage;->sure:Z

    .line 494
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->checker:Lcom/gen5w/launcher/render/ObdPage$Card;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/ObdPage$Card;->invalidate()V

    goto :goto_2a

    .line 498
    :cond_78
    invoke-static {}, Lcom/gen5w/launcher/render/ObdPage;->mayClear()Z

    move-result v3

    if-eqz v3, :cond_a0

    cmpl-float v3, v1, v5

    if-ltz v3, :cond_a0

    cmpg-float v3, v1, v7

    if-gez v3, :cond_a0

    .line 499
    cmpl-float v1, v2, v6

    if-ltz v1, :cond_2a

    const/high16 v1, 0x43a30000    # 326.0f

    cmpg-float v1, v2, v1

    if-gez v1, :cond_2a

    invoke-static {}, Lcom/gen5w/launcher/render/ObdPage;->faults()Z

    move-result v1

    if-eqz v1, :cond_2a

    .line 500
    sput v0, Lcom/gen5w/launcher/render/ObdPage;->asked:I

    .line 501
    sput-boolean v4, Lcom/gen5w/launcher/render/ObdPage;->sure:Z

    .line 502
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->checker:Lcom/gen5w/launcher/render/ObdPage$Card;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/ObdPage$Card;->invalidate()V

    goto :goto_2a

    .line 506
    :cond_a0
    const/high16 v3, 0x42800000    # 64.0f

    cmpg-float v3, v1, v3

    if-gez v3, :cond_ef

    .line 507
    const v1, 0x44d0c000    # 1670.0f

    cmpl-float v1, v2, v1

    if-lez v1, :cond_b2

    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage;->closeCheck()V

    goto/16 :goto_2a

    :cond_b2
    const v1, 0x44b7c000    # 1470.0f

    cmpl-float v1, v2, v1

    if-lez v1, :cond_c5

    sget v1, Lcom/gen5w/launcher/render/ObdPage;->phase:I

    if-eq v1, v4, :cond_c5

    .line 508
    invoke-static {}, Lcom/gen5w/launcher/render/ObdPage;->check()V

    .line 509
    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage;->layer()V

    goto/16 :goto_2a

    .line 510
    :cond_c5
    sget v1, Lcom/gen5w/launcher/render/ObdPage;->phase:I

    const/4 v3, 0x2

    if-ne v1, v3, :cond_2a

    const v1, 0x44b7c000    # 1470.0f

    cmpg-float v1, v2, v1

    if-gtz v1, :cond_2a

    .line 511
    sget-object v1, Lcom/gen5w/launcher/render/ObdPage;->groups:[Ljava/lang/String;

    array-length v1, v1

    invoke-static {v2, v1}, Lcom/gen5w/launcher/render/ObdPage;->tabAt(FI)I

    move-result v1

    .line 512
    sget v2, Lcom/gen5w/launcher/render/ObdPage;->asked:I

    if-ltz v2, :cond_e5

    sput v0, Lcom/gen5w/launcher/render/ObdPage;->asked:I

    .line 514
    :cond_de
    :goto_de
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->checker:Lcom/gen5w/launcher/render/ObdPage$Card;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/ObdPage$Card;->invalidate()V

    goto/16 :goto_2a

    .line 513
    :cond_e5
    if-ltz v1, :cond_de

    sget-object v0, Lcom/gen5w/launcher/render/ObdPage;->groups:[Ljava/lang/String;

    array-length v0, v0

    if-le v0, v4, :cond_de

    sput v1, Lcom/gen5w/launcher/render/ObdPage;->group:I

    goto :goto_de

    .line 518
    :cond_ef
    sub-float v3, v2, v6

    const v4, 0x4380c000    # 257.5f

    div-float/2addr v3, v4

    float-to-int v3, v3

    const/high16 v4, 0x42900000    # 72.0f

    sub-float/2addr v1, v4

    const/high16 v4, 0x42be0000    # 95.0f

    div-float/2addr v1, v4

    float-to-int v1, v1

    mul-int/lit8 v1, v1, 0x7

    add-int/2addr v1, v3

    .line 519
    sget v4, Lcom/gen5w/launcher/render/ObdPage;->phase:I

    const/4 v5, 0x2

    if-ne v4, v5, :cond_2a

    cmpg-float v2, v2, v6

    if-ltz v2, :cond_2a

    const/4 v2, 0x7

    if-ge v3, v2, :cond_2a

    invoke-static {}, Lcom/gen5w/launcher/render/ObdPage;->seen()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2a

    .line 520
    sget v2, Lcom/gen5w/launcher/render/ObdPage;->asked:I

    if-ne v2, v1, :cond_123

    :goto_11a
    sput v0, Lcom/gen5w/launcher/render/ObdPage;->asked:I

    .line 521
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->checker:Lcom/gen5w/launcher/render/ObdPage$Card;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/ObdPage$Card;->invalidate()V

    goto/16 :goto_2a

    :cond_123
    move v0, v1

    .line 520
    goto :goto_11a
.end method

.method static troubled(Ljava/util/Map;Z)Z
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;Z)Z"
        }
    .end annotation

    .prologue
    const/4 v1, 0x1

    .line 1263
    if-nez p1, :cond_4

    .line 1265
    :goto_3
    return v1

    .line 1264
    :cond_4
    const-string v0, "obd"

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 1265
    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_33

    const-string v2, "1"

    const-string v3, "parked"

    invoke-interface {p0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_30

    const-string v2, "on"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_33

    const-string v2, "paused"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    :cond_30
    move v0, v1

    :goto_31
    move v1, v0

    goto :goto_3

    :cond_33
    const/4 v0, 0x0

    goto :goto_31
.end method

.method static twoWheels(Ljava/util/Map;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .prologue
    .line 1140
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v0, "k.no"

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, ",awdNm,"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    return v0
.end method

.method static tyres(Ljava/util/Map;)[D
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)[D"
        }
    .end annotation

    .prologue
    const-wide/high16 v4, 0x7ff8000000000000L    # Double.NaN

    const/4 v11, 0x4

    const/4 v10, 0x3

    const/4 v8, 0x1

    const/4 v2, 0x0

    .line 1108
    new-array v1, v11, [D

    new-array v0, v8, [Ljava/lang/String;

    const-string v3, "obdTpFl"

    aput-object v3, v0, v2

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v6

    aput-wide v6, v1, v2

    new-array v0, v8, [Ljava/lang/String;

    const-string v3, "obdTpFr"

    aput-object v3, v0, v2

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v6

    aput-wide v6, v1, v8

    const/4 v0, 0x2

    new-array v3, v8, [Ljava/lang/String;

    const-string v6, "obdTpRl"

    aput-object v6, v3, v2

    invoke-static {p0, v3}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v6

    aput-wide v6, v1, v0

    new-array v0, v8, [Ljava/lang/String;

    const-string v3, "obdTpRr"

    aput-object v3, v0, v2

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v6

    aput-wide v6, v1, v10

    .line 1109
    aget-wide v6, v1, v2

    aget-wide v8, v1, v2

    cmpl-double v0, v6, v8

    if-eqz v0, :cond_49

    aget-wide v6, v1, v10

    aget-wide v8, v1, v10

    cmpl-double v0, v6, v8

    if-nez v0, :cond_4b

    :cond_49
    move-object v0, v1

    .line 1121
    :goto_4a
    return-object v0

    .line 1110
    :cond_4b
    const-string v0, "huTpP"

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmGuide;->tyres(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1111
    if-nez v0, :cond_5c

    new-array v0, v2, [Ljava/lang/String;

    .line 1112
    :goto_57
    array-length v3, v0

    if-eq v3, v11, :cond_63

    move-object v0, v1

    goto :goto_4a

    .line 1111
    :cond_5c
    const-string v3, "/"

    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    goto :goto_57

    :cond_63
    move v6, v2

    .line 1113
    :goto_64
    if-ge v6, v11, :cond_a1

    .line 1115
    :try_start_66
    aget-object v2, v0, v6

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v2

    .line 1116
    const-wide/high16 v8, 0x402e000000000000L    # 15.0

    cmpl-double v7, v2, v8

    if-ltz v7, :cond_85

    const-wide v8, 0x4051800000000000L    # 70.0

    cmpg-double v7, v2, v8

    if-gtz v7, :cond_85

    :goto_7f
    aput-wide v2, v1, v6
    :try_end_81
    .catch Ljava/lang/NumberFormatException; {:try_start_66 .. :try_end_81} :catch_9d

    .line 1113
    :goto_81
    add-int/lit8 v2, v6, 0x1

    move v6, v2

    goto :goto_64

    .line 1116
    :cond_85
    const-wide/high16 v8, 0x4059000000000000L    # 100.0

    cmpl-double v7, v2, v8

    if-ltz v7, :cond_9b

    const-wide v8, 0x407e300000000000L    # 483.0

    cmpg-double v7, v2, v8

    if-gtz v7, :cond_9b

    const-wide v8, 0x401b947ae147ae14L    # 6.895

    div-double/2addr v2, v8

    goto :goto_7f

    :cond_9b
    move-wide v2, v4

    goto :goto_7f

    .line 1117
    :catch_9d
    move-exception v2

    .line 1118
    aput-wide v4, v1, v6

    goto :goto_81

    :cond_a1
    move-object v0, v1

    .line 1121
    goto :goto_4a
.end method

.method static value(Ljava/util/Map;Ljava/lang/String;)D
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")D"
        }
    .end annotation

    .prologue
    .line 1012
    const-string v0, "rpm"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "obdRpm"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const-wide/16 v2, 0x0

    const-wide v4, 0x40c1940000000000L    # 9000.0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/ObdPage;->in(DDD)D

    move-result-wide v0

    .line 1064
    :cond_1f
    :goto_1f
    return-wide v0

    .line 1013
    :cond_20
    const-string v0, "boost"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_72

    .line 1014
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "obdMap"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v4, 0x4079000000000000L    # 400.0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/ObdPage;->in(DDD)D

    move-result-wide v6

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "obdBaro"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const-wide/high16 v2, 0x404e000000000000L    # 60.0

    const-wide v4, 0x405b800000000000L    # 110.0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/ObdPage;->in(DDD)D

    move-result-wide v0

    cmpl-double v2, v0, v0

    if-nez v2, :cond_6c

    :goto_57
    sub-double v0, v6, v0

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    div-double/2addr v0, v2

    .line 1015
    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v2

    const-wide v4, 0x3f747ae147ae147bL    # 0.005

    cmpg-double v2, v2, v4

    if-gez v2, :cond_1f

    const-wide/16 v0, 0x0

    goto :goto_1f

    .line 1014
    :cond_6c
    const-wide v0, 0x4059533333333333L    # 101.3

    goto :goto_57

    .line 1017
    :cond_72
    const-string v0, "coolant"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_92

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "obdCoolant"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const-wide/high16 v2, -0x3fbc000000000000L    # -40.0

    const-wide v4, 0x4062c00000000000L    # 150.0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/ObdPage;->in(DDD)D

    move-result-wide v0

    goto :goto_1f

    .line 1018
    :cond_92
    const-string v0, "iat"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "obdIat"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const-wide/high16 v2, -0x3fbc000000000000L    # -40.0

    const-wide v4, 0x406ae00000000000L    # 215.0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/ObdPage;->in(DDD)D

    move-result-wide v0

    goto/16 :goto_1f

    .line 1019
    :cond_b3
    const-string v0, "load"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "obdLoad"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const-wide/16 v2, 0x0

    const-wide/high16 v4, 0x4059000000000000L    # 100.0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/ObdPage;->in(DDD)D

    move-result-wide v0

    goto/16 :goto_1f

    .line 1020
    :cond_d1
    const-string v0, "thr"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ef

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "obdThr"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const-wide/16 v2, 0x0

    const-wide/high16 v4, 0x4059000000000000L    # 100.0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/ObdPage;->in(DDD)D

    move-result-wide v0

    goto/16 :goto_1f

    .line 1021
    :cond_ef
    const-string v0, "cat"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_115

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "obdCat1"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "obdCat2"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const-wide/high16 v2, -0x3fbc000000000000L    # -40.0

    const-wide v4, 0x4092c00000000000L    # 1200.0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/ObdPage;->in(DDD)D

    move-result-wide v0

    goto/16 :goto_1f

    .line 1022
    :cond_115
    const-string v0, "timing"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_149

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "obdRpm"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmpl-double v0, v0, v2

    if-lez v0, :cond_145

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "obdTiming"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const-wide/high16 v2, -0x3fb0000000000000L    # -64.0

    const-wide/high16 v4, 0x4050000000000000L    # 64.0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/ObdPage;->in(DDD)D

    move-result-wide v0

    goto/16 :goto_1f

    :cond_145
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    goto/16 :goto_1f

    .line 1023
    :cond_149
    const-string v0, "torque"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16d

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "obdTorque"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const-wide v2, -0x3fa0c00000000000L    # -125.0

    const-wide v4, 0x4060400000000000L    # 130.0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/ObdPage;->in(DDD)D

    move-result-wide v0

    goto/16 :goto_1f

    .line 1024
    :cond_16d
    const-string v0, "map"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18b

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "obdMap"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v4, 0x4079000000000000L    # 400.0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/ObdPage;->in(DDD)D

    move-result-wide v0

    goto/16 :goto_1f

    .line 1025
    :cond_18b
    const-string v0, "maf"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1ac

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "obdMaf"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const-wide/16 v2, 0x0

    const-wide v4, 0x4085e00000000000L    # 700.0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/ObdPage;->in(DDD)D

    move-result-wide v0

    goto/16 :goto_1f

    .line 1026
    :cond_1ac
    const-string v0, "rail"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d6

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "obdRail"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const-wide v2, 0x408f400000000000L    # 1000.0

    div-double/2addr v0, v2

    const-wide v2, 0x3f50624dd2f1a9fcL    # 0.001

    const-wide v4, 0x4072c00000000000L    # 300.0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/ObdPage;->in(DDD)D

    move-result-wide v0

    goto/16 :goto_1f

    .line 1027
    :cond_1d6
    const-string v0, "stft"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f4

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "obdStft1"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const-wide/high16 v2, -0x3fa7000000000000L    # -100.0

    const-wide/high16 v4, 0x4059000000000000L    # 100.0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/ObdPage;->in(DDD)D

    move-result-wide v0

    goto/16 :goto_1f

    .line 1028
    :cond_1f4
    const-string v0, "ltft"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_212

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "obdLtft1"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const-wide/high16 v2, -0x3fa7000000000000L    # -100.0

    const-wide/high16 v4, 0x4059000000000000L    # 100.0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/ObdPage;->in(DDD)D

    move-result-wide v0

    goto/16 :goto_1f

    .line 1029
    :cond_212
    const-string v0, "fuelRate"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_230

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "obdFuel"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const-wide/16 v2, 0x0

    const-wide/high16 v4, 0x4069000000000000L    # 200.0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/ObdPage;->in(DDD)D

    move-result-wide v0

    goto/16 :goto_1f

    .line 1030
    :cond_230
    const-string v0, "baro"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24e

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "obdBaro"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const-wide/high16 v2, 0x4044000000000000L    # 40.0

    const-wide/high16 v4, 0x405e000000000000L    # 120.0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/ObdPage;->in(DDD)D

    move-result-wide v0

    goto/16 :goto_1f

    .line 1031
    :cond_24e
    const-string v0, "fuel"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_26c

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "obdFuelPct"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const-wide/16 v2, 0x0

    const-wide/high16 v4, 0x4059000000000000L    # 100.0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/ObdPage;->in(DDD)D

    move-result-wide v0

    goto/16 :goto_1f

    .line 1032
    :cond_26c
    const-string v0, "fuelL"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_28a

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "obdFuelL"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const-wide/16 v2, 0x0

    const-wide/high16 v4, 0x405e000000000000L    # 120.0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/ObdPage;->in(DDD)D

    move-result-wide v0

    goto/16 :goto_1f

    .line 1033
    :cond_28a
    const-string v0, "volt"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2b2

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "obdBatV"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "obdVolt"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "obdClusterV"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const-wide/high16 v2, 0x4014000000000000L    # 5.0

    const-wide/high16 v4, 0x4034000000000000L    # 20.0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/ObdPage;->in(DDD)D

    move-result-wide v0

    goto/16 :goto_1f

    .line 1034
    :cond_2b2
    const-string v0, "atf"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2d0

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "obdAtf"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const-wide/high16 v2, -0x3fbc000000000000L    # -40.0

    const-wide/high16 v4, 0x4069000000000000L    # 200.0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/ObdPage;->in(DDD)D

    move-result-wide v0

    goto/16 :goto_1f

    .line 1035
    :cond_2d0
    const-string v0, "hevSoc"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2f1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "obdHevSoc"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const-wide v2, 0x3fb999999999999aL    # 0.1

    const-wide/high16 v4, 0x4059000000000000L    # 100.0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/ObdPage;->in(DDD)D

    move-result-wide v0

    goto/16 :goto_1f

    .line 1036
    :cond_2f1
    const-string v0, "batKw"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_328

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "obdHevV"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "obdHevA"

    aput-object v4, v2, v3

    invoke-static {p0, v2}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v2

    mul-double/2addr v0, v2

    const-wide v2, 0x408f400000000000L    # 1000.0

    div-double/2addr v0, v2

    const-wide v2, -0x3f9d400000000000L    # -150.0

    const-wide v4, 0x4062c00000000000L    # 150.0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/ObdPage;->in(DDD)D

    move-result-wide v0

    goto/16 :goto_1f

    .line 1037
    :cond_328
    const-string v0, "gear"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_350

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "obdGearX"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "obdEcuGear"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "obdGear"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v4, 0x4024000000000000L    # 10.0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/ObdPage;->in(DDD)D

    move-result-wide v0

    goto/16 :goto_1f

    .line 1038
    :cond_350
    const-string v0, "batV"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_371

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "obdHevV"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    const-wide v4, 0x407c200000000000L    # 450.0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/ObdPage;->in(DDD)D

    move-result-wide v0

    goto/16 :goto_1f

    .line 1039
    :cond_371
    const-string v0, "batT"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_392

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "obdHevT"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const-wide/high16 v2, -0x3fbc000000000000L    # -40.0

    const-wide v4, 0x4056800000000000L    # 90.0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/ObdPage;->in(DDD)D

    move-result-wide v0

    goto/16 :goto_1f

    .line 1040
    :cond_392
    const-string v0, "batA"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3b6

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "obdHevA"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const-wide v2, -0x3f80c00000000000L    # -500.0

    const-wide v4, 0x407f400000000000L    # 500.0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/ObdPage;->in(DDD)D

    move-result-wide v0

    goto/16 :goto_1f

    .line 1041
    :cond_3b6
    const-string v0, "speed"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3dc

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "obdSpeed"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "speed"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const-wide/16 v2, 0x0

    const-wide v4, 0x4072b00000000000L    # 299.0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/ObdPage;->in(DDD)D

    move-result-wide v0

    goto/16 :goto_1f

    .line 1042
    :cond_3dc
    const-string v0, "accel"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3fa

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "accel"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const-wide/16 v2, 0x0

    const-wide/high16 v4, 0x4059000000000000L    # 100.0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/ObdPage;->in(DDD)D

    move-result-wide v0

    goto/16 :goto_1f

    .line 1043
    :cond_3fa
    const-string v0, "eco"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_43f

    .line 1044
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "obdFuel"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "obdSpeed"

    aput-object v4, v2, v3

    const/4 v3, 0x1

    const-string v4, "speed"

    aput-object v4, v2, v3

    invoke-static {p0, v2}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v2

    .line 1045
    const-wide v4, 0x3fb999999999999aL    # 0.1

    cmpl-double v4, v0, v4

    if-lez v4, :cond_43b

    const-wide/high16 v4, 0x4008000000000000L    # 3.0

    cmpl-double v4, v2, v4

    if-lez v4, :cond_43b

    const-wide v4, 0x4058f9999999999aL    # 99.9

    div-double v0, v2, v0

    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    goto/16 :goto_1f

    :cond_43b
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    goto/16 :goto_1f

    .line 1047
    :cond_43f
    const-string v0, "range"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_460

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "range"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    const-wide v4, 0x409f400000000000L    # 2000.0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/ObdPage;->in(DDD)D

    move-result-wide v0

    goto/16 :goto_1f

    .line 1048
    :cond_460
    const-string v0, "trip"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4af

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "startOdo"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    const-wide v4, 0x413e848000000000L    # 2000000.0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/ObdPage;->in(DDD)D

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmpl-double v0, v0, v2

    if-lez v0, :cond_4ab

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "odo"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "startOdo"

    aput-object v4, v2, v3

    invoke-static {p0, v2}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v2

    sub-double/2addr v0, v2

    const-wide/16 v2, 0x0

    const-wide v4, 0x40b3880000000000L    # 5000.0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/ObdPage;->in(DDD)D

    move-result-wide v0

    goto/16 :goto_1f

    :cond_4ab
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    goto/16 :goto_1f

    .line 1049
    :cond_4af
    const-string v0, "time"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4d3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "runTime"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const-wide/high16 v2, 0x404e000000000000L    # 60.0

    div-double/2addr v0, v2

    const-wide/16 v2, 0x0

    const-wide v4, 0x40b7700000000000L    # 6000.0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/ObdPage;->in(DDD)D

    move-result-wide v0

    goto/16 :goto_1f

    .line 1050
    :cond_4d3
    const-string v0, "odo"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4f9

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "odo"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "k.odo"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    const-wide v4, 0x413e848000000000L    # 2000000.0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/ObdPage;->in(DDD)D

    move-result-wide v0

    goto/16 :goto_1f

    .line 1051
    :cond_4f9
    const-string v0, "amb"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_51c

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "obdAmb"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "ambient"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const-wide/high16 v2, -0x3fbc000000000000L    # -40.0

    const-wide/high16 v4, 0x404e000000000000L    # 60.0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/ObdPage;->in(DDD)D

    move-result-wide v0

    goto/16 :goto_1f

    .line 1052
    :cond_51c
    const-string v0, "clr"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_53d

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "obdClrDist"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const-wide/16 v2, 0x0

    const-wide v4, 0x40efffe000000000L    # 65535.0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/ObdPage;->in(DDD)D

    move-result-wide v0

    goto/16 :goto_1f

    .line 1053
    :cond_53d
    const-string v0, "engNm"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_56e

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "obdTorque"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "k.refNm"

    aput-object v4, v2, v3

    invoke-static {p0, v2}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v2

    mul-double/2addr v0, v2

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    div-double/2addr v0, v2

    const-wide/high16 v2, -0x3f97000000000000L    # -200.0

    const-wide v4, 0x408c200000000000L    # 900.0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/ObdPage;->in(DDD)D

    move-result-wide v0

    goto/16 :goto_1f

    .line 1054
    :cond_56e
    const-string v0, "engPs"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5b2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "obdTorque"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "k.refNm"

    aput-object v4, v2, v3

    invoke-static {p0, v2}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v2

    mul-double/2addr v0, v2

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    div-double/2addr v0, v2

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "obdRpm"

    aput-object v4, v2, v3

    invoke-static {p0, v2}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v2

    mul-double/2addr v0, v2

    const-wide v2, 0x40bb6e0000000000L    # 7022.0

    div-double/2addr v0, v2

    const-wide/high16 v2, -0x3f97000000000000L    # -200.0

    const-wide v4, 0x408c200000000000L    # 900.0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/ObdPage;->in(DDD)D

    move-result-wide v0

    goto/16 :goto_1f

    .line 1055
    :cond_5b2
    const-string v0, "boostUp"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5c2

    const-string v0, "boostTo"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_60e

    .line 1056
    :cond_5c2
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "k."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v6

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "obdBaro"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const-wide/high16 v2, 0x404e000000000000L    # 60.0

    const-wide v4, 0x405b800000000000L    # 110.0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/ObdPage;->in(DDD)D

    move-result-wide v0

    .line 1057
    const-wide v2, 0x408f400000000000L    # 1000.0

    div-double v2, v6, v2

    cmpl-double v4, v0, v0

    if-nez v4, :cond_608

    :goto_601
    const-wide/high16 v4, 0x4059000000000000L    # 100.0

    div-double/2addr v0, v4

    sub-double v0, v2, v0

    goto/16 :goto_1f

    :cond_608
    const-wide v0, 0x4059533333333333L    # 101.3

    goto :goto_601

    .line 1059
    :cond_60e
    const-string v0, "cellDiff"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_639

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "k.cellMax"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "k.cellMin"

    aput-object v4, v2, v3

    invoke-static {p0, v2}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v2

    sub-double/2addr v0, v2

    const-wide/16 v2, 0x0

    const-wide/high16 v4, 0x4008000000000000L    # 3.0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/ObdPage;->in(DDD)D

    move-result-wide v0

    goto/16 :goto_1f

    .line 1060
    :cond_639
    const-string v0, "motKw"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_66a

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "k.motNm"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "k.motRpm"

    aput-object v4, v2, v3

    invoke-static {p0, v2}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v2

    mul-double/2addr v0, v2

    const-wide v2, 0x40c2a68000000000L    # 9549.0

    div-double/2addr v0, v2

    const-wide/high16 v2, -0x3f97000000000000L    # -200.0

    const-wide/high16 v4, 0x4069000000000000L    # 200.0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/ObdPage;->in(DDD)D

    move-result-wide v0

    goto/16 :goto_1f

    .line 1061
    :cond_66a
    const-string v0, "tp"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_68e

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_68e

    invoke-static {p0}, Lcom/gen5w/launcher/render/ObdPage;->tyres(Ljava/util/Map;)[D

    move-result-object v0

    const-string v1, "FlFrRlRr"

    const/4 v2, 0x2

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    aget-wide v0, v0, v1

    goto/16 :goto_1f

    .line 1062
    :cond_68e
    const-string v0, "tt"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6cc

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_6cc

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "obdTt"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v3, 0x2

    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const-wide/high16 v2, -0x3fb7000000000000L    # -50.0

    const-wide v4, 0x4062c00000000000L    # 150.0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/ObdPage;->in(DDD)D

    move-result-wide v0

    goto/16 :goto_1f

    .line 1063
    :cond_6cc
    const-string v0, "misE"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6ef

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "k.misE"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "k.misC"

    aput-object v4, v2, v3

    invoke-static {p0, v2}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v2

    add-double/2addr v0, v2

    goto/16 :goto_1f

    .line 1064
    :cond_6ef
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "k."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    goto/16 :goto_1f
.end method

.method private watch(Z)V
    .registers 7

    .prologue
    .line 291
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 292
    if-eqz p1, :cond_33

    iget v0, p0, Lcom/gen5w/launcher/render/ObdPage;->leaf:I

    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->part(I)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_11
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_46

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_30

    const-string v1, ","

    :goto_25
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v4, 0x0

    aget-object v0, v0, v4

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_11

    :cond_30
    const-string v1, ""

    goto :goto_25

    .line 293
    :cond_33
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage;->obd:Z

    if-eqz v0, :cond_46

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/ObdPage;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->drive(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_46

    const-string v0, "awdNm,motNm"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 294
    :cond_46
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/gen5w/launcher/render/ObdPage;->watched:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_53

    .line 297
    :goto_52
    return-void

    .line 295
    :cond_53
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/render/ObdPage;->watched:Ljava/lang/String;

    .line 296
    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "obd_watch"

    sget-object v2, Lcom/gen5w/launcher/render/ObdPage;->watched:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_52
.end method

.method private static words(Ljava/util/Map;Ljava/lang/String;D)Ljava/lang/String;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "D)",
            "Ljava/lang/String;"
        }
    .end annotation

    .prologue
    const/4 v0, 0x0

    const/4 v3, 0x1

    .line 1071
    cmpl-double v1, p2, p2

    if-eqz v1, :cond_7

    .line 1082
    :cond_6
    :goto_6
    return-object v0

    .line 1072
    :cond_7
    double-to-int v1, p2

    .line 1073
    const-string v2, "door"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_51

    .line 1074
    if-nez v1, :cond_15

    const-string v0, "\ubaa8\ub450 \ub2eb\ud798"

    goto :goto_6

    .line 1075
    :cond_15
    invoke-static {v1}, Ljava/lang/Integer;->bitCount(I)I

    move-result v0

    if-le v0, v3, :cond_33

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v1}, Ljava/lang/Integer;->bitCount(I)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uacf3 \uc5f4\ub9bc"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    :cond_33
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/gen5w/launcher/render/ObdPage;->DOORS:[Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->numberOfTrailingZeros(I)I

    move-result v1

    and-int/lit8 v1, v1, 0x3

    aget-object v1, v2, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \uc5f4\ub9bc"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    .line 1077
    :cond_51
    const-string v2, "trunk"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_61

    if-nez v1, :cond_5e

    const-string v0, "\ub2eb\ud798"

    goto :goto_6

    :cond_5e
    const-string v0, "\uc5f4\ub9bc"

    goto :goto_6

    .line 1078
    :cond_61
    const-string v2, "epb"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_71

    if-nez v1, :cond_6e

    const-string v0, "\ud480\ub9bc"

    goto :goto_6

    :cond_6e
    const-string v0, "\uac78\ub9bc"

    goto :goto_6

    .line 1079
    :cond_71
    const-string v2, "beltD"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_81

    const-string v2, "beltP"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8a

    :cond_81
    if-nez v1, :cond_86

    const-string v0, "\uc548 \ub9f4"

    goto :goto_6

    :cond_86
    const-string v0, "\ub9f4"

    goto/16 :goto_6

    .line 1080
    :cond_8a
    const-string v2, "dtc"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c2

    if-lez v1, :cond_a9

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uac1c \uc788\uc74c"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_6

    :cond_a9
    new-array v0, v3, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "k.mil"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmpl-double v0, v0, v2

    if-lez v0, :cond_be

    const-string v0, "\uacbd\uace0\ub4f1 \ucf1c\uc9d0"

    goto/16 :goto_6

    :cond_be
    const-string v0, "\uc5c6\uc74c"

    goto/16 :goto_6

    .line 1081
    :cond_c2
    const-string v2, "fuelSys"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    if-nez v1, :cond_d0

    const-string v0, "\uc5d4\uc9c4 \uc26c\ub294 \uc911"

    goto/16 :goto_6

    :cond_d0
    if-ne v1, v3, :cond_d6

    const-string v0, "\uc608\uc5f4 \uc911"

    goto/16 :goto_6

    :cond_d6
    const/4 v0, 0x2

    if-ne v1, v0, :cond_dd

    const-string v0, "\uc815\uc0c1 \uc81c\uc5b4"

    goto/16 :goto_6

    :cond_dd
    const/4 v0, 0x4

    if-ne v1, v0, :cond_e4

    const-string v0, "\uac00\uc18d\u00b7\uac10\uc18d \uc911"

    goto/16 :goto_6

    :cond_e4
    const-string v0, "\ud655\uc778 \ud544\uc694"

    goto/16 :goto_6
.end method

.method static written(Ljava/util/Map;[Ljava/lang/String;D)Ljava/lang/String;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;[",
            "Ljava/lang/String;",
            "D)",
            "Ljava/lang/String;"
        }
    .end annotation

    .prologue
    const/4 v4, 0x3

    const/4 v6, 0x0

    .line 1086
    aget-object v0, p1, v6

    const-string v1, "gear"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 1087
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    invoke-static {p0, v0, v1}, Lcom/gen5w/launcher/render/ObdPage;->gear(Ljava/util/Map;J)I

    move-result v0

    .line 1088
    if-ltz v0, :cond_21

    if-ge v0, v4, :cond_21

    const-string v1, "PRND"

    add-int/lit8 v2, v0, 0x1

    invoke-virtual {v1, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 1093
    :cond_20
    :goto_20
    return-object v0

    .line 1089
    :cond_21
    if-ne v0, v4, :cond_2a

    cmpl-double v0, p2, p2

    if-eqz v0, :cond_2a

    const-string v0, "D"

    goto :goto_20

    .line 1091
    :cond_2a
    aget-object v0, p1, v6

    const-string v1, "timing"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :km_spark

    cmpl-double v0, p2, p2

    if-eqz v0, :km_spark

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "obdRpm"

    aput-object v1, v0, v6

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmpl-double v0, v0, v2

    if-nez v0, :km_spark

    const-string v0, "\uc5d4\uc9c4 \uaebc\uc9d0"

    goto :goto_20

    :km_spark
    aget-object v0, p1, v6

    invoke-static {p0, v0, p2, p3}, Lcom/gen5w/launcher/render/ObdPage;->words(Ljava/util/Map;Ljava/lang/String;D)Ljava/lang/String;

    move-result-object v0

    .line 1092
    if-nez v0, :cond_20

    .line 1093
    cmpl-double v0, p2, p2

    if-nez v0, :cond_59

    invoke-static {p2, p3}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    const-wide v2, 0x408f400000000000L    # 1000.0

    cmpl-double v0, v0, v2

    if-ltz v0, :cond_59

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v1, "%,d"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p2, p3}, Ljava/lang/Math;->round(D)J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v2, v6

    invoke-static {v0, v1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_20

    :cond_59
    aget-object v0, p1, v4

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {p2, p3, v0}, Lcom/gen5w/launcher/render/ObdPage;->text(DI)Ljava/lang/String;

    move-result-object v0

    goto :goto_20
.end method

.method private static yes(Ljava/lang/String;)Z
    .registers 2

    .prologue
    .line 1197
    const-string v0, "1"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10

    const-string v0, "true"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    :cond_10
    const/4 v0, 0x1

    :goto_11
    return v0

    :cond_12
    const/4 v0, 0x0

    goto :goto_11
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 13

    .prologue
    const/4 v10, 0x3

    const/high16 v8, 0x42840000    # 66.0f

    const/4 v7, 0x0

    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 741
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage;->s()F

    move-result v5

    .line 742
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    packed-switch v0, :pswitch_data_2fc

    .line 815
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage;->dragging:Z

    if-eqz v0, :cond_20

    invoke-direct {p0, v2, v7}, Lcom/gen5w/launcher/render/ObdPage;->settle(ZF)V

    .line 816
    :cond_20
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage;->sliding:Z

    if-eqz v0, :cond_29

    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->column:Lcom/gen5w/launcher/render/Columns$Column;

    invoke-virtual {v0, v7}, Lcom/gen5w/launcher/render/Columns$Column;->drop(F)V

    .line 817
    :cond_29
    invoke-direct {p0, v10, v3, v4}, Lcom/gen5w/launcher/render/ObdPage;->pass(IFF)V

    .line 818
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->front:Lcom/gen5w/launcher/render/FrontPage;

    if-eqz v0, :cond_35

    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->front:Lcom/gen5w/launcher/render/FrontPage;

    invoke-virtual {v0, v2}, Lcom/gen5w/launcher/render/FrontPage;->release(Z)V

    .line 819
    :cond_35
    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage;->stop()V

    .line 820
    :cond_38
    :goto_38
    return v1

    .line 744
    :pswitch_39
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->glide:Landroid/animation/ValueAnimator;

    if-nez v0, :cond_f0

    move v0, v1

    :goto_3e
    iput-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage;->tracking:Z

    .line 745
    iput-boolean v2, p0, Lcom/gen5w/launcher/render/ObdPage;->sliding:Z

    iput-boolean v2, p0, Lcom/gen5w/launcher/render/ObdPage;->dragging:Z

    .line 746
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->column:Lcom/gen5w/launcher/render/Columns$Column;

    .line 747
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->under:Landroid/view/View;

    .line 748
    iput v3, p0, Lcom/gen5w/launcher/render/ObdPage;->downX:F

    .line 749
    iput v4, p0, Lcom/gen5w/launcher/render/ObdPage;->downY:F

    .line 750
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->speed:Landroid/view/VelocityTracker;

    .line 751
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->speed:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 752
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->held:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 753
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage;->tracking:Z

    if-eqz v0, :cond_79

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage;->obd:Z

    if-eqz v0, :cond_79

    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage;->over()Z

    move-result v0

    if-nez v0, :cond_79

    mul-float v0, v8, v5

    cmpl-float v0, v4, v0

    if-lez v0, :cond_79

    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->held:Ljava/lang/Runnable;

    const-wide/16 v6, 0x1f4

    invoke-virtual {p0, v0, v6, v7}, Lcom/gen5w/launcher/render/ObdPage;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 754
    :cond_79
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage;->tracking:Z

    if-eqz v0, :cond_94

    iget v0, p0, Lcom/gen5w/launcher/render/ObdPage;->page:I

    if-nez v0, :cond_94

    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->front:Lcom/gen5w/launcher/render/FrontPage;

    if-eqz v0, :cond_94

    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage;->over()Z

    move-result v0

    if-nez v0, :cond_94

    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->front:Lcom/gen5w/launcher/render/FrontPage;

    div-float v6, v3, v5

    div-float v7, v4, v5

    invoke-virtual {v0, v6, v7}, Lcom/gen5w/launcher/render/FrontPage;->press(FF)V

    .line 755
    :cond_94
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage;->tracking:Z

    if-eqz v0, :cond_38

    iget v0, p0, Lcom/gen5w/launcher/render/ObdPage;->page:I

    if-ne v0, v1, :cond_38

    mul-float v0, v8, v5

    cmpl-float v0, v4, v0

    if-lez v0, :cond_38

    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage;->over()Z

    move-result v0

    if-nez v0, :cond_38

    .line 756
    invoke-static {v3}, Lcom/gen5w/launcher/render/Columns;->at(F)Lcom/gen5w/launcher/render/Columns$Column;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->column:Lcom/gen5w/launcher/render/Columns$Column;

    .line 757
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->column:Lcom/gen5w/launcher/render/Columns$Column;

    if-eqz v0, :cond_bd

    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->column:Lcom/gen5w/launcher/render/Columns$Column;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/Columns$Column;->busy()Z

    move-result v0

    if-eqz v0, :cond_bd

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->column:Lcom/gen5w/launcher/render/Columns$Column;

    .line 758
    :cond_bd
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->column:Lcom/gen5w/launcher/render/Columns$Column;

    if-nez v0, :cond_f3

    const/4 v0, 0x0

    .line 759
    :goto_c2
    if-eqz v0, :cond_eb

    iget-object v5, p0, Lcom/gen5w/launcher/render/ObdPage;->column:Lcom/gen5w/launcher/render/Columns$Column;

    invoke-virtual {v5}, Lcom/gen5w/launcher/render/Columns$Column;->getTop()I

    move-result v5

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v6

    add-int/2addr v5, v6

    int-to-float v5, v5

    cmpl-float v5, v4, v5

    if-ltz v5, :cond_eb

    iget-object v5, p0, Lcom/gen5w/launcher/render/ObdPage;->column:Lcom/gen5w/launcher/render/Columns$Column;

    invoke-virtual {v5}, Lcom/gen5w/launcher/render/Columns$Column;->getTop()I

    move-result v5

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v6

    add-int/2addr v5, v6

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v6

    add-int/2addr v5, v6

    int-to-float v5, v5

    cmpg-float v5, v4, v5

    if-gez v5, :cond_eb

    iput-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->under:Landroid/view/View;

    .line 760
    :cond_eb
    invoke-direct {p0, v2, v3, v4}, Lcom/gen5w/launcher/render/ObdPage;->pass(IFF)V

    goto/16 :goto_38

    :cond_f0
    move v0, v2

    .line 744
    goto/16 :goto_3e

    .line 758
    :cond_f3
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->column:Lcom/gen5w/launcher/render/Columns$Column;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/Columns$Column;->card()Landroid/view/View;

    move-result-object v0

    goto :goto_c2

    .line 764
    :pswitch_fa
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage;->tracking:Z

    if-eqz v0, :cond_38

    .line 765
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->speed:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 766
    iget v0, p0, Lcom/gen5w/launcher/render/ObdPage;->downX:F

    sub-float v0, v3, v0

    iget v6, p0, Lcom/gen5w/launcher/render/ObdPage;->downY:F

    sub-float v6, v4, v6

    .line 767
    iget-boolean v7, p0, Lcom/gen5w/launcher/render/ObdPage;->sliding:Z

    if-eqz v7, :cond_116

    .line 768
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->column:Lcom/gen5w/launcher/render/Columns$Column;

    invoke-virtual {v0, v6}, Lcom/gen5w/launcher/render/Columns$Column;->drag(F)V

    goto/16 :goto_38

    .line 771
    :cond_116
    iget-boolean v7, p0, Lcom/gen5w/launcher/render/ObdPage;->dragging:Z

    if-nez v7, :cond_145

    iget-object v7, p0, Lcom/gen5w/launcher/render/ObdPage;->column:Lcom/gen5w/launcher/render/Columns$Column;

    if-eqz v7, :cond_145

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v7

    const/high16 v8, 0x41900000    # 18.0f

    mul-float/2addr v8, v5

    cmpl-float v7, v7, v8

    if-lez v7, :cond_145

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v7

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v8

    const v9, 0x3f99999a    # 1.2f

    mul-float/2addr v8, v9

    cmpl-float v7, v7, v8

    if-lez v7, :cond_145

    .line 772
    invoke-direct {p0, v10, v3, v4}, Lcom/gen5w/launcher/render/ObdPage;->pass(IFF)V

    .line 773
    iput-boolean v1, p0, Lcom/gen5w/launcher/render/ObdPage;->sliding:Z

    .line 774
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->column:Lcom/gen5w/launcher/render/Columns$Column;

    invoke-virtual {v0, v6}, Lcom/gen5w/launcher/render/Columns$Column;->drag(F)V

    goto/16 :goto_38

    .line 777
    :cond_145
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v6

    const/high16 v7, 0x41800000    # 16.0f

    mul-float/2addr v7, v5

    cmpl-float v6, v6, v7

    if-gtz v6, :cond_15f

    iget v6, p0, Lcom/gen5w/launcher/render/ObdPage;->downY:F

    sub-float v6, v4, v6

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    const/high16 v7, 0x41800000    # 16.0f

    mul-float/2addr v7, v5

    cmpl-float v6, v6, v7

    if-lez v6, :cond_164

    :cond_15f
    iget-object v6, p0, Lcom/gen5w/launcher/render/ObdPage;->held:Ljava/lang/Runnable;

    invoke-virtual {p0, v6}, Lcom/gen5w/launcher/render/ObdPage;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 778
    :cond_164
    iget-boolean v6, p0, Lcom/gen5w/launcher/render/ObdPage;->dragging:Z

    if-nez v6, :cond_1a3

    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage;->over()Z

    move-result v6

    if-nez v6, :cond_1a3

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v6

    const/high16 v7, 0x41800000    # 16.0f

    mul-float/2addr v5, v7

    cmpl-float v5, v6, v5

    if-lez v5, :cond_1a3

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v5

    iget v6, p0, Lcom/gen5w/launcher/render/ObdPage;->downY:F

    sub-float v6, v4, v6

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    cmpl-float v5, v5, v6

    if-lez v5, :cond_1a3

    .line 779
    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage;->begin()Z

    move-result v5

    iput-boolean v5, p0, Lcom/gen5w/launcher/render/ObdPage;->dragging:Z

    .line 780
    iget-boolean v5, p0, Lcom/gen5w/launcher/render/ObdPage;->dragging:Z

    if-eqz v5, :cond_19c

    iget-object v5, p0, Lcom/gen5w/launcher/render/ObdPage;->front:Lcom/gen5w/launcher/render/FrontPage;

    if-eqz v5, :cond_19c

    iget-object v5, p0, Lcom/gen5w/launcher/render/ObdPage;->front:Lcom/gen5w/launcher/render/FrontPage;

    invoke-virtual {v5, v2}, Lcom/gen5w/launcher/render/FrontPage;->release(Z)V

    .line 781
    :cond_19c
    iget-boolean v2, p0, Lcom/gen5w/launcher/render/ObdPage;->dragging:Z

    if-eqz v2, :cond_1a3

    invoke-direct {p0, v10, v3, v4}, Lcom/gen5w/launcher/render/ObdPage;->pass(IFF)V

    .line 783
    :cond_1a3
    iget-boolean v2, p0, Lcom/gen5w/launcher/render/ObdPage;->dragging:Z

    if-eqz v2, :cond_1ac

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->pull(F)V

    goto/16 :goto_38

    :cond_1ac
    const/4 v0, 0x2

    invoke-direct {p0, v0, v3, v4}, Lcom/gen5w/launcher/render/ObdPage;->pass(IFF)V

    goto/16 :goto_38

    .line 786
    :pswitch_1b2
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage;->tracking:Z

    if-eqz v0, :cond_1df

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage;->sliding:Z

    if-eqz v0, :cond_1df

    .line 787
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->speed:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 788
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->speed:Landroid/view/VelocityTracker;

    const/16 v3, 0x3e8

    invoke-virtual {v0, v3}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 789
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->column:Lcom/gen5w/launcher/render/Columns$Column;

    iget-object v3, p0, Lcom/gen5w/launcher/render/ObdPage;->speed:Landroid/view/VelocityTracker;

    invoke-virtual {v3}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result v3

    invoke-virtual {v0, v3}, Lcom/gen5w/launcher/render/Columns$Column;->drop(F)V

    .line 811
    :cond_1d1
    :goto_1d1
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->front:Lcom/gen5w/launcher/render/FrontPage;

    if-eqz v0, :cond_1da

    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->front:Lcom/gen5w/launcher/render/FrontPage;

    invoke-virtual {v0, v2}, Lcom/gen5w/launcher/render/FrontPage;->release(Z)V

    .line 812
    :cond_1da
    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage;->stop()V

    goto/16 :goto_38

    .line 790
    :cond_1df
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage;->tracking:Z

    if-eqz v0, :cond_217

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage;->dragging:Z

    if-nez v0, :cond_217

    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->under:Landroid/view/View;

    if-eqz v0, :cond_217

    .line 791
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->column:Lcom/gen5w/launcher/render/Columns$Column;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/Columns$Column;->shown()I

    move-result v0

    if-nez v0, :cond_213

    invoke-direct {p0, v3, v4}, Lcom/gen5w/launcher/render/ObdPage;->source(FF)Z

    move-result v0

    if-eqz v0, :cond_213

    iget v0, p0, Lcom/gen5w/launcher/render/ObdPage;->downX:F

    sub-float v0, v3, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v6, 0x41a00000    # 20.0f

    mul-float/2addr v5, v6

    cmpg-float v0, v0, v5

    if-gez v0, :cond_213

    .line 792
    invoke-direct {p0, v10, v3, v4}, Lcom/gen5w/launcher/render/ObdPage;->pass(IFF)V

    .line 793
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/ObdPage;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/MusicSource;->turn(Landroid/content/Context;)V

    goto :goto_1d1

    .line 794
    :cond_213
    invoke-direct {p0, v1, v3, v4}, Lcom/gen5w/launcher/render/ObdPage;->pass(IFF)V

    goto :goto_1d1

    .line 795
    :cond_217
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage;->tracking:Z

    if-eqz v0, :cond_278

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage;->dragging:Z

    if-eqz v0, :cond_278

    .line 796
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->speed:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 797
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->speed:Landroid/view/VelocityTracker;

    const/16 v4, 0x3e8

    invoke-virtual {v0, v4}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 798
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->speed:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result v4

    iget v0, p0, Lcom/gen5w/launcher/render/ObdPage;->downX:F

    sub-float v6, v3, v0

    .line 799
    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v3, 0x43fa0000    # 500.0f

    mul-float/2addr v3, v5

    cmpl-float v0, v0, v3

    if-lez v0, :cond_25f

    move v0, v1

    .line 800
    :goto_241
    iget v3, p0, Lcom/gen5w/launcher/render/ObdPage;->side:I

    iget v5, p0, Lcom/gen5w/launcher/render/ObdPage;->page:I

    if-eq v3, v5, :cond_276

    cmpl-float v3, v6, v7

    if-eqz v3, :cond_276

    if-eqz v0, :cond_265

    cmpg-float v0, v4, v7

    if-gez v0, :cond_261

    move v3, v1

    :goto_252
    cmpg-float v0, v6, v7

    if-gez v0, :cond_263

    move v0, v1

    :goto_257
    if-ne v3, v0, :cond_276

    :cond_259
    move v0, v1

    :goto_25a
    invoke-direct {p0, v0, v6}, Lcom/gen5w/launcher/render/ObdPage;->settle(ZF)V

    goto/16 :goto_1d1

    :cond_25f
    move v0, v2

    .line 799
    goto :goto_241

    :cond_261
    move v3, v2

    .line 800
    goto :goto_252

    :cond_263
    move v0, v2

    goto :goto_257

    :cond_265
    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/ObdPage;->getWidth()I

    move-result v3

    int-to-float v3, v3

    const v4, 0x3df5c28f    # 0.12f

    mul-float/2addr v3, v4

    cmpl-float v0, v0, v3

    if-gtz v0, :cond_259

    :cond_276
    move v0, v2

    goto :goto_25a

    .line 801
    :cond_278
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage;->tracking:Z

    if-eqz v0, :cond_1d1

    iget v0, p0, Lcom/gen5w/launcher/render/ObdPage;->downX:F

    sub-float v0, v3, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v6, 0x41a00000    # 20.0f

    mul-float/2addr v6, v5

    cmpg-float v0, v0, v6

    if-gez v0, :cond_1d1

    iget v0, p0, Lcom/gen5w/launcher/render/ObdPage;->downY:F

    sub-float v0, v4, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v6, 0x41a00000    # 20.0f

    mul-float/2addr v6, v5

    cmpg-float v0, v0, v6

    if-gez v0, :cond_1d1

    .line 802
    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage;->checking()Z

    move-result v0

    if-eqz v0, :cond_2c2

    iget v0, p0, Lcom/gen5w/launcher/render/ObdPage;->choosing:I

    if-gez v0, :cond_2c2

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage;->viewing:Z

    if-nez v0, :cond_2c2

    .line 803
    iget v0, p0, Lcom/gen5w/launcher/render/ObdPage;->downY:F

    mul-float v6, v8, v5

    cmpl-float v0, v0, v6

    if-lez v0, :cond_2b9

    div-float v0, v3, v5

    div-float v3, v4, v5

    invoke-direct {p0, v0, v3}, Lcom/gen5w/launcher/render/ObdPage;->touchCheck(FF)V

    goto/16 :goto_1d1

    :cond_2b9
    iget v0, p0, Lcom/gen5w/launcher/render/ObdPage;->page:I

    if-eqz v0, :cond_1d1

    invoke-direct {p0, p1}, Lcom/gen5w/launcher/render/ObdPage;->hand(Landroid/view/MotionEvent;)V

    goto/16 :goto_1d1

    .line 804
    :cond_2c2
    iget v0, p0, Lcom/gen5w/launcher/render/ObdPage;->page:I

    if-nez v0, :cond_2d1

    .line 805
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->front:Lcom/gen5w/launcher/render/FrontPage;

    if-eqz v0, :cond_1d1

    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->front:Lcom/gen5w/launcher/render/FrontPage;

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/render/FrontPage;->release(Z)V

    goto/16 :goto_1d1

    .line 806
    :cond_2d1
    iget v0, p0, Lcom/gen5w/launcher/render/ObdPage;->downY:F

    mul-float v6, v8, v5

    cmpg-float v0, v0, v6

    if-gtz v0, :cond_2de

    invoke-direct {p0, p1}, Lcom/gen5w/launcher/render/ObdPage;->hand(Landroid/view/MotionEvent;)V

    goto/16 :goto_1d1

    .line 807
    :cond_2de
    iget v0, p0, Lcom/gen5w/launcher/render/ObdPage;->page:I

    if-eq v0, v1, :cond_1d1

    .line 808
    iget v0, p0, Lcom/gen5w/launcher/render/ObdPage;->choosing:I

    if-gez v0, :cond_2ea

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage;->viewing:Z

    if-eqz v0, :cond_2f3

    :cond_2ea
    div-float v0, v3, v5

    div-float v3, v4, v5

    invoke-direct {p0, v0, v3}, Lcom/gen5w/launcher/render/ObdPage;->pick(FF)V

    goto/16 :goto_1d1

    .line 809
    :cond_2f3
    div-float v0, v3, v5

    div-float v3, v4, v5

    invoke-direct {p0, v0, v3}, Lcom/gen5w/launcher/render/ObdPage;->tap(FF)V

    goto/16 :goto_1d1

    .line 742
    :pswitch_data_2fc
    .packed-switch 0x0
        :pswitch_39
        :pswitch_1b2
        :pswitch_fa
    .end packed-switch
.end method

.method protected onAttachedToWindow()V
    .registers 3

    .prologue
    .line 904
    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    .line 905
    sget-boolean v0, Lcom/gen5w/launcher/render/Setup;->wanted:Z

    if-eqz v0, :cond_18

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/gen5w/launcher/render/ObdPage$7;

    invoke-direct {v1, p0}, Lcom/gen5w/launcher/render/ObdPage$7;-><init>(Lcom/gen5w/launcher/render/ObdPage;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 908
    :cond_18
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 3

    .prologue
    .line 922
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->read(Z)V

    .line 923
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->glide:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage;->glide:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 924
    :cond_d
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/gen5w/launcher/render/ObdPage;->openAt:J

    .line 925
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    .line 926
    return-void
.end method

.method protected onLayout(ZIIII)V
    .registers 15

    .prologue
    .line 592
    sub-int v0, p4, p2

    int-to-float v0, v0

    const/high16 v1, 0x44f00000    # 1920.0f

    div-float v1, v0, v1

    .line 593
    const/4 v0, 0x2

    new-array v2, v0, [Lcom/gen5w/launcher/render/ObdPage$Card;

    const/4 v0, 0x0

    iget-object v3, p0, Lcom/gen5w/launcher/render/ObdPage;->picker:Lcom/gen5w/launcher/render/ObdPage$Card;

    aput-object v3, v2, v0

    const/4 v0, 0x1

    iget-object v3, p0, Lcom/gen5w/launcher/render/ObdPage;->checker:Lcom/gen5w/launcher/render/ObdPage$Card;

    aput-object v3, v2, v0

    array-length v3, v2

    const/4 v0, 0x0

    :goto_16
    if-ge v0, v3, :cond_46

    aget-object v4, v2, v0

    sget-object v5, Lcom/gen5w/launcher/render/ObdPage;->LEFT:[F

    const/4 v6, 0x0

    aget v5, v5, v6

    mul-float/2addr v5, v1

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    const/high16 v6, 0x42980000    # 76.0f

    mul-float/2addr v6, v1

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    sget-object v7, Lcom/gen5w/launcher/render/ObdPage;->LEFT:[F

    const/4 v8, 0x0

    aget v7, v7, v8

    const/high16 v8, 0x44e60000    # 1840.0f

    add-float/2addr v7, v8

    mul-float/2addr v7, v1

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    const v8, 0x441dc000    # 631.0f

    mul-float/2addr v8, v1

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-virtual {v4, v5, v6, v7, v8}, Lcom/gen5w/launcher/render/ObdPage$Card;->layout(IIII)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_16

    .line 594
    :cond_46
    const/4 v0, 0x0

    :goto_47
    const/4 v2, 0x3

    if-ge v0, v2, :cond_76

    .line 595
    sget-object v2, Lcom/gen5w/launcher/render/ObdPage;->LEFT:[F

    aget v2, v2, v0

    mul-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/high16 v3, 0x42980000    # 76.0f

    mul-float/2addr v3, v1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 596
    iget-object v4, p0, Lcom/gen5w/launcher/render/ObdPage;->cards:[Lcom/gen5w/launcher/render/ObdPage$Card;

    aget-object v4, v4, v0

    const v5, 0x44138000    # 590.0f

    mul-float/2addr v5, v1

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    add-int/2addr v5, v2

    const v6, 0x440ac000    # 555.0f

    mul-float/2addr v6, v1

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    add-int/2addr v6, v3

    invoke-virtual {v4, v2, v3, v5, v6}, Lcom/gen5w/launcher/render/ObdPage$Card;->layout(IIII)V

    .line 594
    add-int/lit8 v0, v0, 0x1

    goto :goto_47

    .line 598
    :cond_76
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage;->placed:Z

    if-nez v0, :cond_82

    if-le p4, p2, :cond_82

    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage;->gather()Z

    move-result v0

    if-nez v0, :cond_83

    .line 607
    :cond_82
    :goto_82
    return-void

    .line 599
    :cond_83
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage;->placed:Z

    .line 600
    sget-boolean v0, Lcom/gen5w/launcher/render/ObdPage;->started:Z

    if-eqz v0, :cond_b2

    sget-wide v0, Lcom/gen5w/launcher/render/ObdPage;->openAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_9f

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/gen5w/launcher/render/ObdPage;->openAt:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x3a98

    cmp-long v0, v0, v2

    if-gez v0, :cond_b2

    :cond_9f
    const/4 v0, 0x1

    .line 601
    :goto_a0
    if-eqz v0, :cond_b4

    sget v0, Lcom/gen5w/launcher/render/ObdPage;->shown:I

    .line 602
    :goto_a4
    if-nez v0, :cond_ab

    iget-object v1, p0, Lcom/gen5w/launcher/render/ObdPage;->front:Lcom/gen5w/launcher/render/FrontPage;

    if-nez v1, :cond_ab

    const/4 v0, 0x1

    .line 603
    :cond_ab
    const/4 v1, 0x2

    if-eq v0, v1, :cond_b6

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->finish(I)V

    goto :goto_82

    .line 600
    :cond_b2
    const/4 v0, 0x0

    goto :goto_a0

    .line 601
    :cond_b4
    const/4 v0, 0x0

    goto :goto_a4

    .line 604
    :cond_b6
    new-instance v0, Lcom/gen5w/launcher/render/ObdPage$4;

    invoke-direct {v0, p0}, Lcom/gen5w/launcher/render/ObdPage$4;-><init>(Lcom/gen5w/launcher/render/ObdPage;)V

    invoke-virtual {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->post(Ljava/lang/Runnable;)Z

    goto :goto_82
.end method

.method protected onMeasure(II)V
    .registers 13

    .prologue
    const v9, 0x440ac000    # 555.0f

    const/4 v0, 0x0

    const/high16 v8, 0x40000000    # 2.0f

    .line 583
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v2

    invoke-virtual {p0, v1, v2}, Lcom/gen5w/launcher/render/ObdPage;->setMeasuredDimension(II)V

    .line 584
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/ObdPage;->getMeasuredWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x44f00000    # 1920.0f

    div-float v2, v1, v2

    .line 585
    iget-object v3, p0, Lcom/gen5w/launcher/render/ObdPage;->cards:[Lcom/gen5w/launcher/render/ObdPage$Card;

    array-length v4, v3

    move v1, v0

    :goto_1e
    if-ge v1, v4, :cond_3e

    aget-object v5, v3, v1

    const v6, 0x44138000    # 590.0f

    mul-float/2addr v6, v2

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-static {v6, v8}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v6

    mul-float v7, v9, v2

    .line 586
    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-static {v7, v8}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v7

    .line 585
    invoke-virtual {v5, v6, v7}, Lcom/gen5w/launcher/render/ObdPage$Card;->measure(II)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1e

    .line 587
    :cond_3e
    const/4 v1, 0x2

    new-array v1, v1, [Lcom/gen5w/launcher/render/ObdPage$Card;

    iget-object v3, p0, Lcom/gen5w/launcher/render/ObdPage;->picker:Lcom/gen5w/launcher/render/ObdPage$Card;

    aput-object v3, v1, v0

    const/4 v3, 0x1

    iget-object v4, p0, Lcom/gen5w/launcher/render/ObdPage;->checker:Lcom/gen5w/launcher/render/ObdPage$Card;

    aput-object v4, v1, v3

    array-length v3, v1

    :goto_4b
    if-ge v0, v3, :cond_6a

    aget-object v4, v1, v0

    const/high16 v5, 0x44e60000    # 1840.0f

    mul-float/2addr v5, v2

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v5, v8}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v5

    mul-float v6, v9, v2

    .line 588
    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-static {v6, v8}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v6

    .line 587
    invoke-virtual {v4, v5, v6}, Lcom/gen5w/launcher/render/ObdPage$Card;->measure(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_4b

    .line 589
    :cond_6a
    return-void
.end method

.method protected onWindowVisibilityChanged(I)V
    .registers 3

    .prologue
    .line 899
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onWindowVisibilityChanged(I)V

    .line 900
    if-nez p1, :cond_e

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage;->obd:Z

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    :goto_a
    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/ObdPage;->read(Z)V

    .line 901
    return-void

    .line 900
    :cond_e
    const/4 v0, 0x0

    goto :goto_a
.end method

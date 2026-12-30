.class final Lcom/gen5w/launcher/render/FrontPage;
.super Landroid/widget/FrameLayout;
.source "FrontPage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/render/FrontPage$Bar;,
        Lcom/gen5w/launcher/render/FrontPage$Music;,
        Lcom/gen5w/launcher/render/FrontPage$Face;,
        Lcom/gen5w/launcher/render/FrontPage$Part;
    }
.end annotation


# static fields
.field private static final ALL:[F

.field private static final CARD:[F

.field private static final CHEI:F = 263.0f

.field private static final CWID:F = 660.0f

.field private static final CX:F = 79.0f

.field private static final CY:F = 351.0f

.field private static final FACE:[F

.field private static final KNOB:[F

.field private static final KNOBY:F = 562.0f

.field private static final LINE:[F

.field private static final MUSIC:I = 0x4

.field private static final NEXT:I = 0x3

.field private static final NOTHING:I = 0x0

.field private static final PLAY:I = 0x2

.field private static final PREV:I = 0x1

.field private static final SKY:I = 0x5

.field private static final TAG:Ljava/lang/String; = "KmFront"

.field private static final W:F = 1920.0f

.field private static digits:Landroid/graphics/Typeface;

.field private static picture:Landroid/graphics/Bitmap;

.field private static pictureOf:Ljava/lang/String;


# instance fields
.field private final accent:I

.field private final bar:Lcom/gen5w/launcher/render/FrontPage$Bar;

.field private cover:Landroid/graphics/Bitmap;

.field private date:Ljava/lang/String;

.field private final day:Z

.field private final face:Lcom/gen5w/launcher/render/FrontPage$Face;

.field private final flat:Landroid/graphics/Paint;

.field private final full:Landroid/graphics/RectF;

.field private half:Ljava/lang/String;

.field private held:I

.field private hello:Ljava/lang/String;

.field private kind:I

.field private final music:Lcom/gen5w/launcher/render/FrontPage$Music;

.field private final name:Ljava/lang/String;

.field private now:Lcom/gen5w/launcher/render/Playing;

.field private volatile reader:Ljava/lang/Thread;

.field private volatile seen:Z

.field private final sky:Lcom/gen5w/launcher/render/SkyScene;

.field private sky1:Ljava/lang/String;

.field private sky2:Ljava/lang/String;

.field private temp:Ljava/lang/String;

.field private time:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    const/4 v1, 0x4

    .line 37
    const/4 v0, 0x3

    new-array v0, v0, [F

    fill-array-data v0, :array_2a

    sput-object v0, Lcom/gen5w/launcher/render/FrontPage;->KNOB:[F

    .line 42
    const-string v0, ""

    sput-object v0, Lcom/gen5w/launcher/render/FrontPage;->pictureOf:Ljava/lang/String;

    .line 131
    new-array v0, v1, [F

    fill-array-data v0, :array_34

    sput-object v0, Lcom/gen5w/launcher/render/FrontPage;->ALL:[F

    new-array v0, v1, [F

    fill-array-data v0, :array_40

    sput-object v0, Lcom/gen5w/launcher/render/FrontPage;->FACE:[F

    new-array v0, v1, [F

    fill-array-data v0, :array_4c

    sput-object v0, Lcom/gen5w/launcher/render/FrontPage;->CARD:[F

    .line 132
    new-array v0, v1, [F

    fill-array-data v0, :array_58

    sput-object v0, Lcom/gen5w/launcher/render/FrontPage;->LINE:[F

    return-void

    .line 37
    :array_2a
    .array-data 4
        0x43d60000    # 428.0f
        0x44040000    # 528.0f
        0x441d0000    # 628.0f
    .end array-data

    .line 131
    :array_34
    .array-data 4
        0x0
        0x0
        0x44f00000    # 1920.0f
        0x44340000    # 720.0f
    .end array-data

    :array_40
    .array-data 4
        0x42700000    # 60.0f
        0x42700000    # 60.0f
        0x449b0000    # 1240.0f
        0x44228000    # 650.0f
    .end array-data

    :array_4c
    .array-data 4
        0x429e0000    # 79.0f
        0x43af8000    # 351.0f
        0x4438c000    # 739.0f
        0x44198000    # 614.0f
    .end array-data

    .line 132
    :array_58
    .array-data 4
        0x43aa8000    # 341.0f
        0x43f48000    # 489.0f
        0x44344000    # 721.0f
        0x4403c000    # 527.0f
    .end array-data
.end method

.method constructor <init>(Landroid/content/Context;Ljava/lang/String;I)V
    .registers 9

    .prologue
    const/4 v4, 0x0

    .line 66
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 52
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->flat:Landroid/graphics/Paint;

    .line 53
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->full:Landroid/graphics/RectF;

    .line 59
    const-string v0, ""

    iput-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->time:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->half:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->hello:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->date:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->temp:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->sky1:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->sky2:Ljava/lang/String;

    .line 61
    new-instance v0, Lcom/gen5w/launcher/render/Playing;

    invoke-direct {v0}, Lcom/gen5w/launcher/render/Playing;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->now:Lcom/gen5w/launcher/render/Playing;

    .line 67
    invoke-virtual {p0, v4}, Lcom/gen5w/launcher/render/FrontPage;->setWillNotDraw(Z)V

    .line 68
    invoke-static {}, Lcom/gen5w/launcher/render/DayTheme;->isDay()Z

    move-result v0

    iput-boolean v0, p0, Lcom/gen5w/launcher/render/FrontPage;->day:Z

    .line 69
    const/high16 v0, -0x1000000

    or-int/2addr v0, p3

    iput v0, p0, Lcom/gen5w/launcher/render/FrontPage;->accent:I

    .line 70
    if-nez p2, :cond_dc

    const-string v0, ""

    .line 71
    :goto_48
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "front_"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_f2

    :goto_55
    const-string v2, "_day"

    const-string v3, ""

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/FrontPage;->day:Z

    if-eqz v0, :cond_f6

    const-string v0, "_day"

    :goto_67
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->name:Ljava/lang/String;

    .line 72
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->name:Ljava/lang/String;

    sget-object v1, Lcom/gen5w/launcher/render/FrontPage;->pictureOf:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7f

    sget-object v0, Lcom/gen5w/launcher/render/FrontPage;->picture:Landroid/graphics/Bitmap;

    if-nez v0, :cond_8b

    .line 73
    :cond_7f
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->name:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/gen5w/launcher/render/FrontPage;->load(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/render/FrontPage;->picture:Landroid/graphics/Bitmap;

    .line 74
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->name:Ljava/lang/String;

    sput-object v0, Lcom/gen5w/launcher/render/FrontPage;->pictureOf:Ljava/lang/String;

    .line 76
    :cond_8b
    sget-object v0, Lcom/gen5w/launcher/render/FrontPage;->digits:Landroid/graphics/Typeface;

    if-nez v0, :cond_9b

    .line 77
    :try_start_8f
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "km/clock.ttf"

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/render/FrontPage;->digits:Landroid/graphics/Typeface;
    :try_end_9b
    .catch Ljava/lang/Throwable; {:try_start_8f .. :try_end_9b} :catch_fa

    .line 81
    :cond_9b
    :goto_9b
    new-instance v0, Lcom/gen5w/launcher/render/SkyScene;

    iget-boolean v1, p0, Lcom/gen5w/launcher/render/FrontPage;->day:Z

    invoke-direct {v0, p1, v1}, Lcom/gen5w/launcher/render/SkyScene;-><init>(Landroid/content/Context;Z)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->sky:Lcom/gen5w/launcher/render/SkyScene;

    .line 82
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->sky:Lcom/gen5w/launcher/render/SkyScene;

    sget-object v1, Lcom/gen5w/launcher/render/FrontPage;->picture:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/render/SkyScene;->picture(Landroid/graphics/Bitmap;)V

    .line 83
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->sky:Lcom/gen5w/launcher/render/SkyScene;

    invoke-virtual {p0, v0}, Lcom/gen5w/launcher/render/FrontPage;->addView(Landroid/view/View;)V

    .line 84
    new-instance v0, Lcom/gen5w/launcher/render/FrontPage$Face;

    invoke-direct {v0, p0, p1}, Lcom/gen5w/launcher/render/FrontPage$Face;-><init>(Lcom/gen5w/launcher/render/FrontPage;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->face:Lcom/gen5w/launcher/render/FrontPage$Face;

    .line 85
    new-instance v0, Lcom/gen5w/launcher/render/FrontPage$Music;

    invoke-direct {v0, p0, p1}, Lcom/gen5w/launcher/render/FrontPage$Music;-><init>(Lcom/gen5w/launcher/render/FrontPage;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->music:Lcom/gen5w/launcher/render/FrontPage$Music;

    .line 86
    new-instance v0, Lcom/gen5w/launcher/render/FrontPage$Bar;

    invoke-direct {v0, p0, p1}, Lcom/gen5w/launcher/render/FrontPage$Bar;-><init>(Lcom/gen5w/launcher/render/FrontPage;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->bar:Lcom/gen5w/launcher/render/FrontPage$Bar;

    .line 87
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->face:Lcom/gen5w/launcher/render/FrontPage$Face;

    invoke-virtual {p0, v0}, Lcom/gen5w/launcher/render/FrontPage;->addView(Landroid/view/View;)V

    .line 88
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->music:Lcom/gen5w/launcher/render/FrontPage$Music;

    invoke-virtual {p0, v0}, Lcom/gen5w/launcher/render/FrontPage;->addView(Landroid/view/View;)V

    .line 89
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->bar:Lcom/gen5w/launcher/render/FrontPage$Bar;

    invoke-virtual {p0, v0}, Lcom/gen5w/launcher/render/FrontPage;->addView(Landroid/view/View;)V

    .line 90
    invoke-static {p1}, Lcom/gen5w/launcher/render/KmWeather;->start(Landroid/content/Context;)V

    invoke-static {p1}, Lcom/gen5w/launcher/render/KmShare;->map(Landroid/content/Context;)V

    .line 91
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/FrontPage;->look(Z)V

    .line 92
    return-void

    .line 70
    :cond_dc
    const/16 v0, 0x2f

    invoke-virtual {p2, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, ".jpg"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_48

    .line 71
    :cond_f2
    const-string v0, "front_navy"

    goto/16 :goto_55

    :cond_f6
    const-string v0, ""

    goto/16 :goto_67

    .line 78
    :catch_fa
    move-exception v0

    .line 79
    const-string v0, "sans-serif-light"

    invoke-static {v0, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/render/FrontPage;->digits:Landroid/graphics/Typeface;

    goto :goto_9b
.end method

.method static synthetic access$000(Lcom/gen5w/launcher/render/FrontPage;)Ljava/lang/Thread;
    .registers 2

    .prologue
    .line 33
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->reader:Ljava/lang/Thread;

    return-object v0
.end method

.method static synthetic access$100(Lcom/gen5w/launcher/render/FrontPage;)Lcom/gen5w/launcher/render/Playing;
    .registers 2

    .prologue
    .line 33
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->now:Lcom/gen5w/launcher/render/Playing;

    return-object v0
.end method

.method static synthetic access$1000(Lcom/gen5w/launcher/render/FrontPage;)I
    .registers 2

    .prologue
    .line 33
    invoke-direct {p0}, Lcom/gen5w/launcher/render/FrontPage;->ink()I

    move-result v0

    return v0
.end method

.method static synthetic access$102(Lcom/gen5w/launcher/render/FrontPage;Lcom/gen5w/launcher/render/Playing;)Lcom/gen5w/launcher/render/Playing;
    .registers 2

    .prologue
    .line 33
    iput-object p1, p0, Lcom/gen5w/launcher/render/FrontPage;->now:Lcom/gen5w/launcher/render/Playing;

    return-object p1
.end method

.method static synthetic access$1100(Lcom/gen5w/launcher/render/FrontPage;)Ljava/lang/String;
    .registers 2

    .prologue
    .line 33
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->time:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1200(Lcom/gen5w/launcher/render/FrontPage;)Ljava/lang/String;
    .registers 2

    .prologue
    .line 33
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->half:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1300(Lcom/gen5w/launcher/render/FrontPage;)Ljava/lang/String;
    .registers 2

    .prologue
    .line 33
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->hello:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1400(Lcom/gen5w/launcher/render/FrontPage;)I
    .registers 2

    .prologue
    .line 33
    invoke-direct {p0}, Lcom/gen5w/launcher/render/FrontPage;->soft()I

    move-result v0

    return v0
.end method

.method static synthetic access$1500(Lcom/gen5w/launcher/render/FrontPage;)Ljava/lang/String;
    .registers 2

    .prologue
    .line 33
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->date:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1600(Lcom/gen5w/launcher/render/FrontPage;)Z
    .registers 2

    .prologue
    .line 33
    invoke-direct {p0}, Lcom/gen5w/launcher/render/FrontPage;->sky()Z

    move-result v0

    return v0
.end method

.method static synthetic access$1700(Lcom/gen5w/launcher/render/FrontPage;)I
    .registers 2

    .prologue
    .line 33
    iget v0, p0, Lcom/gen5w/launcher/render/FrontPage;->held:I

    return v0
.end method

.method static synthetic access$1800(Lcom/gen5w/launcher/render/FrontPage;)I
    .registers 2

    .prologue
    .line 33
    iget v0, p0, Lcom/gen5w/launcher/render/FrontPage;->kind:I

    return v0
.end method

.method static synthetic access$1900(Lcom/gen5w/launcher/render/FrontPage;)Ljava/lang/String;
    .registers 2

    .prologue
    .line 33
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->temp:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$200(Lcom/gen5w/launcher/render/FrontPage;)Landroid/graphics/Bitmap;
    .registers 2

    .prologue
    .line 33
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->cover:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method static synthetic access$2000(Lcom/gen5w/launcher/render/FrontPage;)Ljava/lang/String;
    .registers 2

    .prologue
    .line 33
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->sky1:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$202(Lcom/gen5w/launcher/render/FrontPage;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .registers 2

    .prologue
    .line 33
    iput-object p1, p0, Lcom/gen5w/launcher/render/FrontPage;->cover:Landroid/graphics/Bitmap;

    return-object p1
.end method

.method static synthetic access$2100(Lcom/gen5w/launcher/render/FrontPage;)Ljava/lang/String;
    .registers 2

    .prologue
    .line 33
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->sky2:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2200(Lcom/gen5w/launcher/render/FrontPage;)I
    .registers 2

    .prologue
    .line 33
    invoke-direct {p0}, Lcom/gen5w/launcher/render/FrontPage;->dim()I

    move-result v0

    return v0
.end method

.method static synthetic access$2300()[F
    .registers 1

    .prologue
    .line 33
    sget-object v0, Lcom/gen5w/launcher/render/FrontPage;->CARD:[F

    return-object v0
.end method

.method static synthetic access$2400(Lcom/gen5w/launcher/render/FrontPage;)I
    .registers 2

    .prologue
    .line 33
    iget v0, p0, Lcom/gen5w/launcher/render/FrontPage;->accent:I

    return v0
.end method

.method static synthetic access$2500()[F
    .registers 1

    .prologue
    .line 33
    sget-object v0, Lcom/gen5w/launcher/render/FrontPage;->KNOB:[F

    return-object v0
.end method

.method static synthetic access$2600()[F
    .registers 1

    .prologue
    .line 33
    sget-object v0, Lcom/gen5w/launcher/render/FrontPage;->LINE:[F

    return-object v0
.end method

.method static synthetic access$300(Lcom/gen5w/launcher/render/FrontPage;)Lcom/gen5w/launcher/render/FrontPage$Music;
    .registers 2

    .prologue
    .line 33
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->music:Lcom/gen5w/launcher/render/FrontPage$Music;

    return-object v0
.end method

.method static synthetic access$400(Lcom/gen5w/launcher/render/FrontPage;)Lcom/gen5w/launcher/render/FrontPage$Bar;
    .registers 2

    .prologue
    .line 33
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->bar:Lcom/gen5w/launcher/render/FrontPage$Bar;

    return-object v0
.end method

.method static synthetic access$500(Lcom/gen5w/launcher/render/FrontPage;Z)V
    .registers 2

    .prologue
    .line 33
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/render/FrontPage;->look(Z)V

    return-void
.end method

.method static synthetic access$600(Lcom/gen5w/launcher/render/FrontPage;)Z
    .registers 2

    .prologue
    .line 33
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/FrontPage;->seen:Z

    return v0
.end method

.method static synthetic access$700(Lcom/gen5w/launcher/render/FrontPage;)Z
    .registers 2

    .prologue
    .line 33
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/FrontPage;->day:Z

    return v0
.end method

.method static synthetic access$800()[F
    .registers 1

    .prologue
    .line 33
    sget-object v0, Lcom/gen5w/launcher/render/FrontPage;->FACE:[F

    return-object v0
.end method

.method static synthetic access$900()Landroid/graphics/Typeface;
    .registers 1

    .prologue
    .line 33
    sget-object v0, Lcom/gen5w/launcher/render/FrontPage;->digits:Landroid/graphics/Typeface;

    return-object v0
.end method

.method private at(FF)I
    .registers 7

    .prologue
    const/4 v0, 0x0

    .line 248
    move v1, v0

    :goto_2
    const/4 v2, 0x3

    if-ge v1, v2, :cond_2a

    sget-object v2, Lcom/gen5w/launcher/render/FrontPage;->KNOB:[F

    aget v2, v2, v1

    sub-float v2, p1, v2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v3, 0x42480000    # 50.0f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_27

    const v2, 0x440c8000    # 562.0f

    sub-float v2, p2, v2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v3, 0x42400000    # 48.0f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_27

    add-int/lit8 v0, v1, 0x1

    .line 251
    :cond_26
    :goto_26
    return v0

    .line 248
    :cond_27
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 249
    :cond_2a
    const/high16 v1, 0x429e0000    # 79.0f

    cmpl-float v1, p1, v1

    if-ltz v1, :cond_47

    const v1, 0x4438c000    # 739.0f

    cmpg-float v1, p1, v1

    if-gez v1, :cond_47

    const v1, 0x43af8000    # 351.0f

    cmpl-float v1, p2, v1

    if-ltz v1, :cond_47

    const v1, 0x44198000    # 614.0f

    cmpg-float v1, p2, v1

    if-gez v1, :cond_47

    const/4 v0, 0x4

    goto :goto_26

    .line 250
    :cond_47
    const/high16 v1, 0x44430000    # 780.0f

    cmpl-float v1, p1, v1

    if-ltz v1, :cond_26

    const v1, 0x44938000    # 1180.0f

    cmpg-float v1, p1, v1

    if-gez v1, :cond_26

    const/high16 v1, 0x43ac0000    # 344.0f

    cmpl-float v1, p2, v1

    if-ltz v1, :cond_26

    const/high16 v1, 0x441d0000    # 628.0f

    cmpg-float v1, p2, v1

    if-gez v1, :cond_26

    invoke-direct {p0}, Lcom/gen5w/launcher/render/FrontPage;->sky()Z

    move-result v1

    if-eqz v1, :cond_26

    const/4 v0, 0x5

    goto :goto_26
.end method

.method static care(IF)Ljava/lang/String;
    .registers 3

    .prologue
    .line 217
    const/4 v0, 0x5

    if-eq p0, v0, :cond_6

    const/4 v0, 0x6

    if-ne p0, v0, :cond_9

    :cond_6
    const-string v0, "\ub208\uae38 \uc870\uc2ec\ud558\uc138\uc694"

    .line 221
    :goto_8
    return-object v0

    .line 218
    :cond_9
    const/high16 v0, 0x40400000    # 3.0f

    cmpg-float v0, p1, v0

    if-gtz v0, :cond_12

    const-string v0, "\uae38\uc774 \uc5bc \uc218 \uc788\uc5b4\uc694"

    goto :goto_8

    .line 219
    :cond_12
    const/4 v0, 0x4

    if-eq p0, v0, :cond_18

    const/4 v0, 0x7

    if-ne p0, v0, :cond_1b

    :cond_18
    const-string v0, "\ube57\uae38 \uc870\uc2ec\ud558\uc138\uc694"

    goto :goto_8

    .line 220
    :cond_1b
    const/16 v0, 0x8

    if-ne p0, v0, :cond_22

    const-string v0, "\uc548\uac1c \uc870\uc2ec\ud558\uc138\uc694"

    goto :goto_8

    .line 221
    :cond_22
    const/high16 v0, 0x42040000    # 33.0f

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_2b

    const-string v0, "\ub9ce\uc774 \ub354\uc6cc\uc694"

    goto :goto_8

    :cond_2b
    const-string v0, ""

    goto :goto_8
.end method

.method private dim()I
    .registers 2

    .prologue
    .line 298
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/FrontPage;->day:Z

    if-eqz v0, :cond_8

    const v0, -0xaa9c86

    :goto_7
    return v0

    :cond_8
    const v0, -0x564b37

    goto :goto_7
.end method

.method static hello(I)Ljava/lang/String;
    .registers 4

    .prologue
    const/16 v2, 0x12

    const/16 v1, 0xc

    .line 212
    const/4 v0, 0x5

    if-lt p0, v0, :cond_c

    if-ge p0, v1, :cond_c

    const-string v0, "\uc88b\uc740 \uc544\uce68\uc785\ub2c8\ub2e4"

    :goto_b
    return-object v0

    :cond_c
    if-lt p0, v1, :cond_13

    if-ge p0, v2, :cond_13

    const-string v0, "\uc88b\uc740 \uc624\ud6c4\uc785\ub2c8\ub2e4"

    goto :goto_b

    :cond_13
    if-lt p0, v2, :cond_1c

    const/16 v0, 0x16

    if-ge p0, v0, :cond_1c

    const-string v0, "\uc88b\uc740 \uc800\ub141\uc785\ub2c8\ub2e4"

    goto :goto_b

    :cond_1c
    const-string v0, "\ud3b8\uc548\ud55c \ubc24\uc785\ub2c8\ub2e4"

    goto :goto_b
.end method

.method private hold(I)V
    .registers 5

    .prologue
    const/4 v2, 0x5

    .line 268
    iget v0, p0, Lcom/gen5w/launcher/render/FrontPage;->held:I

    if-ne p1, v0, :cond_6

    .line 273
    :cond_5
    :goto_5
    return-void

    .line 269
    :cond_6
    iget v0, p0, Lcom/gen5w/launcher/render/FrontPage;->held:I

    .line 270
    iput p1, p0, Lcom/gen5w/launcher/render/FrontPage;->held:I

    .line 271
    if-eq p1, v2, :cond_e

    if-ne v0, v2, :cond_13

    :cond_e
    iget-object v1, p0, Lcom/gen5w/launcher/render/FrontPage;->face:Lcom/gen5w/launcher/render/FrontPage$Face;

    invoke-virtual {v1}, Lcom/gen5w/launcher/render/FrontPage$Face;->invalidate()V

    .line 272
    :cond_13
    if-lez p1, :cond_17

    if-lt p1, v2, :cond_1b

    :cond_17
    if-lez v0, :cond_5

    if-ge v0, v2, :cond_5

    :cond_1b
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->music:Lcom/gen5w/launcher/render/FrontPage$Music;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/FrontPage$Music;->invalidate()V

    goto :goto_5
.end method

.method private ink()I
    .registers 2

    .prologue
    .line 296
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/FrontPage;->day:Z

    if-eqz v0, :cond_8

    const v0, -0xe7ded0

    :goto_7
    return v0

    :cond_8
    const v0, -0xb0804

    goto :goto_7
.end method

.method private static load(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .registers 8

    .prologue
    const/4 v1, 0x0

    .line 95
    .line 97
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "packs/mq4/media/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".jpg"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;
    :try_end_21
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_21} :catch_35
    .catchall {:try_start_1 .. :try_end_21} :catchall_5a

    move-result-object v2

    .line 98
    :try_start_22
    invoke-static {v2}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 99
    if-eqz v0, :cond_2f

    .line 100
    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/graphics/Bitmap;->setHasAlpha(Z)V

    .line 101
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->prepareToDraw()V
    :try_end_2f
    .catch Ljava/lang/Throwable; {:try_start_22 .. :try_end_2f} :catch_6a
    .catchall {:try_start_22 .. :try_end_2f} :catchall_68

    .line 108
    :cond_2f
    if-eqz v2, :cond_34

    :try_start_31
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_34
    .catch Ljava/lang/Throwable; {:try_start_31 .. :try_end_34} :catch_62

    .line 106
    :cond_34
    :goto_34
    return-object v0

    .line 104
    :catch_35
    move-exception v0

    move-object v2, v1

    .line 105
    :goto_37
    :try_start_37
    const-string v3, "KmFront"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ": "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_53
    .catchall {:try_start_37 .. :try_end_53} :catchall_68

    .line 108
    if-eqz v2, :cond_58

    :try_start_55
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_58
    .catch Ljava/lang/Throwable; {:try_start_55 .. :try_end_58} :catch_64

    :cond_58
    :goto_58
    move-object v0, v1

    .line 106
    goto :goto_34

    .line 108
    :catchall_5a
    move-exception v0

    move-object v2, v1

    :goto_5c
    if-eqz v2, :cond_61

    :try_start_5e
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_61
    .catch Ljava/lang/Throwable; {:try_start_5e .. :try_end_61} :catch_66

    .line 109
    :cond_61
    :goto_61
    throw v0

    .line 108
    :catch_62
    move-exception v1

    goto :goto_34

    :catch_64
    move-exception v0

    goto :goto_58

    :catch_66
    move-exception v1

    goto :goto_61

    :catchall_68
    move-exception v0

    goto :goto_5c

    .line 104
    :catch_6a
    move-exception v0

    goto :goto_37
.end method

.method private look(Z)V
    .registers 12

    .prologue
    const/16 v9, 0xc

    const/4 v8, 0x2

    .line 225
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v2

    .line 226
    const/16 v0, 0xb

    invoke-virtual {v2, v0}, Ljava/util/Calendar;->get(I)I

    move-result v1

    .line 227
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/FrontPage;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z

    move-result v3

    .line 228
    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v5, "%02d:%02d"

    new-array v6, v8, [Ljava/lang/Object;

    const/4 v7, 0x0

    if-eqz v3, :cond_135

    move v0, v1

    :goto_1f
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v6, v7

    const/4 v0, 0x1

    invoke-virtual {v2, v9}, Ljava/util/Calendar;->get(I)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v6, v0

    invoke-static {v4, v5, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    if-eqz v3, :cond_13d

    const-string v0, ""

    .line 229
    :goto_38
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v8}, Ljava/util/Calendar;->get(I)I

    move-result v4

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\uc6d4 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/4 v4, 0x5

    invoke-virtual {v2, v4}, Ljava/util/Calendar;->get(I)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\uc77c "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\uc77c\uc6d4\ud654\uc218\ubaa9\uae08\ud1a0"

    const/4 v5, 0x7

    invoke-virtual {v2, v5}, Ljava/util/Calendar;->get(I)I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v4, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\uc694\uc77c"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 230
    invoke-static {}, Lcom/gen5w/launcher/render/KmWeather;->temperature()F

    move-result v3

    .line 231
    invoke-static {}, Lcom/gen5w/launcher/render/KmWeather;->kind()I

    move-result v8

    .line 232
    iget-object v2, p0, Lcom/gen5w/launcher/render/FrontPage;->sky:Lcom/gen5w/launcher/render/SkyScene;

    invoke-virtual {v2, v8}, Lcom/gen5w/launcher/render/SkyScene;->kind(I)V

    .line 233
    invoke-static {v3}, Ljava/lang/Float;->isNaN(F)Z

    move-result v2

    if-eqz v2, :cond_147

    const-string v2, ""

    :goto_8c
    invoke-static {}, Lcom/gen5w/launcher/render/KmWeather;->name()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3}, Ljava/lang/Float;->isNaN(F)Z

    move-result v4

    if-eqz v4, :cond_160

    const-string v3, ""

    .line 234
    :goto_98
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_166

    .line 236
    const-string v4, ""

    move-object v5, v3

    .line 238
    :goto_a1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, p0, Lcom/gen5w/launcher/render/FrontPage;->time:Ljava/lang/String;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v9, p0, Lcom/gen5w/launcher/render/FrontPage;->half:Ljava/lang/String;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v9, p0, Lcom/gen5w/launcher/render/FrontPage;->hello:Ljava/lang/String;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v9, p0, Lcom/gen5w/launcher/render/FrontPage;->date:Ljava/lang/String;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v9, p0, Lcom/gen5w/launcher/render/FrontPage;->temp:Ljava/lang/String;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v9, p0, Lcom/gen5w/launcher/render/FrontPage;->sky1:Ljava/lang/String;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v9, p0, Lcom/gen5w/launcher/render/FrontPage;->sky2:Ljava/lang/String;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v9, p0, Lcom/gen5w/launcher/render/FrontPage;->kind:I

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 239
    iput-object v6, p0, Lcom/gen5w/launcher/render/FrontPage;->time:Ljava/lang/String;

    iput-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->half:Ljava/lang/String;

    invoke-static {v1}, Lcom/gen5w/launcher/render/FrontPage;->hello(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->hello:Ljava/lang/String;

    iput-object v7, p0, Lcom/gen5w/launcher/render/FrontPage;->date:Ljava/lang/String;

    iput-object v2, p0, Lcom/gen5w/launcher/render/FrontPage;->temp:Ljava/lang/String;

    iput-object v5, p0, Lcom/gen5w/launcher/render/FrontPage;->sky1:Ljava/lang/String;

    iput-object v4, p0, Lcom/gen5w/launcher/render/FrontPage;->sky2:Ljava/lang/String;

    iput v8, p0, Lcom/gen5w/launcher/render/FrontPage;->kind:I

    .line 240
    if-nez p1, :cond_134

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/gen5w/launcher/render/FrontPage;->time:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/render/FrontPage;->half:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/render/FrontPage;->hello:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/render/FrontPage;->date:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/render/FrontPage;->temp:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/render/FrontPage;->sky1:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/render/FrontPage;->sky2:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/gen5w/launcher/render/FrontPage;->kind:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_134

    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->face:Lcom/gen5w/launcher/render/FrontPage$Face;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/FrontPage$Face;->invalidate()V

    .line 241
    :cond_134
    return-void

    .line 228
    :cond_135
    add-int/lit8 v0, v1, 0xb

    rem-int/lit8 v0, v0, 0xc

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_1f

    :cond_13d
    if-ge v1, v9, :cond_143

    const-string v0, "\uc624\uc804"

    goto/16 :goto_38

    :cond_143
    const-string v0, "\uc624\ud6c4"

    goto/16 :goto_38

    .line 233
    :cond_147
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "\u00b0"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto/16 :goto_8c

    :cond_160
    invoke-static {v8, v3}, Lcom/gen5w/launcher/render/FrontPage;->care(IF)Ljava/lang/String;

    move-result-object v3

    goto/16 :goto_98

    :cond_166
    move-object v4, v3

    goto/16 :goto_a1
.end method

.method private static put(Landroid/view/View;[FFZ)V
    .registers 9

    .prologue
    const/high16 v4, 0x40000000    # 2.0f

    .line 135
    const/4 v0, 0x0

    aget v0, p1, v0

    mul-float/2addr v0, p2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/4 v1, 0x1

    aget v1, p1, v1

    mul-float/2addr v1, p2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/4 v2, 0x2

    aget v2, p1, v2

    mul-float/2addr v2, p2

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/4 v3, 0x3

    aget v3, p1, v3

    mul-float/2addr v3, p2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 136
    if-eqz p3, :cond_34

    sub-int v0, v2, v0

    invoke-static {v0, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    sub-int v1, v3, v1

    invoke-static {v1, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    invoke-virtual {p0, v0, v1}, Landroid/view/View;->measure(II)V

    .line 138
    :goto_33
    return-void

    .line 137
    :cond_34
    invoke-virtual {p0, v0, v1, v2, v3}, Landroid/view/View;->layout(IIII)V

    goto :goto_33
.end method

.method private declared-synchronized read(Z)V
    .registers 4

    .prologue
    .line 171
    monitor-enter p0

    if-nez p1, :cond_f

    .line 172
    :try_start_3
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->reader:Ljava/lang/Thread;

    .line 173
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/gen5w/launcher/render/FrontPage;->reader:Ljava/lang/Thread;

    .line 174
    if-eqz v0, :cond_d

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_28

    .line 209
    :cond_d
    :goto_d
    monitor-exit p0

    return-void

    .line 177
    :cond_f
    :try_start_f
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->reader:Ljava/lang/Thread;

    if-nez v0, :cond_d

    .line 178
    new-instance v0, Lcom/gen5w/launcher/render/FrontPage$1;

    const-string v1, "km-front"

    invoke-direct {v0, p0, v1}, Lcom/gen5w/launcher/render/FrontPage$1;-><init>(Lcom/gen5w/launcher/render/FrontPage;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->reader:Ljava/lang/Thread;

    .line 207
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->reader:Ljava/lang/Thread;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 208
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->reader:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_27
    .catchall {:try_start_f .. :try_end_27} :catchall_28

    goto :goto_d

    .line 171
    :catchall_28
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private run(Ljava/lang/String;Ljava/lang/String;)V
    .registers 12

    .prologue
    .line 278
    :try_start_0
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/FrontPage;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 279
    :goto_4
    instance-of v1, v0, Landroid/app/Activity;

    if-nez v1, :cond_13

    instance-of v1, v0, Landroid/content/ContextWrapper;

    if-eqz v1, :cond_13

    check-cast v0, Landroid/content/ContextWrapper;

    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    goto :goto_4

    .line 280
    :cond_13
    const-string v1, "com.gen5w.launcher.model.ActionSpec"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 281
    invoke-virtual {v3}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v4

    .line 282
    const-string v1, "type"

    invoke-virtual {v3, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v4, p1}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 283
    if-eqz p2, :cond_31

    const-string v1, "cmd"

    invoke-virtual {v3, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v4, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 284
    :cond_31
    const/4 v2, 0x0

    .line 285
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_35
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_35} :catch_61

    move-result-object v1

    :goto_36
    if-eqz v1, :cond_50

    if-nez v2, :cond_50

    .line 286
    :try_start_3a
    const-string v5, "handleWidgetAction"

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Class;

    const/4 v7, 0x0

    const-class v8, Landroid/view/View;

    aput-object v8, v6, v7

    const/4 v7, 0x1

    aput-object v3, v6, v7

    invoke-virtual {v1, v5, v6}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    :try_end_4a
    .catch Ljava/lang/NoSuchMethodException; {:try_start_3a .. :try_end_4a} :catch_89
    .catch Ljava/lang/Throwable; {:try_start_3a .. :try_end_4a} :catch_61

    move-result-object v2

    .line 285
    :goto_4b
    :try_start_4b
    invoke-virtual {v1}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v1

    goto :goto_36

    .line 287
    :cond_50
    const/4 v1, 0x1

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 288
    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v1, v3

    const/4 v3, 0x1

    aput-object v4, v1, v3

    invoke-virtual {v2, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_60
    .catch Ljava/lang/Throwable; {:try_start_4b .. :try_end_60} :catch_61

    .line 292
    :goto_60
    return-void

    .line 289
    :catch_61
    move-exception v0

    .line 290
    const-string v1, "KmFront"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_60

    .line 286
    :catch_89
    move-exception v5

    goto :goto_4b
.end method

.method private s()F
    .registers 3

    .prologue
    .line 112
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/FrontPage;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x44f00000    # 1920.0f

    div-float/2addr v0, v1

    return v0
.end method

.method private sky()Z
    .registers 2

    .prologue
    .line 245
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->temp:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-gtz v0, :cond_10

    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->sky1:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_12

    :cond_10
    const/4 v0, 0x1

    :goto_11
    return v0

    :cond_12
    const/4 v0, 0x0

    goto :goto_11
.end method

.method private soft()I
    .registers 2

    .prologue
    .line 297
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/FrontPage;->day:Z

    if-eqz v0, :cond_8

    const v0, -0xc0b29d

    :goto_7
    return v0

    :cond_8
    const v0, -0x3c3220

    goto :goto_7
.end method

.method private wake()V
    .registers 2

    .prologue
    .line 156
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->reader:Ljava/lang/Thread;

    .line 157
    if-eqz v0, :cond_7

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 158
    :cond_7
    return-void
.end method


# virtual methods
.method protected onDetachedFromWindow()V
    .registers 2

    .prologue
    .line 166
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/FrontPage;->read(Z)V

    .line 167
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    .line 168
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 6

    .prologue
    const/4 v3, 0x0

    .line 141
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->full:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/FrontPage;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/FrontPage;->getHeight()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 142
    sget-object v0, Lcom/gen5w/launcher/render/FrontPage;->picture:Landroid/graphics/Bitmap;

    if-nez v0, :cond_23

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/FrontPage;->day:Z

    if-eqz v0, :cond_1f

    const v0, -0x16110c

    :goto_1b
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 144
    :goto_1e
    return-void

    .line 142
    :cond_1f
    const v0, -0xf5f2ee

    goto :goto_1b

    .line 143
    :cond_23
    sget-object v0, Lcom/gen5w/launcher/render/FrontPage;->picture:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/gen5w/launcher/render/FrontPage;->full:Landroid/graphics/RectF;

    iget-object v3, p0, Lcom/gen5w/launcher/render/FrontPage;->flat:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_1e
.end method

.method protected onLayout(ZIIII)V
    .registers 10

    .prologue
    const/4 v3, 0x0

    .line 124
    sub-int v0, p4, p2

    int-to-float v0, v0

    const/high16 v1, 0x44f00000    # 1920.0f

    div-float/2addr v0, v1

    .line 125
    iget-object v1, p0, Lcom/gen5w/launcher/render/FrontPage;->sky:Lcom/gen5w/launcher/render/SkyScene;

    sget-object v2, Lcom/gen5w/launcher/render/FrontPage;->ALL:[F

    invoke-static {v1, v2, v0, v3}, Lcom/gen5w/launcher/render/FrontPage;->put(Landroid/view/View;[FFZ)V

    .line 126
    iget-object v1, p0, Lcom/gen5w/launcher/render/FrontPage;->face:Lcom/gen5w/launcher/render/FrontPage$Face;

    sget-object v2, Lcom/gen5w/launcher/render/FrontPage;->FACE:[F

    invoke-static {v1, v2, v0, v3}, Lcom/gen5w/launcher/render/FrontPage;->put(Landroid/view/View;[FFZ)V

    .line 127
    iget-object v1, p0, Lcom/gen5w/launcher/render/FrontPage;->music:Lcom/gen5w/launcher/render/FrontPage$Music;

    sget-object v2, Lcom/gen5w/launcher/render/FrontPage;->CARD:[F

    invoke-static {v1, v2, v0, v3}, Lcom/gen5w/launcher/render/FrontPage;->put(Landroid/view/View;[FFZ)V

    .line 128
    iget-object v1, p0, Lcom/gen5w/launcher/render/FrontPage;->bar:Lcom/gen5w/launcher/render/FrontPage$Bar;

    sget-object v2, Lcom/gen5w/launcher/render/FrontPage;->LINE:[F

    invoke-static {v1, v2, v0, v3}, Lcom/gen5w/launcher/render/FrontPage;->put(Landroid/view/View;[FFZ)V

    .line 129
    return-void
.end method

.method protected onMeasure(II)V
    .registers 7

    .prologue
    const/4 v3, 0x1

    .line 115
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/gen5w/launcher/render/FrontPage;->setMeasuredDimension(II)V

    .line 116
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/FrontPage;->getMeasuredWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x44f00000    # 1920.0f

    div-float/2addr v0, v1

    .line 117
    iget-object v1, p0, Lcom/gen5w/launcher/render/FrontPage;->sky:Lcom/gen5w/launcher/render/SkyScene;

    sget-object v2, Lcom/gen5w/launcher/render/FrontPage;->ALL:[F

    invoke-static {v1, v2, v0, v3}, Lcom/gen5w/launcher/render/FrontPage;->put(Landroid/view/View;[FFZ)V

    .line 118
    iget-object v1, p0, Lcom/gen5w/launcher/render/FrontPage;->face:Lcom/gen5w/launcher/render/FrontPage$Face;

    sget-object v2, Lcom/gen5w/launcher/render/FrontPage;->FACE:[F

    invoke-static {v1, v2, v0, v3}, Lcom/gen5w/launcher/render/FrontPage;->put(Landroid/view/View;[FFZ)V

    .line 119
    iget-object v1, p0, Lcom/gen5w/launcher/render/FrontPage;->music:Lcom/gen5w/launcher/render/FrontPage$Music;

    sget-object v2, Lcom/gen5w/launcher/render/FrontPage;->CARD:[F

    invoke-static {v1, v2, v0, v3}, Lcom/gen5w/launcher/render/FrontPage;->put(Landroid/view/View;[FFZ)V

    .line 120
    iget-object v1, p0, Lcom/gen5w/launcher/render/FrontPage;->bar:Lcom/gen5w/launcher/render/FrontPage$Bar;

    sget-object v2, Lcom/gen5w/launcher/render/FrontPage;->LINE:[F

    invoke-static {v1, v2, v0, v3}, Lcom/gen5w/launcher/render/FrontPage;->put(Landroid/view/View;[FFZ)V

    .line 121
    return-void
.end method

.method protected onWindowVisibilityChanged(I)V
    .registers 3

    .prologue
    .line 161
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onWindowVisibilityChanged(I)V

    .line 162
    if-nez p1, :cond_a

    const/4 v0, 0x1

    :goto_6
    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/FrontPage;->read(Z)V

    .line 163
    return-void

    .line 162
    :cond_a
    const/4 v0, 0x0

    goto :goto_6
.end method

.method press(FF)V
    .registers 4

    .prologue
    .line 254
    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/render/FrontPage;->at(FF)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/FrontPage;->hold(I)V

    return-void
.end method

.method release(Z)V
    .registers 5

    .prologue
    .line 258
    iget v0, p0, Lcom/gen5w/launcher/render/FrontPage;->held:I

    .line 259
    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lcom/gen5w/launcher/render/FrontPage;->hold(I)V

    .line 260
    if-eqz p1, :cond_a

    if-nez v0, :cond_b

    .line 265
    :cond_a
    :goto_a
    return-void

    .line 261
    :cond_b
    const/4 v1, 0x5

    if-ne v0, v1, :cond_19

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/FrontPage;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmWeather;->open(Landroid/content/Context;)V

    .line 264
    :goto_15
    invoke-direct {p0}, Lcom/gen5w/launcher/render/FrontPage;->wake()V

    goto :goto_a

    .line 262
    :cond_19
    const/4 v1, 0x4

    if-ne v0, v1, :cond_24

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/FrontPage;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/MusicSource;->open(Landroid/content/Context;)V

    goto :goto_15

    .line 263
    :cond_24
    const-string v1, "car_cmd"

    const/4 v2, 0x1

    if-ne v0, v2, :cond_2f

    const-string v0, "media_prev"

    :goto_2b
    invoke-direct {p0, v1, v0}, Lcom/gen5w/launcher/render/FrontPage;->run(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_15

    :cond_2f
    const/4 v2, 0x3

    if-ne v0, v2, :cond_35

    const-string v0, "media_next"

    goto :goto_2b

    :cond_35
    const-string v0, "media_center"

    goto :goto_2b
.end method

.method seen(Z)V
    .registers 3

    .prologue
    .line 150
    iput-boolean p1, p0, Lcom/gen5w/launcher/render/FrontPage;->seen:Z

    .line 151
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage;->sky:Lcom/gen5w/launcher/render/SkyScene;

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/render/SkyScene;->seen(Z)V

    .line 152
    if-eqz p1, :cond_c

    invoke-direct {p0}, Lcom/gen5w/launcher/render/FrontPage;->wake()V

    .line 153
    :cond_c
    return-void
.end method

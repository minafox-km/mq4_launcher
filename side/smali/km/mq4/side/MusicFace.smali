.class Lkm/mq4/side/MusicFace;
.super Landroid/view/View;
.source "MusicFace.java"


# static fields
.field static final ART:Landroid/graphics/RectF;

.field static final BANDS:I = 0x1e

.field static final BUTTON:[F

.field static final FRAME_MS:J = 0x28L

.field static final ROW:F = 652.0f

.field static final WIDEST:F = 560.0f

.field private static none:Landroid/graphics/Bitmap;


# instance fields
.field private final artPaint:Landroid/graphics/Paint;

.field private final artR:Landroid/graphics/RectF;

.field private final artistText:Landroid/text/TextPaint;

.field private final barPaint:Landroid/graphics/Paint;

.field private btAskAt:J

.field private final btn:Landroid/graphics/Paint;

.field private final btnBorder:Landroid/graphics/Paint;

.field private final btnR:[Landroid/graphics/RectF;

.field private final cBorder:I

.field private final cCard:I

.field private final cNote:I

.field private final cNoteBg:I

.field private final cSub:I

.field private final cText:I

.field private final cTrack:I

.field private final card:Landroid/graphics/Paint;

.field private final dot:Landroid/graphics/Paint;

.field private feed:Ljava/lang/Thread;

.field private final fill:Landroid/graphics/Paint;

.field private held:I

.field private final icon:Landroid/graphics/Paint;

.field private volatile lastDraw:J

.field private final levels:[F

.field private volatile liveAt:J

.field private final mx:Landroid/graphics/Matrix;

.field private final note:Landroid/graphics/Paint;

.field private final noteBg:Landroid/graphics/Paint;

.field private final onChange:Ljava/lang/Runnable;

.field private final path:Landroid/graphics/Path;

.field private final rnd:Ljava/util/Random;

.field private shader:Landroid/graphics/BitmapShader;

.field private shaderFor:Landroid/graphics/Bitmap;

.field private final shape:[F

.field private final shown:[F

.field private final srcText:Landroid/text/TextPaint;

.field private final timeText:Landroid/graphics/Paint;

.field private final titleText:Landroid/text/TextPaint;

.field private final tmp:Landroid/graphics/RectF;

.field private final track:Landroid/graphics/Paint;

.field private final vis:Landroid/graphics/Rect;

.field private viz:Landroid/media/audiofx/Visualizer;

.field private final vizBand:[F

.field private vizFailAt:J

.field private vizFailed:Z

.field private vizHzPerBinMilli:I

.field private vizOn:Z

.field private vizPeakDb:F

.field private volatile wanted:Z


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .prologue
    .line 297
    new-instance v0, Landroid/graphics/RectF;

    const/high16 v1, 0x42c00000    # 96.0f

    const/high16 v2, 0x42b00000    # 88.0f

    const/high16 v3, 0x44080000    # 544.0f

    const/high16 v4, 0x44060000    # 536.0f

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    sput-object v0, Lkm/mq4/side/MusicFace;->ART:Landroid/graphics/RectF;

    .line 299
    const/4 v0, 0x3

    new-array v0, v0, [F

    fill-array-data v0, :array_18

    sput-object v0, Lkm/mq4/side/MusicFace;->BUTTON:[F

    return-void

    :array_18
    .array-data 4
        0x437a0000    # 250.0f
        0x43a00000    # 320.0f
        0x43c30000    # 390.0f
    .end array-data
.end method

.method constructor <init>(Landroid/content/Context;)V
    .registers 13

    .prologue
    const/4 v2, 0x3

    const v5, -0xd5ccc3

    const/4 v0, 0x0

    const/16 v10, 0x1e

    const/4 v4, 0x1

    .line 79
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 29
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lkm/mq4/side/MusicFace;->card:Landroid/graphics/Paint;

    .line 30
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lkm/mq4/side/MusicFace;->artPaint:Landroid/graphics/Paint;

    .line 31
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lkm/mq4/side/MusicFace;->noteBg:Landroid/graphics/Paint;

    .line 32
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lkm/mq4/side/MusicFace;->note:Landroid/graphics/Paint;

    .line 33
    new-instance v1, Landroid/text/TextPaint;

    invoke-direct {v1, v4}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v1, p0, Lkm/mq4/side/MusicFace;->srcText:Landroid/text/TextPaint;

    .line 34
    new-instance v1, Landroid/text/TextPaint;

    invoke-direct {v1, v4}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v1, p0, Lkm/mq4/side/MusicFace;->titleText:Landroid/text/TextPaint;

    .line 35
    new-instance v1, Landroid/text/TextPaint;

    invoke-direct {v1, v4}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v1, p0, Lkm/mq4/side/MusicFace;->artistText:Landroid/text/TextPaint;

    .line 36
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lkm/mq4/side/MusicFace;->timeText:Landroid/graphics/Paint;

    .line 37
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lkm/mq4/side/MusicFace;->barPaint:Landroid/graphics/Paint;

    .line 38
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lkm/mq4/side/MusicFace;->track:Landroid/graphics/Paint;

    .line 39
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lkm/mq4/side/MusicFace;->fill:Landroid/graphics/Paint;

    .line 40
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lkm/mq4/side/MusicFace;->btn:Landroid/graphics/Paint;

    .line 41
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lkm/mq4/side/MusicFace;->btnBorder:Landroid/graphics/Paint;

    .line 42
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lkm/mq4/side/MusicFace;->icon:Landroid/graphics/Paint;

    .line 43
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lkm/mq4/side/MusicFace;->dot:Landroid/graphics/Paint;

    .line 44
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Lkm/mq4/side/MusicFace;->artR:Landroid/graphics/RectF;

    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Lkm/mq4/side/MusicFace;->tmp:Landroid/graphics/RectF;

    .line 45
    new-array v1, v2, [Landroid/graphics/RectF;

    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    aput-object v2, v1, v0

    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    aput-object v2, v1, v4

    const/4 v2, 0x2

    new-instance v3, Landroid/graphics/RectF;

    invoke-direct {v3}, Landroid/graphics/RectF;-><init>()V

    aput-object v3, v1, v2

    iput-object v1, p0, Lkm/mq4/side/MusicFace;->btnR:[Landroid/graphics/RectF;

    .line 46
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    iput-object v1, p0, Lkm/mq4/side/MusicFace;->path:Landroid/graphics/Path;

    .line 47
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    iput-object v1, p0, Lkm/mq4/side/MusicFace;->vis:Landroid/graphics/Rect;

    .line 48
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    iput-object v1, p0, Lkm/mq4/side/MusicFace;->mx:Landroid/graphics/Matrix;

    .line 50
    new-array v1, v10, [F

    iput-object v1, p0, Lkm/mq4/side/MusicFace;->levels:[F

    .line 51
    new-array v1, v10, [F

    iput-object v1, p0, Lkm/mq4/side/MusicFace;->shown:[F

    .line 52
    new-array v1, v10, [F

    iput-object v1, p0, Lkm/mq4/side/MusicFace;->shape:[F

    .line 53
    new-instance v1, Ljava/util/Random;

    invoke-direct {v1}, Ljava/util/Random;-><init>()V

    iput-object v1, p0, Lkm/mq4/side/MusicFace;->rnd:Ljava/util/Random;

    .line 68
    const/high16 v1, -0x3e600000    # -20.0f

    iput v1, p0, Lkm/mq4/side/MusicFace;->vizPeakDb:F

    .line 69
    new-array v1, v10, [F

    iput-object v1, p0, Lkm/mq4/side/MusicFace;->vizBand:[F

    .line 74
    new-instance v1, Lkm/mq4/side/MusicFace$1;

    invoke-direct {v1, p0}, Lkm/mq4/side/MusicFace$1;-><init>(Lkm/mq4/side/MusicFace;)V

    iput-object v1, p0, Lkm/mq4/side/MusicFace;->onChange:Ljava/lang/Runnable;

    .line 302
    const/4 v1, -0x1

    iput v1, p0, Lkm/mq4/side/MusicFace;->held:I

    .line 80
    invoke-virtual {p0, v0}, Lkm/mq4/side/MusicFace;->setBackgroundColor(I)V

    .line 81
    const v1, -0xd0a08

    invoke-static {v1}, Lkm/mq4/side/Theme;->c(I)I

    move-result v1

    iput v1, p0, Lkm/mq4/side/MusicFace;->cText:I

    .line 82
    const v1, -0x75695d

    invoke-static {v1}, Lkm/mq4/side/Theme;->c(I)I

    move-result v1

    iput v1, p0, Lkm/mq4/side/MusicFace;->cSub:I

    .line 83
    const v1, -0xe1dad3

    invoke-static {v1}, Lkm/mq4/side/Theme;->c(I)I

    move-result v1

    iput v1, p0, Lkm/mq4/side/MusicFace;->cCard:I

    .line 84
    invoke-static {v5}, Lkm/mq4/side/Theme;->c(I)I

    move-result v1

    iput v1, p0, Lkm/mq4/side/MusicFace;->cBorder:I

    .line 85
    invoke-static {v5}, Lkm/mq4/side/Theme;->c(I)I

    move-result v1

    iput v1, p0, Lkm/mq4/side/MusicFace;->cTrack:I

    .line 86
    const v1, -0xe5dfd9

    invoke-static {v1}, Lkm/mq4/side/Theme;->c(I)I

    move-result v1

    iput v1, p0, Lkm/mq4/side/MusicFace;->cNoteBg:I

    .line 87
    const v1, -0xc5bbb0

    invoke-static {v1}, Lkm/mq4/side/Theme;->c(I)I

    move-result v1

    iput v1, p0, Lkm/mq4/side/MusicFace;->cNote:I

    .line 88
    const-string v1, "sans-serif-condensed"

    invoke-static {v1, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    .line 89
    const-string v2, "sans-serif"

    invoke-static {v2, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    .line 90
    iget-object v3, p0, Lkm/mq4/side/MusicFace;->srcText:Landroid/text/TextPaint;

    invoke-virtual {v3, v2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 91
    iget-object v3, p0, Lkm/mq4/side/MusicFace;->titleText:Landroid/text/TextPaint;

    invoke-virtual {v3, v1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 92
    iget-object v1, p0, Lkm/mq4/side/MusicFace;->artistText:Landroid/text/TextPaint;

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 93
    iget-object v1, p0, Lkm/mq4/side/MusicFace;->timeText:Landroid/graphics/Paint;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 94
    iget-object v1, p0, Lkm/mq4/side/MusicFace;->btnBorder:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 95
    iget-object v1, p0, Lkm/mq4/side/MusicFace;->icon:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 96
    :goto_140
    if-ge v0, v10, :cond_16e

    .line 97
    int-to-double v2, v0

    const-wide/high16 v4, 0x403d000000000000L    # 29.0

    div-double/2addr v2, v4

    .line 98
    iget-object v1, p0, Lkm/mq4/side/MusicFace;->shape:[F

    const-wide v4, 0x3fe199999999999aL    # 0.55

    const-wide v6, 0x3fdccccccccccccdL    # 0.45

    const-wide/high16 v8, 0x3fd0000000000000L    # 0.25

    sub-double/2addr v2, v8

    const-wide v8, 0x3fd6666666666666L    # 0.35

    div-double/2addr v2, v8

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    invoke-static {v2, v3, v8, v9}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    neg-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->exp(D)D

    move-result-wide v2

    mul-double/2addr v2, v6

    add-double/2addr v2, v4

    double-to-float v2, v2

    aput v2, v1, v0

    .line 96
    add-int/lit8 v0, v0, 0x1

    goto :goto_140

    .line 100
    :cond_16e
    invoke-static {p1}, Lkm/mq4/side/MediaFeed;->start(Landroid/content/Context;)V

    .line 101
    return-void
.end method

.method static synthetic access$000(Lkm/mq4/side/MusicFace;)Z
    .registers 2

    .prologue
    .line 25
    iget-boolean v0, p0, Lkm/mq4/side/MusicFace;->vizOn:Z

    return v0
.end method

.method static synthetic access$100(Lkm/mq4/side/MusicFace;)J
    .registers 3

    .prologue
    .line 25
    iget-wide v0, p0, Lkm/mq4/side/MusicFace;->lastDraw:J

    return-wide v0
.end method

.method static synthetic access$200(Lkm/mq4/side/MusicFace;Z)V
    .registers 2

    .prologue
    .line 25
    invoke-direct {p0, p1}, Lkm/mq4/side/MusicFace;->updateViz(Z)V

    return-void
.end method

.method static synthetic access$300(Lkm/mq4/side/MusicFace;)Z
    .registers 2

    .prologue
    .line 25
    iget-boolean v0, p0, Lkm/mq4/side/MusicFace;->wanted:Z

    return v0
.end method

.method static synthetic access$400()Ljava/nio/MappedByteBuffer;
    .registers 1

    .prologue
    .line 25
    invoke-static {}, Lkm/mq4/side/MusicFace;->map()Ljava/nio/MappedByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$500(Lkm/mq4/side/MusicFace;)J
    .registers 3

    .prologue
    .line 25
    iget-wide v0, p0, Lkm/mq4/side/MusicFace;->liveAt:J

    return-wide v0
.end method

.method static synthetic access$502(Lkm/mq4/side/MusicFace;J)J
    .registers 4

    .prologue
    .line 25
    iput-wide p1, p0, Lkm/mq4/side/MusicFace;->liveAt:J

    return-wide p1
.end method

.method static synthetic access$600(Lkm/mq4/side/MusicFace;IF)V
    .registers 3

    .prologue
    .line 25
    invoke-direct {p0, p1, p2}, Lkm/mq4/side/MusicFace;->put(IF)V

    return-void
.end method

.method static synthetic access$700(Lkm/mq4/side/MusicFace;[BI)V
    .registers 3

    .prologue
    .line 25
    invoke-direct {p0, p1, p2}, Lkm/mq4/side/MusicFace;->onFft([BI)V

    return-void
.end method

.method private static clock(J)Ljava/lang/String;
    .registers 16

    .prologue
    const-wide/16 v6, 0xe10

    const/4 v12, 0x2

    const/4 v11, 0x1

    const/4 v10, 0x0

    const-wide/16 v8, 0x3c

    .line 452
    const-wide/16 v0, 0x0

    const-wide/16 v2, 0x3e8

    div-long v2, p0, v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 453
    cmp-long v2, v0, v6

    if-ltz v2, :cond_39

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v3, "%d:%02d:%02d"

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Object;

    div-long v6, v0, v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    aput-object v5, v4, v10

    div-long v6, v0, v8

    rem-long/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    aput-object v5, v4, v11

    rem-long/2addr v0, v8

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    aput-object v0, v4, v12

    invoke-static {v2, v3, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 454
    :goto_38
    return-object v0

    :cond_39
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v3, "%d:%02d"

    new-array v4, v12, [Ljava/lang/Object;

    div-long v6, v0, v8

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    aput-object v5, v4, v10

    rem-long/2addr v0, v8

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    aput-object v0, v4, v11

    invoke-static {v2, v3, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_38
.end method

.method private drawPause(Landroid/graphics/Canvas;FFF)V
    .registers 13

    .prologue
    const v7, 0x3f4ccccd    # 0.8f

    const/high16 v6, 0x3e800000    # 0.25f

    const v5, 0x3df5c28f    # 0.12f

    .line 467
    iget-object v0, p0, Lkm/mq4/side/MusicFace;->tmp:Landroid/graphics/RectF;

    mul-float v1, p4, v7

    sub-float v1, p2, v1

    sub-float v2, p3, p4

    mul-float v3, p4, v6

    sub-float v3, p2, v3

    add-float v4, p3, p4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 468
    iget-object v0, p0, Lkm/mq4/side/MusicFace;->tmp:Landroid/graphics/RectF;

    mul-float v1, p4, v5

    mul-float v2, p4, v5

    iget-object v3, p0, Lkm/mq4/side/MusicFace;->icon:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 469
    iget-object v0, p0, Lkm/mq4/side/MusicFace;->tmp:Landroid/graphics/RectF;

    mul-float v1, p4, v6

    add-float/2addr v1, p2

    sub-float v2, p3, p4

    mul-float v3, p4, v7

    add-float/2addr v3, p2

    add-float v4, p3, p4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 470
    iget-object v0, p0, Lkm/mq4/side/MusicFace;->tmp:Landroid/graphics/RectF;

    mul-float v1, p4, v5

    mul-float v2, p4, v5

    iget-object v3, p0, Lkm/mq4/side/MusicFace;->icon:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 471
    return-void
.end method

.method private drawPlay(Landroid/graphics/Canvas;FFF)V
    .registers 9

    .prologue
    const v3, 0x3f333333    # 0.7f

    .line 458
    iget-object v0, p0, Lkm/mq4/side/MusicFace;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 459
    iget-object v0, p0, Lkm/mq4/side/MusicFace;->path:Landroid/graphics/Path;

    mul-float v1, p4, v3

    sub-float v1, p2, v1

    sub-float v2, p3, p4

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 460
    iget-object v0, p0, Lkm/mq4/side/MusicFace;->path:Landroid/graphics/Path;

    add-float v1, p2, p4

    invoke-virtual {v0, v1, p3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 461
    iget-object v0, p0, Lkm/mq4/side/MusicFace;->path:Landroid/graphics/Path;

    mul-float v1, p4, v3

    sub-float v1, p2, v1

    add-float v2, p3, p4

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 462
    iget-object v0, p0, Lkm/mq4/side/MusicFace;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 463
    iget-object v0, p0, Lkm/mq4/side/MusicFace;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lkm/mq4/side/MusicFace;->icon:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 464
    return-void
.end method

.method private drawSkip(Landroid/graphics/Canvas;FFFZ)V
    .registers 12

    .prologue
    const v4, 0x3f666666    # 0.9f

    const v5, 0x3e99999a    # 0.3f

    .line 474
    if-eqz p5, :cond_65

    const/high16 v0, 0x3f800000    # 1.0f

    .line 475
    :goto_a
    iget-object v1, p0, Lkm/mq4/side/MusicFace;->path:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 476
    iget-object v1, p0, Lkm/mq4/side/MusicFace;->path:Landroid/graphics/Path;

    mul-float v2, v0, p4

    mul-float/2addr v2, v4

    sub-float v2, p2, v2

    sub-float v3, p3, p4

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 477
    iget-object v1, p0, Lkm/mq4/side/MusicFace;->path:Landroid/graphics/Path;

    mul-float v2, v0, p4

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    add-float/2addr v2, p2

    invoke-virtual {v1, v2, p3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 478
    iget-object v1, p0, Lkm/mq4/side/MusicFace;->path:Landroid/graphics/Path;

    mul-float v2, v0, p4

    mul-float/2addr v2, v4

    sub-float v2, p2, v2

    add-float v3, p3, p4

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 479
    iget-object v1, p0, Lkm/mq4/side/MusicFace;->path:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 480
    iget-object v1, p0, Lkm/mq4/side/MusicFace;->path:Landroid/graphics/Path;

    iget-object v2, p0, Lkm/mq4/side/MusicFace;->icon:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 481
    mul-float v1, v0, p4

    const v2, 0x3f0ccccd    # 0.55f

    mul-float/2addr v1, v2

    add-float/2addr v1, p2

    .line 482
    iget-object v2, p0, Lkm/mq4/side/MusicFace;->tmp:Landroid/graphics/RectF;

    mul-float v3, v0, p4

    mul-float/2addr v3, v5

    add-float/2addr v3, v1

    invoke-static {v1, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    sub-float v4, p3, p4

    mul-float/2addr v0, p4

    mul-float/2addr v0, v5

    add-float/2addr v0, v1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    add-float v1, p3, p4

    invoke-virtual {v2, v3, v4, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 483
    iget-object v0, p0, Lkm/mq4/side/MusicFace;->tmp:Landroid/graphics/RectF;

    iget-object v1, p0, Lkm/mq4/side/MusicFace;->icon:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 484
    return-void

    .line 474
    :cond_65
    const/high16 v0, -0x40800000    # -1.0f

    goto :goto_a
.end method

.method private horn(Landroid/graphics/Canvas;FZ)V
    .registers 14

    .prologue
    const/high16 v5, 0x40f00000    # 7.5f

    const/high16 v4, 0x40800000    # 4.0f

    const v2, 0x3f8aaaab

    const/high16 v6, -0x3dcc0000    # -45.0f

    const/high16 v3, 0x41a80000    # 21.0f

    .line 409
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 410
    const/high16 v0, 0x41500000    # 13.0f

    sub-float v0, p2, v0

    const v1, 0x441fc000    # 639.0f

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 411
    invoke-virtual {p1, v2, v2}, Landroid/graphics/Canvas;->scale(FF)V

    .line 412
    iget-object v0, p0, Lkm/mq4/side/MusicFace;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 413
    iget-object v0, p0, Lkm/mq4/side/MusicFace;->path:Landroid/graphics/Path;

    const/high16 v1, 0x41180000    # 9.5f

    invoke-virtual {v0, v4, v1}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v0, p0, Lkm/mq4/side/MusicFace;->path:Landroid/graphics/Path;

    const/high16 v1, 0x41680000    # 14.5f

    invoke-virtual {v0, v4, v1}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Lkm/mq4/side/MusicFace;->path:Landroid/graphics/Path;

    const/high16 v1, 0x41680000    # 14.5f

    invoke-virtual {v0, v5, v1}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Lkm/mq4/side/MusicFace;->path:Landroid/graphics/Path;

    const/high16 v1, 0x41480000    # 12.5f

    const/high16 v2, 0x41940000    # 18.5f

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 414
    iget-object v0, p0, Lkm/mq4/side/MusicFace;->path:Landroid/graphics/Path;

    const/high16 v1, 0x41480000    # 12.5f

    const/high16 v2, 0x40b00000    # 5.5f

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Lkm/mq4/side/MusicFace;->path:Landroid/graphics/Path;

    const/high16 v1, 0x41180000    # 9.5f

    invoke-virtual {v0, v5, v1}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Lkm/mq4/side/MusicFace;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 415
    iget-object v0, p0, Lkm/mq4/side/MusicFace;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lkm/mq4/side/MusicFace;->icon:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 416
    iget-object v0, p0, Lkm/mq4/side/MusicFace;->note:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 417
    iget-object v0, p0, Lkm/mq4/side/MusicFace;->note:Landroid/graphics/Paint;

    const v1, 0x40066666    # 2.1f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 418
    iget-object v0, p0, Lkm/mq4/side/MusicFace;->note:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 419
    iget-object v0, p0, Lkm/mq4/side/MusicFace;->note:Landroid/graphics/Paint;

    iget-object v1, p0, Lkm/mq4/side/MusicFace;->icon:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getColor()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 420
    if-eqz p3, :cond_9f

    .line 421
    const v1, 0x4181999a    # 16.2f

    const v2, 0x4119999a    # 9.6f

    const v4, 0x41666666    # 14.4f

    iget-object v5, p0, Lkm/mq4/side/MusicFace;->note:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 422
    const v4, 0x4119999a    # 9.6f

    const v5, 0x4181999a    # 16.2f

    const v6, 0x41666666    # 14.4f

    iget-object v7, p0, Lkm/mq4/side/MusicFace;->note:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 429
    :goto_9b
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 430
    return-void

    .line 424
    :cond_9f
    iget-object v0, p0, Lkm/mq4/side/MusicFace;->tmp:Landroid/graphics/RectF;

    const/high16 v1, 0x41380000    # 11.5f

    const/high16 v2, 0x41000000    # 8.0f

    const/high16 v4, 0x418c0000    # 17.5f

    const/high16 v5, 0x41800000    # 16.0f

    invoke-virtual {v0, v1, v2, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 425
    iget-object v5, p0, Lkm/mq4/side/MusicFace;->tmp:Landroid/graphics/RectF;

    const/high16 v7, 0x42b40000    # 90.0f

    const/4 v8, 0x0

    iget-object v9, p0, Lkm/mq4/side/MusicFace;->note:Landroid/graphics/Paint;

    move-object v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 426
    iget-object v0, p0, Lkm/mq4/side/MusicFace;->tmp:Landroid/graphics/RectF;

    const/high16 v1, 0x41200000    # 10.0f

    const v2, 0x40866666    # 4.2f

    const v4, 0x419e6666    # 19.8f

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 427
    iget-object v5, p0, Lkm/mq4/side/MusicFace;->tmp:Landroid/graphics/RectF;

    const/high16 v7, 0x42b40000    # 90.0f

    const/4 v8, 0x0

    iget-object v9, p0, Lkm/mq4/side/MusicFace;->note:Landroid/graphics/Paint;

    move-object v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    goto :goto_9b
.end method

.method static label(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .prologue
    .line 442
    const-string v0, "carplay"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string v0, "CarPlay"

    .line 448
    :goto_a
    return-object v0

    .line 443
    :cond_b
    const-string v0, "bt"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    const-string v0, "\ube14\ub8e8\ud22c\uc2a4"

    goto :goto_a

    .line 444
    :cond_16
    const-string v0, "usb"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    const-string v0, "USB"

    goto :goto_a

    .line 445
    :cond_21
    const-string v0, "aa"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2c

    const-string v0, "Android Auto"

    goto :goto_a

    .line 446
    :cond_2c
    const-string v0, "radio"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_37

    const-string v0, "\ub77c\ub514\uc624"

    goto :goto_a

    .line 447
    :cond_37
    const-string v0, "dab"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_42

    const-string v0, "DAB"

    goto :goto_a

    .line 448
    :cond_42
    const-string v0, ""

    goto :goto_a
.end method

.method private static map()Ljava/nio/MappedByteBuffer;
    .registers 8

    .prologue
    const-wide/16 v2, 0x1000

    const/4 v6, 0x0

    .line 208
    :try_start_3
    new-instance v7, Ljava/io/RandomAccessFile;

    const-string v0, "/data/eqengine/cpw/live.bin"

    const-string v1, "r"

    invoke-direct {v7, v0, v1}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_c
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_c} :catch_31
    .catchall {:try_start_3 .. :try_end_c} :catchall_3a

    .line 209
    :try_start_c
    invoke-virtual {v7}, Ljava/io/RandomAccessFile;->length()J
    :try_end_f
    .catch Ljava/lang/Throwable; {:try_start_c .. :try_end_f} :catch_4a
    .catchall {:try_start_c .. :try_end_f} :catchall_48

    move-result-wide v0

    cmp-long v0, v0, v2

    if-gez v0, :cond_1b

    .line 214
    if-eqz v7, :cond_19

    :try_start_16
    invoke-virtual {v7}, Ljava/io/RandomAccessFile;->close()V
    :try_end_19
    .catch Ljava/lang/Throwable; {:try_start_16 .. :try_end_19} :catch_42

    :cond_19
    :goto_19
    move-object v0, v6

    .line 212
    :cond_1a
    :goto_1a
    return-object v0

    .line 210
    :cond_1b
    :try_start_1b
    invoke-virtual {v7}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v0

    sget-object v1, Ljava/nio/channels/FileChannel$MapMode;->READ_ONLY:Ljava/nio/channels/FileChannel$MapMode;

    const-wide/16 v2, 0x0

    const-wide/16 v4, 0x1000

    invoke-virtual/range {v0 .. v5}, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;
    :try_end_28
    .catch Ljava/lang/Throwable; {:try_start_1b .. :try_end_28} :catch_4a
    .catchall {:try_start_1b .. :try_end_28} :catchall_48

    move-result-object v0

    .line 214
    if-eqz v7, :cond_1a

    :try_start_2b
    invoke-virtual {v7}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2e
    .catch Ljava/lang/Throwable; {:try_start_2b .. :try_end_2e} :catch_2f

    goto :goto_1a

    :catch_2f
    move-exception v1

    goto :goto_1a

    .line 211
    :catch_31
    move-exception v0

    move-object v0, v6

    .line 214
    :goto_33
    if-eqz v0, :cond_38

    :try_start_35
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_38
    .catch Ljava/lang/Throwable; {:try_start_35 .. :try_end_38} :catch_44

    :cond_38
    :goto_38
    move-object v0, v6

    .line 212
    goto :goto_1a

    .line 214
    :catchall_3a
    move-exception v0

    move-object v7, v6

    :goto_3c
    if-eqz v7, :cond_41

    :try_start_3e
    invoke-virtual {v7}, Ljava/io/RandomAccessFile;->close()V
    :try_end_41
    .catch Ljava/lang/Throwable; {:try_start_3e .. :try_end_41} :catch_46

    .line 215
    :cond_41
    :goto_41
    throw v0

    .line 214
    :catch_42
    move-exception v0

    goto :goto_19

    :catch_44
    move-exception v0

    goto :goto_38

    :catch_46
    move-exception v1

    goto :goto_41

    :catchall_48
    move-exception v0

    goto :goto_3c

    .line 211
    :catch_4a
    move-exception v0

    move-object v0, v7

    goto :goto_33
.end method

.method private onFft([BI)V
    .registers 21

    .prologue
    .line 252
    move-object/from16 v0, p1

    array-length v7, v0

    .line 253
    const/16 v2, 0x8

    if-lt v7, v2, :cond_9

    if-gtz p2, :cond_a

    .line 276
    :cond_9
    :goto_9
    return-void

    .line 254
    :cond_a
    move/from16 v0, p2

    int-to-float v2, v0

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float/2addr v2, v3

    int-to-float v3, v7

    div-float v8, v2, v3

    .line 255
    const/high16 v3, -0x3cb80000    # -200.0f

    .line 256
    const/4 v2, 0x0

    move v6, v2

    :goto_17
    const/16 v2, 0x1e

    if-ge v6, v2, :cond_94

    .line 257
    const-wide/high16 v4, 0x4049000000000000L    # 50.0

    const-wide v10, 0x4071800000000000L    # 280.0

    int-to-double v12, v6

    const-wide/high16 v14, 0x403e000000000000L    # 30.0

    div-double/2addr v12, v14

    invoke-static {v10, v11, v12, v13}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v10

    mul-double/2addr v4, v10

    .line 258
    const-wide/high16 v10, 0x4049000000000000L    # 50.0

    const-wide v12, 0x4071800000000000L    # 280.0

    add-int/lit8 v2, v6, 0x1

    int-to-double v14, v2

    const-wide/high16 v16, 0x403e000000000000L    # 30.0

    div-double v14, v14, v16

    invoke-static {v12, v13, v14, v15}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v12

    mul-double/2addr v10, v12

    .line 259
    const/4 v2, 0x1

    float-to-double v12, v8

    div-double/2addr v4, v12

    double-to-int v4, v4

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v2

    div-int/lit8 v4, v7, 0x2

    add-int/lit8 v4, v4, -0x1

    float-to-double v12, v8

    div-double/2addr v10, v12

    double-to-int v5, v10

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v9

    .line 260
    const/4 v5, 0x0

    .line 261
    const/4 v4, 0x0

    .line 262
    :goto_57
    if-gt v2, v9, :cond_6e

    .line 263
    mul-int/lit8 v10, v2, 0x2

    aget-byte v10, p1, v10

    int-to-float v10, v10

    mul-int/lit8 v11, v2, 0x2

    add-int/lit8 v11, v11, 0x1

    aget-byte v11, p1, v11

    int-to-float v11, v11

    .line 264
    mul-float/2addr v10, v10

    mul-float/2addr v11, v11

    add-float/2addr v10, v11

    add-float/2addr v5, v10

    .line 265
    add-int/lit8 v4, v4, 0x1

    .line 262
    add-int/lit8 v2, v2, 0x1

    goto :goto_57

    .line 267
    :cond_6e
    if-nez v4, :cond_81

    const/high16 v2, -0x3cb80000    # -200.0f

    .line 268
    :goto_72
    move-object/from16 v0, p0

    iget-object v4, v0, Lkm/mq4/side/MusicFace;->vizBand:[F

    aput v2, v4, v6

    .line 269
    cmpl-float v4, v2, v3

    if-lez v4, :cond_de

    .line 256
    :goto_7c
    add-int/lit8 v4, v6, 0x1

    move v6, v4

    move v3, v2

    goto :goto_17

    .line 267
    :cond_81
    const-wide/high16 v10, 0x4024000000000000L    # 10.0

    int-to-float v2, v4

    div-float v2, v5, v2

    float-to-double v4, v2

    const-wide v12, 0x3eb0c6f7a0b5ed8dL    # 1.0E-6

    add-double/2addr v4, v12

    invoke-static {v4, v5}, Ljava/lang/Math;->log10(D)D

    move-result-wide v4

    mul-double/2addr v4, v10

    double-to-float v2, v4

    goto :goto_72

    .line 271
    :cond_94
    const/high16 v2, 0x40400000    # 3.0f

    cmpg-float v2, v3, v2

    if-ltz v2, :cond_9

    .line 272
    move-object/from16 v0, p0

    iget v2, v0, Lkm/mq4/side/MusicFace;->vizPeakDb:F

    cmpl-float v2, v3, v2

    if-lez v2, :cond_c4

    :goto_a2
    move-object/from16 v0, p0

    iput v3, v0, Lkm/mq4/side/MusicFace;->vizPeakDb:F

    .line 273
    const/4 v2, 0x0

    :goto_a7
    const/16 v3, 0x1e

    if-ge v2, v3, :cond_d1

    move-object/from16 v0, p0

    iget-object v3, v0, Lkm/mq4/side/MusicFace;->vizBand:[F

    aget v3, v3, v2

    move-object/from16 v0, p0

    iget v4, v0, Lkm/mq4/side/MusicFace;->vizPeakDb:F

    const/high16 v5, 0x42080000    # 34.0f

    sub-float/2addr v4, v5

    sub-float/2addr v3, v4

    const/high16 v4, 0x42080000    # 34.0f

    div-float/2addr v3, v4

    move-object/from16 v0, p0

    invoke-direct {v0, v2, v3}, Lkm/mq4/side/MusicFace;->put(IF)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_a7

    .line 272
    :cond_c4
    move-object/from16 v0, p0

    iget v2, v0, Lkm/mq4/side/MusicFace;->vizPeakDb:F

    const v4, 0x3e19999a    # 0.15f

    sub-float/2addr v2, v4

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v3

    goto :goto_a2

    .line 274
    :cond_d1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    move-object/from16 v0, p0

    iput-wide v2, v0, Lkm/mq4/side/MusicFace;->liveAt:J

    .line 275
    invoke-virtual/range {p0 .. p0}, Lkm/mq4/side/MusicFace;->postInvalidate()V

    goto/16 :goto_9

    :cond_de
    move v2, v3

    goto :goto_7c
.end method

.method private onScreen()Z
    .registers 3

    .prologue
    .line 123
    invoke-virtual {p0}, Lkm/mq4/side/MusicFace;->getWindowVisibility()I

    move-result v0

    if-nez v0, :cond_24

    invoke-virtual {p0}, Lkm/mq4/side/MusicFace;->isShown()Z

    move-result v0

    if-eqz v0, :cond_24

    iget-object v0, p0, Lkm/mq4/side/MusicFace;->vis:Landroid/graphics/Rect;

    invoke-virtual {p0, v0}, Lkm/mq4/side/MusicFace;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result v0

    if-eqz v0, :cond_24

    iget-object v0, p0, Lkm/mq4/side/MusicFace;->vis:Landroid/graphics/Rect;

    .line 124
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {p0}, Lkm/mq4/side/MusicFace;->getWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    if-le v0, v1, :cond_24

    const/4 v0, 0x1

    .line 123
    :goto_23
    return v0

    .line 124
    :cond_24
    const/4 v0, 0x0

    goto :goto_23
.end method

.method private put(IF)V
    .registers 7

    .prologue
    .line 201
    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, p2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 202
    iget-object v1, p0, Lkm/mq4/side/MusicFace;->levels:[F

    iget-object v2, p0, Lkm/mq4/side/MusicFace;->levels:[F

    aget v2, v2, p1

    cmpl-float v2, v0, v2

    if-ltz v2, :cond_18

    :goto_15
    aput v0, v1, p1

    .line 203
    return-void

    .line 202
    :cond_18
    iget-object v2, p0, Lkm/mq4/side/MusicFace;->levels:[F

    aget v2, v2, p1

    const v3, 0x3f333333    # 0.7f

    mul-float/2addr v2, v3

    const v3, 0x3e99999a    # 0.3f

    mul-float/2addr v0, v3

    add-float/2addr v0, v2

    goto :goto_15
.end method

.method private declared-synchronized startFeed()V
    .registers 3

    .prologue
    .line 129
    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lkm/mq4/side/MusicFace;->feed:Ljava/lang/Thread;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_1c

    if-eqz v0, :cond_7

    .line 198
    :goto_5
    monitor-exit p0

    return-void

    .line 130
    :cond_7
    :try_start_7
    new-instance v0, Lkm/mq4/side/MusicFace$2;

    const-string v1, "km-music-eq"

    invoke-direct {v0, p0, v1}, Lkm/mq4/side/MusicFace$2;-><init>(Lkm/mq4/side/MusicFace;Ljava/lang/String;)V

    iput-object v0, p0, Lkm/mq4/side/MusicFace;->feed:Ljava/lang/Thread;

    .line 196
    iget-object v0, p0, Lkm/mq4/side/MusicFace;->feed:Ljava/lang/Thread;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 197
    iget-object v0, p0, Lkm/mq4/side/MusicFace;->feed:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_1b
    .catchall {:try_start_7 .. :try_end_1b} :catchall_1c

    goto :goto_5

    .line 129
    :catchall_1c
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private stepEq(Z)Z
    .registers 10

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 280
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 281
    iget-wide v6, p0, Lkm/mq4/side/MusicFace;->liveAt:J

    sub-long/2addr v4, v6

    const-wide/16 v6, 0x5dc

    cmp-long v0, v4, v6

    if-gez v0, :cond_47

    move v0, v1

    :goto_10
    move v4, v2

    move v3, v2

    .line 283
    :goto_12
    const/16 v2, 0x1e

    if-ge v4, v2, :cond_4e

    .line 286
    if-eqz p1, :cond_49

    if-eqz v0, :cond_49

    iget-object v2, p0, Lkm/mq4/side/MusicFace;->levels:[F

    aget v2, v2, v4

    .line 288
    :goto_1e
    iget-object v5, p0, Lkm/mq4/side/MusicFace;->shown:[F

    aget v5, v5, v4

    .line 289
    sub-float v6, v2, v5

    cmpl-float v2, v2, v5

    if-lez v2, :cond_4b

    const v2, 0x3f0ccccd    # 0.55f

    :goto_2b
    mul-float/2addr v2, v6

    add-float/2addr v5, v2

    .line 290
    iget-object v2, p0, Lkm/mq4/side/MusicFace;->shown:[F

    aget v2, v2, v4

    sub-float v2, v5, v2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const v6, 0x3b03126f    # 0.002f

    cmpl-float v2, v2, v6

    if-lez v2, :cond_4f

    move v2, v1

    .line 291
    :goto_3f
    iget-object v3, p0, Lkm/mq4/side/MusicFace;->shown:[F

    aput v5, v3, v4

    .line 283
    add-int/lit8 v4, v4, 0x1

    move v3, v2

    goto :goto_12

    :cond_47
    move v0, v2

    .line 281
    goto :goto_10

    .line 287
    :cond_49
    const/4 v2, 0x0

    goto :goto_1e

    .line 289
    :cond_4b
    const/high16 v2, 0x3e800000    # 0.25f

    goto :goto_2b

    .line 293
    :cond_4e
    return v3

    :cond_4f
    move v2, v3

    goto :goto_3f
.end method

.method private updateViz(Z)V
    .registers 9

    .prologue
    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 220
    if-eqz p1, :cond_3f

    iget-object v0, p0, Lkm/mq4/side/MusicFace;->viz:Landroid/media/audiofx/Visualizer;

    if-nez v0, :cond_3f

    iget-boolean v0, p0, Lkm/mq4/side/MusicFace;->vizFailed:Z

    if-nez v0, :cond_3f

    .line 222
    :try_start_c
    new-instance v0, Landroid/media/audiofx/Visualizer;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/media/audiofx/Visualizer;-><init>(I)V

    .line 223
    invoke-static {}, Landroid/media/audiofx/Visualizer;->getCaptureSizeRange()[I

    move-result-object v1

    .line 224
    const/4 v2, 0x0

    aget v2, v1, v2

    const/16 v3, 0x400

    const/4 v4, 0x1

    aget v1, v1, v4

    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/media/audiofx/Visualizer;->setCaptureSize(I)I

    .line 225
    invoke-static {}, Landroid/media/audiofx/Visualizer;->getMaxCaptureRate()I

    move-result v1

    const/16 v2, 0x4e20

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 226
    new-instance v2, Lkm/mq4/side/MusicFace$3;

    invoke-direct {v2, p0}, Lkm/mq4/side/MusicFace$3;-><init>(Lkm/mq4/side/MusicFace;)V

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-virtual {v0, v2, v1, v3, v4}, Landroid/media/audiofx/Visualizer;->setDataCaptureListener(Landroid/media/audiofx/Visualizer$OnDataCaptureListener;IZZ)I

    .line 230
    iput-object v0, p0, Lkm/mq4/side/MusicFace;->viz:Landroid/media/audiofx/Visualizer;
    :try_end_3f
    .catch Ljava/lang/Throwable; {:try_start_c .. :try_end_3f} :catch_62

    .line 237
    :cond_3f
    :goto_3f
    iget-boolean v0, p0, Lkm/mq4/side/MusicFace;->vizFailed:Z

    if-eqz v0, :cond_52

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lkm/mq4/side/MusicFace;->vizFailAt:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x7530

    cmp-long v0, v0, v2

    if-lez v0, :cond_52

    iput-boolean v5, p0, Lkm/mq4/side/MusicFace;->vizFailed:Z

    .line 238
    :cond_52
    iget-object v0, p0, Lkm/mq4/side/MusicFace;->viz:Landroid/media/audiofx/Visualizer;

    if-eqz v0, :cond_61

    iget-boolean v0, p0, Lkm/mq4/side/MusicFace;->vizOn:Z

    if-eq p1, v0, :cond_61

    .line 240
    :try_start_5a
    iget-object v0, p0, Lkm/mq4/side/MusicFace;->viz:Landroid/media/audiofx/Visualizer;

    invoke-virtual {v0, p1}, Landroid/media/audiofx/Visualizer;->setEnabled(Z)I

    .line 241
    iput-boolean p1, p0, Lkm/mq4/side/MusicFace;->vizOn:Z
    :try_end_61
    .catch Ljava/lang/Throwable; {:try_start_5a .. :try_end_61} :catch_84

    .line 248
    :cond_61
    :goto_61
    return-void

    .line 231
    :catch_62
    move-exception v0

    .line 232
    iput-boolean v6, p0, Lkm/mq4/side/MusicFace;->vizFailed:Z

    .line 233
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lkm/mq4/side/MusicFace;->vizFailAt:J

    .line 234
    const-string v1, "Mq4SideWidget"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "music page visualizer: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3f

    .line 242
    :catch_84
    move-exception v0

    .line 243
    :try_start_85
    iget-object v0, p0, Lkm/mq4/side/MusicFace;->viz:Landroid/media/audiofx/Visualizer;

    invoke-virtual {v0}, Landroid/media/audiofx/Visualizer;->release()V
    :try_end_8a
    .catch Ljava/lang/Throwable; {:try_start_85 .. :try_end_8a} :catch_90

    .line 244
    :goto_8a
    const/4 v0, 0x0

    iput-object v0, p0, Lkm/mq4/side/MusicFace;->viz:Landroid/media/audiofx/Visualizer;

    .line 245
    iput-boolean v5, p0, Lkm/mq4/side/MusicFace;->vizOn:Z

    goto :goto_61

    .line 243
    :catch_90
    move-exception v0

    goto :goto_8a
.end method


# virtual methods
.method at(FF)I
    .registers 10

    .prologue
    const/4 v1, -0x1

    const/high16 v5, 0x44340000    # 720.0f

    const/high16 v4, 0x44200000    # 640.0f

    const/high16 v6, 0x40000000    # 2.0f

    const/4 v0, 0x3

    .line 434
    invoke-virtual {p0}, Lkm/mq4/side/MusicFace;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v4

    invoke-virtual {p0}, Lkm/mq4/side/MusicFace;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v5

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-virtual {p0}, Lkm/mq4/side/MusicFace;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v4, v2

    sub-float/2addr v3, v4

    div-float/2addr v3, v6

    sub-float v3, p1, v3

    div-float/2addr v3, v2

    invoke-virtual {p0}, Lkm/mq4/side/MusicFace;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v5, v2

    sub-float/2addr v4, v5

    div-float/2addr v4, v6

    sub-float v4, p2, v4

    div-float/2addr v4, v2

    .line 435
    const/high16 v2, 0x44230000    # 652.0f

    sub-float v2, v4, v2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v5, 0x42200000    # 40.0f

    cmpg-float v2, v2, v5

    if-gez v2, :cond_54

    const/4 v2, 0x0

    :goto_3d
    if-ge v2, v0, :cond_54

    sget-object v5, Lkm/mq4/side/MusicFace;->BUTTON:[F

    aget v5, v5, v2

    sub-float v5, v3, v5

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    const/high16 v6, 0x420c0000    # 35.0f

    cmpg-float v5, v5, v6

    if-gez v5, :cond_51

    move v0, v2

    .line 438
    :cond_50
    :goto_50
    return v0

    .line 435
    :cond_51
    add-int/lit8 v2, v2, 0x1

    goto :goto_3d

    .line 436
    :cond_54
    invoke-virtual {p0}, Lkm/mq4/side/MusicFace;->radio()Z

    move-result v2

    .line 437
    if-eqz v2, :cond_74

    const/high16 v2, 0x43060000    # 134.0f

    cmpl-float v2, v3, v2

    if-lez v2, :cond_72

    const/high16 v2, 0x43fd0000    # 506.0f

    cmpg-float v2, v3, v2

    if-gez v2, :cond_72

    const/high16 v2, 0x42ee0000    # 119.0f

    cmpl-float v2, v4, v2

    if-lez v2, :cond_72

    const/high16 v2, 0x43f60000    # 492.0f

    cmpg-float v2, v4, v2

    if-ltz v2, :cond_50

    :cond_72
    move v0, v1

    goto :goto_50

    .line 438
    :cond_74
    sget-object v2, Lkm/mq4/side/MusicFace;->ART:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    iget-object v5, p0, Lkm/mq4/side/MusicFace;->artR:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    invoke-static {v2, v5}, Ljava/lang/Math;->min(FF)F

    move-result v2

    cmpl-float v2, v3, v2

    if-lez v2, :cond_a4

    sget-object v2, Lkm/mq4/side/MusicFace;->ART:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->right:F

    iget-object v5, p0, Lkm/mq4/side/MusicFace;->artR:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->right:F

    invoke-static {v2, v5}, Ljava/lang/Math;->max(FF)F

    move-result v2

    cmpg-float v2, v3, v2

    if-gez v2, :cond_a4

    sget-object v2, Lkm/mq4/side/MusicFace;->ART:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    cmpl-float v2, v4, v2

    if-lez v2, :cond_a4

    sget-object v2, Lkm/mq4/side/MusicFace;->ART:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    cmpg-float v2, v4, v2

    if-ltz v2, :cond_50

    :cond_a4
    move v0, v1

    goto :goto_50
.end method

.method protected onAttachedToWindow()V
    .registers 2

    .prologue
    .line 105
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 106
    iget-object v0, p0, Lkm/mq4/side/MusicFace;->onChange:Ljava/lang/Runnable;

    invoke-static {v0}, Lkm/mq4/side/MediaFeed;->listen(Ljava/lang/Runnable;)V

    .line 107
    invoke-static {}, Lkm/mq4/side/MediaFeed;->refresh()V

    .line 108
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 112
    iget-object v0, p0, Lkm/mq4/side/MusicFace;->onChange:Ljava/lang/Runnable;

    invoke-static {v0}, Lkm/mq4/side/MediaFeed;->unlisten(Ljava/lang/Runnable;)V

    .line 113
    iput-boolean v2, p0, Lkm/mq4/side/MusicFace;->wanted:Z

    .line 114
    iget-object v0, p0, Lkm/mq4/side/MusicFace;->viz:Landroid/media/audiofx/Visualizer;

    if-eqz v0, :cond_1c

    .line 115
    :try_start_c
    iget-object v0, p0, Lkm/mq4/side/MusicFace;->viz:Landroid/media/audiofx/Visualizer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/media/audiofx/Visualizer;->setEnabled(Z)I

    iget-object v0, p0, Lkm/mq4/side/MusicFace;->viz:Landroid/media/audiofx/Visualizer;

    invoke-virtual {v0}, Landroid/media/audiofx/Visualizer;->release()V
    :try_end_17
    .catch Ljava/lang/Throwable; {:try_start_c .. :try_end_17} :catch_20

    .line 116
    :goto_17
    const/4 v0, 0x0

    iput-object v0, p0, Lkm/mq4/side/MusicFace;->viz:Landroid/media/audiofx/Visualizer;

    .line 117
    iput-boolean v2, p0, Lkm/mq4/side/MusicFace;->vizOn:Z

    .line 119
    :cond_1c
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 120
    return-void

    .line 115
    :catch_20
    move-exception v0

    goto :goto_17
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 24

    .prologue
    .line 317
    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 318
    invoke-virtual/range {p0 .. p0}, Lkm/mq4/side/MusicFace;->getWidth()I

    move-result v3

    invoke-virtual/range {p0 .. p0}, Lkm/mq4/side/MusicFace;->getHeight()I

    move-result v4

    .line 319
    if-lez v3, :cond_f

    if-gtz v4, :cond_10

    .line 405
    :cond_f
    :goto_f
    return-void

    .line 320
    :cond_10
    invoke-direct/range {p0 .. p0}, Lkm/mq4/side/MusicFace;->onScreen()Z

    move-result v13

    .line 321
    move-object/from16 v0, p0

    iput-boolean v13, v0, Lkm/mq4/side/MusicFace;->wanted:Z

    .line 322
    if-eqz v13, :cond_1d

    invoke-direct/range {p0 .. p0}, Lkm/mq4/side/MusicFace;->startFeed()V

    .line 323
    :cond_1d
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    .line 324
    move-object/from16 v0, p0

    iput-wide v6, v0, Lkm/mq4/side/MusicFace;->lastDraw:J

    .line 325
    invoke-static {}, Lkm/mq4/side/MediaFeed;->now()Lkm/mq4/side/MediaFeed$Src;

    move-result-object v14

    .line 326
    if-eqz v14, :cond_213

    iget-boolean v2, v14, Lkm/mq4/side/MediaFeed$Src;->playing:Z

    if-eqz v2, :cond_213

    const/4 v2, 0x1

    move v8, v2

    :goto_31
    invoke-virtual/range {p0 .. p0}, Lkm/mq4/side/MusicFace;->radio()Z

    move-result v15

    invoke-static {}, Lkm/mq4/side/Theme;->isDay()Z

    move-result v16

    .line 327
    if-eqz v13, :cond_217

    if-eqz v8, :cond_217

    if-nez v15, :cond_217

    const-string v2, "carplay"

    iget-object v5, v14, Lkm/mq4/side/MediaFeed$Src;->id:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_217

    const/4 v2, 0x1

    :goto_4a
    move-object/from16 v0, p0

    invoke-direct {v0, v2}, Lkm/mq4/side/MusicFace;->updateViz(Z)V

    .line 328
    if-eqz v13, :cond_70

    if-eqz v14, :cond_70

    const-string v2, "bt"

    iget-object v5, v14, Lkm/mq4/side/MediaFeed$Src;->id:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_70

    move-object/from16 v0, p0

    iget-wide v10, v0, Lkm/mq4/side/MusicFace;->btAskAt:J

    sub-long v10, v6, v10

    const-wide/16 v18, 0xbb8

    cmp-long v2, v10, v18

    if-lez v2, :cond_70

    .line 329
    move-object/from16 v0, p0

    iput-wide v6, v0, Lkm/mq4/side/MusicFace;->btAskAt:J

    .line 330
    invoke-static {}, Lkm/mq4/side/MediaFeed;->askBtArt()V

    .line 332
    :cond_70
    int-to-float v2, v3

    const/high16 v5, 0x44200000    # 640.0f

    div-float/2addr v2, v5

    int-to-float v5, v4

    const/high16 v6, 0x44340000    # 720.0f

    div-float/2addr v5, v6

    invoke-static {v2, v5}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 333
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 334
    int-to-float v3, v3

    const/high16 v5, 0x44200000    # 640.0f

    mul-float/2addr v5, v2

    sub-float/2addr v3, v5

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v3, v5

    int-to-float v4, v4

    const/high16 v5, 0x44340000    # 720.0f

    mul-float/2addr v5, v2

    sub-float/2addr v4, v5

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    move-object/from16 v0, p1

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 335
    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v2}, Landroid/graphics/Canvas;->scale(FF)V

    .line 336
    if-eqz v16, :cond_21a

    const v10, -0xe1dad3

    :goto_9e
    if-eqz v16, :cond_21f

    const v11, -0xe1dad3

    :goto_a3
    if-eqz v16, :cond_224

    const v2, -0xb5a99e

    move v6, v2

    .line 337
    :goto_a9
    const/4 v2, 0x0

    .line 338
    if-nez v15, :cond_2f6

    .line 339
    if-nez v14, :cond_22a

    const/4 v2, 0x0

    .line 340
    :goto_af
    if-eqz v2, :cond_b7

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v3

    if-eqz v3, :cond_c9

    .line 341
    :cond_b7
    sget-object v2, Lkm/mq4/side/MusicFace;->none:Landroid/graphics/Bitmap;

    if-nez v2, :cond_c7

    invoke-virtual/range {p0 .. p0}, Lkm/mq4/side/MusicFace;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "art_none.png"

    invoke-static {v2, v3}, Lkm/mq4/side/DialPage;->picture(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    sput-object v2, Lkm/mq4/side/MusicFace;->none:Landroid/graphics/Bitmap;

    .line 342
    :cond_c7
    sget-object v2, Lkm/mq4/side/MusicFace;->none:Landroid/graphics/Bitmap;

    .line 344
    :cond_c9
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 345
    move-object/from16 v0, p0

    iget v3, v0, Lkm/mq4/side/MusicFace;->held:I

    const/4 v4, 0x3

    if-ne v3, v4, :cond_ea

    const v3, 0x3f7851ec    # 0.97f

    const v4, 0x3f7851ec    # 0.97f

    sget-object v5, Lkm/mq4/side/MusicFace;->ART:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    sget-object v7, Lkm/mq4/side/MusicFace;->ART:Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/RectF;->centerY()F

    move-result v7

    move-object/from16 v0, p1

    invoke-virtual {v0, v3, v4, v5, v7}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 346
    :cond_ea
    move-object/from16 v0, p0

    iget-object v3, v0, Lkm/mq4/side/MusicFace;->artR:Landroid/graphics/RectF;

    sget-object v4, Lkm/mq4/side/MusicFace;->ART:Landroid/graphics/RectF;

    invoke-virtual {v3, v4}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 347
    if-eqz v2, :cond_1be

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    if-lez v3, :cond_1be

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    if-lez v3, :cond_1be

    .line 348
    move-object/from16 v0, p0

    iget-object v3, v0, Lkm/mq4/side/MusicFace;->shaderFor:Landroid/graphics/Bitmap;

    if-eq v3, v2, :cond_118

    .line 349
    move-object/from16 v0, p0

    iput-object v2, v0, Lkm/mq4/side/MusicFace;->shaderFor:Landroid/graphics/Bitmap;

    .line 350
    new-instance v3, Landroid/graphics/BitmapShader;

    sget-object v4, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v5, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v3, v2, v4, v5}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    move-object/from16 v0, p0

    iput-object v3, v0, Lkm/mq4/side/MusicFace;->shader:Landroid/graphics/BitmapShader;

    .line 353
    :cond_118
    const/high16 v3, 0x440c0000    # 560.0f

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v3, v4

    sget-object v4, Lkm/mq4/side/MusicFace;->ART:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v4, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v3

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v3

    .line 354
    move-object/from16 v0, p0

    iget-object v5, v0, Lkm/mq4/side/MusicFace;->artR:Landroid/graphics/RectF;

    sget-object v7, Lkm/mq4/side/MusicFace;->ART:Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/RectF;->centerX()F

    move-result v7

    const/high16 v9, 0x40000000    # 2.0f

    div-float v9, v4, v9

    sub-float/2addr v7, v9

    sget-object v9, Lkm/mq4/side/MusicFace;->ART:Landroid/graphics/RectF;

    invoke-virtual {v9}, Landroid/graphics/RectF;->centerY()F

    move-result v9

    const/high16 v12, 0x40000000    # 2.0f

    div-float v12, v2, v12

    sub-float/2addr v9, v12

    sget-object v12, Lkm/mq4/side/MusicFace;->ART:Landroid/graphics/RectF;

    invoke-virtual {v12}, Landroid/graphics/RectF;->centerX()F

    move-result v12

    const/high16 v17, 0x40000000    # 2.0f

    div-float v17, v4, v17

    add-float v12, v12, v17

    sget-object v17, Lkm/mq4/side/MusicFace;->ART:Landroid/graphics/RectF;

    invoke-virtual/range {v17 .. v17}, Landroid/graphics/RectF;->centerY()F

    move-result v17

    const/high16 v18, 0x40000000    # 2.0f

    div-float v18, v2, v18

    add-float v17, v17, v18

    move/from16 v0, v17

    invoke-virtual {v5, v7, v9, v12, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 355
    move-object/from16 v0, p0

    iget-object v5, v0, Lkm/mq4/side/MusicFace;->mx:Landroid/graphics/Matrix;

    invoke-virtual {v5, v3, v3}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 356
    move-object/from16 v0, p0

    iget-object v3, v0, Lkm/mq4/side/MusicFace;->mx:Landroid/graphics/Matrix;

    move-object/from16 v0, p0

    iget-object v5, v0, Lkm/mq4/side/MusicFace;->artR:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, p0

    iget-object v7, v0, Lkm/mq4/side/MusicFace;->artR:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->top:F

    invoke-virtual {v3, v5, v7}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 357
    move-object/from16 v0, p0

    iget-object v3, v0, Lkm/mq4/side/MusicFace;->shader:Landroid/graphics/BitmapShader;

    move-object/from16 v0, p0

    iget-object v5, v0, Lkm/mq4/side/MusicFace;->mx:Landroid/graphics/Matrix;

    invoke-virtual {v3, v5}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 358
    move-object/from16 v0, p0

    iget-object v3, v0, Lkm/mq4/side/MusicFace;->artPaint:Landroid/graphics/Paint;

    move-object/from16 v0, p0

    iget-object v5, v0, Lkm/mq4/side/MusicFace;->shader:Landroid/graphics/BitmapShader;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 359
    const/high16 v3, 0x422c0000    # 43.0f

    invoke-static {v4, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    mul-float/2addr v2, v3

    sget-object v3, Lkm/mq4/side/MusicFace;->ART:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    div-float/2addr v2, v3

    .line 360
    move-object/from16 v0, p0

    iget-object v3, v0, Lkm/mq4/side/MusicFace;->artR:Landroid/graphics/RectF;

    move-object/from16 v0, p0

    iget-object v4, v0, Lkm/mq4/side/MusicFace;->artPaint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v3, v2, v2, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 362
    :cond_1be
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 363
    if-eqz v13, :cond_22e

    move-object/from16 v0, p0

    invoke-direct {v0, v8}, Lkm/mq4/side/MusicFace;->stepEq(Z)Z

    move-result v2

    if-eqz v2, :cond_22e

    const/4 v2, 0x1

    .line 364
    :goto_1cc
    move-object/from16 v0, p0

    iget-object v3, v0, Lkm/mq4/side/MusicFace;->barPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 365
    const/4 v3, 0x0

    :goto_1d4
    const/16 v4, 0x1e

    if-ge v3, v4, :cond_230

    .line 366
    const/high16 v4, 0x40800000    # 4.0f

    move-object/from16 v0, p0

    iget-object v5, v0, Lkm/mq4/side/MusicFace;->shown:[F

    aget v5, v5, v3

    const/high16 v7, 0x41e00000    # 28.0f

    mul-float/2addr v5, v7

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    const/high16 v5, 0x42ec0000    # 118.0f

    int-to-float v7, v3

    const v9, 0x4159999a    # 13.6f

    mul-float/2addr v7, v9

    add-float/2addr v5, v7

    .line 367
    move-object/from16 v0, p0

    iget-object v7, v0, Lkm/mq4/side/MusicFace;->tmp:Landroid/graphics/RectF;

    const/high16 v9, 0x44110000    # 580.0f

    sub-float v4, v9, v4

    const/high16 v9, 0x41000000    # 8.0f

    add-float/2addr v9, v5

    const/high16 v12, 0x44110000    # 580.0f

    invoke-virtual {v7, v5, v4, v9, v12}, Landroid/graphics/RectF;->set(FFFF)V

    .line 368
    move-object/from16 v0, p0

    iget-object v4, v0, Lkm/mq4/side/MusicFace;->tmp:Landroid/graphics/RectF;

    const/high16 v5, 0x40400000    # 3.0f

    const/high16 v7, 0x40400000    # 3.0f

    move-object/from16 v0, p0

    iget-object v9, v0, Lkm/mq4/side/MusicFace;->barPaint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v4, v5, v7, v9}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 365
    add-int/lit8 v3, v3, 0x1

    goto :goto_1d4

    .line 326
    :cond_213
    const/4 v2, 0x0

    move v8, v2

    goto/16 :goto_31

    .line 327
    :cond_217
    const/4 v2, 0x0

    goto/16 :goto_4a

    .line 336
    :cond_21a
    const v10, -0x1d1710

    goto/16 :goto_9e

    :cond_21f
    const v11, -0x70504

    goto/16 :goto_a3

    :cond_224
    const v2, -0x362e27

    move v6, v2

    goto/16 :goto_a9

    .line 339
    :cond_22a
    iget-object v2, v14, Lkm/mq4/side/MediaFeed$Src;->art:Landroid/graphics/Bitmap;

    goto/16 :goto_af

    .line 363
    :cond_22e
    const/4 v2, 0x0

    goto :goto_1cc

    .line 370
    :cond_230
    invoke-static {v14}, Lkm/mq4/side/MediaFeed;->position(Lkm/mq4/side/MediaFeed$Src;)J

    move-result-wide v18

    if-nez v14, :cond_382

    const-wide/16 v4, -0x1

    .line 371
    :goto_238
    move-object/from16 v0, p0

    iget-object v7, v0, Lkm/mq4/side/MusicFace;->track:Landroid/graphics/Paint;

    if-eqz v16, :cond_386

    const v3, 0x241e252d

    :goto_241
    invoke-virtual {v7, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 372
    move-object/from16 v0, p0

    iget-object v3, v0, Lkm/mq4/side/MusicFace;->tmp:Landroid/graphics/RectF;

    const/high16 v7, 0x428e0000    # 71.0f

    const v9, 0x44148000    # 594.0f

    const v12, 0x440e4000    # 569.0f

    const v17, 0x44162000    # 600.5f

    move/from16 v0, v17

    invoke-virtual {v3, v7, v9, v12, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 373
    move-object/from16 v0, p0

    iget-object v3, v0, Lkm/mq4/side/MusicFace;->tmp:Landroid/graphics/RectF;

    const v7, 0x404ccccd    # 3.2f

    const v9, 0x404ccccd    # 3.2f

    move-object/from16 v0, p0

    iget-object v12, v0, Lkm/mq4/side/MusicFace;->track:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v3, v7, v9, v12}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 374
    const-wide/16 v20, 0x0

    cmp-long v3, v4, v20

    if-lez v3, :cond_2f6

    const-wide/16 v20, 0x0

    cmp-long v3, v18, v20

    if-ltz v3, :cond_2f6

    .line 375
    move-object/from16 v0, p0

    iget-object v3, v0, Lkm/mq4/side/MusicFace;->fill:Landroid/graphics/Paint;

    invoke-virtual {v3, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 376
    move-object/from16 v0, p0

    iget-object v3, v0, Lkm/mq4/side/MusicFace;->tmp:Landroid/graphics/RectF;

    const/high16 v7, 0x428e0000    # 71.0f

    const/high16 v9, 0x43f90000    # 498.0f

    const/high16 v12, 0x3f800000    # 1.0f

    move-wide/from16 v0, v18

    long-to-float v0, v0

    move/from16 v17, v0

    long-to-float v0, v4

    move/from16 v20, v0

    div-float v17, v17, v20

    move/from16 v0, v17

    invoke-static {v12, v0}, Ljava/lang/Math;->min(FF)F

    move-result v12

    mul-float/2addr v9, v12

    add-float/2addr v7, v9

    iput v7, v3, Landroid/graphics/RectF;->right:F

    .line 377
    move-object/from16 v0, p0

    iget-object v3, v0, Lkm/mq4/side/MusicFace;->tmp:Landroid/graphics/RectF;

    const v7, 0x404ccccd    # 3.2f

    const v9, 0x404ccccd    # 3.2f

    move-object/from16 v0, p0

    iget-object v12, v0, Lkm/mq4/side/MusicFace;->fill:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v3, v7, v9, v12}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 378
    move-object/from16 v0, p0

    iget-object v3, v0, Lkm/mq4/side/MusicFace;->timeText:Landroid/graphics/Paint;

    const/high16 v7, 0x41900000    # 18.0f

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 379
    move-object/from16 v0, p0

    iget-object v3, v0, Lkm/mq4/side/MusicFace;->timeText:Landroid/graphics/Paint;

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 380
    move-object/from16 v0, p0

    iget-object v3, v0, Lkm/mq4/side/MusicFace;->timeText:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 381
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static/range {v18 .. v19}, Lkm/mq4/side/MusicFace;->clock(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, " / "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v4, v5}, Lkm/mq4/side/MusicFace;->clock(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const v4, 0x440e4000    # 569.0f

    const v5, 0x4424a000    # 658.5f

    move-object/from16 v0, p0

    iget-object v7, v0, Lkm/mq4/side/MusicFace;->timeText:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v3, v4, v5, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_2f6
    move v9, v2

    .line 384
    move-object/from16 v0, p0

    iget-object v2, v0, Lkm/mq4/side/MusicFace;->srcText:Landroid/text/TextPaint;

    const/high16 v3, 0x41900000    # 18.0f

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 385
    move-object/from16 v0, p0

    iget-object v2, v0, Lkm/mq4/side/MusicFace;->srcText:Landroid/text/TextPaint;

    invoke-virtual {v2, v6}, Landroid/text/TextPaint;->setColor(I)V

    .line 386
    move-object/from16 v0, p0

    iget-object v2, v0, Lkm/mq4/side/MusicFace;->srcText:Landroid/text/TextPaint;

    sget-object v3, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 387
    if-nez v14, :cond_38b

    const-string v2, ""

    :goto_314
    const/high16 v3, 0x428e0000    # 71.0f

    const v4, 0x4424a000    # 658.5f

    move-object/from16 v0, p0

    iget-object v5, v0, Lkm/mq4/side/MusicFace;->srcText:Landroid/text/TextPaint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 388
    const/4 v2, 0x0

    move v12, v2

    :goto_324
    const/4 v2, 0x3

    if-ge v12, v2, :cond_3d7

    .line 389
    sget-object v2, Lkm/mq4/side/MusicFace;->BUTTON:[F

    aget v4, v2, v12

    const/4 v2, 0x1

    if-ne v12, v2, :cond_392

    const/high16 v2, 0x41d80000    # 27.0f

    .line 390
    :goto_330
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 391
    move-object/from16 v0, p0

    iget v3, v0, Lkm/mq4/side/MusicFace;->held:I

    if-ne v3, v12, :cond_346

    const v3, 0x3f6b851f    # 0.92f

    const v5, 0x3f6b851f    # 0.92f

    const/high16 v6, 0x44230000    # 652.0f

    move-object/from16 v0, p1

    invoke-virtual {v0, v3, v5, v4, v6}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 392
    :cond_346
    move-object/from16 v0, p0

    iget-object v5, v0, Lkm/mq4/side/MusicFace;->btn:Landroid/graphics/Paint;

    const/4 v3, 0x1

    if-ne v12, v3, :cond_395

    move v3, v10

    :goto_34e
    invoke-virtual {v5, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 393
    const/high16 v3, 0x44230000    # 652.0f

    move-object/from16 v0, p0

    iget-object v5, v0, Lkm/mq4/side/MusicFace;->btn:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v4, v3, v2, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 394
    move-object/from16 v0, p0

    iget-object v3, v0, Lkm/mq4/side/MusicFace;->icon:Landroid/graphics/Paint;

    const/4 v2, 0x1

    if-ne v12, v2, :cond_3a3

    if-eqz v16, :cond_39f

    const/4 v2, -0x1

    :goto_366
    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 395
    const/4 v2, 0x1

    if-eq v12, v2, :cond_3a7

    const/high16 v5, 0x44230000    # 652.0f

    const/high16 v6, 0x40d00000    # 6.5f

    const/4 v2, 0x2

    if-ne v12, v2, :cond_3a5

    const/4 v7, 0x1

    :goto_374
    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v7}, Lkm/mq4/side/MusicFace;->drawSkip(Landroid/graphics/Canvas;FFFZ)V

    .line 399
    :goto_37b
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 388
    add-int/lit8 v2, v12, 0x1

    move v12, v2

    goto :goto_324

    .line 370
    :cond_382
    iget-wide v4, v14, Lkm/mq4/side/MediaFeed$Src;->durMs:J

    goto/16 :goto_238

    .line 371
    :cond_386
    const v3, 0x24ffffff

    goto/16 :goto_241

    .line 387
    :cond_38b
    iget-object v2, v14, Lkm/mq4/side/MediaFeed$Src;->id:Ljava/lang/String;

    invoke-static {v2}, Lkm/mq4/side/MusicFace;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_314

    .line 389
    :cond_392
    const/high16 v2, 0x41a00000    # 20.0f

    goto :goto_330

    .line 392
    :cond_395
    if-eqz v16, :cond_39b

    const v3, 0xe0f172a

    goto :goto_34e

    :cond_39b
    const v3, 0x1fffffff

    goto :goto_34e

    .line 394
    :cond_39f
    const v2, -0xf4ede0

    goto :goto_366

    :cond_3a3
    move v2, v11

    goto :goto_366

    .line 395
    :cond_3a5
    const/4 v7, 0x0

    goto :goto_374

    .line 396
    :cond_3a7
    if-eqz v15, :cond_3ba

    if-eqz v14, :cond_3b8

    iget-boolean v2, v14, Lkm/mq4/side/MediaFeed$Src;->silent:Z

    if-eqz v2, :cond_3b8

    const/4 v2, 0x1

    :goto_3b0
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct {v0, v1, v4, v2}, Lkm/mq4/side/MusicFace;->horn(Landroid/graphics/Canvas;FZ)V

    goto :goto_37b

    :cond_3b8
    const/4 v2, 0x0

    goto :goto_3b0

    .line 397
    :cond_3ba
    if-eqz v8, :cond_3c8

    const/high16 v2, 0x44230000    # 652.0f

    const/high16 v3, 0x41100000    # 9.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct {v0, v1, v4, v2, v3}, Lkm/mq4/side/MusicFace;->drawPause(Landroid/graphics/Canvas;FFF)V

    goto :goto_37b

    .line 398
    :cond_3c8
    const/high16 v2, 0x3f800000    # 1.0f

    add-float/2addr v2, v4

    const/high16 v3, 0x44230000    # 652.0f

    const/high16 v4, 0x41180000    # 9.5f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct {v0, v1, v2, v3, v4}, Lkm/mq4/side/MusicFace;->drawPlay(Landroid/graphics/Canvas;FFF)V

    goto :goto_37b

    .line 401
    :cond_3d7
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 403
    if-eqz v13, :cond_3e7

    if-eqz v9, :cond_3e7

    const-wide/16 v2, 0x28

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lkm/mq4/side/MusicFace;->postInvalidateDelayed(J)V

    goto/16 :goto_f

    .line 404
    :cond_3e7
    if-eqz v13, :cond_f

    if-eqz v8, :cond_f

    if-nez v15, :cond_f

    const-wide/16 v2, 0x3e8

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lkm/mq4/side/MusicFace;->postInvalidateDelayed(J)V

    goto/16 :goto_f
.end method

.method press(I)V
    .registers 3

    .prologue
    .line 310
    iget v0, p0, Lkm/mq4/side/MusicFace;->held:I

    if-ne p1, v0, :cond_5

    .line 313
    :goto_4
    return-void

    .line 311
    :cond_5
    iput p1, p0, Lkm/mq4/side/MusicFace;->held:I

    .line 312
    invoke-virtual {p0}, Lkm/mq4/side/MusicFace;->invalidate()V

    goto :goto_4
.end method

.method radio()Z
    .registers 3

    .prologue
    .line 305
    invoke-static {}, Lkm/mq4/side/MediaFeed;->source()Ljava/lang/String;

    move-result-object v0

    .line 306
    const-string v1, "radio"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_14

    const-string v1, "dab"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    :cond_14
    const/4 v0, 0x1

    :goto_15
    return v0

    :cond_16
    const/4 v0, 0x0

    goto :goto_15
.end method

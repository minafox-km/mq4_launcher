.class public final Lcom/gen5w/launcher/render/AnalogClock;
.super Landroid/view/View;
.source "AnalogClock.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/render/AnalogClock$Leather;,
        Lcom/gen5w/launcher/render/AnalogClock$Hand;
    }
.end annotation


# static fields
.field private static final PICTURES:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/ref/WeakReference",
            "<",
            "Landroid/graphics/Bitmap;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final R:F = 226.0f

.field private static final SIZE:F = 488.0f

.field private static final TAG:Ljava/lang/String; = "AnalogClock"

.field private static lastPhase:Ljava/lang/String;

.field static volatile showing:Z


# instance fields
.field private final box:Landroid/graphics/RectF;

.field private dial:Landroid/graphics/Bitmap;

.field private final fill:Landroid/graphics/Paint;

.field private glass:Landroid/graphics/Bitmap;

.field private final hour:Lcom/gen5w/launcher/render/AnalogClock$Hand;

.field private final hub:Landroid/graphics/Paint;

.field private final line:Landroid/graphics/Paint;

.field private final minute:Lcom/gen5w/launcher/render/AnalogClock$Hand;

.field private final pic:Landroid/graphics/Paint;

.field private running:Z

.field private final second:Lcom/gen5w/launcher/render/AnalogClock$Hand;

.field private final tick:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 45
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/render/AnalogClock;->PICTURES:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 8

    .prologue
    const/16 v5, 0xc

    const/4 v4, 0x0

    const/4 v2, 0x1

    .line 111
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 101
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock;->fill:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock;->line:Landroid/graphics/Paint;

    .line 102
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock;->pic:Landroid/graphics/Paint;

    .line 103
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock;->hub:Landroid/graphics/Paint;

    .line 104
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock;->box:Landroid/graphics/RectF;

    .line 105
    const/high16 v0, 0x41f00000    # 30.0f

    const/high16 v1, 0x42e40000    # 114.0f

    const v2, 0x41133333    # 9.2f

    invoke-static {v0, v1, v2}, Lcom/gen5w/launcher/render/AnalogClock;->sword(FFF)Lcom/gen5w/launcher/render/AnalogClock$Hand;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock;->hour:Lcom/gen5w/launcher/render/AnalogClock$Hand;

    const/high16 v0, 0x42080000    # 34.0f

    const/high16 v1, 0x432d0000    # 173.0f

    const v2, 0x40e66666    # 7.2f

    invoke-static {v0, v1, v2}, Lcom/gen5w/launcher/render/AnalogClock;->sword(FFF)Lcom/gen5w/launcher/render/AnalogClock$Hand;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock;->minute:Lcom/gen5w/launcher/render/AnalogClock$Hand;

    .line 106
    new-instance v0, Lcom/gen5w/launcher/render/AnalogClock$Hand;

    const/16 v1, 0x8

    new-array v1, v1, [F

    fill-array-data v1, :array_8c

    const v2, -0x1d1710

    const v3, -0x493f35

    invoke-direct {v0, v1, v2, v3}, Lcom/gen5w/launcher/render/AnalogClock$Hand;-><init>([FII)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock;->second:Lcom/gen5w/launcher/render/AnalogClock$Hand;

    .line 156
    new-instance v0, Lcom/gen5w/launcher/render/AnalogClock$1;

    invoke-direct {v0, p0}, Lcom/gen5w/launcher/render/AnalogClock$1;-><init>(Lcom/gen5w/launcher/render/AnalogClock;)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock;->tick:Ljava/lang/Runnable;

    .line 112
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock;->line:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 113
    const-string v0, "clock_dial.png"

    invoke-static {p1, v0}, Lcom/gen5w/launcher/render/AnalogClock;->picture(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock;->dial:Landroid/graphics/Bitmap;

    .line 114
    const-string v0, "clock_glass.png"

    invoke-static {p1, v0}, Lcom/gen5w/launcher/render/AnalogClock;->picture(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock;->glass:Landroid/graphics/Bitmap;

    .line 115
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock;->hub:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/SweepGradient;

    new-array v2, v5, [I

    fill-array-data v2, :array_a0

    new-array v3, v5, [F

    fill-array-data v3, :array_bc

    invoke-direct {v1, v4, v4, v2, v3}, Landroid/graphics/SweepGradient;-><init>(FF[I[F)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 118
    return-void

    .line 106
    :array_8c
    .array-data 4
        0x4059999a    # 3.4f
        -0x3db00000    # -52.0f
        0x4059999a    # 3.4f
        -0x3e200000    # -28.0f
        0x3f8ccccd    # 1.1f
        -0x3e500000    # -22.0f
        0x3f4ccccd    # 0.8f
        0x433c0000    # 188.0f
    .end array-data

    .line 115
    :array_a0
    .array-data 4
        -0x161210
        -0x584f47
        -0x70505
        -0x948a80
        -0xe1dbd6
        -0x685e55
        -0xd0a09
        -0xa2988f
        -0x1
        -0xa69d94
        -0xdfd9d4
        -0x161210
    .end array-data

    :array_bc
    .array-data 4
        0x0
        0x3dcccccd    # 0.1f
        0x3e4ccccd    # 0.2f
        0x3e947ae1    # 0.29f
        0x3ebd70a4    # 0.37f
        0x3ee66666    # 0.45f
        0x3f07ae14    # 0.53f
        0x3f1c28f6    # 0.61f
        0x3f400000    # 0.75f
        0x3f59999a    # 0.85f
        0x3f6b851f    # 0.92f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method static synthetic access$000(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .registers 3

    .prologue
    .line 25
    invoke-static {p0, p1}, Lcom/gen5w/launcher/render/AnalogClock;->picture(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$100(Lcom/gen5w/launcher/render/AnalogClock;)Z
    .registers 2

    .prologue
    .line 25
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/AnalogClock;->running:Z

    return v0
.end method

.method private hand(Landroid/graphics/Canvas;Lcom/gen5w/launcher/render/AnalogClock$Hand;FF)V
    .registers 9

    .prologue
    const/4 v3, 0x1

    .line 205
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 206
    const v0, 0x3eb33333    # 0.35f

    mul-float/2addr v0, p4

    invoke-virtual {p1, v0, p4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 207
    invoke-virtual {p1, p3}, Landroid/graphics/Canvas;->rotate(F)V

    .line 208
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock;->line:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 209
    const/4 v0, 0x0

    move v1, v0

    :goto_17
    const/4 v0, 0x3

    if-ge v1, v0, :cond_48

    .line 210
    iget-object v2, p0, Lcom/gen5w/launcher/render/AnalogClock;->line:Landroid/graphics/Paint;

    if-nez v1, :cond_37

    const/high16 v0, 0x40e00000    # 7.0f

    :goto_20
    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 211
    iget-object v2, p0, Lcom/gen5w/launcher/render/AnalogClock;->line:Landroid/graphics/Paint;

    if-nez v1, :cond_40

    const/high16 v0, 0x1a000000

    :goto_29
    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 212
    iget-object v0, p2, Lcom/gen5w/launcher/render/AnalogClock$Hand;->all:Landroid/graphics/Path;

    iget-object v2, p0, Lcom/gen5w/launcher/render/AnalogClock;->line:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 209
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_17

    .line 210
    :cond_37
    if-ne v1, v3, :cond_3c

    const/high16 v0, 0x40800000    # 4.0f

    goto :goto_20

    :cond_3c
    const v0, 0x3f99999a    # 1.2f

    goto :goto_20

    .line 211
    :cond_40
    if-ne v1, v3, :cond_45

    const/high16 v0, 0x24000000

    goto :goto_29

    :cond_45
    const/high16 v0, 0x33000000

    goto :goto_29

    .line 214
    :cond_48
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock;->fill:Landroid/graphics/Paint;

    const/high16 v1, 0x70000000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 215
    iget-object v0, p2, Lcom/gen5w/launcher/render/AnalogClock$Hand;->all:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/gen5w/launcher/render/AnalogClock;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 216
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 217
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 218
    invoke-virtual {p1, p3}, Landroid/graphics/Canvas;->rotate(F)V

    .line 219
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock;->fill:Landroid/graphics/Paint;

    iget v1, p2, Lcom/gen5w/launcher/render/AnalogClock$Hand;->light:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 220
    iget-object v0, p2, Lcom/gen5w/launcher/render/AnalogClock$Hand;->left:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/gen5w/launcher/render/AnalogClock;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 221
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock;->fill:Landroid/graphics/Paint;

    iget v1, p2, Lcom/gen5w/launcher/render/AnalogClock$Hand;->dark:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 222
    iget-object v0, p2, Lcom/gen5w/launcher/render/AnalogClock$Hand;->right:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/gen5w/launcher/render/AnalogClock;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 223
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock;->line:Landroid/graphics/Paint;

    const v1, 0x3f333333    # 0.7f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 224
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock;->line:Landroid/graphics/Paint;

    const/high16 v1, -0x80000000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 225
    iget-object v0, p2, Lcom/gen5w/launcher/render/AnalogClock$Hand;->all:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/gen5w/launcher/render/AnalogClock;->line:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 226
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 227
    return-void
.end method

.method public static make(Ljava/lang/Object;Landroid/content/Context;)Landroid/view/View;
    .registers 7

    .prologue
    const/4 v0, 0x0

    .line 34
    if-nez p0, :cond_4

    .line 41
    :goto_3
    return-object v0

    .line 35
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 36
    const-string v2, "km_leather"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_21

    new-instance v1, Lcom/gen5w/launcher/render/AnalogClock$Leather;

    invoke-direct {v1, p1}, Lcom/gen5w/launcher/render/AnalogClock$Leather;-><init>(Landroid/content/Context;)V

    move-object v0, v1

    goto :goto_3

    .line 37
    :cond_21
    const-string v2, "km_clock"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_30

    new-instance v1, Lcom/gen5w/launcher/render/AnalogClock;

    invoke-direct {v1, p1}, Lcom/gen5w/launcher/render/AnalogClock;-><init>(Landroid/content/Context;)V

    move-object v0, v1

    goto :goto_3

    .line 38
    :cond_30
    invoke-static {v1, p0, p1}, Lcom/gen5w/launcher/render/RadioCard;->make(Ljava/lang/Object;Ljava/lang/Object;Landroid/content/Context;)Landroid/view/View;
    :try_end_33
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_33} :catch_35

    move-result-object v0

    goto :goto_3

    .line 39
    :catch_35
    move-exception v1

    .line 40
    const-string v2, "AnalogClock"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "make: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3
.end method

.method static phase(Ljava/lang/String;)V
    .registers 5

    .prologue
    const/4 v1, 0x3

    const/4 v0, 0x2

    .line 128
    if-eqz p0, :cond_1c

    const-string v2, "_0"

    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_14

    const-string v2, "_1"

    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1c

    :cond_14
    sget-object v2, Lcom/gen5w/launcher/render/AnalogClock;->lastPhase:Ljava/lang/String;

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1d

    .line 131
    :cond_1c
    :goto_1c
    return-void

    .line 129
    :cond_1d
    const-string v2, "_0"

    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    .line 130
    if-eqz v3, :cond_31

    move v2, v1

    :goto_26
    if-eqz v3, :cond_33

    :goto_28
    invoke-static {v2, v0}, Lcom/gen5w/launcher/render/Columns;->turn(II)Z

    move-result v0

    if-eqz v0, :cond_1c

    sput-object p0, Lcom/gen5w/launcher/render/AnalogClock;->lastPhase:Ljava/lang/String;

    goto :goto_1c

    :cond_31
    move v2, v0

    goto :goto_26

    :cond_33
    move v0, v1

    goto :goto_28
.end method

.method private static picture(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .registers 8

    .prologue
    const/4 v1, 0x0

    .line 48
    sget-object v0, Lcom/gen5w/launcher/render/AnalogClock;->PICTURES:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    .line 49
    if-nez v0, :cond_f

    move-object v0, v1

    .line 50
    :goto_c
    if-eqz v0, :cond_16

    .line 59
    :cond_e
    :goto_e
    return-object v0

    .line 49
    :cond_f
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    goto :goto_c

    .line 53
    :cond_16
    :try_start_16
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "packs/mq4/media/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;
    :try_end_30
    .catch Ljava/lang/Throwable; {:try_start_16 .. :try_end_30} :catch_49
    .catchall {:try_start_16 .. :try_end_30} :catchall_6e

    move-result-object v2

    .line 54
    :try_start_31
    invoke-static {v2}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 55
    if-eqz v0, :cond_41

    sget-object v3, Lcom/gen5w/launcher/render/AnalogClock;->PICTURES:Ljava/util/Map;

    new-instance v4, Ljava/lang/ref/WeakReference;

    invoke-direct {v4, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-interface {v3, p1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_41
    .catch Ljava/lang/Throwable; {:try_start_31 .. :try_end_41} :catch_7c
    .catchall {:try_start_31 .. :try_end_41} :catchall_7a

    .line 61
    :cond_41
    if-eqz v2, :cond_e

    :try_start_43
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_46
    .catch Ljava/lang/Throwable; {:try_start_43 .. :try_end_46} :catch_47

    goto :goto_e

    :catch_47
    move-exception v1

    goto :goto_e

    .line 57
    :catch_49
    move-exception v0

    move-object v2, v1

    .line 58
    :goto_4b
    :try_start_4b
    const-string v3, "AnalogClock"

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
    :try_end_67
    .catchall {:try_start_4b .. :try_end_67} :catchall_7a

    .line 61
    if-eqz v2, :cond_6c

    :try_start_69
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_6c
    .catch Ljava/lang/Throwable; {:try_start_69 .. :try_end_6c} :catch_76

    :cond_6c
    :goto_6c
    move-object v0, v1

    .line 59
    goto :goto_e

    .line 61
    :catchall_6e
    move-exception v0

    move-object v2, v1

    :goto_70
    if-eqz v2, :cond_75

    :try_start_72
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_75
    .catch Ljava/lang/Throwable; {:try_start_72 .. :try_end_75} :catch_78

    .line 62
    :cond_75
    :goto_75
    throw v0

    .line 61
    :catch_76
    move-exception v0

    goto :goto_6c

    :catch_78
    move-exception v1

    goto :goto_75

    :catchall_7a
    move-exception v0

    goto :goto_70

    .line 57
    :catch_7c
    move-exception v0

    goto :goto_4b
.end method

.method private run(Z)V
    .registers 3

    .prologue
    .line 166
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock;->tick:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/gen5w/launcher/render/AnalogClock;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 167
    if-eqz p1, :cond_1a

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/AnalogClock;->isShown()Z

    move-result v0

    if-eqz v0, :cond_1a

    const/4 v0, 0x1

    :goto_e
    iput-boolean v0, p0, Lcom/gen5w/launcher/render/AnalogClock;->running:Z

    .line 168
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/AnalogClock;->running:Z

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock;->tick:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/gen5w/launcher/render/AnalogClock;->post(Ljava/lang/Runnable;)Z

    .line 169
    :cond_19
    return-void

    .line 167
    :cond_1a
    const/4 v0, 0x0

    goto :goto_e
.end method

.method private static sword(FFF)Lcom/gen5w/launcher/render/AnalogClock$Hand;
    .registers 8

    .prologue
    const v4, 0x3f0ccccd    # 0.55f

    .line 200
    new-instance v0, Lcom/gen5w/launcher/render/AnalogClock$Hand;

    const/16 v1, 0xa

    new-array v1, v1, [F

    const/4 v2, 0x0

    mul-float v3, p2, v4

    aput v3, v1, v2

    const/4 v2, 0x1

    neg-float v3, p0

    aput v3, v1, v2

    const/4 v2, 0x2

    mul-float v3, p2, v4

    aput v3, v1, v2

    const/4 v2, 0x3

    const/high16 v3, -0x3f800000    # -4.0f

    aput v3, v1, v2

    const/4 v2, 0x4

    const v3, 0x3f1eb852    # 0.62f

    mul-float/2addr v3, p2

    aput v3, v1, v2

    const/4 v2, 0x5

    const v3, 0x4134cccd    # 11.3f

    aput v3, v1, v2

    const/4 v2, 0x6

    aput p2, v1, v2

    const/4 v2, 0x7

    const v3, 0x40266666    # 2.6f

    mul-float/2addr v3, p2

    sub-float v3, p1, v3

    aput v3, v1, v2

    const/16 v2, 0x8

    const v3, 0x3e99999a    # 0.3f

    aput v3, v1, v2

    const/16 v2, 0x9

    aput p1, v1, v2

    const/4 v2, -0x1

    const v3, -0x3c332b

    invoke-direct {v0, v1, v2, v3}, Lcom/gen5w/launcher/render/AnalogClock$Hand;-><init>([FII)V

    return-object v0
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .registers 2

    .prologue
    .line 136
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 137
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/AnalogClock;->getWindowVisibility()I

    move-result v0

    if-nez v0, :cond_e

    const/4 v0, 0x1

    :goto_a
    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/AnalogClock;->run(Z)V

    .line 138
    return-void

    .line 137
    :cond_e
    const/4 v0, 0x0

    goto :goto_a
.end method

.method protected onDetachedFromWindow()V
    .registers 2

    .prologue
    .line 141
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/AnalogClock;->run(Z)V

    .line 142
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 143
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 12

    .prologue
    const/high16 v9, 0x41780000    # 15.5f

    const/high16 v1, 0x3f800000    # 1.0f

    const/high16 v8, 0x43740000    # 244.0f

    const/high16 v7, -0x3c8c0000    # -244.0f

    const/4 v6, 0x0

    .line 230
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/AnalogClock;->getWidth()I

    move-result v2

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/AnalogClock;->getHeight()I

    move-result v3

    .line 231
    if-lez v2, :cond_15

    if-gtz v3, :cond_16

    .line 264
    :cond_15
    :goto_15
    return-void

    .line 232
    :cond_16
    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    const/high16 v4, 0x43f40000    # 488.0f

    div-float/2addr v0, v4

    .line 233
    cmpl-float v4, v0, v1

    if-lez v4, :cond_2a

    const v4, 0x3f8a3d71    # 1.08f

    cmpg-float v4, v0, v4

    if-gez v4, :cond_2a

    move v0, v1

    .line 234
    :cond_2a
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 235
    int-to-float v2, v2

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    int-to-float v2, v2

    int-to-float v3, v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 236
    invoke-virtual {p1, v0, v0}, Landroid/graphics/Canvas;->scale(FF)V

    .line 237
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock;->dial:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_f6

    .line 238
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock;->box:Landroid/graphics/RectF;

    invoke-virtual {v0, v7, v7, v8, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 239
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock;->dial:Landroid/graphics/Bitmap;

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/gen5w/launcher/render/AnalogClock;->box:Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/gen5w/launcher/render/AnalogClock;->pic:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 244
    :goto_58
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 245
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Ljava/util/TimeZone;->getOffset(J)I

    move-result v0

    int-to-long v4, v0

    add-long/2addr v2, v4

    const-wide/32 v4, 0x2932e00

    rem-long/2addr v2, v4

    .line 246
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock;->hour:Lcom/gen5w/launcher/render/AnalogClock$Hand;

    long-to-float v4, v2

    const v5, 0x47ea6000    # 120000.0f

    div-float/2addr v4, v5

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-direct {p0, p1, v0, v4, v5}, Lcom/gen5w/launcher/render/AnalogClock;->hand(Landroid/graphics/Canvas;Lcom/gen5w/launcher/render/AnalogClock$Hand;FF)V

    .line 247
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock;->minute:Lcom/gen5w/launcher/render/AnalogClock$Hand;

    const-wide/32 v4, 0x36ee80

    rem-long v4, v2, v4

    long-to-float v4, v4

    const v5, 0x461c4000    # 10000.0f

    div-float/2addr v4, v5

    const/high16 v5, 0x41100000    # 9.0f

    invoke-direct {p0, p1, v0, v4, v5}, Lcom/gen5w/launcher/render/AnalogClock;->hand(Landroid/graphics/Canvas;Lcom/gen5w/launcher/render/AnalogClock$Hand;FF)V

    .line 248
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock;->second:Lcom/gen5w/launcher/render/AnalogClock$Hand;

    const-wide/32 v4, 0xea60

    rem-long/2addr v2, v4

    const-wide/16 v4, 0xc8

    div-long/2addr v2, v4

    long-to-float v2, v2

    const v3, 0x3f99999a    # 1.2f

    mul-float/2addr v2, v3

    const/high16 v3, 0x41300000    # 11.0f

    invoke-direct {p0, p1, v0, v2, v3}, Lcom/gen5w/launcher/render/AnalogClock;->hand(Landroid/graphics/Canvas;Lcom/gen5w/launcher/render/AnalogClock$Hand;FF)V

    .line 249
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock;->fill:Landroid/graphics/Paint;

    const/high16 v2, -0x80000000

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 250
    const/high16 v0, 0x3fc00000    # 1.5f

    const/high16 v2, 0x40c00000    # 6.0f

    iget-object v3, p0, Lcom/gen5w/launcher/render/AnalogClock;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v9, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 251
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock;->hub:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v6, v9, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 252
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock;->line:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 253
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock;->line:Landroid/graphics/Paint;

    const/high16 v1, -0x74000000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 254
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock;->line:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v6, v9, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 255
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock;->fill:Landroid/graphics/Paint;

    const v1, -0xede9e5

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 256
    const/high16 v0, 0x40d00000    # 6.5f

    iget-object v1, p0, Lcom/gen5w/launcher/render/AnalogClock;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v6, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 257
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock;->line:Landroid/graphics/Paint;

    const v1, -0x33382f27

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 258
    const/high16 v0, 0x40d00000    # 6.5f

    iget-object v1, p0, Lcom/gen5w/launcher/render/AnalogClock;->line:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v6, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 259
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock;->glass:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_f1

    .line 260
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock;->box:Landroid/graphics/RectF;

    invoke-virtual {v0, v7, v7, v8, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 261
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock;->glass:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/gen5w/launcher/render/AnalogClock;->box:Landroid/graphics/RectF;

    iget-object v3, p0, Lcom/gen5w/launcher/render/AnalogClock;->pic:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 263
    :cond_f1
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    goto/16 :goto_15

    .line 241
    :cond_f6
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock;->fill:Landroid/graphics/Paint;

    const v2, -0xf1eeec

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 242
    const/high16 v0, 0x43620000    # 226.0f

    iget-object v2, p0, Lcom/gen5w/launcher/render/AnalogClock;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v6, v0, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto/16 :goto_58
.end method

.method protected onVisibilityChanged(Landroid/view/View;I)V
    .registers 4

    .prologue
    .line 147
    invoke-super {p0, p1, p2}, Landroid/view/View;->onVisibilityChanged(Landroid/view/View;I)V

    .line 148
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock;->tick:Ljava/lang/Runnable;

    if-eqz v0, :cond_11

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/AnalogClock;->getWindowVisibility()I

    move-result v0

    if-nez v0, :cond_12

    const/4 v0, 0x1

    :goto_e
    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/AnalogClock;->run(Z)V

    .line 149
    :cond_11
    return-void

    .line 148
    :cond_12
    const/4 v0, 0x0

    goto :goto_e
.end method

.method protected onWindowVisibilityChanged(I)V
    .registers 3

    .prologue
    .line 152
    invoke-super {p0, p1}, Landroid/view/View;->onWindowVisibilityChanged(I)V

    .line 153
    if-nez p1, :cond_a

    const/4 v0, 0x1

    :goto_6
    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/AnalogClock;->run(Z)V

    .line 154
    return-void

    .line 153
    :cond_a
    const/4 v0, 0x0

    goto :goto_6
.end method

.class final Lkm/mq4/side/DialPage$Clock;
.super Landroid/view/View;
.source "DialPage.java"

# interfaces
.implements Lkm/mq4/side/Deck$Page;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkm/mq4/side/DialPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Clock"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkm/mq4/side/DialPage$Clock$Hand;
    }
.end annotation


# static fields
.field private static final R:F = 226.0f

.field private static final SHOWN:F = 600.0f

.field private static final SIZE:F = 488.0f

.field private static dial:Landroid/graphics/Bitmap;

.field private static glass:Landroid/graphics/Bitmap;

.field private static leather:Landroid/graphics/Bitmap;


# instance fields
.field private final box:Landroid/graphics/RectF;

.field private final fill:Landroid/graphics/Paint;

.field private final hour:Lkm/mq4/side/DialPage$Clock$Hand;

.field private final hub:Landroid/graphics/Paint;

.field private final line:Landroid/graphics/Paint;

.field private final m:Landroid/graphics/Matrix;

.field private final minute:Lkm/mq4/side/DialPage$Clock$Hand;

.field private on:Z

.field private final pic:Landroid/graphics/Paint;

.field private final second:Lkm/mq4/side/DialPage$Clock$Hand;

.field private shader:Landroid/graphics/BitmapShader;

.field private final skin:Landroid/graphics/Paint;

.field private final tick:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 8

    .prologue
    const/16 v5, 0xc

    const/4 v2, 0x3

    const/4 v4, 0x0

    const/4 v1, 0x1

    .line 197
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 186
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lkm/mq4/side/DialPage$Clock;->fill:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lkm/mq4/side/DialPage$Clock;->line:Landroid/graphics/Paint;

    .line 187
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lkm/mq4/side/DialPage$Clock;->pic:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lkm/mq4/side/DialPage$Clock;->skin:Landroid/graphics/Paint;

    .line 188
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lkm/mq4/side/DialPage$Clock;->hub:Landroid/graphics/Paint;

    .line 189
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lkm/mq4/side/DialPage$Clock;->box:Landroid/graphics/RectF;

    .line 190
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lkm/mq4/side/DialPage$Clock;->m:Landroid/graphics/Matrix;

    .line 191
    const/high16 v0, 0x41f00000    # 30.0f

    const/high16 v1, 0x42e40000    # 114.0f

    const v2, 0x41133333    # 9.2f

    invoke-static {v0, v1, v2}, Lkm/mq4/side/DialPage$Clock;->sword(FFF)Lkm/mq4/side/DialPage$Clock$Hand;

    move-result-object v0

    iput-object v0, p0, Lkm/mq4/side/DialPage$Clock;->hour:Lkm/mq4/side/DialPage$Clock$Hand;

    const/high16 v0, 0x42080000    # 34.0f

    const/high16 v1, 0x432d0000    # 173.0f

    const v2, 0x40e66666    # 7.2f

    invoke-static {v0, v1, v2}, Lkm/mq4/side/DialPage$Clock;->sword(FFF)Lkm/mq4/side/DialPage$Clock$Hand;

    move-result-object v0

    iput-object v0, p0, Lkm/mq4/side/DialPage$Clock;->minute:Lkm/mq4/side/DialPage$Clock$Hand;

    .line 192
    new-instance v0, Lkm/mq4/side/DialPage$Clock$Hand;

    const/16 v1, 0x8

    new-array v1, v1, [F

    fill-array-data v1, :array_d0

    const v2, -0x1d1710

    const v3, -0x493f35

    invoke-direct {v0, v1, v2, v3}, Lkm/mq4/side/DialPage$Clock$Hand;-><init>([FII)V

    iput-object v0, p0, Lkm/mq4/side/DialPage$Clock;->second:Lkm/mq4/side/DialPage$Clock$Hand;

    .line 211
    new-instance v0, Lkm/mq4/side/DialPage$Clock$1;

    invoke-direct {v0, p0}, Lkm/mq4/side/DialPage$Clock$1;-><init>(Lkm/mq4/side/DialPage$Clock;)V

    iput-object v0, p0, Lkm/mq4/side/DialPage$Clock;->tick:Ljava/lang/Runnable;

    .line 198
    iget-object v0, p0, Lkm/mq4/side/DialPage$Clock;->line:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 199
    sget-object v0, Lkm/mq4/side/DialPage$Clock;->leather:Landroid/graphics/Bitmap;

    if-nez v0, :cond_81

    const-string v0, "clock_leather.jpg"

    invoke-static {p1, v0}, Lkm/mq4/side/DialPage;->picture(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    sput-object v0, Lkm/mq4/side/DialPage$Clock;->leather:Landroid/graphics/Bitmap;

    .line 200
    :cond_81
    sget-object v0, Lkm/mq4/side/DialPage$Clock;->dial:Landroid/graphics/Bitmap;

    if-nez v0, :cond_8d

    const-string v0, "clock_dial.png"

    invoke-static {p1, v0}, Lkm/mq4/side/DialPage;->picture(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    sput-object v0, Lkm/mq4/side/DialPage$Clock;->dial:Landroid/graphics/Bitmap;

    .line 201
    :cond_8d
    sget-object v0, Lkm/mq4/side/DialPage$Clock;->glass:Landroid/graphics/Bitmap;

    if-nez v0, :cond_99

    const-string v0, "clock_glass.png"

    invoke-static {p1, v0}, Lkm/mq4/side/DialPage;->picture(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    sput-object v0, Lkm/mq4/side/DialPage$Clock;->glass:Landroid/graphics/Bitmap;

    .line 202
    :cond_99
    sget-object v0, Lkm/mq4/side/DialPage$Clock;->leather:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_c6

    .line 203
    new-instance v0, Landroid/graphics/BitmapShader;

    sget-object v1, Lkm/mq4/side/DialPage$Clock;->leather:Landroid/graphics/Bitmap;

    sget-object v2, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v3, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v0, v1, v2, v3}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    iput-object v0, p0, Lkm/mq4/side/DialPage$Clock;->shader:Landroid/graphics/BitmapShader;

    .line 204
    iget-object v0, p0, Lkm/mq4/side/DialPage$Clock;->skin:Landroid/graphics/Paint;

    iget-object v1, p0, Lkm/mq4/side/DialPage$Clock;->shader:Landroid/graphics/BitmapShader;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 206
    :goto_b1
    iget-object v0, p0, Lkm/mq4/side/DialPage$Clock;->hub:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/SweepGradient;

    new-array v2, v5, [I

    fill-array-data v2, :array_e4

    new-array v3, v5, [F

    fill-array-data v3, :array_100

    invoke-direct {v1, v4, v4, v2, v3}, Landroid/graphics/SweepGradient;-><init>(FF[I[F)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 209
    return-void

    .line 205
    :cond_c6
    iget-object v0, p0, Lkm/mq4/side/DialPage$Clock;->skin:Landroid/graphics/Paint;

    const v1, -0xefeeed

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_b1

    .line 192
    nop

    :array_d0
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

    .line 206
    :array_e4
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

    :array_100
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

.method static synthetic access$200(Lkm/mq4/side/DialPage$Clock;)Z
    .registers 2

    .prologue
    .line 183
    iget-boolean v0, p0, Lkm/mq4/side/DialPage$Clock;->on:Z

    return v0
.end method

.method private hand(Landroid/graphics/Canvas;Lkm/mq4/side/DialPage$Clock$Hand;FF)V
    .registers 9

    .prologue
    const/4 v3, 0x1

    .line 260
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 261
    const v0, 0x3eb33333    # 0.35f

    mul-float/2addr v0, p4

    invoke-virtual {p1, v0, p4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 262
    invoke-virtual {p1, p3}, Landroid/graphics/Canvas;->rotate(F)V

    .line 263
    iget-object v0, p0, Lkm/mq4/side/DialPage$Clock;->line:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 264
    const/4 v0, 0x0

    move v1, v0

    :goto_17
    const/4 v0, 0x3

    if-ge v1, v0, :cond_48

    .line 265
    iget-object v2, p0, Lkm/mq4/side/DialPage$Clock;->line:Landroid/graphics/Paint;

    if-nez v1, :cond_37

    const/high16 v0, 0x40e00000    # 7.0f

    :goto_20
    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 266
    iget-object v2, p0, Lkm/mq4/side/DialPage$Clock;->line:Landroid/graphics/Paint;

    if-nez v1, :cond_40

    const/high16 v0, 0x1a000000

    :goto_29
    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 267
    iget-object v0, p2, Lkm/mq4/side/DialPage$Clock$Hand;->all:Landroid/graphics/Path;

    iget-object v2, p0, Lkm/mq4/side/DialPage$Clock;->line:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 264
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_17

    .line 265
    :cond_37
    if-ne v1, v3, :cond_3c

    const/high16 v0, 0x40800000    # 4.0f

    goto :goto_20

    :cond_3c
    const v0, 0x3f99999a    # 1.2f

    goto :goto_20

    .line 266
    :cond_40
    if-ne v1, v3, :cond_45

    const/high16 v0, 0x24000000

    goto :goto_29

    :cond_45
    const/high16 v0, 0x33000000

    goto :goto_29

    .line 269
    :cond_48
    iget-object v0, p0, Lkm/mq4/side/DialPage$Clock;->fill:Landroid/graphics/Paint;

    const/high16 v1, 0x70000000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 270
    iget-object v0, p2, Lkm/mq4/side/DialPage$Clock$Hand;->all:Landroid/graphics/Path;

    iget-object v1, p0, Lkm/mq4/side/DialPage$Clock;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 271
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 272
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 273
    invoke-virtual {p1, p3}, Landroid/graphics/Canvas;->rotate(F)V

    .line 274
    iget-object v0, p0, Lkm/mq4/side/DialPage$Clock;->fill:Landroid/graphics/Paint;

    iget v1, p2, Lkm/mq4/side/DialPage$Clock$Hand;->light:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 275
    iget-object v0, p2, Lkm/mq4/side/DialPage$Clock$Hand;->left:Landroid/graphics/Path;

    iget-object v1, p0, Lkm/mq4/side/DialPage$Clock;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 276
    iget-object v0, p0, Lkm/mq4/side/DialPage$Clock;->fill:Landroid/graphics/Paint;

    iget v1, p2, Lkm/mq4/side/DialPage$Clock$Hand;->dark:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 277
    iget-object v0, p2, Lkm/mq4/side/DialPage$Clock$Hand;->right:Landroid/graphics/Path;

    iget-object v1, p0, Lkm/mq4/side/DialPage$Clock;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 278
    iget-object v0, p0, Lkm/mq4/side/DialPage$Clock;->line:Landroid/graphics/Paint;

    const v1, 0x3f333333    # 0.7f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 279
    iget-object v0, p0, Lkm/mq4/side/DialPage$Clock;->line:Landroid/graphics/Paint;

    const/high16 v1, -0x80000000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 280
    iget-object v0, p2, Lkm/mq4/side/DialPage$Clock$Hand;->all:Landroid/graphics/Path;

    iget-object v1, p0, Lkm/mq4/side/DialPage$Clock;->line:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 281
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 282
    return-void
.end method

.method private static sword(FFF)Lkm/mq4/side/DialPage$Clock$Hand;
    .registers 8

    .prologue
    const v4, 0x3f0ccccd    # 0.55f

    .line 256
    new-instance v0, Lkm/mq4/side/DialPage$Clock$Hand;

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

    invoke-direct {v0, v1, v2, v3}, Lkm/mq4/side/DialPage$Clock$Hand;-><init>([FII)V

    return-object v0
.end method


# virtual methods
.method public active(Z)V
    .registers 3

    .prologue
    .line 220
    iput-boolean p1, p0, Lkm/mq4/side/DialPage$Clock;->on:Z

    .line 221
    iget-object v0, p0, Lkm/mq4/side/DialPage$Clock;->tick:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lkm/mq4/side/DialPage$Clock;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 222
    if-eqz p1, :cond_e

    iget-object v0, p0, Lkm/mq4/side/DialPage$Clock;->tick:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lkm/mq4/side/DialPage$Clock;->post(Ljava/lang/Runnable;)Z

    .line 223
    :cond_e
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 2

    .prologue
    .line 226
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lkm/mq4/side/DialPage$Clock;->active(Z)V

    .line 227
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 228
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 14

    .prologue
    const/high16 v11, 0x40c00000    # 6.0f

    const/high16 v10, -0x3c8c0000    # -244.0f

    const/high16 v9, 0x41780000    # 15.5f

    const/high16 v8, 0x40000000    # 2.0f

    const/4 v7, 0x0

    .line 285
    invoke-virtual {p0}, Lkm/mq4/side/DialPage$Clock;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lkm/mq4/side/DialPage$Clock;->getHeight()I

    move-result v1

    .line 286
    if-lez v0, :cond_15

    if-gtz v1, :cond_16

    .line 323
    :cond_15
    :goto_15
    return-void

    .line 287
    :cond_16
    iget-object v2, p0, Lkm/mq4/side/DialPage$Clock;->shader:Landroid/graphics/BitmapShader;

    if-eqz v2, :cond_58

    .line 288
    int-to-float v2, v0

    sget-object v3, Lkm/mq4/side/DialPage$Clock;->leather:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    int-to-float v3, v1

    sget-object v4, Lkm/mq4/side/DialPage$Clock;->leather:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 289
    iget-object v3, p0, Lkm/mq4/side/DialPage$Clock;->m:Landroid/graphics/Matrix;

    invoke-virtual {v3, v2, v2}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 290
    iget-object v3, p0, Lkm/mq4/side/DialPage$Clock;->m:Landroid/graphics/Matrix;

    int-to-float v4, v0

    sget-object v5, Lkm/mq4/side/DialPage$Clock;->leather:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, v2

    sub-float/2addr v4, v5

    div-float/2addr v4, v8

    int-to-float v5, v1

    sget-object v6, Lkm/mq4/side/DialPage$Clock;->leather:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v2, v6

    sub-float v2, v5, v2

    div-float/2addr v2, v8

    invoke-virtual {v3, v4, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 291
    iget-object v2, p0, Lkm/mq4/side/DialPage$Clock;->shader:Landroid/graphics/BitmapShader;

    iget-object v3, p0, Lkm/mq4/side/DialPage$Clock;->m:Landroid/graphics/Matrix;

    invoke-virtual {v2, v3}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 293
    :cond_58
    const/high16 v2, 0x41f00000    # 30.0f

    invoke-virtual {p0}, Lkm/mq4/side/DialPage$Clock;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v2, v3

    .line 294
    iget-object v3, p0, Lkm/mq4/side/DialPage$Clock;->box:Landroid/graphics/RectF;

    int-to-float v4, v0

    int-to-float v5, v1

    invoke-virtual {v3, v7, v7, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 295
    iget-object v3, p0, Lkm/mq4/side/DialPage$Clock;->box:Landroid/graphics/RectF;

    iget-object v4, p0, Lkm/mq4/side/DialPage$Clock;->skin:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v2, v2, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 296
    int-to-float v2, v0

    const/high16 v3, 0x44200000    # 640.0f

    div-float/2addr v2, v3

    int-to-float v3, v1

    const/high16 v4, 0x44340000    # 720.0f

    div-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/high16 v3, 0x44160000    # 600.0f

    mul-float/2addr v2, v3

    const/high16 v3, 0x43f40000    # 488.0f

    div-float/2addr v2, v3

    .line 297
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 298
    int-to-float v0, v0

    div-float/2addr v0, v8

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v0, v0

    int-to-float v1, v1

    div-float/2addr v1, v8

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 299
    invoke-virtual {p1, v2, v2}, Landroid/graphics/Canvas;->scale(FF)V

    .line 300
    iget-object v0, p0, Lkm/mq4/side/DialPage$Clock;->box:Landroid/graphics/RectF;

    const/high16 v1, 0x43740000    # 244.0f

    const/high16 v2, 0x43740000    # 244.0f

    invoke-virtual {v0, v10, v10, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 301
    sget-object v0, Lkm/mq4/side/DialPage$Clock;->dial:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_14a

    sget-object v0, Lkm/mq4/side/DialPage$Clock;->dial:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    iget-object v2, p0, Lkm/mq4/side/DialPage$Clock;->box:Landroid/graphics/RectF;

    iget-object v3, p0, Lkm/mq4/side/DialPage$Clock;->pic:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 306
    :goto_b3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 307
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Ljava/util/TimeZone;->getOffset(J)I

    move-result v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    const-wide/32 v2, 0x2932e00

    rem-long/2addr v0, v2

    .line 308
    iget-object v2, p0, Lkm/mq4/side/DialPage$Clock;->hour:Lkm/mq4/side/DialPage$Clock$Hand;

    long-to-float v3, v0

    const v4, 0x47ea6000    # 120000.0f

    div-float/2addr v3, v4

    invoke-direct {p0, p1, v2, v3, v11}, Lkm/mq4/side/DialPage$Clock;->hand(Landroid/graphics/Canvas;Lkm/mq4/side/DialPage$Clock$Hand;FF)V

    .line 309
    iget-object v2, p0, Lkm/mq4/side/DialPage$Clock;->minute:Lkm/mq4/side/DialPage$Clock$Hand;

    const-wide/32 v4, 0x36ee80

    rem-long v4, v0, v4

    long-to-float v3, v4

    const v4, 0x461c4000    # 10000.0f

    div-float/2addr v3, v4

    const/high16 v4, 0x41100000    # 9.0f

    invoke-direct {p0, p1, v2, v3, v4}, Lkm/mq4/side/DialPage$Clock;->hand(Landroid/graphics/Canvas;Lkm/mq4/side/DialPage$Clock$Hand;FF)V

    .line 310
    iget-object v2, p0, Lkm/mq4/side/DialPage$Clock;->second:Lkm/mq4/side/DialPage$Clock$Hand;

    const-wide/32 v4, 0xea60

    rem-long/2addr v0, v4

    const-wide/16 v4, 0xc8

    div-long/2addr v0, v4

    long-to-float v0, v0

    const v1, 0x3f99999a    # 1.2f

    mul-float/2addr v0, v1

    const/high16 v1, 0x41300000    # 11.0f

    invoke-direct {p0, p1, v2, v0, v1}, Lkm/mq4/side/DialPage$Clock;->hand(Landroid/graphics/Canvas;Lkm/mq4/side/DialPage$Clock$Hand;FF)V

    .line 311
    iget-object v0, p0, Lkm/mq4/side/DialPage$Clock;->fill:Landroid/graphics/Paint;

    const/high16 v1, -0x80000000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 312
    const/high16 v0, 0x3fc00000    # 1.5f

    iget-object v1, p0, Lkm/mq4/side/DialPage$Clock;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v11, v9, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 313
    iget-object v0, p0, Lkm/mq4/side/DialPage$Clock;->hub:Landroid/graphics/Paint;

    invoke-virtual {p1, v7, v7, v9, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 314
    iget-object v0, p0, Lkm/mq4/side/DialPage$Clock;->line:Landroid/graphics/Paint;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 315
    iget-object v0, p0, Lkm/mq4/side/DialPage$Clock;->line:Landroid/graphics/Paint;

    const/high16 v1, -0x74000000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 316
    iget-object v0, p0, Lkm/mq4/side/DialPage$Clock;->line:Landroid/graphics/Paint;

    invoke-virtual {p1, v7, v7, v9, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 317
    iget-object v0, p0, Lkm/mq4/side/DialPage$Clock;->fill:Landroid/graphics/Paint;

    const v1, -0xede9e5

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 318
    const/high16 v0, 0x40d00000    # 6.5f

    iget-object v1, p0, Lkm/mq4/side/DialPage$Clock;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v7, v7, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 319
    iget-object v0, p0, Lkm/mq4/side/DialPage$Clock;->line:Landroid/graphics/Paint;

    const v1, -0x33382f27

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 320
    const/high16 v0, 0x40d00000    # 6.5f

    iget-object v1, p0, Lkm/mq4/side/DialPage$Clock;->line:Landroid/graphics/Paint;

    invoke-virtual {p1, v7, v7, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 321
    sget-object v0, Lkm/mq4/side/DialPage$Clock;->glass:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_145

    sget-object v0, Lkm/mq4/side/DialPage$Clock;->glass:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    iget-object v2, p0, Lkm/mq4/side/DialPage$Clock;->box:Landroid/graphics/RectF;

    iget-object v3, p0, Lkm/mq4/side/DialPage$Clock;->pic:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 322
    :cond_145
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    goto/16 :goto_15

    .line 303
    :cond_14a
    iget-object v0, p0, Lkm/mq4/side/DialPage$Clock;->fill:Landroid/graphics/Paint;

    const v1, -0xf1eeec

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 304
    const/high16 v0, 0x43620000    # 226.0f

    iget-object v1, p0, Lkm/mq4/side/DialPage$Clock;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v7, v7, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto/16 :goto_b3
.end method

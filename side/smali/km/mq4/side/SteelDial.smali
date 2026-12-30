.class final Lkm/mq4/side/SteelDial;
.super Ljava/lang/Object;
.source "SteelDial.java"


# static fields
.field private static final ARCS:Landroid/graphics/Paint;

.field private static final BASE:[Landroid/graphics/Bitmap;

.field static final BOTH:I = 0x2

.field private static final BOX:Landroid/graphics/RectF;

.field private static final C:F = 234.0f

.field private static final DANGER:I = -0xa5b2

.field private static final DOT:Landroid/graphics/Paint;

.field private static final PIC:Landroid/graphics/Paint;

.field private static final RED:F = 6.5f

.field static final RPM:I = 0x1

.field private static final S:F = 468.0f

.field private static final SKY:I = -0xc74208

.field static final SPEED:I = 0x0

.field private static final STEEL:Landroid/graphics/Shader;

.field private static final STEEL_AT:Landroid/graphics/Matrix;

.field private static final SUB:I = -0x2e2720

.field private static final TEXT:I = -0x70504

.field private static final TXT:Landroid/graphics/Paint;

.field private static final UNIT:Landroid/graphics/Paint;

.field private static baseSize:I


# direct methods
.method static constructor <clinit>()V
    .registers 9

    .prologue
    const/4 v2, 0x3

    const/4 v1, 0x0

    const/4 v8, 0x1

    .line 27
    new-array v0, v2, [Landroid/graphics/Bitmap;

    sput-object v0, Lkm/mq4/side/SteelDial;->BASE:[Landroid/graphics/Bitmap;

    .line 29
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lkm/mq4/side/SteelDial;->PIC:Landroid/graphics/Paint;

    .line 30
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v8}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lkm/mq4/side/SteelDial;->ARCS:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v8}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lkm/mq4/side/SteelDial;->DOT:Landroid/graphics/Paint;

    .line 31
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v8}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lkm/mq4/side/SteelDial;->TXT:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v8}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lkm/mq4/side/SteelDial;->UNIT:Landroid/graphics/Paint;

    .line 32
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Lkm/mq4/side/SteelDial;->BOX:Landroid/graphics/RectF;

    .line 33
    new-instance v0, Landroid/graphics/LinearGradient;

    const v2, -0x40c28f5c    # -0.74f

    const/4 v5, -0x1

    const v6, -0x51453a

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v3, v1

    move v4, v1

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    sput-object v0, Lkm/mq4/side/SteelDial;->STEEL:Landroid/graphics/Shader;

    .line 34
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    sput-object v0, Lkm/mq4/side/SteelDial;->STEEL_AT:Landroid/graphics/Matrix;

    .line 37
    sget-object v0, Lkm/mq4/side/SteelDial;->ARCS:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 38
    sget-object v0, Lkm/mq4/side/SteelDial;->ARCS:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 39
    sget-object v0, Lkm/mq4/side/SteelDial;->TXT:Landroid/graphics/Paint;

    const-string v1, "sans-serif"

    invoke-static {v1, v8}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 40
    sget-object v0, Lkm/mq4/side/SteelDial;->TXT:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 41
    sget-object v0, Lkm/mq4/side/SteelDial;->UNIT:Landroid/graphics/Paint;

    const-string v1, "sans-serif"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 42
    sget-object v0, Lkm/mq4/side/SteelDial;->UNIT:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 43
    sget-object v0, Lkm/mq4/side/SteelDial;->UNIT:Landroid/graphics/Paint;

    const v1, -0x2e2720

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 44
    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static arc(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFFFLandroid/graphics/Shader;I)V
    .registers 15

    .prologue
    const/high16 v4, 0x436a0000    # 234.0f

    .line 172
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 173
    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 174
    invoke-virtual {p1, p4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 175
    invoke-virtual {p1, p8}, Landroid/graphics/Paint;->setColor(I)V

    .line 176
    invoke-virtual {p1, p7}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 177
    new-instance v1, Landroid/graphics/RectF;

    sub-float v0, v4, p2

    sub-float v2, v4, p2

    add-float/2addr v2, p3

    add-float v3, v4, p2

    add-float/2addr v4, p2

    add-float/2addr v4, p3

    invoke-direct {v1, v0, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v4, 0x0

    move-object v0, p0

    move v2, p5

    move v3, p6

    move-object v5, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 178
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 179
    return-void
.end method

.method private static bar(Landroid/graphics/Canvas;FFFFIZZ)V
    .registers 17

    .prologue
    .line 101
    const v0, 0x3ecccccd    # 0.4f

    cmpg-float v0, p4, v0

    if-gtz v0, :cond_8

    .line 105
    :goto_7
    return-void

    .line 102
    :cond_8
    const/4 v3, 0x0

    const/high16 v0, -0x1000000

    const v1, 0x3e23d70a    # 0.16f

    invoke-static {p5, v0, v1}, Lkm/mq4/side/SteelDial;->mix(IIF)I

    move-result v6

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v4, p3

    move v5, p4

    move v7, p6

    move/from16 v8, p7

    invoke-static/range {v0 .. v8}, Lkm/mq4/side/SteelDial;->layer(Landroid/graphics/Canvas;FFFFFIZZ)V

    .line 103
    const v0, 0x3f4ccccd    # 0.8f

    mul-float v2, p2, v0

    const/4 v3, 0x0

    move-object v0, p0

    move v1, p1

    move v4, p3

    move v5, p4

    move v6, p5

    move v7, p6

    move/from16 v8, p7

    invoke-static/range {v0 .. v8}, Lkm/mq4/side/SteelDial;->layer(Landroid/graphics/Canvas;FFFFFIZZ)V

    .line 104
    const v0, 0x3eae147b    # 0.34f

    mul-float v2, p2, v0

    neg-float v0, p2

    const v1, 0x3e051eb8    # 0.13f

    mul-float v3, v0, v1

    const/4 v0, -0x1

    const v1, 0x3e75c28f    # 0.24f

    invoke-static {p5, v0, v1}, Lkm/mq4/side/SteelDial;->mix(IIF)I

    move-result v6

    move-object v0, p0

    move v1, p1

    move v4, p3

    move v5, p4

    move v7, p6

    move/from16 v8, p7

    invoke-static/range {v0 .. v8}, Lkm/mq4/side/SteelDial;->layer(Landroid/graphics/Canvas;FFFFFIZZ)V

    goto :goto_7
.end method

.method private static build(II)V
    .registers 16

    .prologue
    .line 188
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p1, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v10

    .line 189
    new-instance v11, Landroid/graphics/Canvas;

    invoke-direct {v11, v10}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 190
    int-to-float v0, p1

    const/high16 v1, 0x43ea0000    # 468.0f

    div-float/2addr v0, v1

    int-to-float v1, p1

    const/high16 v2, 0x43ea0000    # 468.0f

    div-float/2addr v1, v2

    invoke-virtual {v11, v0, v1}, Landroid/graphics/Canvas;->scale(FF)V

    .line 191
    new-instance v12, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {v12, v0}, Landroid/graphics/Paint;-><init>(I)V

    .line 192
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v12, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 193
    const v0, -0xeeeeef

    invoke-virtual {v12, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 194
    const/high16 v0, 0x40a00000    # 5.0f

    const/4 v1, 0x0

    const/high16 v2, 0x40400000    # 3.0f

    const/high16 v3, -0x70000000

    invoke-virtual {v12, v0, v1, v2, v3}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 195
    const/high16 v0, 0x436a0000    # 234.0f

    const/high16 v1, 0x436a0000    # 234.0f

    const/high16 v2, 0x435b0000    # 219.0f

    invoke-virtual {v11, v0, v1, v2, v12}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 196
    invoke-virtual {v12}, Landroid/graphics/Paint;->clearShadowLayer()V

    .line 197
    new-instance v0, Landroid/graphics/SweepGradient;

    const/high16 v1, 0x436a0000    # 234.0f

    const/high16 v2, 0x436a0000    # 234.0f

    const/16 v3, 0xc

    new-array v3, v3, [I

    fill-array-data v3, :array_1d8

    const/16 v4, 0xc

    new-array v4, v4, [F

    fill-array-data v4, :array_1f4

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/SweepGradient;-><init>(FF[I[F)V

    .line 200
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    .line 201
    const v2, -0x3d263333    # -108.9f

    const/high16 v3, 0x436a0000    # 234.0f

    const/high16 v4, 0x436a0000    # 234.0f

    invoke-virtual {v1, v2, v3, v4}, Landroid/graphics/Matrix;->setRotate(FFF)V

    .line 202
    invoke-virtual {v0, v1}, Landroid/graphics/SweepGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 203
    const/high16 v1, 0x435e0000    # 222.0f

    invoke-static {v11, v12, v1, v0}, Lkm/mq4/side/SteelDial;->disc(Landroid/graphics/Canvas;Landroid/graphics/Paint;FLandroid/graphics/Shader;)V

    .line 204
    const v0, 0x435a3333    # 218.2f

    const/high16 v1, 0x41800000    # 16.0f

    const/high16 v2, 0x43e20000    # 452.0f

    const/4 v3, 0x3

    new-array v3, v3, [I

    fill-array-data v3, :array_210

    const/4 v4, 0x3

    new-array v4, v4, [F

    fill-array-data v4, :array_21a

    invoke-static {v1, v2, v3, v4}, Lkm/mq4/side/SteelDial;->down(FF[I[F)Landroid/graphics/LinearGradient;

    move-result-object v1

    invoke-static {v11, v12, v0, v1}, Lkm/mq4/side/SteelDial;->disc(Landroid/graphics/Canvas;Landroid/graphics/Paint;FLandroid/graphics/Shader;)V

    .line 205
    const v0, 0x43586666    # 216.4f

    const/high16 v1, 0x41900000    # 18.0f

    const/high16 v2, 0x43e10000    # 450.0f

    const/4 v3, 0x2

    new-array v3, v3, [I

    fill-array-data v3, :array_224

    const/4 v4, 0x0

    invoke-static {v1, v2, v3, v4}, Lkm/mq4/side/SteelDial;->down(FF[I[F)Landroid/graphics/LinearGradient;

    move-result-object v1

    invoke-static {v11, v12, v0, v1}, Lkm/mq4/side/SteelDial;->disc(Landroid/graphics/Canvas;Landroid/graphics/Paint;FLandroid/graphics/Shader;)V

    .line 206
    const/high16 v7, 0x43560000    # 214.0f

    new-instance v0, Landroid/graphics/RadialGradient;

    const/high16 v1, 0x436a0000    # 234.0f

    const/high16 v2, 0x432f0000    # 175.0f

    const/high16 v3, 0x43870000    # 270.0f

    const/4 v4, 0x3

    new-array v4, v4, [I

    fill-array-data v4, :array_22c

    const/4 v5, 0x3

    new-array v5, v5, [F

    fill-array-data v5, :array_236

    sget-object v6, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v6}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-static {v11, v12, v7, v0}, Lkm/mq4/side/SteelDial;->disc(Landroid/graphics/Canvas;Landroid/graphics/Paint;FLandroid/graphics/Shader;)V

    .line 207
    invoke-virtual {v11}, Landroid/graphics/Canvas;->save()I

    .line 208
    new-instance v13, Landroid/graphics/Path;

    invoke-direct {v13}, Landroid/graphics/Path;-><init>()V

    .line 209
    const/high16 v0, 0x436a0000    # 234.0f

    const/high16 v1, 0x436a0000    # 234.0f

    const/high16 v2, 0x43570000    # 215.0f

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v13, v0, v1, v2, v3}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 210
    invoke-virtual {v11, v13}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 211
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v12, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 212
    const/high16 v0, 0x41400000    # 12.0f

    invoke-virtual {v12, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 213
    const/high16 v0, -0x1000000

    invoke-virtual {v12, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 214
    const/high16 v0, 0x41400000    # 12.0f

    const/4 v1, 0x0

    const/high16 v2, 0x40e00000    # 7.0f

    const/high16 v3, -0x1000000

    invoke-virtual {v12, v0, v1, v2, v3}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 215
    const/high16 v0, 0x436a0000    # 234.0f

    const/high16 v1, 0x436a0000    # 234.0f

    const/high16 v2, 0x435d0000    # 221.0f

    invoke-virtual {v11, v0, v1, v2, v12}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 216
    invoke-virtual {v12}, Landroid/graphics/Paint;->clearShadowLayer()V

    .line 217
    invoke-virtual {v11}, Landroid/graphics/Canvas;->restore()V

    .line 219
    const v8, -0x7f00a5b2

    .line 220
    const/4 v0, 0x2

    if-ne p0, v0, :cond_181

    .line 221
    const/high16 v0, 0x43480000    # 200.0f

    const/high16 v1, 0x41880000    # 17.0f

    const/high16 v2, 0x42b40000    # 90.0f

    invoke-static {v11, v12, v0, v1, v2}, Lkm/mq4/side/SteelDial;->channel(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFF)V

    .line 222
    const v0, 0x432d8000    # 173.5f

    const/high16 v1, 0x41300000    # 11.0f

    const/high16 v2, 0x42b40000    # 90.0f

    invoke-static {v11, v12, v0, v1, v2}, Lkm/mq4/side/SteelDial;->channel(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFF)V

    .line 223
    const v2, 0x432d8000    # 173.5f

    const/4 v3, 0x0

    const/high16 v4, 0x41080000    # 8.5f

    const v5, 0x439ab000    # 309.375f

    const v6, 0x424a8000    # 50.625f

    const/4 v7, 0x0

    move-object v0, v11

    move-object v1, v12

    invoke-static/range {v0 .. v8}, Lkm/mq4/side/SteelDial;->arc(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFFFLandroid/graphics/Shader;I)V

    .line 224
    const/high16 v2, 0x42b40000    # 90.0f

    const/high16 v3, 0x43230000    # 163.0f

    const/high16 v4, 0x430a0000    # 138.0f

    const/high16 v5, 0x41880000    # 17.0f

    const/16 v6, 0x10

    const/4 v7, 0x2

    const/16 v8, 0xd

    const/high16 v9, 0x3f000000    # 0.5f

    move-object v0, v11

    move-object v1, v12

    invoke-static/range {v0 .. v9}, Lkm/mq4/side/SteelDial;->scale(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFFIIIF)V

    .line 233
    :goto_135
    invoke-virtual {v11}, Landroid/graphics/Canvas;->save()I

    .line 234
    invoke-virtual {v13}, Landroid/graphics/Path;->reset()V

    .line 235
    const/high16 v0, 0x436a0000    # 234.0f

    const/high16 v1, 0x436a0000    # 234.0f

    const/high16 v2, 0x43530000    # 211.0f

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v13, v0, v1, v2, v3}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 236
    invoke-virtual {v11, v13}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 237
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v12, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 238
    const/high16 v0, -0x1000000

    invoke-virtual {v12, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 239
    const/high16 v0, 0x41f00000    # 30.0f

    const/high16 v1, 0x43490000    # 201.0f

    const/4 v2, 0x2

    new-array v2, v2, [I

    fill-array-data v2, :array_240

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lkm/mq4/side/SteelDial;->down(FF[I[F)Landroid/graphics/LinearGradient;

    move-result-object v0

    invoke-virtual {v12, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 240
    new-instance v0, Landroid/graphics/RectF;

    const/high16 v1, 0x42080000    # 34.0f

    const/high16 v2, -0x3db40000    # -51.0f

    const/high16 v3, 0x43d90000    # 434.0f

    const/high16 v4, 0x43490000    # 201.0f

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v11, v0, v12}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 241
    const/4 v0, 0x0

    invoke-virtual {v12, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 242
    invoke-virtual {v11}, Landroid/graphics/Canvas;->restore()V

    .line 243
    sget-object v0, Lkm/mq4/side/SteelDial;->BASE:[Landroid/graphics/Bitmap;

    aput-object v10, v0, p0

    .line 244
    return-void

    .line 226
    :cond_181
    const/4 v0, 0x1

    if-ne p0, v0, :cond_1be

    const/high16 v0, 0x3f500000    # 0.8125f

    :goto_186
    const/high16 v1, 0x43870000    # 270.0f

    mul-float/2addr v0, v1

    .line 227
    const/high16 v1, 0x43440000    # 196.0f

    const/high16 v2, 0x41980000    # 19.0f

    const/high16 v3, 0x43070000    # 135.0f

    invoke-static {v11, v12, v1, v2, v3}, Lkm/mq4/side/SteelDial;->channel(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFF)V

    .line 228
    const/high16 v2, 0x43440000    # 196.0f

    const/4 v3, 0x0

    const/high16 v4, 0x41700000    # 15.0f

    const/high16 v1, 0x43070000    # 135.0f

    add-float v5, v1, v0

    const/high16 v1, 0x43870000    # 270.0f

    sub-float v6, v1, v0

    const/4 v7, 0x0

    move-object v0, v11

    move-object v1, v12

    invoke-static/range {v0 .. v8}, Lkm/mq4/side/SteelDial;->arc(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFFFLandroid/graphics/Shader;I)V

    .line 229
    const/4 v0, 0x1

    if-ne p0, v0, :cond_1c2

    const/high16 v2, 0x43070000    # 135.0f

    const/high16 v3, 0x43350000    # 181.0f

    const/high16 v4, 0x43180000    # 152.0f

    const/high16 v5, 0x41a80000    # 21.0f

    const/16 v6, 0x10

    const/4 v7, 0x2

    const/16 v8, 0xd

    const/high16 v9, 0x3f000000    # 0.5f

    move-object v0, v11

    move-object v1, v12

    invoke-static/range {v0 .. v9}, Lkm/mq4/side/SteelDial;->scale(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFFIIIF)V

    goto/16 :goto_135

    .line 226
    :cond_1be
    const v0, 0x3f51745d

    goto :goto_186

    .line 230
    :cond_1c2
    const/high16 v2, 0x43070000    # 135.0f

    const/high16 v3, 0x43350000    # 181.0f

    const/high16 v4, 0x43170000    # 151.0f

    const/high16 v5, 0x41880000    # 17.0f

    const/16 v6, 0x16

    const/4 v7, 0x2

    const/16 v8, 0x12

    const/high16 v9, 0x41200000    # 10.0f

    move-object v0, v11

    move-object v1, v12

    invoke-static/range {v0 .. v9}, Lkm/mq4/side/SteelDial;->scale(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFFIIIF)V

    goto/16 :goto_135

    .line 197
    :array_1d8
    .array-data 4
        -0xb0908
        -0x70665d
        -0xc5bdb5
        -0x554c44
        -0x110e0d
        -0x887e75
        -0xd9d3cd
        -0x746b63
        -0x1c1816
        -0xa59c93
        -0x463e38
        -0xb0908
    .end array-data

    :array_1f4
    .array-data 4
        0x0
        0x3d8f5c29    # 0.07f
        0x3e23d70a    # 0.16f
        0x3e800000    # 0.25f
        0x3ea8f5c3    # 0.33f
        0x3ed70a3d    # 0.42f
        0x3f051eb8    # 0.52f
        0x3f1eb852    # 0.62f
        0x3f333333    # 0.7f
        0x3f4ccccd    # 0.8f
        0x3f666666    # 0.9f
        0x3f800000    # 1.0f
    .end array-data

    .line 204
    :array_210
    .array-data 4
        -0xe5e0db
        -0xa49a91
        -0x171311
    .end array-data

    :array_21a
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data

    .line 205
    :array_224
    .array-data 4
        -0xfcfbfb
        -0xd5cfc8
    .end array-data

    .line 206
    :array_22c
    .array-data 4
        -0xd4cdc5
        -0xe8e3de
        -0xf5f2f0
    .end array-data

    :array_236
    .array-data 4
        0x0
        0x3f051eb8    # 0.52f
        0x3f800000    # 1.0f
    .end array-data

    .line 239
    :array_240
    .array-data 4
        0x1fffffff
        0x5ffffff
    .end array-data
.end method

.method private static channel(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFF)V
    .registers 14

    .prologue
    const/4 v5, 0x3

    const/high16 v6, 0x43870000    # 270.0f

    const/high16 v1, 0x436a0000    # 234.0f

    const/4 v3, 0x0

    .line 183
    const/high16 v0, 0x40000000    # 2.0f

    add-float v4, p3, v0

    sub-float v0, v1, p2

    add-float/2addr v1, p2

    new-array v2, v5, [I

    fill-array-data v2, :array_32

    new-array v5, v5, [F

    fill-array-data v5, :array_3c

    invoke-static {v0, v1, v2, v5}, Lkm/mq4/side/SteelDial;->down(FF[I[F)Landroid/graphics/LinearGradient;

    move-result-object v7

    const/high16 v8, -0x1000000

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v5, p4

    invoke-static/range {v0 .. v8}, Lkm/mq4/side/SteelDial;->arc(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFFFLandroid/graphics/Shader;I)V

    .line 184
    const/4 v7, 0x0

    const v8, -0xd9d3cc

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v4, p3

    move v5, p4

    invoke-static/range {v0 .. v8}, Lkm/mq4/side/SteelDial;->arc(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFFFLandroid/graphics/Shader;I)V

    .line 185
    return-void

    .line 183
    nop

    :array_32
    .array-data 4
        -0xf3f0ed
        -0xe2dcd6
        -0xbeb5ac
    .end array-data

    :array_3c
    .array-data 4
        0x0
        0x3f0ccccd    # 0.55f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private static disc(Landroid/graphics/Canvas;Landroid/graphics/Paint;FLandroid/graphics/Shader;)V
    .registers 6

    .prologue
    const/high16 v1, 0x436a0000    # 234.0f

    .line 164
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 165
    const/high16 v0, -0x1000000

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 166
    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 167
    invoke-virtual {p0, v1, v1, p2, p1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 168
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 169
    return-void
.end method

.method private static down(FF[I[F)Landroid/graphics/LinearGradient;
    .registers 12

    .prologue
    const/4 v1, 0x0

    .line 160
    new-instance v0, Landroid/graphics/LinearGradient;

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v2, p0

    move v3, v1

    move v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    return-object v0
.end method

.method static draw(Landroid/graphics/Canvas;IIIFFLjava/lang/String;Ljava/lang/String;ZLjava/lang/String;ZLjava/lang/String;I)V
    .registers 28

    .prologue
    .line 54
    invoke-static/range {p1 .. p2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 55
    sget v2, Lkm/mq4/side/SteelDial;->baseSize:I

    if-eq v2, v1, :cond_10

    .line 56
    sget-object v2, Lkm/mq4/side/SteelDial;->BASE:[Landroid/graphics/Bitmap;

    const/4 v3, 0x0

    invoke-static {v2, v3}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    .line 57
    sput v1, Lkm/mq4/side/SteelDial;->baseSize:I

    .line 59
    :cond_10
    sget-object v2, Lkm/mq4/side/SteelDial;->BASE:[Landroid/graphics/Bitmap;

    aget-object v2, v2, p3

    if-nez v2, :cond_1b

    move/from16 v0, p3

    invoke-static {v0, v1}, Lkm/mq4/side/SteelDial;->build(II)V

    .line 60
    :cond_1b
    shr-int/lit8 v2, p12, 0x8

    and-int/lit16 v2, v2, 0xff

    const/16 v3, 0x60

    if-ge v2, v3, :cond_26

    const p12, -0x1d1710

    .line 61
    :cond_26
    const/high16 v2, -0x1000000

    or-int v6, p12, v2

    .line 62
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    .line 63
    sub-int v2, p1, v1

    int-to-float v2, v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    sub-int v3, p2, v1

    int-to-float v3, v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    invoke-virtual {p0, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 64
    sget-object v2, Lkm/mq4/side/SteelDial;->BASE:[Landroid/graphics/Bitmap;

    aget-object v2, v2, p3

    const/4 v3, 0x0

    const/4 v4, 0x0

    sget-object v5, Lkm/mq4/side/SteelDial;->PIC:Landroid/graphics/Paint;

    invoke-virtual {p0, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 65
    int-to-float v2, v1

    const/high16 v3, 0x43ea0000    # 468.0f

    div-float/2addr v2, v3

    int-to-float v1, v1

    const/high16 v3, 0x43ea0000    # 468.0f

    div-float/2addr v1, v3

    invoke-virtual {p0, v2, v1}, Landroid/graphics/Canvas;->scale(FF)V

    .line 66
    const/4 v1, 0x0

    const/high16 v2, 0x435c0000    # 220.0f

    move/from16 v0, p4

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 67
    const/4 v1, 0x0

    const/high16 v2, 0x41000000    # 8.0f

    move/from16 v0, p5

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v9

    .line 68
    if-eqz p10, :cond_17e

    const/high16 v1, 0x33000000

    :goto_70
    const v2, 0xffffff

    and-int/2addr v2, v6

    or-int v14, v1, v2

    if-eqz p10, :cond_182

    move v13, v6

    .line 69
    :goto_79
    const/4 v1, 0x2

    move/from16 v0, p3

    if-ne v0, v1, :cond_195

    .line 70
    const/high16 v2, 0x43480000    # 200.0f

    const/high16 v3, 0x41700000    # 15.0f

    const/high16 v4, 0x42b40000    # 90.0f

    const/high16 v1, 0x435c0000    # 220.0f

    div-float v1, v5, v1

    const/high16 v5, 0x43870000    # 270.0f

    mul-float/2addr v5, v1

    const/4 v7, 0x1

    const/4 v8, 0x1

    move-object v1, p0

    invoke-static/range {v1 .. v8}, Lkm/mq4/side/SteelDial;->bar(Landroid/graphics/Canvas;FFFFIZZ)V

    .line 71
    const/high16 v1, 0x40d00000    # 6.5f

    cmpl-float v1, v9, v1

    if-ltz v1, :cond_188

    const/4 v1, 0x1

    move v10, v1

    .line 72
    :goto_99
    const/high16 v1, 0x41000000    # 8.0f

    div-float v1, v9, v1

    const/high16 v2, 0x43870000    # 270.0f

    mul-float v9, v1, v2

    const v11, 0x435b6000    # 219.375f

    .line 73
    const v2, 0x432d8000    # 173.5f

    const/high16 v3, 0x41180000    # 9.5f

    const/high16 v4, 0x42b40000    # 90.0f

    invoke-static {v9, v11}, Ljava/lang/Math;->min(FF)F

    move-result v5

    const v6, -0xc74208

    const/4 v7, 0x1

    if-nez v10, :cond_18c

    const/4 v8, 0x1

    :goto_b6
    move-object v1, p0

    invoke-static/range {v1 .. v8}, Lkm/mq4/side/SteelDial;->bar(Landroid/graphics/Canvas;FFFFIZZ)V

    .line 74
    if-eqz v10, :cond_d0

    const v2, 0x432d8000    # 173.5f

    const/high16 v3, 0x41180000    # 9.5f

    const/high16 v1, 0x42b40000    # 90.0f

    add-float v4, v1, v11

    sub-float v5, v9, v11

    const v6, -0xa5b2

    const/4 v7, 0x0

    const/4 v8, 0x1

    move-object v1, p0

    invoke-static/range {v1 .. v8}, Lkm/mq4/side/SteelDial;->bar(Landroid/graphics/Canvas;FFFFIZZ)V

    .line 75
    :cond_d0
    if-eqz p9, :cond_e3

    const/high16 v3, 0x436a0000    # 234.0f

    const/high16 v4, 0x43140000    # 148.0f

    const/high16 v5, 0x41900000    # 18.0f

    const/4 v8, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    move-object v1, p0

    move-object/from16 v2, p9

    move v6, v14

    move v7, v13

    invoke-static/range {v1 .. v9}, Lkm/mq4/side/Pill;->pill(Landroid/graphics/Canvas;Ljava/lang/String;FFFIIZF)V

    .line 76
    :cond_e3
    invoke-virtual/range {p6 .. p6}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x2

    if-le v1, v2, :cond_18f

    const/high16 v5, 0x42e80000    # 116.0f

    .line 77
    :goto_ec
    const-string v7, "km/h"

    const/high16 v8, 0x436a0000    # 234.0f

    const/high16 v3, 0x436a0000    # 234.0f

    const/high16 v1, 0x43620000    # 226.0f

    const v2, 0x3eb851ec    # 0.36f

    mul-float/2addr v2, v5

    add-float v4, v1, v2

    const/4 v6, 0x0

    move-object v1, p0

    move-object/from16 v2, p6

    invoke-static/range {v1 .. v6}, Lkm/mq4/side/SteelDial;->number(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    add-float/2addr v1, v8

    const/high16 v2, 0x40a00000    # 5.0f

    add-float/2addr v1, v2

    const/high16 v2, 0x43620000    # 226.0f

    const v3, 0x3eb851ec    # 0.36f

    mul-float/2addr v3, v5

    add-float/2addr v2, v3

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-static {p0, v7, v1, v2, v3}, Lkm/mq4/side/SteelDial;->unit(Landroid/graphics/Canvas;Ljava/lang/String;FFF)V

    .line 78
    const-string v7, "RPM"

    const/high16 v8, 0x43970000    # 302.0f

    const/high16 v3, 0x43970000    # 302.0f

    const/high16 v4, 0x43aa0000    # 340.0f

    const/high16 v5, 0x422c0000    # 43.0f

    if-eqz v10, :cond_193

    const v6, -0xa5b2

    :goto_124
    move-object v1, p0

    move-object/from16 v2, p7

    invoke-static/range {v1 .. v6}, Lkm/mq4/side/SteelDial;->number(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    add-float/2addr v1, v8

    const/high16 v2, 0x40a00000    # 5.0f

    add-float/2addr v1, v2

    const/high16 v2, 0x43aa0000    # 340.0f

    const/high16 v3, 0x41700000    # 15.0f

    invoke-static {p0, v7, v1, v2, v3}, Lkm/mq4/side/SteelDial;->unit(Landroid/graphics/Canvas;Ljava/lang/String;FFF)V

    .line 79
    if-eqz p11, :cond_17a

    .line 80
    const/high16 v5, 0x41600000    # 14.0f

    move-object/from16 v0, p11

    invoke-static {v0, v5}, Lkm/mq4/side/Pill;->pillWidth(Ljava/lang/String;F)F

    move-result v1

    .line 81
    const/high16 v2, 0x430a0000    # 138.0f

    cmpl-float v2, v1, v2

    if-lez v2, :cond_150

    const/high16 v2, 0x430a0000    # 138.0f

    div-float v1, v2, v1

    mul-float/2addr v5, v1

    const/high16 v1, 0x430a0000    # 138.0f

    .line 82
    :cond_150
    const/high16 v2, 0x43790000    # 249.0f

    const/high16 v3, 0x40000000    # 2.0f

    div-float v3, v1, v3

    add-float/2addr v2, v3

    const v3, 0x43c18000    # 387.0f

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v1, v4

    sub-float v1, v3, v1

    const/high16 v3, 0x43990000    # 306.0f

    invoke-static {v1, v3}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const/high16 v4, 0x43b70000    # 366.0f

    const v6, 0x1cffffff

    const v7, -0x911849

    const/4 v8, 0x1

    const/high16 v9, 0x3f800000    # 1.0f

    move-object v1, p0

    move-object/from16 v2, p11

    invoke-static/range {v1 .. v9}, Lkm/mq4/side/Pill;->pill(Landroid/graphics/Canvas;Ljava/lang/String;FFFIIZF)V

    .line 96
    :cond_17a
    :goto_17a
    invoke-virtual {p0}, Landroid/graphics/Canvas;->restore()V

    .line 97
    return-void

    .line 68
    :cond_17e
    const/high16 v1, 0x1a000000

    goto/16 :goto_70

    :cond_182
    const v1, -0x2e2720

    move v13, v1

    goto/16 :goto_79

    .line 71
    :cond_188
    const/4 v1, 0x0

    move v10, v1

    goto/16 :goto_99

    .line 73
    :cond_18c
    const/4 v8, 0x0

    goto/16 :goto_b6

    .line 76
    :cond_18f
    const/high16 v5, 0x43040000    # 132.0f

    goto/16 :goto_ec

    .line 78
    :cond_193
    const/4 v6, 0x0

    goto :goto_124

    .line 85
    :cond_195
    const/4 v1, 0x1

    move/from16 v0, p3

    if-ne v0, v1, :cond_22a

    const/4 v1, 0x1

    move v12, v1

    :goto_19c
    if-eqz v12, :cond_22e

    const/high16 v1, 0x40d00000    # 6.5f

    cmpl-float v1, v9, v1

    if-ltz v1, :cond_22e

    const/4 v1, 0x1

    move v11, v1

    .line 86
    :goto_1a6
    if-eqz v12, :cond_232

    const/high16 v1, 0x41000000    # 8.0f

    div-float v1, v9, v1

    :goto_1ac
    const/high16 v2, 0x43870000    # 270.0f

    mul-float v10, v1, v2

    const v9, 0x435b6000    # 219.375f

    .line 87
    const/high16 v2, 0x43440000    # 196.0f

    const/high16 v3, 0x41880000    # 17.0f

    const/high16 v4, 0x43070000    # 135.0f

    if-eqz v11, :cond_238

    move v5, v9

    :goto_1bc
    if-eqz v12, :cond_1c1

    const v6, -0xc74208

    :cond_1c1
    const/4 v7, 0x1

    if-nez v11, :cond_23a

    const/4 v8, 0x1

    :goto_1c5
    move-object v1, p0

    invoke-static/range {v1 .. v8}, Lkm/mq4/side/SteelDial;->bar(Landroid/graphics/Canvas;FFFFIZZ)V

    .line 88
    if-eqz v11, :cond_1de

    const/high16 v2, 0x43440000    # 196.0f

    const/high16 v3, 0x41880000    # 17.0f

    const/high16 v1, 0x43070000    # 135.0f

    add-float v4, v1, v9

    sub-float v5, v10, v9

    const v6, -0xa5b2

    const/4 v7, 0x0

    const/4 v8, 0x1

    move-object v1, p0

    invoke-static/range {v1 .. v8}, Lkm/mq4/side/SteelDial;->bar(Landroid/graphics/Canvas;FFFFIZZ)V

    .line 89
    :cond_1de
    if-eqz p9, :cond_1f1

    const/high16 v3, 0x436a0000    # 234.0f

    const/high16 v4, 0x43120000    # 146.0f

    const/high16 v5, 0x41900000    # 18.0f

    const/4 v8, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    move-object v1, p0

    move-object/from16 v2, p9

    move v6, v14

    move v7, v13

    invoke-static/range {v1 .. v9}, Lkm/mq4/side/Pill;->pill(Landroid/graphics/Canvas;Ljava/lang/String;FFFIIZF)V

    .line 90
    :cond_1f1
    if-eqz v12, :cond_23f

    if-eqz p8, :cond_23c

    const-string v2, "EV"

    .line 91
    :goto_1f7
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v3, 0x3

    if-le v1, v3, :cond_242

    const/high16 v5, 0x42b40000    # 90.0f

    .line 92
    :goto_200
    const/high16 v3, 0x436a0000    # 234.0f

    const/high16 v1, 0x436c0000    # 236.0f

    const v4, 0x3eb851ec    # 0.36f

    mul-float/2addr v4, v5

    add-float/2addr v4, v1

    if-eqz v11, :cond_24f

    const v6, -0xa5b2

    :goto_20e
    move-object v1, p0

    invoke-static/range {v1 .. v6}, Lkm/mq4/side/SteelDial;->number(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)F

    .line 93
    sget-object v1, Lkm/mq4/side/SteelDial;->UNIT:Landroid/graphics/Paint;

    const/high16 v2, 0x41c00000    # 24.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 94
    if-eqz v12, :cond_25c

    if-eqz p8, :cond_259

    const-string v1, "\uc5d4\uc9c4 \uc815\uc9c0"

    :goto_21f
    const/high16 v2, 0x436a0000    # 234.0f

    const/high16 v3, 0x43a80000    # 336.0f

    sget-object v4, Lkm/mq4/side/SteelDial;->UNIT:Landroid/graphics/Paint;

    invoke-virtual {p0, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto/16 :goto_17a

    .line 85
    :cond_22a
    const/4 v1, 0x0

    move v12, v1

    goto/16 :goto_19c

    :cond_22e
    const/4 v1, 0x0

    move v11, v1

    goto/16 :goto_1a6

    .line 86
    :cond_232
    const/high16 v1, 0x435c0000    # 220.0f

    div-float v1, v5, v1

    goto/16 :goto_1ac

    :cond_238
    move v5, v10

    .line 87
    goto :goto_1bc

    :cond_23a
    const/4 v8, 0x0

    goto :goto_1c5

    :cond_23c
    move-object/from16 v2, p7

    .line 90
    goto :goto_1f7

    :cond_23f
    move-object/from16 v2, p6

    goto :goto_1f7

    .line 91
    :cond_242
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v3, 0x2

    if-le v1, v3, :cond_24c

    const/high16 v5, 0x42ec0000    # 118.0f

    goto :goto_200

    :cond_24c
    const/high16 v5, 0x430c0000    # 140.0f

    goto :goto_200

    .line 92
    :cond_24f
    if-eqz p8, :cond_257

    if-eqz v12, :cond_257

    const v6, -0x911849

    goto :goto_20e

    :cond_257
    const/4 v6, 0x0

    goto :goto_20e

    .line 94
    :cond_259
    const-string v1, "RPM"

    goto :goto_21f

    :cond_25c
    const-string v1, "km/h"

    goto :goto_21f
.end method

.method private static layer(Landroid/graphics/Canvas;FFFFFIZZ)V
    .registers 16

    .prologue
    const/4 v4, 0x0

    const/high16 v6, 0x436a0000    # 234.0f

    .line 108
    sget-object v0, Lkm/mq4/side/SteelDial;->ARCS:Landroid/graphics/Paint;

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 109
    sget-object v0, Lkm/mq4/side/SteelDial;->ARCS:Landroid/graphics/Paint;

    invoke-virtual {v0, p6}, Landroid/graphics/Paint;->setColor(I)V

    .line 110
    sget-object v0, Lkm/mq4/side/SteelDial;->BOX:Landroid/graphics/RectF;

    sub-float v1, v6, p1

    sub-float v2, v6, p1

    add-float/2addr v2, p3

    add-float v3, v6, p1

    add-float v5, v6, p1

    add-float/2addr v5, p3

    invoke-virtual {v0, v1, v2, v3, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 111
    sget-object v1, Lkm/mq4/side/SteelDial;->BOX:Landroid/graphics/RectF;

    sget-object v5, Lkm/mq4/side/SteelDial;->ARCS:Landroid/graphics/Paint;

    move-object v0, p0

    move v2, p4

    move v3, p5

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 112
    sget-object v0, Lkm/mq4/side/SteelDial;->DOT:Landroid/graphics/Paint;

    invoke-virtual {v0, p6}, Landroid/graphics/Paint;->setColor(I)V

    .line 113
    :goto_2b
    const/4 v0, 0x2

    if-ge v4, v0, :cond_5c

    .line 114
    if-nez v4, :cond_55

    if-eqz p7, :cond_52

    .line 115
    :cond_32
    if-nez v4, :cond_58

    float-to-double v0, p4

    :goto_35
    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    .line 116
    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float/2addr v2, p1

    add-float/2addr v2, v6

    add-float v3, v6, p3

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float v0, v0

    mul-float/2addr v0, p1

    add-float/2addr v0, v3

    const/high16 v1, 0x40000000    # 2.0f

    div-float v1, p2, v1

    sget-object v3, Lkm/mq4/side/SteelDial;->DOT:Landroid/graphics/Paint;

    invoke-virtual {p0, v2, v0, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 113
    :cond_52
    :goto_52
    add-int/lit8 v4, v4, 0x1

    goto :goto_2b

    .line 114
    :cond_55
    if-nez p8, :cond_32

    goto :goto_52

    .line 115
    :cond_58
    add-float v0, p4, p5

    float-to-double v0, v0

    goto :goto_35

    .line 118
    :cond_5c
    return-void
.end method

.method static mix(IIF)I
    .registers 7

    .prologue
    .line 152
    const/16 v1, 0xff

    .line 153
    const/16 v0, 0x10

    :goto_4
    if-ltz v0, :cond_20

    shl-int/lit8 v1, v1, 0x8

    shr-int v2, p0, v0

    and-int/lit16 v2, v2, 0xff

    int-to-float v2, v2

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float/2addr v3, p2

    mul-float/2addr v2, v3

    shr-int v3, p1, v0

    and-int/lit16 v3, v3, 0xff

    int-to-float v3, v3

    mul-float/2addr v3, p2

    add-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    or-int/2addr v1, v2

    add-int/lit8 v0, v0, -0x8

    goto :goto_4

    .line 154
    :cond_20
    return v1
.end method

.method private static number(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)F
    .registers 9

    .prologue
    const/4 v2, 0x0

    .line 122
    sget-object v0, Lkm/mq4/side/SteelDial;->TXT:Landroid/graphics/Paint;

    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 123
    sget-object v0, Lkm/mq4/side/SteelDial;->TXT:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 124
    sget-object v0, Lkm/mq4/side/SteelDial;->TXT:Landroid/graphics/Paint;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 125
    const v0, 0x3d3851ec    # 0.045f

    mul-float/2addr v0, p4

    add-float/2addr v0, p3

    sget-object v1, Lkm/mq4/side/SteelDial;->TXT:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, p2, v0, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 126
    sget-object v0, Lkm/mq4/side/SteelDial;->TXT:Landroid/graphics/Paint;

    const/high16 v1, 0x66000000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 127
    const v0, 0x3ccccccd    # 0.025f

    mul-float/2addr v0, p4

    add-float/2addr v0, p3

    sget-object v1, Lkm/mq4/side/SteelDial;->TXT:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, p2, v0, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 128
    sget-object v1, Lkm/mq4/side/SteelDial;->TXT:Landroid/graphics/Paint;

    if-nez p5, :cond_63

    const v0, -0x70504

    :goto_34
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 129
    if-nez p5, :cond_52

    .line 130
    sget-object v0, Lkm/mq4/side/SteelDial;->STEEL_AT:Landroid/graphics/Matrix;

    invoke-virtual {v0, p4, p4}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 131
    sget-object v0, Lkm/mq4/side/SteelDial;->STEEL_AT:Landroid/graphics/Matrix;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 132
    sget-object v0, Lkm/mq4/side/SteelDial;->STEEL:Landroid/graphics/Shader;

    sget-object v1, Lkm/mq4/side/SteelDial;->STEEL_AT:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/Shader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 133
    sget-object v0, Lkm/mq4/side/SteelDial;->TXT:Landroid/graphics/Paint;

    sget-object v1, Lkm/mq4/side/SteelDial;->STEEL:Landroid/graphics/Shader;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 135
    :cond_52
    sget-object v0, Lkm/mq4/side/SteelDial;->TXT:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, p2, p3, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 136
    sget-object v0, Lkm/mq4/side/SteelDial;->TXT:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 137
    sget-object v0, Lkm/mq4/side/SteelDial;->TXT:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    return v0

    :cond_63
    move v0, p5

    .line 128
    goto :goto_34
.end method

.method private static scale(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFFIIIF)V
    .registers 24

    .prologue
    .line 248
    sget-object v2, Lkm/mq4/side/SteelDial;->TXT:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 249
    sget-object v2, Lkm/mq4/side/SteelDial;->TXT:Landroid/graphics/Paint;

    move/from16 v0, p5

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 250
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 251
    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 252
    const/4 v2, 0x0

    move v10, v2

    :goto_19
    move/from16 v0, p6

    if-gt v10, v0, :cond_f4

    .line 253
    rem-int v2, v10, p7

    if-nez v2, :cond_9e

    const/4 v2, 0x1

    move v9, v2

    :goto_23
    move/from16 v0, p8

    if-lt v10, v0, :cond_a1

    const/4 v2, 0x1

    move v8, v2

    .line 254
    :goto_29
    const/high16 v2, 0x43870000    # 270.0f

    int-to-float v3, v10

    mul-float/2addr v2, v3

    move/from16 v0, p6

    int-to-float v3, v0

    div-float/2addr v2, v3

    add-float v2, v2, p2

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v2

    .line 255
    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float v11, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v12, v2

    if-eqz v9, :cond_a4

    const/high16 v2, 0x41300000    # 11.0f

    :goto_46
    sub-float v13, p3, v2

    .line 256
    if-eqz v9, :cond_a7

    const v2, 0x40333333    # 2.8f

    :goto_4d
    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 257
    const/high16 v2, -0x50000000

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 258
    const/high16 v2, 0x436a0000    # 234.0f

    mul-float v3, p3, v11

    add-float/2addr v3, v2

    const/high16 v2, 0x436a0000    # 234.0f

    mul-float v4, p3, v12

    add-float/2addr v2, v4

    const v4, 0x3fb33333    # 1.4f

    add-float/2addr v4, v2

    const/high16 v2, 0x436a0000    # 234.0f

    mul-float v5, v13, v11

    add-float/2addr v5, v2

    const/high16 v2, 0x436a0000    # 234.0f

    mul-float v6, v13, v12

    add-float/2addr v2, v6

    const v6, 0x3fb33333    # 1.4f

    add-float/2addr v6, v2

    move-object v2, p0

    move-object v7, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 259
    if-eqz v8, :cond_ab

    const v2, -0xa5b2

    :goto_7b
    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 260
    const/high16 v2, 0x436a0000    # 234.0f

    mul-float v3, p3, v11

    add-float/2addr v3, v2

    const/high16 v2, 0x436a0000    # 234.0f

    mul-float v4, p3, v12

    add-float/2addr v4, v2

    const/high16 v2, 0x436a0000    # 234.0f

    mul-float v5, v13, v11

    add-float/2addr v5, v2

    const/high16 v2, 0x436a0000    # 234.0f

    mul-float v6, v13, v12

    add-float/2addr v6, v2

    move-object v2, p0

    move-object v7, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 261
    if-nez v9, :cond_b5

    .line 252
    :goto_99
    add-int/lit8 v2, v10, 0x1

    move v10, v2

    goto/16 :goto_19

    .line 253
    :cond_9e
    const/4 v2, 0x0

    move v9, v2

    goto :goto_23

    :cond_a1
    const/4 v2, 0x0

    move v8, v2

    goto :goto_29

    .line 255
    :cond_a4
    const/high16 v2, 0x40c00000    # 6.0f

    goto :goto_46

    .line 256
    :cond_a7
    const v2, 0x3fd9999a    # 1.7f

    goto :goto_4d

    .line 259
    :cond_ab
    if-eqz v9, :cond_b1

    const v2, -0x191410

    goto :goto_7b

    :cond_b1
    const v2, -0x74695f

    goto :goto_7b

    .line 262
    :cond_b5
    int-to-float v2, v10

    mul-float v2, v2, p9

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    .line 263
    const/high16 v2, 0x436a0000    # 234.0f

    mul-float v4, p4, v11

    add-float/2addr v4, v2

    const/high16 v2, 0x436a0000    # 234.0f

    mul-float v5, p4, v12

    add-float/2addr v2, v5

    const v5, 0x3eb851ec    # 0.36f

    mul-float v5, v5, p5

    add-float/2addr v5, v2

    .line 264
    sget-object v2, Lkm/mq4/side/SteelDial;->TXT:Landroid/graphics/Paint;

    const/high16 v6, -0x50000000

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 265
    const v2, 0x3fb33333    # 1.4f

    add-float/2addr v2, v5

    sget-object v6, Lkm/mq4/side/SteelDial;->TXT:Landroid/graphics/Paint;

    invoke-virtual {p0, v3, v4, v2, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 266
    sget-object v6, Lkm/mq4/side/SteelDial;->TXT:Landroid/graphics/Paint;

    if-eqz v8, :cond_f0

    const v2, -0xa5b2

    :goto_e7
    invoke-virtual {v6, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 267
    sget-object v2, Lkm/mq4/side/SteelDial;->TXT:Landroid/graphics/Paint;

    invoke-virtual {p0, v3, v4, v5, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_99

    .line 266
    :cond_f0
    const v2, -0x201a15

    goto :goto_e7

    .line 269
    :cond_f4
    return-void
.end method

.method private static unit(Landroid/graphics/Canvas;Ljava/lang/String;FFF)V
    .registers 8

    .prologue
    .line 142
    sget-object v0, Lkm/mq4/side/SteelDial;->UNIT:Landroid/graphics/Paint;

    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 143
    sget-object v0, Lkm/mq4/side/SteelDial;->UNIT:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    add-float/2addr v0, p2

    .line 144
    sget-object v1, Lkm/mq4/side/SteelDial;->UNIT:Landroid/graphics/Paint;

    const/high16 v2, -0x80000000

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 145
    const v1, 0x3f99999a    # 1.2f

    add-float/2addr v1, p3

    sget-object v2, Lkm/mq4/side/SteelDial;->UNIT:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, v0, v1, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 146
    sget-object v1, Lkm/mq4/side/SteelDial;->UNIT:Landroid/graphics/Paint;

    const v2, -0x4b4138

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 147
    sget-object v1, Lkm/mq4/side/SteelDial;->UNIT:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, v0, p3, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 148
    sget-object v0, Lkm/mq4/side/SteelDial;->UNIT:Landroid/graphics/Paint;

    const v1, -0x2e2720

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 149
    return-void
.end method

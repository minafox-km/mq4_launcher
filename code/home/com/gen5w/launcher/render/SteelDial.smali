.class final Lcom/gen5w/launcher/render/SteelDial;
.super Ljava/lang/Object;
.source "SteelDial.java"


# static fields
.field private static final ARCS:Landroid/graphics/Paint;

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

.field private static base:Landroid/graphics/Bitmap;

.field private static baseKind:I

.field private static baseSize:I


# direct methods
.method static constructor <clinit>()V
    .registers 9

    .prologue
    const/4 v5, -0x1

    const/4 v1, 0x0

    const/4 v8, 0x1

    .line 28
    sput v5, Lcom/gen5w/launcher/render/SteelDial;->baseKind:I

    .line 29
    new-instance v0, Landroid/graphics/Paint;

    const/4 v2, 0x3

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lcom/gen5w/launcher/render/SteelDial;->PIC:Landroid/graphics/Paint;

    .line 30
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v8}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lcom/gen5w/launcher/render/SteelDial;->ARCS:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v8}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lcom/gen5w/launcher/render/SteelDial;->DOT:Landroid/graphics/Paint;

    .line 31
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v8}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lcom/gen5w/launcher/render/SteelDial;->TXT:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v8}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lcom/gen5w/launcher/render/SteelDial;->UNIT:Landroid/graphics/Paint;

    .line 32
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/render/SteelDial;->BOX:Landroid/graphics/RectF;

    .line 33
    new-instance v0, Landroid/graphics/LinearGradient;

    const v2, -0x40c28f5c    # -0.74f

    const v6, -0x51453a

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v3, v1

    move v4, v1

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    sput-object v0, Lcom/gen5w/launcher/render/SteelDial;->STEEL:Landroid/graphics/Shader;

    .line 34
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/render/SteelDial;->STEEL_AT:Landroid/graphics/Matrix;

    .line 37
    sget-object v0, Lcom/gen5w/launcher/render/SteelDial;->ARCS:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 38
    sget-object v0, Lcom/gen5w/launcher/render/SteelDial;->ARCS:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 39
    sget-object v0, Lcom/gen5w/launcher/render/SteelDial;->TXT:Landroid/graphics/Paint;

    const-string v1, "sans-serif"

    invoke-static {v1, v8}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 40
    sget-object v0, Lcom/gen5w/launcher/render/SteelDial;->TXT:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 41
    sget-object v0, Lcom/gen5w/launcher/render/SteelDial;->UNIT:Landroid/graphics/Paint;

    const-string v1, "sans-serif"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 42
    sget-object v0, Lcom/gen5w/launcher/render/SteelDial;->UNIT:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 43
    sget-object v0, Lcom/gen5w/launcher/render/SteelDial;->UNIT:Landroid/graphics/Paint;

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

    .line 168
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 169
    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 170
    invoke-virtual {p1, p4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 171
    invoke-virtual {p1, p8}, Landroid/graphics/Paint;->setColor(I)V

    .line 172
    invoke-virtual {p1, p7}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 173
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

    .line 174
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 175
    return-void
.end method

.method private static bar(Landroid/graphics/Canvas;FFFFIZZ)V
    .registers 17

    .prologue
    .line 97
    const v0, 0x3ecccccd    # 0.4f

    cmpg-float v0, p4, v0

    if-gtz v0, :cond_8

    .line 101
    :goto_7
    return-void

    .line 98
    :cond_8
    const/4 v3, 0x0

    const/high16 v0, -0x1000000

    const v1, 0x3e23d70a    # 0.16f

    invoke-static {p5, v0, v1}, Lcom/gen5w/launcher/render/SteelDial;->mix(IIF)I

    move-result v6

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v4, p3

    move v5, p4

    move v7, p6

    move/from16 v8, p7

    invoke-static/range {v0 .. v8}, Lcom/gen5w/launcher/render/SteelDial;->layer(Landroid/graphics/Canvas;FFFFFIZZ)V

    .line 99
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

    invoke-static/range {v0 .. v8}, Lcom/gen5w/launcher/render/SteelDial;->layer(Landroid/graphics/Canvas;FFFFFIZZ)V

    .line 100
    const v0, 0x3eae147b    # 0.34f

    mul-float v2, p2, v0

    neg-float v0, p2

    const v1, 0x3e051eb8    # 0.13f

    mul-float v3, v0, v1

    const/4 v0, -0x1

    const v1, 0x3e75c28f    # 0.24f

    invoke-static {p5, v0, v1}, Lcom/gen5w/launcher/render/SteelDial;->mix(IIF)I

    move-result v6

    move-object v0, p0

    move v1, p1

    move v4, p3

    move v5, p4

    move v7, p6

    move/from16 v8, p7

    invoke-static/range {v0 .. v8}, Lcom/gen5w/launcher/render/SteelDial;->layer(Landroid/graphics/Canvas;FFFFFIZZ)V

    goto :goto_7
.end method

.method private static build(II)V
    .registers 16

    .prologue
    .line 184
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p1, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v10

    .line 185
    new-instance v11, Landroid/graphics/Canvas;

    invoke-direct {v11, v10}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 186
    int-to-float v0, p1

    const/high16 v1, 0x43ea0000    # 468.0f

    div-float/2addr v0, v1

    int-to-float v1, p1

    const/high16 v2, 0x43ea0000    # 468.0f

    div-float/2addr v1, v2

    invoke-virtual {v11, v0, v1}, Landroid/graphics/Canvas;->scale(FF)V

    .line 187
    new-instance v12, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {v12, v0}, Landroid/graphics/Paint;-><init>(I)V

    .line 188
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v12, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 189
    const v0, -0xeeeeef

    invoke-virtual {v12, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 190
    const/high16 v0, 0x40a00000    # 5.0f

    const/4 v1, 0x0

    const/high16 v2, 0x40400000    # 3.0f

    const/high16 v3, -0x70000000

    invoke-virtual {v12, v0, v1, v2, v3}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 191
    const/high16 v0, 0x436a0000    # 234.0f

    const/high16 v1, 0x436a0000    # 234.0f

    const/high16 v2, 0x435b0000    # 219.0f

    invoke-virtual {v11, v0, v1, v2, v12}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 192
    invoke-virtual {v12}, Landroid/graphics/Paint;->clearShadowLayer()V

    .line 193
    new-instance v0, Landroid/graphics/SweepGradient;

    const/high16 v1, 0x436a0000    # 234.0f

    const/high16 v2, 0x436a0000    # 234.0f

    const/16 v3, 0xc

    new-array v3, v3, [I

    fill-array-data v3, :array_1da

    const/16 v4, 0xc

    new-array v4, v4, [F

    fill-array-data v4, :array_1f6

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/SweepGradient;-><init>(FF[I[F)V

    .line 196
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    .line 197
    const v2, -0x3d263333    # -108.9f

    const/high16 v3, 0x436a0000    # 234.0f

    const/high16 v4, 0x436a0000    # 234.0f

    invoke-virtual {v1, v2, v3, v4}, Landroid/graphics/Matrix;->setRotate(FFF)V

    .line 198
    invoke-virtual {v0, v1}, Landroid/graphics/SweepGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 199
    const/high16 v1, 0x435e0000    # 222.0f

    invoke-static {v11, v12, v1, v0}, Lcom/gen5w/launcher/render/SteelDial;->disc(Landroid/graphics/Canvas;Landroid/graphics/Paint;FLandroid/graphics/Shader;)V

    .line 200
    const v0, 0x435a3333    # 218.2f

    const/high16 v1, 0x41800000    # 16.0f

    const/high16 v2, 0x43e20000    # 452.0f

    const/4 v3, 0x3

    new-array v3, v3, [I

    fill-array-data v3, :array_212

    const/4 v4, 0x3

    new-array v4, v4, [F

    fill-array-data v4, :array_21c

    invoke-static {v1, v2, v3, v4}, Lcom/gen5w/launcher/render/SteelDial;->down(FF[I[F)Landroid/graphics/LinearGradient;

    move-result-object v1

    invoke-static {v11, v12, v0, v1}, Lcom/gen5w/launcher/render/SteelDial;->disc(Landroid/graphics/Canvas;Landroid/graphics/Paint;FLandroid/graphics/Shader;)V

    .line 201
    const v0, 0x43586666    # 216.4f

    const/high16 v1, 0x41900000    # 18.0f

    const/high16 v2, 0x43e10000    # 450.0f

    const/4 v3, 0x2

    new-array v3, v3, [I

    fill-array-data v3, :array_226

    const/4 v4, 0x0

    invoke-static {v1, v2, v3, v4}, Lcom/gen5w/launcher/render/SteelDial;->down(FF[I[F)Landroid/graphics/LinearGradient;

    move-result-object v1

    invoke-static {v11, v12, v0, v1}, Lcom/gen5w/launcher/render/SteelDial;->disc(Landroid/graphics/Canvas;Landroid/graphics/Paint;FLandroid/graphics/Shader;)V

    .line 202
    const/high16 v7, 0x43560000    # 214.0f

    new-instance v0, Landroid/graphics/RadialGradient;

    const/high16 v1, 0x436a0000    # 234.0f

    const/high16 v2, 0x432f0000    # 175.0f

    const/high16 v3, 0x43870000    # 270.0f

    const/4 v4, 0x3

    new-array v4, v4, [I

    fill-array-data v4, :array_22e

    const/4 v5, 0x3

    new-array v5, v5, [F

    fill-array-data v5, :array_238

    sget-object v6, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v6}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-static {v11, v12, v7, v0}, Lcom/gen5w/launcher/render/SteelDial;->disc(Landroid/graphics/Canvas;Landroid/graphics/Paint;FLandroid/graphics/Shader;)V

    .line 203
    invoke-virtual {v11}, Landroid/graphics/Canvas;->save()I

    .line 204
    new-instance v13, Landroid/graphics/Path;

    invoke-direct {v13}, Landroid/graphics/Path;-><init>()V

    .line 205
    const/high16 v0, 0x436a0000    # 234.0f

    const/high16 v1, 0x436a0000    # 234.0f

    const/high16 v2, 0x43570000    # 215.0f

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v13, v0, v1, v2, v3}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 206
    invoke-virtual {v11, v13}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 207
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v12, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 208
    const/high16 v0, 0x41400000    # 12.0f

    invoke-virtual {v12, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 209
    const/high16 v0, -0x1000000

    invoke-virtual {v12, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 210
    const/high16 v0, 0x41400000    # 12.0f

    const/4 v1, 0x0

    const/high16 v2, 0x40e00000    # 7.0f

    const/high16 v3, -0x1000000

    invoke-virtual {v12, v0, v1, v2, v3}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 211
    const/high16 v0, 0x436a0000    # 234.0f

    const/high16 v1, 0x436a0000    # 234.0f

    const/high16 v2, 0x435d0000    # 221.0f

    invoke-virtual {v11, v0, v1, v2, v12}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 212
    invoke-virtual {v12}, Landroid/graphics/Paint;->clearShadowLayer()V

    .line 213
    invoke-virtual {v11}, Landroid/graphics/Canvas;->restore()V

    .line 215
    const v8, -0x7f00a5b2

    .line 216
    const/4 v0, 0x2

    if-ne p0, v0, :cond_183

    .line 217
    const/high16 v0, 0x43480000    # 200.0f

    const/high16 v1, 0x41880000    # 17.0f

    const/high16 v2, 0x42b40000    # 90.0f

    invoke-static {v11, v12, v0, v1, v2}, Lcom/gen5w/launcher/render/SteelDial;->channel(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFF)V

    .line 218
    const v0, 0x432d8000    # 173.5f

    const/high16 v1, 0x41300000    # 11.0f

    const/high16 v2, 0x42b40000    # 90.0f

    invoke-static {v11, v12, v0, v1, v2}, Lcom/gen5w/launcher/render/SteelDial;->channel(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFF)V

    .line 219
    const v2, 0x432d8000    # 173.5f

    const/4 v3, 0x0

    const/high16 v4, 0x41080000    # 8.5f

    const v5, 0x439ab000    # 309.375f

    const v6, 0x424a8000    # 50.625f

    const/4 v7, 0x0

    move-object v0, v11

    move-object v1, v12

    invoke-static/range {v0 .. v8}, Lcom/gen5w/launcher/render/SteelDial;->arc(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFFFLandroid/graphics/Shader;I)V

    .line 220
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

    invoke-static/range {v0 .. v9}, Lcom/gen5w/launcher/render/SteelDial;->scale(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFFIIIF)V

    .line 229
    :goto_135
    invoke-virtual {v11}, Landroid/graphics/Canvas;->save()I

    .line 230
    invoke-virtual {v13}, Landroid/graphics/Path;->reset()V

    .line 231
    const/high16 v0, 0x436a0000    # 234.0f

    const/high16 v1, 0x436a0000    # 234.0f

    const/high16 v2, 0x43530000    # 211.0f

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v13, v0, v1, v2, v3}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 232
    invoke-virtual {v11, v13}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 233
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v12, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 234
    const/high16 v0, -0x1000000

    invoke-virtual {v12, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 235
    const/high16 v0, 0x41f00000    # 30.0f

    const/high16 v1, 0x43490000    # 201.0f

    const/4 v2, 0x2

    new-array v2, v2, [I

    fill-array-data v2, :array_242

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lcom/gen5w/launcher/render/SteelDial;->down(FF[I[F)Landroid/graphics/LinearGradient;

    move-result-object v0

    invoke-virtual {v12, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 236
    new-instance v0, Landroid/graphics/RectF;

    const/high16 v1, 0x42080000    # 34.0f

    const/high16 v2, -0x3db40000    # -51.0f

    const/high16 v3, 0x43d90000    # 434.0f

    const/high16 v4, 0x43490000    # 201.0f

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v11, v0, v12}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 237
    const/4 v0, 0x0

    invoke-virtual {v12, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 238
    invoke-virtual {v11}, Landroid/graphics/Canvas;->restore()V

    .line 239
    sput-object v10, Lcom/gen5w/launcher/render/SteelDial;->base:Landroid/graphics/Bitmap;

    .line 240
    sput p0, Lcom/gen5w/launcher/render/SteelDial;->baseKind:I

    .line 241
    sput p1, Lcom/gen5w/launcher/render/SteelDial;->baseSize:I

    .line 242
    return-void

    .line 222
    :cond_183
    const/4 v0, 0x1

    if-ne p0, v0, :cond_1c0

    const/high16 v0, 0x3f500000    # 0.8125f

    :goto_188
    const/high16 v1, 0x43870000    # 270.0f

    mul-float/2addr v0, v1

    .line 223
    const/high16 v1, 0x43440000    # 196.0f

    const/high16 v2, 0x41980000    # 19.0f

    const/high16 v3, 0x43070000    # 135.0f

    invoke-static {v11, v12, v1, v2, v3}, Lcom/gen5w/launcher/render/SteelDial;->channel(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFF)V

    .line 224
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

    invoke-static/range {v0 .. v8}, Lcom/gen5w/launcher/render/SteelDial;->arc(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFFFLandroid/graphics/Shader;I)V

    .line 225
    const/4 v0, 0x1

    if-ne p0, v0, :cond_1c4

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

    invoke-static/range {v0 .. v9}, Lcom/gen5w/launcher/render/SteelDial;->scale(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFFIIIF)V

    goto/16 :goto_135

    .line 222
    :cond_1c0
    const v0, 0x3f51745d

    goto :goto_188

    .line 226
    :cond_1c4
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

    invoke-static/range {v0 .. v9}, Lcom/gen5w/launcher/render/SteelDial;->scale(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFFIIIF)V

    goto/16 :goto_135

    .line 193
    :array_1da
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

    :array_1f6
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

    .line 200
    :array_212
    .array-data 4
        -0xe5e0db
        -0xa49a91
        -0x171311
    .end array-data

    :array_21c
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data

    .line 201
    :array_226
    .array-data 4
        -0xfcfbfb
        -0xd5cfc8
    .end array-data

    .line 202
    :array_22e
    .array-data 4
        -0xd4cdc5
        -0xe8e3de
        -0xf5f2f0
    .end array-data

    :array_238
    .array-data 4
        0x0
        0x3f051eb8    # 0.52f
        0x3f800000    # 1.0f
    .end array-data

    .line 235
    :array_242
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

    .line 179
    const/high16 v0, 0x40000000    # 2.0f

    add-float v4, p3, v0

    sub-float v0, v1, p2

    add-float/2addr v1, p2

    new-array v2, v5, [I

    fill-array-data v2, :array_32

    new-array v5, v5, [F

    fill-array-data v5, :array_3c

    invoke-static {v0, v1, v2, v5}, Lcom/gen5w/launcher/render/SteelDial;->down(FF[I[F)Landroid/graphics/LinearGradient;

    move-result-object v7

    const/high16 v8, -0x1000000

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v5, p4

    invoke-static/range {v0 .. v8}, Lcom/gen5w/launcher/render/SteelDial;->arc(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFFFLandroid/graphics/Shader;I)V

    .line 180
    const/4 v7, 0x0

    const v8, -0xd9d3cc

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v4, p3

    move v5, p4

    invoke-static/range {v0 .. v8}, Lcom/gen5w/launcher/render/SteelDial;->arc(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFFFLandroid/graphics/Shader;I)V

    .line 181
    return-void

    .line 179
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

    .line 160
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 161
    const/high16 v0, -0x1000000

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 162
    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 163
    invoke-virtual {p0, v1, v1, p2, p1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 164
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 165
    return-void
.end method

.method private static down(FF[I[F)Landroid/graphics/LinearGradient;
    .registers 12

    .prologue
    const/4 v1, 0x0

    .line 156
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
    sget-object v2, Lcom/gen5w/launcher/render/SteelDial;->base:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_12

    sget v2, Lcom/gen5w/launcher/render/SteelDial;->baseKind:I

    move/from16 v0, p3

    if-ne v2, v0, :cond_12

    sget v2, Lcom/gen5w/launcher/render/SteelDial;->baseSize:I

    if-eq v2, v1, :cond_17

    :cond_12
    move/from16 v0, p3

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/SteelDial;->build(II)V

    .line 56
    :cond_17
    shr-int/lit8 v2, p12, 0x8

    and-int/lit16 v2, v2, 0xff

    const/16 v3, 0x60

    if-ge v2, v3, :cond_22

    const p12, -0x1d1710

    .line 57
    :cond_22
    const/high16 v2, -0x1000000

    or-int v6, p12, v2

    .line 58
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    .line 59
    sub-int v2, p1, v1

    int-to-float v2, v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    sub-int v3, p2, v1

    int-to-float v3, v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    invoke-virtual {p0, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 60
    sget-object v2, Lcom/gen5w/launcher/render/SteelDial;->base:Landroid/graphics/Bitmap;

    const/4 v3, 0x0

    const/4 v4, 0x0

    sget-object v5, Lcom/gen5w/launcher/render/SteelDial;->PIC:Landroid/graphics/Paint;

    invoke-virtual {p0, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 61
    int-to-float v2, v1

    const/high16 v3, 0x43ea0000    # 468.0f

    div-float/2addr v2, v3

    int-to-float v1, v1

    const/high16 v3, 0x43ea0000    # 468.0f

    div-float/2addr v1, v3

    invoke-virtual {p0, v2, v1}, Landroid/graphics/Canvas;->scale(FF)V

    .line 62
    const/4 v1, 0x0

    const/high16 v2, 0x435c0000    # 220.0f

    move/from16 v0, p4

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 63
    const/4 v1, 0x0

    const/high16 v2, 0x41000000    # 8.0f

    move/from16 v0, p5

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v9

    .line 64
    if-eqz p10, :cond_178

    const/high16 v1, 0x33000000

    :goto_6a
    const v2, 0xffffff

    and-int/2addr v2, v6

    or-int v14, v1, v2

    if-eqz p10, :cond_17c

    move v13, v6

    .line 65
    :goto_73
    const/4 v1, 0x2

    move/from16 v0, p3

    if-ne v0, v1, :cond_18f

    .line 66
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

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/render/SteelDial;->bar(Landroid/graphics/Canvas;FFFFIZZ)V

    .line 67
    const/high16 v1, 0x40d00000    # 6.5f

    cmpl-float v1, v9, v1

    if-ltz v1, :cond_182

    const/4 v1, 0x1

    move v10, v1

    .line 68
    :goto_93
    const/high16 v1, 0x41000000    # 8.0f

    div-float v1, v9, v1

    const/high16 v2, 0x43870000    # 270.0f

    mul-float v9, v1, v2

    const v11, 0x435b6000    # 219.375f

    .line 69
    const v2, 0x432d8000    # 173.5f

    const/high16 v3, 0x41180000    # 9.5f

    const/high16 v4, 0x42b40000    # 90.0f

    invoke-static {v9, v11}, Ljava/lang/Math;->min(FF)F

    move-result v5

    const v6, -0xc74208

    const/4 v7, 0x1

    if-nez v10, :cond_186

    const/4 v8, 0x1

    :goto_b0
    move-object v1, p0

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/render/SteelDial;->bar(Landroid/graphics/Canvas;FFFFIZZ)V

    .line 70
    if-eqz v10, :cond_ca

    const v2, 0x432d8000    # 173.5f

    const/high16 v3, 0x41180000    # 9.5f

    const/high16 v1, 0x42b40000    # 90.0f

    add-float v4, v1, v11

    sub-float v5, v9, v11

    const v6, -0xa5b2

    const/4 v7, 0x0

    const/4 v8, 0x1

    move-object v1, p0

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/render/SteelDial;->bar(Landroid/graphics/Canvas;FFFFIZZ)V

    .line 71
    :cond_ca
    if-eqz p9, :cond_dd

    const/high16 v3, 0x436a0000    # 234.0f

    const/high16 v4, 0x43140000    # 148.0f

    const/high16 v5, 0x41900000    # 18.0f

    const/4 v8, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    move-object v1, p0

    move-object/from16 v2, p9

    move v6, v14

    move v7, v13

    invoke-static/range {v1 .. v9}, Lcom/gen5w/launcher/render/RpmMode;->pill(Landroid/graphics/Canvas;Ljava/lang/String;FFFIIZF)V

    .line 72
    :cond_dd
    invoke-virtual/range {p6 .. p6}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x2

    if-le v1, v2, :cond_189

    const/high16 v5, 0x42e80000    # 116.0f

    .line 73
    :goto_e6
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

    invoke-static/range {v1 .. v6}, Lcom/gen5w/launcher/render/SteelDial;->number(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)F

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

    invoke-static {p0, v7, v1, v2, v3}, Lcom/gen5w/launcher/render/SteelDial;->unit(Landroid/graphics/Canvas;Ljava/lang/String;FFF)V

    .line 74
    const-string v7, "RPM"

    const/high16 v8, 0x43970000    # 302.0f

    const/high16 v3, 0x43970000    # 302.0f

    const/high16 v4, 0x43aa0000    # 340.0f

    const/high16 v5, 0x422c0000    # 43.0f

    if-eqz v10, :cond_18d

    const v6, -0xa5b2

    :goto_11e
    move-object v1, p0

    move-object/from16 v2, p7

    invoke-static/range {v1 .. v6}, Lcom/gen5w/launcher/render/SteelDial;->number(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    add-float/2addr v1, v8

    const/high16 v2, 0x40a00000    # 5.0f

    add-float/2addr v1, v2

    const/high16 v2, 0x43aa0000    # 340.0f

    const/high16 v3, 0x41700000    # 15.0f

    invoke-static {p0, v7, v1, v2, v3}, Lcom/gen5w/launcher/render/SteelDial;->unit(Landroid/graphics/Canvas;Ljava/lang/String;FFF)V

    .line 75
    if-eqz p11, :cond_174

    .line 76
    const/high16 v5, 0x41600000    # 14.0f

    move-object/from16 v0, p11

    invoke-static {v0, v5}, Lcom/gen5w/launcher/render/RpmMode;->pillWidth(Ljava/lang/String;F)F

    move-result v1

    .line 77
    const/high16 v2, 0x430a0000    # 138.0f

    cmpl-float v2, v1, v2

    if-lez v2, :cond_14a

    const/high16 v2, 0x430a0000    # 138.0f

    div-float v1, v2, v1

    mul-float/2addr v5, v1

    const/high16 v1, 0x430a0000    # 138.0f

    .line 78
    :cond_14a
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

    invoke-static/range {v1 .. v9}, Lcom/gen5w/launcher/render/RpmMode;->pill(Landroid/graphics/Canvas;Ljava/lang/String;FFFIIZF)V

    .line 92
    :cond_174
    :goto_174
    invoke-virtual {p0}, Landroid/graphics/Canvas;->restore()V

    .line 93
    return-void

    .line 64
    :cond_178
    const/high16 v1, 0x1a000000

    goto/16 :goto_6a

    :cond_17c
    const v1, -0x2e2720

    move v13, v1

    goto/16 :goto_73

    .line 67
    :cond_182
    const/4 v1, 0x0

    move v10, v1

    goto/16 :goto_93

    .line 69
    :cond_186
    const/4 v8, 0x0

    goto/16 :goto_b0

    .line 72
    :cond_189
    const/high16 v5, 0x43040000    # 132.0f

    goto/16 :goto_e6

    .line 74
    :cond_18d
    const/4 v6, 0x0

    goto :goto_11e

    .line 81
    :cond_18f
    const/4 v1, 0x1

    move/from16 v0, p3

    if-ne v0, v1, :cond_224

    const/4 v1, 0x1

    move v12, v1

    :goto_196
    if-eqz v12, :cond_228

    const/high16 v1, 0x40d00000    # 6.5f

    cmpl-float v1, v9, v1

    if-ltz v1, :cond_228

    const/4 v1, 0x1

    move v11, v1

    .line 82
    :goto_1a0
    if-eqz v12, :cond_22c

    const/high16 v1, 0x41000000    # 8.0f

    div-float v1, v9, v1

    :goto_1a6
    const/high16 v2, 0x43870000    # 270.0f

    mul-float v10, v1, v2

    const v9, 0x435b6000    # 219.375f

    .line 83
    const/high16 v2, 0x43440000    # 196.0f

    const/high16 v3, 0x41880000    # 17.0f

    const/high16 v4, 0x43070000    # 135.0f

    if-eqz v11, :cond_232

    move v5, v9

    :goto_1b6
    if-eqz v12, :cond_1bb

    const v6, -0xc74208

    :cond_1bb
    const/4 v7, 0x1

    if-nez v11, :cond_234

    const/4 v8, 0x1

    :goto_1bf
    move-object v1, p0

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/render/SteelDial;->bar(Landroid/graphics/Canvas;FFFFIZZ)V

    .line 84
    if-eqz v11, :cond_1d8

    const/high16 v2, 0x43440000    # 196.0f

    const/high16 v3, 0x41880000    # 17.0f

    const/high16 v1, 0x43070000    # 135.0f

    add-float v4, v1, v9

    sub-float v5, v10, v9

    const v6, -0xa5b2

    const/4 v7, 0x0

    const/4 v8, 0x1

    move-object v1, p0

    invoke-static/range {v1 .. v8}, Lcom/gen5w/launcher/render/SteelDial;->bar(Landroid/graphics/Canvas;FFFFIZZ)V

    .line 85
    :cond_1d8
    if-eqz p9, :cond_1eb

    const/high16 v3, 0x436a0000    # 234.0f

    const/high16 v4, 0x43120000    # 146.0f

    const/high16 v5, 0x41900000    # 18.0f

    const/4 v8, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    move-object v1, p0

    move-object/from16 v2, p9

    move v6, v14

    move v7, v13

    invoke-static/range {v1 .. v9}, Lcom/gen5w/launcher/render/RpmMode;->pill(Landroid/graphics/Canvas;Ljava/lang/String;FFFIIZF)V

    .line 86
    :cond_1eb
    if-eqz v12, :cond_239

    if-eqz p8, :cond_236

    const-string v2, "EV"

    .line 87
    :goto_1f1
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v3, 0x3

    if-le v1, v3, :cond_23c

    const/high16 v5, 0x42b40000    # 90.0f

    .line 88
    :goto_1fa
    const/high16 v3, 0x436a0000    # 234.0f

    const/high16 v1, 0x436c0000    # 236.0f

    const v4, 0x3eb851ec    # 0.36f

    mul-float/2addr v4, v5

    add-float/2addr v4, v1

    if-eqz v11, :cond_249

    const v6, -0xa5b2

    :goto_208
    move-object v1, p0

    invoke-static/range {v1 .. v6}, Lcom/gen5w/launcher/render/SteelDial;->number(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)F

    .line 89
    sget-object v1, Lcom/gen5w/launcher/render/SteelDial;->UNIT:Landroid/graphics/Paint;

    const/high16 v2, 0x41c00000    # 24.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 90
    if-eqz v12, :cond_256

    if-eqz p8, :cond_253

    const-string v1, "\uc5d4\uc9c4 \uc815\uc9c0"

    :goto_219
    const/high16 v2, 0x436a0000    # 234.0f

    const/high16 v3, 0x43a80000    # 336.0f

    sget-object v4, Lcom/gen5w/launcher/render/SteelDial;->UNIT:Landroid/graphics/Paint;

    invoke-virtual {p0, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto/16 :goto_174

    .line 81
    :cond_224
    const/4 v1, 0x0

    move v12, v1

    goto/16 :goto_196

    :cond_228
    const/4 v1, 0x0

    move v11, v1

    goto/16 :goto_1a0

    .line 82
    :cond_22c
    const/high16 v1, 0x435c0000    # 220.0f

    div-float v1, v5, v1

    goto/16 :goto_1a6

    :cond_232
    move v5, v10

    .line 83
    goto :goto_1b6

    :cond_234
    const/4 v8, 0x0

    goto :goto_1bf

    :cond_236
    move-object/from16 v2, p7

    .line 86
    goto :goto_1f1

    :cond_239
    move-object/from16 v2, p6

    goto :goto_1f1

    .line 87
    :cond_23c
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v3, 0x2

    if-le v1, v3, :cond_246

    const/high16 v5, 0x42ec0000    # 118.0f

    goto :goto_1fa

    :cond_246
    const/high16 v5, 0x430c0000    # 140.0f

    goto :goto_1fa

    .line 88
    :cond_249
    if-eqz p8, :cond_251

    if-eqz v12, :cond_251

    const v6, -0x911849

    goto :goto_208

    :cond_251
    const/4 v6, 0x0

    goto :goto_208

    .line 90
    :cond_253
    const-string v1, "RPM"

    goto :goto_219

    :cond_256
    const-string v1, "km/h"

    goto :goto_219
.end method

.method private static layer(Landroid/graphics/Canvas;FFFFFIZZ)V
    .registers 16

    .prologue
    const/4 v4, 0x0

    const/high16 v6, 0x436a0000    # 234.0f

    .line 104
    sget-object v0, Lcom/gen5w/launcher/render/SteelDial;->ARCS:Landroid/graphics/Paint;

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 105
    sget-object v0, Lcom/gen5w/launcher/render/SteelDial;->ARCS:Landroid/graphics/Paint;

    invoke-virtual {v0, p6}, Landroid/graphics/Paint;->setColor(I)V

    .line 106
    sget-object v0, Lcom/gen5w/launcher/render/SteelDial;->BOX:Landroid/graphics/RectF;

    sub-float v1, v6, p1

    sub-float v2, v6, p1

    add-float/2addr v2, p3

    add-float v3, v6, p1

    add-float v5, v6, p1

    add-float/2addr v5, p3

    invoke-virtual {v0, v1, v2, v3, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 107
    sget-object v1, Lcom/gen5w/launcher/render/SteelDial;->BOX:Landroid/graphics/RectF;

    sget-object v5, Lcom/gen5w/launcher/render/SteelDial;->ARCS:Landroid/graphics/Paint;

    move-object v0, p0

    move v2, p4

    move v3, p5

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 108
    sget-object v0, Lcom/gen5w/launcher/render/SteelDial;->DOT:Landroid/graphics/Paint;

    invoke-virtual {v0, p6}, Landroid/graphics/Paint;->setColor(I)V

    .line 109
    :goto_2b
    const/4 v0, 0x2

    if-ge v4, v0, :cond_5c

    .line 110
    if-nez v4, :cond_55

    if-eqz p7, :cond_52

    .line 111
    :cond_32
    if-nez v4, :cond_58

    float-to-double v0, p4

    :goto_35
    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    .line 112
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

    sget-object v3, Lcom/gen5w/launcher/render/SteelDial;->DOT:Landroid/graphics/Paint;

    invoke-virtual {p0, v2, v0, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 109
    :cond_52
    :goto_52
    add-int/lit8 v4, v4, 0x1

    goto :goto_2b

    .line 110
    :cond_55
    if-nez p8, :cond_32

    goto :goto_52

    .line 111
    :cond_58
    add-float v0, p4, p5

    float-to-double v0, v0

    goto :goto_35

    .line 114
    :cond_5c
    return-void
.end method

.method static mix(IIF)I
    .registers 7

    .prologue
    .line 148
    const/16 v1, 0xff

    .line 149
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

    .line 150
    :cond_20
    return v1
.end method

.method private static number(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)F
    .registers 9

    .prologue
    const/4 v2, 0x0

    .line 118
    sget-object v0, Lcom/gen5w/launcher/render/SteelDial;->TXT:Landroid/graphics/Paint;

    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 119
    sget-object v0, Lcom/gen5w/launcher/render/SteelDial;->TXT:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 120
    sget-object v0, Lcom/gen5w/launcher/render/SteelDial;->TXT:Landroid/graphics/Paint;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 121
    const v0, 0x3d3851ec    # 0.045f

    mul-float/2addr v0, p4

    add-float/2addr v0, p3

    sget-object v1, Lcom/gen5w/launcher/render/SteelDial;->TXT:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, p2, v0, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 122
    sget-object v0, Lcom/gen5w/launcher/render/SteelDial;->TXT:Landroid/graphics/Paint;

    const/high16 v1, 0x66000000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 123
    const v0, 0x3ccccccd    # 0.025f

    mul-float/2addr v0, p4

    add-float/2addr v0, p3

    sget-object v1, Lcom/gen5w/launcher/render/SteelDial;->TXT:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, p2, v0, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 124
    sget-object v1, Lcom/gen5w/launcher/render/SteelDial;->TXT:Landroid/graphics/Paint;

    if-nez p5, :cond_63

    const v0, -0x70504

    :goto_34
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 125
    if-nez p5, :cond_52

    .line 126
    sget-object v0, Lcom/gen5w/launcher/render/SteelDial;->STEEL_AT:Landroid/graphics/Matrix;

    invoke-virtual {v0, p4, p4}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 127
    sget-object v0, Lcom/gen5w/launcher/render/SteelDial;->STEEL_AT:Landroid/graphics/Matrix;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 128
    sget-object v0, Lcom/gen5w/launcher/render/SteelDial;->STEEL:Landroid/graphics/Shader;

    sget-object v1, Lcom/gen5w/launcher/render/SteelDial;->STEEL_AT:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/Shader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 129
    sget-object v0, Lcom/gen5w/launcher/render/SteelDial;->TXT:Landroid/graphics/Paint;

    sget-object v1, Lcom/gen5w/launcher/render/SteelDial;->STEEL:Landroid/graphics/Shader;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 131
    :cond_52
    sget-object v0, Lcom/gen5w/launcher/render/SteelDial;->TXT:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, p2, p3, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 132
    sget-object v0, Lcom/gen5w/launcher/render/SteelDial;->TXT:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 133
    sget-object v0, Lcom/gen5w/launcher/render/SteelDial;->TXT:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    return v0

    :cond_63
    move v0, p5

    .line 124
    goto :goto_34
.end method

.method private static scale(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFFIIIF)V
    .registers 24

    .prologue
    .line 246
    sget-object v2, Lcom/gen5w/launcher/render/SteelDial;->TXT:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 247
    sget-object v2, Lcom/gen5w/launcher/render/SteelDial;->TXT:Landroid/graphics/Paint;

    move/from16 v0, p5

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 248
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 249
    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 250
    const/4 v2, 0x0

    move v10, v2

    :goto_19
    move/from16 v0, p6

    if-gt v10, v0, :cond_f4

    .line 251
    rem-int v2, v10, p7

    if-nez v2, :cond_9e

    const/4 v2, 0x1

    move v9, v2

    :goto_23
    move/from16 v0, p8

    if-lt v10, v0, :cond_a1

    const/4 v2, 0x1

    move v8, v2

    .line 252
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

    .line 253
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

    .line 254
    if-eqz v9, :cond_a7

    const v2, 0x40333333    # 2.8f

    :goto_4d
    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 255
    const/high16 v2, -0x50000000

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 256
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

    .line 257
    if-eqz v8, :cond_ab

    const v2, -0xa5b2

    :goto_7b
    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 258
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

    .line 259
    if-nez v9, :cond_b5

    .line 250
    :goto_99
    add-int/lit8 v2, v10, 0x1

    move v10, v2

    goto/16 :goto_19

    .line 251
    :cond_9e
    const/4 v2, 0x0

    move v9, v2

    goto :goto_23

    :cond_a1
    const/4 v2, 0x0

    move v8, v2

    goto :goto_29

    .line 253
    :cond_a4
    const/high16 v2, 0x40c00000    # 6.0f

    goto :goto_46

    .line 254
    :cond_a7
    const v2, 0x3fd9999a    # 1.7f

    goto :goto_4d

    .line 257
    :cond_ab
    if-eqz v9, :cond_b1

    const v2, -0x191410

    goto :goto_7b

    :cond_b1
    const v2, -0x74695f

    goto :goto_7b

    .line 260
    :cond_b5
    int-to-float v2, v10

    mul-float v2, v2, p9

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    .line 261
    const/high16 v2, 0x436a0000    # 234.0f

    mul-float v4, p4, v11

    add-float/2addr v4, v2

    const/high16 v2, 0x436a0000    # 234.0f

    mul-float v5, p4, v12

    add-float/2addr v2, v5

    const v5, 0x3eb851ec    # 0.36f

    mul-float v5, v5, p5

    add-float/2addr v5, v2

    .line 262
    sget-object v2, Lcom/gen5w/launcher/render/SteelDial;->TXT:Landroid/graphics/Paint;

    const/high16 v6, -0x50000000

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 263
    const v2, 0x3fb33333    # 1.4f

    add-float/2addr v2, v5

    sget-object v6, Lcom/gen5w/launcher/render/SteelDial;->TXT:Landroid/graphics/Paint;

    invoke-virtual {p0, v3, v4, v2, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 264
    sget-object v6, Lcom/gen5w/launcher/render/SteelDial;->TXT:Landroid/graphics/Paint;

    if-eqz v8, :cond_f0

    const v2, -0xa5b2

    :goto_e7
    invoke-virtual {v6, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 265
    sget-object v2, Lcom/gen5w/launcher/render/SteelDial;->TXT:Landroid/graphics/Paint;

    invoke-virtual {p0, v3, v4, v5, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_99

    .line 264
    :cond_f0
    const v2, -0x201a15

    goto :goto_e7

    .line 267
    :cond_f4
    return-void
.end method

.method private static unit(Landroid/graphics/Canvas;Ljava/lang/String;FFF)V
    .registers 8

    .prologue
    .line 138
    sget-object v0, Lcom/gen5w/launcher/render/SteelDial;->UNIT:Landroid/graphics/Paint;

    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 139
    sget-object v0, Lcom/gen5w/launcher/render/SteelDial;->UNIT:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    add-float/2addr v0, p2

    .line 140
    sget-object v1, Lcom/gen5w/launcher/render/SteelDial;->UNIT:Landroid/graphics/Paint;

    const/high16 v2, -0x80000000

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 141
    const v1, 0x3f99999a    # 1.2f

    add-float/2addr v1, p3

    sget-object v2, Lcom/gen5w/launcher/render/SteelDial;->UNIT:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, v0, v1, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 142
    sget-object v1, Lcom/gen5w/launcher/render/SteelDial;->UNIT:Landroid/graphics/Paint;

    const v2, -0x4b4138

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 143
    sget-object v1, Lcom/gen5w/launcher/render/SteelDial;->UNIT:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, v0, p3, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 144
    sget-object v0, Lcom/gen5w/launcher/render/SteelDial;->UNIT:Landroid/graphics/Paint;

    const v1, -0x2e2720

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 145
    return-void
.end method
